"""Exercise the audit against real miniature PDFs and tampered evidence."""
import hashlib
import json
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch
import zipfile

import pymupdf
from PIL import Image

import audit_course_documents

from audit_course_documents import MAPPING, export_readings, json_bytes, verify


class CourseDocumentAuditTest(unittest.TestCase):
    def setUp(self):
        self.folder = TemporaryDirectory()
        self.addCleanup(self.folder.cleanup)
        self.root = Path(self.folder.name)
        supplied = self.root / 'Les cours en pdf'
        supplied.mkdir()
        self.pdf = supplied / 'cours.pdf'
        with pymupdf.open() as pdf:
            for text in ['Introduction', 'Variables', 'Fonctions']:
                pdf.new_page().insert_text((40, 60), text)
            pdf.save(self.pdf)

        def file_row(path):
            return {'path': path.relative_to(self.root).as_posix(),
                    'bytes': path.stat().st_size,
                    'sha256': hashlib.sha256(path.read_bytes()).hexdigest()}

        self.exe = supplied / 'HWiNFO.exe'
        self.exe.write_bytes(b'MZ fixture, never executed')
        self.archive = supplied / 'hwi.zip'
        with zipfile.ZipFile(self.archive, 'w') as archive:
            archive.write(self.exe, self.exe.name)
        self.mapping = {
            'schemaVersion': 1, 'suppliedDirectory': 'Les cours en pdf',
            'documents': [{
                **file_row(self.pdf), 'id': 'python-proof',
                'title': 'Introduction', 'pageCount': 3,
                'titleEvidence': {'pdfPage': 1, 'text': 'Introduction'},
                'courseIds': ['python'],
                'outline': [{'id': title.lower(), 'title': title, 'pdfPage': page,
                             'courseIds': ['python'], 'topics': [title]}
                            for page, title in enumerate(['Introduction', 'Variables', 'Fonctions'], 1)],
                'manualEvidence': [{'documentSection': 'variables', 'manualId': 'python-manual',
                                    'sectionId': 'manual-variables', 'title': 'Les variables'}],
            }],
            'excludedFiles': [
                {**file_row(self.exe), 'kind': 'executable', 'courseIds': [],
                 'reason': 'Programme, pas un cours'},
                {**file_row(self.archive), 'kind': 'archive', 'courseIds': [],
                 'reason': 'Programme compressé, pas un cours',
                 'members': [{'name': self.exe.name,
                              'sha256': hashlib.sha256(self.exe.read_bytes()).hexdigest()}]},
            ],
            'supportMappings': [{'courseId': 'terminal', 'role': 'prerequisite_only',
                                 'orderedSectionRefs': ['python-proof/introduction'],
                                 'missingTopics': ['Ouvrir un terminal']}],
            'gaps': [{'id': 'start', 'courseIds': ['python'], 'detail': 'Installation absente',
                      'action': 'Expliquer l’installation'}],
        }
        self.write('docs/manuals/sources.json', {'courses': [
            {'id': 'python', 'sources': [['python-manual']]},
            {'id': 'terminal', 'sources': [['bash-manual']]},
        ]})
        self.write('app/assets/manuals/python-manual.json', {
            'id': 'python-manual', 'sections': [{'id': 'manual-variables', 'title': 'Les variables'}],
        })

    def write(self, relative, value):
        path = self.root / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(json.dumps(value, ensure_ascii=False), encoding='utf-8')

    def audit(self):
        self.write(MAPPING, self.mapping)
        return verify(self.root)

    def assert_error(self, fragment):
        report = self.audit()
        self.assertTrue(any(fragment in error for error in report['errors']), report['errors'])

    def test_real_pdf_pages_hashes_and_manual_links_are_verified_without_writing(self):
        self.write(MAPPING, self.mapping)
        before = {p: p.read_bytes() for p in self.root.rglob('*') if p.is_file()}
        report = verify(self.root)
        self.assertEqual(report['errors'], [])
        self.assertEqual(report['documents'][0]['checkedPages'], [1, 2, 3])
        self.assertEqual(report['manualEvidenceChecked'], 1)
        self.assertEqual(report['directCourses'], ['python'])
        self.assertEqual(report['withoutDirectPdf'], ['terminal'])
        self.assertFalse(report['humanReview'])
        self.assertEqual(before, {p: p.read_bytes() for p in self.root.rglob('*') if p.is_file()})

    def test_changed_pdf_bytes_are_rejected_even_when_the_pdf_still_opens(self):
        with self.pdf.open('ab') as stream:
            stream.write(b'\n% changed after indexing\n')
        self.assert_error('SHA-256 différent')

    def test_a_title_on_the_wrong_physical_page_is_rejected(self):
        self.mapping['documents'][0]['outline'][1]['pdfPage'] = 1
        self.assert_error('Titre/preuve introuvable page PDF 1')

    def test_invented_title_and_out_of_bounds_page_are_rejected(self):
        outline = self.mapping['documents'][0]['outline']
        outline[1]['title'] = 'Un chapitre inventé'
        outline[2]['pdfPage'] = 4
        report = self.audit()
        self.assertTrue(any('Un chapitre inventé' in message for message in report['errors']))
        self.assertTrue(any('Page PDF invalide' in message for message in report['errors']))

    def test_reordering_chapters_is_rejected(self):
        self.mapping['documents'][0]['outline'].reverse()
        self.assert_error('Plan hors de l’ordre natif')

    def test_mapping_a_section_to_an_unrelated_course_is_rejected(self):
        self.mapping['documents'][0]['outline'][1]['courseIds'] = ['terminal']
        self.assert_error('cours étranger au document')

    def test_a_renamed_or_missing_manual_section_is_rejected(self):
        self.mapping['documents'][0]['manualEvidence'][0]['title'] = 'Ancien titre erroné'
        self.assert_error('Passage de manuel absent ou titre modifié')

    def test_a_manual_from_another_course_is_rejected(self):
        self.write('app/assets/manuals/bash-manual.json', {
            'id': 'bash-manual', 'sections': [{'id': 'manual-variables', 'title': 'Les variables'}],
        })
        self.mapping['documents'][0]['manualEvidence'][0]['manualId'] = 'bash-manual'
        self.assert_error('Manuel étranger aux cours du chapitre')

    def test_a_missing_supplied_pdf_is_rejected(self):
        self.pdf.unlink()
        self.assert_error('Fichier absent')

    def test_unlisted_files_inside_a_subdirectory_are_not_silently_ignored(self):
        extra = self.root / 'Les cours en pdf/hwi/nouveau.pdf'
        extra.parent.mkdir()
        extra.write_bytes(b'new supplied file')
        self.assert_error('Fichier fourni non inventorié : Les cours en pdf/hwi/nouveau.pdf')

    def test_document_paths_cannot_escape_the_repository(self):
        self.mapping['documents'][0]['path'] = '../outside.pdf'
        self.assert_error('Chemin relatif invalide')

    def test_zip_member_hashes_are_checked_without_extraction(self):
        self.mapping['excludedFiles'][1]['members'][0]['sha256'] = '0' * 64
        self.assert_error('SHA-256 du membre ZIP différent')
        self.assertEqual(sorted(p.name for p in self.archive.parent.iterdir()),
                         ['HWiNFO.exe', 'cours.pdf', 'hwi.zip'])

    def test_prerequisite_links_must_resolve_to_real_chapters(self):
        self.mapping['supportMappings'][0]['orderedSectionRefs'] = ['python-proof/missing']
        self.assert_error('Prérequis documentaire inconnu')

    def export(self):
        self.write(MAPPING, self.mapping)
        self.mapping = export_readings(self.root, pages_per_part=2)
        return self.mapping['documents'][0]

    def add_visual_pages(self):
        with pymupdf.open(self.pdf) as pdf:
            pdf.new_page(width=200, height=300)
            page = pdf.new_page(width=200, height=300)
            pixmap = pymupdf.Pixmap(pymupdf.csRGB, (0, 0, 8, 8), False)
            pixmap.clear_with(127)
            page.insert_image(pymupdf.Rect(40, 40, 80, 80), pixmap=pixmap)
            # Marks far outside the embedded image prove that the full page,
            # including vector graphics at both edges, remains visible.
            page.draw_rect(pymupdf.Rect(2, 2, 14, 14), fill=(0, 0, 1), color=None)
            page.draw_rect(pymupdf.Rect(184, 284, 198, 298), fill=(1, 0, 0), color=None)
            pdf.saveIncr()
        self.mapping['documents'][0].update(
            bytes=self.pdf.stat().st_size,
            sha256=hashlib.sha256(self.pdf.read_bytes()).hexdigest(), pageCount=5)

    def exported_pages(self, document):
        return [page for part in document['parts']
                for page in json.loads((self.root / 'app' / part['asset']).read_bytes())['pages']]

    def edit_exported_page(self, document, number, edit):
        part = next(part for part in document['parts']
                    if part['firstPage'] <= number <= part['lastPage'])
        path = self.root / 'app' / part['asset']
        payload = json.loads(path.read_bytes())
        edit(next(page for page in payload['pages'] if page['number'] == number))
        raw = json_bytes(payload)
        path.write_bytes(raw)
        part.update(bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest())

    def test_full_page_renders_preserve_edges_and_blank_pages_without_ocr(self):
        self.add_visual_pages()
        document = self.export()
        pages = self.exported_pages(document)
        self.assertEqual([page['number'] for page in pages if page.get('render')], [4, 5])
        self.assertTrue(document['extraction']['imagesExported'])
        self.assertEqual(document['extraction']['page_render']['pages'], [4, 5])
        self.assertEqual(document['extraction']['page_render']['missingPages'], [])
        self.assertFalse(document['extraction']['ocr'])
        render = pages[4]['render']
        self.assertEqual(render['asset'], 'assets/documentary/course_document_pages/python-proof-p0005.webp')
        self.assertEqual((render['width'], render['height']), (360, 540))
        with Image.open(self.root / 'app' / render['asset']) as image:
            image.load()
            self.assertEqual(image.size, (360, 540))
            blue = image.getpixel((14, 14))
            red = image.getpixel((344, 524))
            self.assertGreater(blue[2], 235)
            self.assertLess(blue[0], 20)
            self.assertGreater(red[0], 235)
            self.assertLess(red[2], 20)
        with pymupdf.open(self.pdf) as pdf:
            self.assertEqual([page['text'] for page in pages], [page.get_text() for page in pdf])
        self.assertEqual(verify(self.root)['errors'], [])

    def test_a_required_render_cannot_be_removed_while_images_are_claimed_exported(self):
        self.add_visual_pages()
        document = self.export()
        self.edit_exported_page(document, 5, lambda page: page.pop('render'))
        self.assert_error('Rendu de page requis absent')

    def test_missing_render_asset_is_rejected(self):
        self.add_visual_pages()
        document = self.export()
        page = self.exported_pages(document)[4]
        (self.root / 'app' / page['render']['asset']).unlink()
        self.assert_error('Rendu de page absent')

    def test_declared_page_render_contract_cannot_silently_revert_to_text_only(self):
        self.add_visual_pages()
        document = self.export()
        for number in [4, 5]:
            self.edit_exported_page(document, number, lambda page: page.pop('render'))
        document['extraction'].pop('page_render')
        document['extraction']['imagesExported'] = False
        self.assert_error('Contrat de rendu déclaré mais méthode absente')

    def test_a_same_size_white_image_is_rejected_even_after_rehashing(self):
        self.add_visual_pages()
        document = self.export()
        render = self.exported_pages(document)[4]['render']
        path = self.root / 'app' / render['asset']
        Image.new('RGB', (render['width'], render['height']), 'white').save(path, 'WEBP', quality=92)
        changed_hash = hashlib.sha256(path.read_bytes()).hexdigest()
        self.edit_exported_page(document, 5,
                                lambda page: page['render'].update(sha256=changed_hash))
        self.assert_error('Rendu de page différent du PDF original')

    def test_a_cropped_render_is_rejected_even_after_rehashing(self):
        self.add_visual_pages()
        document = self.export()
        render = self.exported_pages(document)[4]['render']
        path = self.root / 'app' / render['asset']
        with Image.open(path) as image:
            cropped = image.crop((40, 40, 120, 120))
        cropped.save(path, 'WEBP', quality=92)
        changed_hash = hashlib.sha256(path.read_bytes()).hexdigest()
        self.edit_exported_page(document, 5, lambda page: page['render'].update(
            sha256=changed_hash, width=80, height=80))
        self.assert_error('Dimensions du rendu de page différentes')

    def test_adding_renders_reuses_existing_text_and_positioned_blocks(self):
        self.add_visual_pages()
        document = self.export()
        before = self.exported_pages(document)
        extract = audit_course_documents.extract_pdf_page
        with patch.object(audit_course_documents, 'extract_pdf_page', wraps=extract) as calls:
            self.mapping = export_readings(self.root, pages_per_part=2, reuse_readings=True)
        # Only the three title/outline evidence pages are extracted during the
        # initial mapping audit. The existing five text readings are reused.
        self.assertEqual([call.args[1] for call in calls.call_args_list], [1, 2, 3])
        after = self.exported_pages(self.mapping['documents'][0])
        self.assertEqual([page['text'] for page in before], [page['text'] for page in after])
        self.assertEqual([page['textBlocks'] for page in before],
                         [page['textBlocks'] for page in after])
        self.assertEqual(verify(self.root)['errors'], [])

    def test_reviewed_code_indentation_requires_a_render_without_rewriting_text(self):
        with pymupdf.open(self.pdf) as pdf:
            pdf[1].insert_text((40, 100), 'for i in range(1, n):')
            pdf[1].insert_text((61, 115), 'somme = somme + i')
            pdf.saveIncr()
        self.mapping['documents'][0].update(
            bytes=self.pdf.stat().st_size,
            sha256=hashlib.sha256(self.pdf.read_bytes()).hexdigest(),
            layoutSensitivePages=[{'pdfPage': 2, 'reason': 'Code : indentation portée par la mise en page'}])
        with pymupdf.open(self.pdf) as pdf:
            original = audit_course_documents.extract_pdf_page(pdf, 2)
        self.assertIn('for i in range(1, n):\nsomme = somme + i\n', original['text'])
        self.assertEqual(original['imageBoxes'], [])
        document = self.export()
        page = self.exported_pages(document)[1]
        self.assertIn('render', page)
        self.assertEqual({key: page[key] for key in original}, original)
        self.assertEqual(document['extraction']['page_render']['requiredPages'], [2])
        self.assertEqual(document['extraction']['page_render']['selection'],
                         'pages_with_images_or_without_text_or_reviewed_layout')
        self.assertEqual(verify(self.root)['errors'], [])

    def test_reviewed_layout_render_cannot_be_removed_by_rehashing_its_part_and_summary(self):
        self.mapping['documents'][0]['layoutSensitivePages'] = [
            {'pdfPage': 2, 'reason': 'Indentation du code à conserver'}]
        document = self.export()
        self.edit_exported_page(document, 2, lambda page: page.pop('render', None))
        document['extraction']['page_render'].update(requiredPages=[], pages=[], missingPages=[])
        self.assert_error('Rendu de page requis absent : python-proof page 2')

    def test_reviewed_layout_pages_require_a_render_contract_even_if_it_is_removed(self):
        self.mapping['documents'][0]['layoutSensitivePages'] = [
            {'pdfPage': 2, 'reason': 'Indentation du code à conserver'}]
        document = self.export()
        self.edit_exported_page(document, 2, lambda page: page.pop('render', None))
        document['extraction'].pop('page_render')
        self.mapping.pop('readerContract')
        self.assert_error('Contrat de rendu absent pour les pages à mise en page sensible')

    def test_reviewed_layout_page_numbers_and_reasons_are_validated_before_export(self):
        invalid = [
            None, {}, [2], [{'pdfPage': 0, 'reason': 'Code'}],
            [{'pdfPage': 4, 'reason': 'Code'}], [{'pdfPage': True, 'reason': 'Code'}],
            [{'pdfPage': '2', 'reason': 'Code'}], [{'pdfPage': 2}],
            [{'pdfPage': 2, 'reason': ' '}], [{'pdfPage': 2, 'reason': 123}],
            [{'pdfPage': 2, 'reason': 'Code'}, {'pdfPage': 2, 'reason': 'Doublon'}],
        ]
        for value in invalid:
            with self.subTest(declaration=value):
                self.mapping['documents'][0]['layoutSensitivePages'] = value
                self.assert_error('mise en page sensible')
                with self.assertRaisesRegex(ValueError, 'mise en page sensible'):
                    export_readings(self.root)
                self.assertFalse((self.root / 'app/assets/documentary/course_documents').exists())

    def test_adding_a_reviewed_layout_page_reuses_the_original_readings(self):
        document = self.export()
        before = self.exported_pages(document)
        document['layoutSensitivePages'] = [
            {'pdfPage': 2, 'reason': 'Indentation du code à conserver'}]
        self.write(MAPPING, self.mapping)
        self.mapping = export_readings(self.root, pages_per_part=2, reuse_readings=True)
        document = self.mapping['documents'][0]
        after = self.exported_pages(document)
        self.assertIn('render', after[1])
        self.assertEqual([{key: value for key, value in page.items() if key != 'render'}
                          for page in after], before)
        self.assertEqual(document['extraction']['page_render']['requiredPages'], [2])
        self.assertEqual(verify(self.root)['errors'], [])

    def test_lossless_png_fallback_keeps_the_same_complete_page_coverage(self):
        self.add_visual_pages()
        profile = audit_course_documents.page_render_profile()
        profile.update(format='png', quality=None, webpMethod=None,
                       encoder='PyMuPDF', encoderVersion=pymupdf.VersionBind)
        with patch.object(audit_course_documents, 'page_render_profile', return_value=profile):
            document = self.export()
        page = self.exported_pages(document)[4]
        self.assertTrue(page['render']['asset'].endswith('.png'))
        with Image.open(self.root / 'app' / page['render']['asset']) as image:
            self.assertEqual(image.format, 'PNG')
            self.assertEqual(image.size, (360, 540))
        self.assertTrue(document['extraction']['imagesExported'])
        self.assertEqual(document['extraction']['page_render']['pages'], [4, 5])
        self.assertEqual(verify(self.root)['errors'], [])

    def test_export_contract_preserves_every_page_and_is_deterministic(self):
        document = self.export()
        self.assertEqual(document['pages'], 3)
        self.assertEqual(document['file'], 'Les cours en pdf/cours.pdf')
        self.assertEqual([(p['firstPage'], p['lastPage']) for p in document['parts']], [(1, 2), (3, 3)])
        self.assertEqual(document['chapters'][1]['page'], 2)
        self.assertEqual(document['chapters'][1]['id'], 'variables')
        self.assertEqual(verify(self.root)['errors'], [])
        pages = []
        for part in document['parts']:
            payload = json.loads((self.root / 'app' / part['asset']).read_bytes())
            self.assertEqual(payload['schemaVersion'], 1)
            self.assertEqual(payload['documentId'], 'python-proof')
            pages.extend(payload['pages'])
        with pymupdf.open(self.pdf) as pdf:
            self.assertEqual([page['text'] for page in pages], [page.get_text() for page in pdf])
        before = {p: p.read_bytes() for p in self.root.rglob('*') if p.is_file()}
        export_readings(self.root, pages_per_part=2)
        self.assertEqual(before, {p: p.read_bytes() for p in self.root.rglob('*') if p.is_file()})

    def test_export_keeps_blank_pages_and_marks_images_without_ocr(self):
        with pymupdf.open(self.pdf) as pdf:
            pdf.new_page()
            image_page = pdf.new_page()
            pixmap = pymupdf.Pixmap(pymupdf.csRGB, (0, 0, 8, 8), False)
            pixmap.clear_with(127)
            image_page.insert_image(pymupdf.Rect(40, 40, 80, 80), pixmap=pixmap)
            pdf.saveIncr()
        document = self.mapping['documents'][0]
        document.update(bytes=self.pdf.stat().st_size,
                        sha256=hashlib.sha256(self.pdf.read_bytes()).hexdigest(), pageCount=5)
        exported = self.export()
        self.assertEqual(exported['extraction']['pagesWithoutText'], [4, 5])
        self.assertEqual(exported['extraction']['pagesWithImages'], [5])
        self.assertFalse(exported['extraction']['ocr'])
        self.assertEqual(self.audit()['errors'], [])

    def test_modifying_exported_text_is_detected_even_if_its_hash_is_updated(self):
        document = self.export()
        part = document['parts'][0]
        path = self.root / 'app' / part['asset']
        payload = json.loads(path.read_bytes())
        payload['pages'][0]['text'] = 'Un résumé inventé'
        raw = json_bytes(payload)
        path.write_bytes(raw)
        part.update(bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest())
        self.assert_error('Texte/blocs de lecture différents du PDF')

    def test_missing_exported_pages_are_rejected(self):
        document = self.export()
        part = document['parts'][0]
        path = self.root / 'app' / part['asset']
        payload = json.loads(path.read_bytes())
        payload['pages'].pop()
        raw = json_bytes(payload)
        path.write_bytes(raw)
        part.update(bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest(), lastPage=1, passages=1)
        self.assert_error('Page de lecture absente, répétée ou hors ordre')

    def test_missing_export_part_and_changed_reader_chapter_are_rejected(self):
        document = self.export()
        (self.root / 'app' / document['parts'][0]['asset']).unlink()
        document['chapters'][1]['page'] = 1
        report = self.audit()
        self.assertTrue(any('Chapitres de lecture différents' in row for row in report['errors']))
        self.assertTrue(any('python-proof-001.json' in row for row in report['errors']))

    def test_rehashed_reordered_positioned_blocks_are_rejected(self):
        document = self.export()
        part = document['parts'][0]
        path = self.root / 'app' / part['asset']
        payload = json.loads(path.read_bytes())
        payload['pages'][0]['textBlocks'][0]['bbox'][0] += 1
        raw = json_bytes(payload)
        path.write_bytes(raw)
        part.update(bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest())
        self.assert_error('Texte/blocs de lecture différents du PDF')


