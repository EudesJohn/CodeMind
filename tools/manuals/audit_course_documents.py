"""Check the supplied documents and their course/page/manual correspondence.

Read-only by default. --export writes page-preserving text readings and full
page renders for images, absent text or explicitly reviewed sensitive layouts.
--render-pages reuses existing text readings and adds the same page renders.
Never rewrites the manual catalogue or turns PDF passages into authored lessons.
Requires PyMuPDF; Pillow enables WebP, otherwise lossless PNG is used.
"""
from __future__ import annotations

import argparse
import hashlib
import io
import json
from pathlib import Path, PurePosixPath
import sys
import unicodedata
import zipfile

from curriculum_paths import ALIASES, STAGES, navigation_groups


ROOT = Path(__file__).resolve().parents[2]
MAPPING = 'app/assets/documentary/course_documents.json'
READING_ASSETS = 'assets/documentary/course_documents/'
PAGE_ASSETS = 'assets/documentary/course_document_pages/'
RENDER_SCALE = 1.8
RENDER_SELECTION = 'pages_with_images_or_without_text_or_reviewed_layout'


def json_bytes(value):
    return (json.dumps(value, ensure_ascii=False, separators=(',', ':')) + '\n').encode('utf-8')


def write_asset(path, data):
    """Replace one owned generated file atomically; leave equal bytes untouched."""
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.is_file() and path.read_bytes() == data:
        return
    temporary = path.with_name(path.name + '.writing')
    temporary.write_bytes(data)
    temporary.replace(path)


def page_render_profile():
    import pymupdf

    profile = {
        'method': 'page_render', 'renderer': 'PyMuPDF',
        'rendererVersion': pymupdf.VersionBind, 'scale': RENDER_SCALE,
        'fullPage': True, 'clip': None, 'alpha': False,
        'colorspace': 'RGB', 'annotations': True,
        'selection': RENDER_SELECTION,
    }
    try:
        import PIL
        from PIL import features

        if not features.check('webp'):
            raise ImportError('Pillow sans encodeur WebP')
        profile.update(format='webp', quality=92, webpMethod=4,
                       encoder='Pillow', encoderVersion=PIL.__version__)
    except ImportError:
        profile.update(format='png', quality=None, webpMethod=None,
                       encoder='PyMuPDF', encoderVersion=pymupdf.VersionBind)
    return profile


def layout_sensitive_pages(document):
    """Reviewed physical pages whose layout carries meaning lost in raw text.

    This explicit list is not a code detector or an indentation repair. Each
    entry requires a page number and a review reason, independent of the render
    summary so removing a render cannot silently remove its requirement.
    """
    rows = document.get('layoutSensitivePages', [])
    label = 'Pages à mise en page sensible invalides : ' + document['id']
    if not isinstance(rows, list):
        raise ValueError(label)
    numbers = set()
    for row in rows:
        if not isinstance(row, dict):
            raise ValueError(label)
        number, reason = row.get('pdfPage'), row.get('reason')
        if (type(number) is not int or not 1 <= number <= document['pageCount'] or
                number in numbers or not isinstance(reason, str) or not reason.strip()):
            raise ValueError(label)
        numbers.add(number)
    return numbers


def needs_page_render(page, layout_pages=()):
    return (bool(page['imageBoxes']) or not page['text'].strip() or
            page['number'] in layout_pages)


def render_page_bytes(pdf, number, profile):
    """Rasterise the whole displayed PDF page, without crop, OCR or overlays."""
    import pymupdf

    for key, expected in {'method': 'page_render', 'scale': RENDER_SCALE,
                          'fullPage': True, 'clip': None, 'alpha': False,
                          'colorspace': 'RGB', 'annotations': True}.items():
        if key not in profile or profile[key] != expected:
            raise ValueError('Paramètre de rendu pleine page invalide : ' + key)
    pixmap = pdf[number - 1].get_pixmap(
        matrix=pymupdf.Matrix(profile['scale'], profile['scale']),
        colorspace=pymupdf.csRGB, alpha=False, annots=True)
    if profile['format'] == 'webp':
        from PIL import Image

        if profile['quality'] != 92 or profile['webpMethod'] != 4:
            raise ValueError('Paramètres WebP différents du contrat')
        with Image.frombytes('RGB', (pixmap.width, pixmap.height), pixmap.samples) as image:
            output = io.BytesIO()
            image.save(output, 'WEBP', quality=92, method=4, exact=True)
            raw = output.getvalue()
    elif profile['format'] == 'png':
        raw = pixmap.tobytes('png')
    else:
        raise ValueError('Format de rendu inconnu')
    return raw, pixmap.width, pixmap.height