class SuppliedPythonLayoutRegressionTest(unittest.TestCase):
    def test_physical_page_8_preserves_source_indentation_in_a_full_page_render(self):
        root = audit_course_documents.ROOT
        mapping = json.loads((root / MAPPING).read_bytes())
        document = next(row for row in mapping['documents'] if row['id'] == 'python-2022')
        part = next(row for row in document['parts'] if row['firstPage'] <= 8 <= row['lastPage'])
        raw = (root / 'app' / part['asset']).read_bytes()
        self.assertEqual(hashlib.sha256(raw).hexdigest(), part['sha256'])
        self.assertEqual(len(raw), part['bytes'])
        page = next(row for row in json.loads(raw)['pages'] if row['number'] == 8)
        with pymupdf.open(root / document['path']) as pdf:
            original = audit_course_documents.extract_pdf_page(pdf, 8)
            self.assertEqual({key: page[key] for key in original}, original)
            self.assertEqual(page['imageBoxes'], [])
            self.assertIn('for i in range(1, n):\n# pour tous les indices de 1 à n exclu\n'
                          'somme = somme + i\n', page['text'])
            lines = {''.join(span['text'] for span in line['spans']): line['bbox']
                     for block in pdf[7].get_text('dict')['blocks']
                     for line in block.get('lines', [])}
            self.assertAlmostEqual(lines['for i in range(1, n):'][0], 72, places=2)
            self.assertAlmostEqual(lines['somme = somme + i'][0], 92.921, places=2)
            self.assertIn('render', page)
            self.assertIn(8, audit_course_documents.layout_sensitive_pages(document))
            profile = document['extraction']['page_render']
            self.assertIn(8, profile['requiredPages'])
            errors = []
            audit_course_documents.verify_page_render(root, document['id'], page, pdf, profile,
                                                       errors.append)
            self.assertEqual(errors, [])


if __name__ == '__main__':
    unittest.main()