def export_page_render(root, document_id, pdf, page, profile):
    raw, width, height = render_page_bytes(pdf, page['number'], profile)
    asset = (PAGE_ASSETS + document_id + '-p' + str(page['number']).zfill(4) +
             '.' + profile['format'])
    write_asset(local_path(root, 'app/' + asset), raw)
    return {'asset': asset, 'sha256': hashlib.sha256(raw).hexdigest(),
            'width': width, 'height': height}


def verify_page_render(root, context, page, pdf, profile, error):
    """Check decoding, complete page bounds and reproduction from the source PDF."""
    import pymupdf

    number = page['number']
    render = page.get('render')
    if not render:
        return
    label = context + ' page ' + str(number)
    try:
        expected_asset = (PAGE_ASSETS + context + '-p' + str(number).zfill(4) +
                          '.' + profile['format'])
        if render['asset'] != expected_asset:
            raise ValueError('Chemin de rendu de page invalide : ' + label)
        path = local_path(root, 'app/' + render['asset'])
        if not path.is_file():
            raise ValueError('Rendu de page absent : ' + label)
        raw = path.read_bytes()
        actual_hash = hashlib.sha256(raw).hexdigest()
        if actual_hash != render['sha256']:
            error('SHA-256 du rendu de page différent : ' + label)
        if profile['format'] == 'webp':
            from PIL import Image

            with Image.open(io.BytesIO(raw)) as image:
                image.load()
                dimensions = image.size
                if image.format != 'WEBP':
                    error('Format du rendu de page différent : ' + label)
        else:
            pixmap = pymupdf.Pixmap(raw)
            dimensions = (pixmap.width, pixmap.height)
        source, width, height = render_page_bytes(pdf, number, profile)
        if (dimensions != (width, height) or
                render['width'] != width or render['height'] != height):
            error('Dimensions du rendu de page différentes : ' + label)
        if actual_hash != hashlib.sha256(source).hexdigest():
            error('Rendu de page différent du PDF original : ' + label)
    except (OSError, ValueError, KeyError, TypeError, RuntimeError, ImportError) as exc:
        error(str(exc))


def extract_pdf_page(pdf, number):
    """One parser and one TextPage for both raw text and positioned text blocks.

    No whitespace repair, line reordering, code inference, OCR, translation or
    summarisation. Image positions describe omissions; image bytes are not text.
    """
    import pymupdf

    page = pdf[number - 1]
    textpage = page.get_textpage(flags=pymupdf.TEXTFLAGS_TEXT)
    return {
        'number': number,
        'text': textpage.extractText(sort=False),
        'width': page.rect.width,
        'height': page.rect.height,
        'textBlocks': [{'number': row[5], 'bbox': list(row[:4]), 'text': row[4]}
                       for row in textpage.extractBLOCKS() if row[6] == 0],
        'imageBoxes': [list(row['bbox']) for row in page.get_image_info()],
    }


def reader_chapters(document):
    """Expose stable outline IDs as reader anchors, never inferred headings."""
    outline = document['outline']
    return [
        {'id': row['id'], 'title': row['title'], 'page': row['pdfPage'],
         'lastPage': next((other['pdfPage'] - 1 for other in outline[index + 1:]
                           if other['pdfPage'] > row['pdfPage']), document['pageCount']),
         'courseIds': row['courseIds'], 'topics': row['topics']}
        for index, row in enumerate(outline)
    ]


def extraction_summary(pages, version, render_profile=None, layout_pages=()):
    summary = {
        'engine': 'PyMuPDF', 'engineVersion': version,
        'method': 'TextPage.extractText(sort=False)',
        'normalization': 'none', 'ocr': False,
        'textCharacters': sum(len(page['text']) for page in pages),
        'pagesWithoutText': [page['number'] for page in pages if not page['text'].strip()],
        'pagesWithImages': [page['number'] for page in pages if page['imageBoxes']],
        'imageOccurrences': sum(len(page['imageBoxes']) for page in pages),
        'imagesExported': False,
    }
    if render_profile:
        rendered = {page['number'] for page in pages if page.get('render')}
        required = {page['number'] for page in pages if needs_page_render(page, layout_pages)}
        summary['imagesExported'] = set(summary['pagesWithImages']) <= rendered
        summary['page_render'] = {
            **render_profile, 'requiredPages': sorted(required),
            'pages': sorted(rendered), 'missingPages': sorted(required - rendered),
        }
    return summary


def existing_reading_pages(root, document):
    """Reuse the already verified text export without a second extraction chain."""
    pages = []
    for part in document.get('parts', []):
        if not part['asset'].startswith(READING_ASSETS):
            raise ValueError('Chemin de partie de lecture invalide')
        raw = local_path(root, 'app/' + part['asset']).read_bytes()
        if hashlib.sha256(raw).hexdigest() != part['sha256']:
            raise ValueError('SHA-256 différent avant ajout des rendus : ' + part['asset'])
        payload = json.loads(raw)
        if payload.get('documentId') != document['id'] or payload.get('schemaVersion') != 1:
            raise ValueError('Partie attachée au mauvais PDF avant rendu')
        pages.extend(payload['pages'])
    if [page['number'] for page in pages] != list(range(1, document['pageCount'] + 1)):
        raise ValueError('Pages de texte incomplètes avant ajout des rendus')
    return pages


def export_readings(root=ROOT, mapping_path=MAPPING, pages_per_part=32, *,
                    reuse_readings=False, progress=None):
    """Export every physical page, with bounded technical parts and no lesson cap."""
    import pymupdf

    root = Path(root).resolve()
    if type(pages_per_part) is not int or pages_per_part < 1:
        raise ValueError('La taille technique des parties doit être positive')
    validation = verify(root, mapping_path, check_readings=False)
    if validation['errors']:
        raise ValueError('Correspondance invalide avant export : ' + '; '.join(validation['errors']))
    mapping_file = local_path(root, mapping_path)
    mapping = json.loads(mapping_file.read_text(encoding='utf-8'))
    profile = page_render_profile()
    for document in mapping['documents']:
        chapters = reader_chapters(document)
        layout_pages = layout_sensitive_pages(document)
        previous_pages = existing_reading_pages(root, document) if reuse_readings else None
        document.update(file=document['path'], pages=document['pageCount'],
                        chapters=chapters, parts=[], passages=document['pageCount'])
        with pymupdf.open(local_path(root, document['path'])) as pdf:
            pages = previous_pages if previous_pages is not None else []
            if previous_pages is None:
                for number in range(1, pdf.page_count + 1):
                    page = extract_pdf_page(pdf, number)
                    page['id'] = document['id'] + '-p' + str(number).zfill(4)
                    page['chapterIds'] = [row['id'] for row in chapters
                                          if row['page'] <= number <= row['lastPage']]
                    pages.append(page)
            rendered = 0
            expected_renders = sum(needs_page_render(page, layout_pages) for page in pages)
            for page in pages:
                if needs_page_render(page, layout_pages):
                    page['render'] = export_page_render(root, document['id'], pdf, page, profile)
                    rendered += 1
                    if progress and (rendered % 100 == 0 or rendered == expected_renders):
                        progress(document['id'], rendered, expected_renders)
            document['extraction'] = extraction_summary(pages, pymupdf.VersionBind, profile,
                                                        layout_pages)
            for start in range(0, len(pages), pages_per_part):
                selected = pages[start:start + pages_per_part]
                data = json_bytes({'schemaVersion': 1, 'documentId': document['id'], 'pages': selected})
                asset = READING_ASSETS + document['id'] + '-' + str(len(document['parts']) + 1).zfill(3) + '.json'
                target = local_path(root, 'app/' + asset)
                write_asset(target, data)
                document['parts'].append({
                    'asset': asset, 'sha256': hashlib.sha256(data).hexdigest(),
                    'bytes': len(data), 'firstPage': selected[0]['number'],
                    'lastPage': selected[-1]['number'], 'passages': len(selected),
                })
    mapping.setdefault('review', {})['lessonIntegration'] = (
        'Lecture de tous les textes extractibles ; rendu de page entière pour les '
        'pages avec images, sans texte ou à mise en page sensible explicitement relue. '
        'Aucun OCR ni contenu reconstitué. '
        'Lectures à intégrer après les FoundationTopic.')
    mapping['readerContract'] = {
        'schemaVersion': 1, 'partPagesField': 'pages', 'pageNumberField': 'number',
        'pageTextField': 'text', 'pageConvention': 'physical PDF pages, 1-based',
        'assetPrefix': READING_ASSETS, 'chapterAnchor': 'documentId + "/" + chapter.id',
        'textPolicy': 'Raw PyMuPDF text, original extraction order, no OCR or rewriting',
        'pageRenderField': 'render', 'pageRenderAssetPrefix': PAGE_ASSETS,
        'pageRenderPolicy': 'Whole PDF page with annotations, scale 1.8, WebP quality 92 or lossless PNG',
        'pageRenderSelection': RENDER_SELECTION,
    }
    write_asset(mapping_file, (json.dumps(mapping, ensure_ascii=False, indent=2) + '\n').encode('utf-8'))
    return mapping


def verify_reading_parts(root, document, pdf, extracted, error):
    """Verify every exported page against a fresh extraction, not just its hash."""
    context = document['id']
    if (document.get('file') != document['path'] or
            document.get('pages') != document['pageCount'] or
            document.get('passages') != document['pageCount']):
        error('Contrat de lecture incohérent : ' + context)
    chapters = reader_chapters(document)
    if document.get('chapters') != chapters:
        error('Chapitres de lecture différents du plan vérifié : ' + context)
    expected = 1
    assets = set()
    actual_pages = []
    summary = document.get('extraction', {})
    layout_pages = layout_sensitive_pages(document)
    render_description = summary.get('page_render')
    profile = ({key: value for key, value in render_description.items()
                if key not in {'requiredPages', 'pages', 'missingPages'}}
               if render_description else None)
    if layout_pages and not profile:
        error('Contrat de rendu absent pour les pages à mise en page sensible : ' + context)
    if profile and profile.get('selection') != RENDER_SELECTION:
        error('Politique de sélection des rendus différente : ' + context)
    for part in document.get('parts', []):
        asset = part['asset']
        if not asset.startswith(READING_ASSETS) or not asset.endswith('.json'):
            raise ValueError('Chemin de partie de lecture invalide : ' + asset)
        if asset in assets:
            error('Partie de lecture dupliquée : ' + asset)
        assets.add(asset)
        data = local_path(root, 'app/' + asset).read_bytes()
        if hashlib.sha256(data).hexdigest() != part['sha256'] or len(data) != part['bytes']:
            error('SHA-256/taille de partie de lecture différent : ' + asset)
        payload = json.loads(data)
        if payload.get('schemaVersion') != 1 or payload.get('documentId') != context:
            error('Partie de lecture attachée au mauvais document : ' + asset)
        pages = payload['pages']
        if (not pages or len(pages) != part['passages'] or
                part['firstPage'] != expected or
                pages[0]['number'] != part['firstPage'] or
                pages[-1]['number'] != part['lastPage']):
            error('Plage de pages de lecture incohérente : ' + asset)
        for page in pages:
            number = page['number']
            if type(number) is not int or number != expected or number > pdf.page_count:
                error('Page de lecture absente, répétée ou hors ordre : ' + asset)
                expected += 1
                continue
            if number not in extracted:
                extracted[number] = extract_pdf_page(pdf, number)
            original = extracted[number]
            if any(page.get(key) != value for key, value in original.items()):
                error(f'Texte/blocs de lecture différents du PDF : {context} page {number}')
            if page.get('id') != context + '-p' + str(number).zfill(4):
                error(f'Identifiant de passage différent : {context} page {number}')
            if page.get('chapterIds') != [row['id'] for row in chapters
                                           if row['page'] <= number <= row['lastPage']]:
                error(f'Ancre de chapitre différente : {context} page {number}')
            if profile:
                if needs_page_render(original, layout_pages) and not page.get('render'):
                    error(f'Rendu de page requis absent : {context} page {number}')
                verify_page_render(root, context, page, pdf, profile, error)
            elif page.get('render'):
                error(f'Méthode de rendu absente : {context} page {number}')
            actual_pages.append(page)
            expected += 1
    if expected != pdf.page_count + 1:
        error('Export de lecture incomplet : ' + context)
    expected_summary = extraction_summary(actual_pages, summary.get('engineVersion'), profile,
                                          layout_pages)
    if summary != expected_summary:
        error('Bilan d’extraction incohérent : ' + context)
    return {'pages': len(actual_pages), 'parts': len(assets),
            'textCharacters': expected_summary['textCharacters'],
            'pagesWithoutText': expected_summary['pagesWithoutText'],
            'pagesWithImages': len(expected_summary['pagesWithImages']),
            'imageOccurrences': expected_summary['imageOccurrences'],
            'layoutSensitivePages': sorted(layout_pages),
            'renderedPages': sum(bool(page.get('render')) for page in actual_pages),
            'missingRenders': expected_summary.get('page_render', {}).get('missingPages', [])}


def normalized(text):
    """Ignore layout, accents, ligatures and punctuation, never word order."""
    return ''.join(char for char in unicodedata.normalize('NFKD', text).casefold()
                   if char.isalnum())


def local_path(root, relative):
    """Reject absolute paths, traversal, Windows paths and escaping symlinks."""
    if not isinstance(relative, str) or not relative or '\\' in relative or ':' in relative:
        raise ValueError('Chemin relatif invalide : ' + str(relative))
    path = PurePosixPath(relative)
    if path.is_absolute() or '..' in path.parts or str(path) != relative:
        raise ValueError('Chemin relatif invalide : ' + relative)
    target = (root / relative).resolve()
    if not target.is_relative_to(root.resolve()):
        raise ValueError('Chemin hors du dépôt : ' + relative)
    return target


def digest(path):
    value = hashlib.sha256()
    with path.open('rb') as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b''):
            value.update(block)
    return value.hexdigest()


def verify(root=ROOT, mapping_path=MAPPING, *, check_readings=True):
    """Return factual checks and declared gaps; errors make the CLI fail."""
    root = Path(root).resolve()
    errors = []
    result = {'schemaVersion': 1, 'errors': errors, 'humanReview': False,
              'documents': [], 'excludedFiles': [], 'manualEvidenceChecked': 0,
              'directCourses': [], 'withoutDirectPdf': [], 'navigation': [], 'gaps': []}

    def error(message):
        errors.append(message)

    def load(relative):
        return json.loads(local_path(root, relative).read_text(encoding='utf-8'))

    try:
        mapping = load(mapping_path)
        manifest = load('docs/manuals/sources.json')
        if mapping.get('schemaVersion') != 1:
            raise ValueError('Version de correspondance inconnue')
        supplied = local_path(root, mapping['suppliedDirectory'])
        if not supplied.is_dir():
            raise ValueError('Dossier des documents absent : ' + mapping['suppliedDirectory'])
        courses = {row['id']: row for row in manifest['courses']}
    except (OSError, ValueError, KeyError, TypeError) as exc:
        error(str(exc))
        return result

    try:
        import pymupdf
    except ImportError:
        error('PyMuPDF absent : installer PyMuPDF pour vérifier le texte des pages PDF')
        return result

    manuals = {}
    declared_paths = set()
    document_ids = set()
    section_refs = {}
    direct_courses = set()
    links = []

    def file_check(row):
        relative = row['path']
        path = local_path(root, relative)
        if not path.is_relative_to(supplied):
            raise ValueError('Fichier hors du dossier fourni : ' + relative)
        if relative in declared_paths:
            error('Fichier déclaré plusieurs fois : ' + relative)
        declared_paths.add(relative)
        if not path.is_file():
            raise ValueError('Fichier absent : ' + relative)
        if path.stat().st_size != row['bytes']:
            error('Taille différente : ' + relative)
        actual = digest(path)
        if actual != row['sha256']:
            error('SHA-256 différent : ' + relative)
        return path, actual

    def course_check(ids, context):
        if not isinstance(ids, list) or not ids or len(set(ids)) != len(ids):
            error('Cours absents ou dupliqués : ' + context)
            return set()
        unknown = set(ids) - courses.keys()
        if unknown:
            error('Cours inconnus : ' + context + ' : ' + ', '.join(sorted(unknown)))
        return set(ids)

    for document in mapping.get('documents', []):
        context = str(document.get('id', '?'))
        try:
            if context in document_ids:
                error('Identifiant de document dupliqué : ' + context)
            document_ids.add(context)
            if not document.get('id') or not document.get('title'):
                error('Document sans identifiant ou titre : ' + context)
            layout_sensitive_pages(document)
            path, actual = file_check(document)
            if path.suffix.lower() != '.pdf':
                raise ValueError('Document de cours non PDF : ' + document['path'])
            owners = course_check(document['courseIds'], context)
            direct_courses.update(owners)
            outline_owners = set()
            with pymupdf.open(path) as pdf:
                if pdf.page_count != document['pageCount']:
                    error('Nombre de pages différent : ' + context)
                pages = {}
                extracted = {}

                def evidence(page_number, text, label):
                    if (type(page_number) is not int or
                            not 1 <= page_number <= pdf.page_count):
                        error('Page PDF invalide : ' + label)
                        return
                    if not isinstance(text, str) or not normalized(text):
                        error('Titre/preuve absent : ' + label)
                        return
                    if page_number not in pages:
                        extracted[page_number] = extract_pdf_page(pdf, page_number)
                        pages[page_number] = normalized(extracted[page_number]['text'])
                    if normalized(text) not in pages[page_number]:
                        error(f'Titre/preuve introuvable page PDF {page_number} : {label} : {text}')

                title_evidence = document['titleEvidence']
                evidence(title_evidence['pdfPage'], title_evidence['text'], context)
                if normalized(title_evidence['text']) not in normalized(document['title']):
                    error('Titre sans rapport avec sa preuve : ' + context)
                for row in document.get('tocEvidence', []):
                    evidence(row['pdfPage'], row['text'], context + '/sommaire')
                previous = 0
                if not document['outline']:
                    error('Plan absent : ' + context)
                for section in document['outline']:
                    ref = context + '/' + section['id']
                    if ref in section_refs:
                        error('Identifiant de section dupliqué : ' + ref)
                    section_refs[ref] = section
                    number = section['pdfPage']
                    if type(number) is int and number < previous:
                        error('Plan hors de l’ordre natif des pages : ' + ref)
                    if type(number) is int:
                        previous = number
                    evidence(number, section['title'], ref)
                    selected = course_check(section['courseIds'], ref)
                    outline_owners.update(selected)
                    if selected - owners:
                        error('Section attachée à un cours étranger au document : ' + ref)
                    if (not section.get('topics') or
                            any(not isinstance(topic, str) or not topic.strip()
                                for topic in section['topics'])):
                        error('Notions absentes : ' + ref)
                if outline_owners != owners:
                    error('Cours du document sans chapitre correspondant : ' + context)
                record = {
                    'id': context, 'path': document['path'], 'sha256': actual,
                    'pageCount': pdf.page_count, 'checkedPages': sorted(pages),
                    'mappedSections': len(document['outline']),
                    'courseIds': document['courseIds'],
                }
                if check_readings and document.get('parts'):
                    if (mapping.get('readerContract', {}).get('pageRenderField') == 'render' and
                            not document.get('extraction', {}).get('page_render')):
                        error('Contrat de rendu déclaré mais méthode absente : ' + context)
                    record['reading'] = verify_reading_parts(root, document, pdf, extracted, error)
                elif check_readings and mapping.get('readerContract'):
                    error('Lecture attendue mais absente : ' + context)
                result['documents'].append(record)
            for row in document.get('manualEvidence', []):
                links.append((context, owners, row))
            if not document.get('manualEvidence'):
                error('Correspondance avec les manuels absente : ' + context)
        except (OSError, ValueError, KeyError, TypeError, RuntimeError) as exc:
            error(context + ' : ' + str(exc))

    for context, owners, link in links:
        try:
            ref = context + '/' + link['documentSection']
            if ref not in section_refs:
                raise ValueError('Chapitre PDF inconnu : ' + ref)
            manual_id = link['manualId']
            if manual_id not in manuals:
                manuals[manual_id] = load('app/assets/manuals/' + manual_id + '.json')
            manual = manuals[manual_id]
            if manual['id'] != manual_id:
                raise ValueError('Mauvais identifiant de manuel : ' + manual_id)
            matches = [row for row in manual['sections'] if row['id'] == link['sectionId']]
            if len(matches) != 1 or matches[0]['title'] != link['title']:
                raise ValueError('Passage de manuel absent ou titre modifié : ' + link['sectionId'])
            selected = set(section_refs[ref]['courseIds']) & owners
            if not any(manual_id in {ALIASES.get(source[0], source[0])
                                     for source in courses[course]['sources']}
                       for course in selected if course in courses):
                raise ValueError('Manuel étranger aux cours du chapitre : ' + ref)
            result['manualEvidenceChecked'] += 1
        except (OSError, ValueError, KeyError, TypeError) as exc:
            error(context + ' : ' + str(exc))

    for row in mapping.get('excludedFiles', []):
        try:
            path, actual = file_check(row)
            if not row.get('reason') or row.get('courseIds') != []:
                raise ValueError('Exclusion sans motif ou attachée à un cours : ' + row['path'])
            if row['kind'] == 'executable':
                with path.open('rb') as stream:
                    if stream.read(2) != b'MZ':
                        raise ValueError('Signature exécutable différente : ' + row['path'])
            elif row['kind'] == 'archive':
                with zipfile.ZipFile(path) as archive:
                    expected = {entry['name']: entry for entry in row['members']}
                    actual_members = [entry.filename for entry in archive.infolist()]
                    if len(set(actual_members)) != len(actual_members) or set(actual_members) != set(expected):
                        raise ValueError('Inventaire ZIP différent : ' + row['path'])
                    for name, entry in expected.items():
                        # Read bytes only; never extract or execute the binaries.
                        if hashlib.sha256(archive.read(name)).hexdigest() != entry['sha256']:
                            error('SHA-256 du membre ZIP différent : ' + name)
            result['excludedFiles'].append({'path': row['path'], 'sha256': actual, 'kind': row['kind']})
        except (OSError, ValueError, KeyError, TypeError, zipfile.BadZipFile) as exc:
            error(str(exc))

    actual_paths = {path.relative_to(root).as_posix()
                    for path in supplied.rglob('*') if path.is_file()}
    for relative in sorted(actual_paths - declared_paths):
        error('Fichier fourni non inventorié : ' + relative)
    if not document_ids:
        error('Aucun document inventorié')

    for row in mapping.get('supportMappings', []):
        context = row.get('courseId', '?')
        if context not in courses or row.get('role') != 'prerequisite_only':
            error('Correspondance de prérequis invalide : ' + context)
        for ref in row.get('orderedSectionRefs', []):
            if ref not in section_refs:
                error('Prérequis documentaire inconnu : ' + str(ref))
        if not row.get('missingTopics'):
            error('Prérequis manquants non explicités : ' + context)

    gap_ids = set()
    for gap in mapping.get('gaps', []):
        if not gap.get('id') or gap['id'] in gap_ids:
            error('Lacune sans identifiant ou dupliquée')
        gap_ids.add(gap.get('id'))
        course_check(gap.get('courseIds'), 'lacune ' + str(gap.get('id')))
        if not gap.get('detail') or not gap.get('action'):
            error('Lacune sans constat ou action : ' + str(gap.get('id')))
    result['gaps'] = mapping.get('gaps', [])
    result['directCourses'] = sorted(direct_courses & courses.keys())
    result['withoutDirectPdf'] = sorted(courses.keys() - direct_courses)

    # Compare proposed navigation with the published index without changing it.
    index_path = root / 'app/assets/manuals/index.json'
    if index_path.is_file():
        try:
            index = load('app/assets/manuals/index.json')
            published = {row['id']: row for row in index['courses']}
            for course_id, manual_id in [('django', 'django-manual'), ('html', 'mdn-html'),
                                         ('terminal', 'bash-manual')]:
                manual = manuals.get(manual_id) or load('app/assets/manuals/' + manual_id + '.json')
                groups = navigation_groups(manual)
                actual = {stage['id']: [key for reading in stage['readings']
                                       for key in reading.get('sectionIds', [])]
                          for stage in published.get(course_id, {}).get('stages', [])}
                changed = [stage['id'] for stage in STAGES
                           if actual.get(stage['id'], []) != groups[stage['id']]]
                by_id = {row['id']: row for row in manual['sections']}
                result['navigation'].append({
                    'courseId': course_id, 'manualId': manual_id,
                    'publishedStagesToRebuild': changed,
                    'proposedFirstTitles': [by_id[key]['title'] for key in groups['start'][:8]],
                })
        except (OSError, ValueError, KeyError, TypeError) as exc:
            error('Navigation publiée : ' + str(exc))
    return result


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root', type=Path, default=ROOT)
    parser.add_argument('--mapping', default=MAPPING, help='Chemin relatif au dépôt')
    parser.add_argument('--json', action='store_true', help='Rapport JSON sur la sortie standard')
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--export', action='store_true', help='Exporter textes et rendus de page entière dans les assets de lecture')
    mode.add_argument('--render-pages', action='store_true', help='Ajouter les rendus de page entière en réutilisant les textes exportés')
    args = parser.parse_args(argv)
    if args.export or args.render_pages:
        try:
            progress = (None if args.json else lambda doc, done, total:
                        print(f'Rendus {doc} : {done}/{total}', flush=True))
            export_readings(args.root, args.mapping, reuse_readings=args.render_pages, progress=progress)
        except (OSError, ValueError, KeyError, TypeError, RuntimeError, ImportError) as exc:
            print('ERREUR export : ' + str(exc))
            return 1
    report = verify(args.root, args.mapping)
    if args.json:
        print(json.dumps(report, ensure_ascii=False, indent=2))
    else:
        print(f"{len(report['documents'])} PDF ; "
              f"{sum(row['mappedSections'] for row in report['documents'])} chapitres/notions ; "
              f"{len(report['directCourses'])} cours directement documentés ; "
              f"{report['manualEvidenceChecked']} liens vers les manuels vérifiés.")
        print(f"{len(report['excludedFiles'])} fichiers non pédagogiques inventoriés ; "
              f"{len(report['withoutDirectPdf'])} cours sans PDF fourni directement dédié ; "
              f"{len(report['gaps'])} lacunes déclarées.")
        readings = [row['reading'] for row in report['documents'] if 'reading' in row]
        if readings:
            print(f"{sum(row['pages'] for row in readings)} pages de lecture comparées au PDF ; "
                  f"{sum(row['parts'] for row in readings)} parties vérifiées.")
            print(f"{sum(row['renderedPages'] for row in readings)} rendus de page entière "
                  'vérifiés contre les PDF originaux.')
        for row in report['navigation']:
            if row['publishedStagesToRebuild']:
                print('Index à reconstruire : ' + row['courseId'] + ' : ' +
                      ', '.join(row['publishedStagesToRebuild']))
        for message in report['errors']:
            print('ERREUR : ' + message)
        print('Contrôle documentaire automatique ; relecture humaine et exhaustivité non évaluées.')
    return 1 if report['errors'] else 0


if __name__ == '__main__':
    sys.exit(main())
