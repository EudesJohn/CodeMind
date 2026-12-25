"""Combine the compiled course catalogue with freshly verified manual coverage.

Counts describe activities and source availability. No software test or manual
import is promoted to pedagogical review, project assessment or course mastery.
This command does not write the shared course/manual index or run a build.
"""
from __future__ import annotations

import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess

from verify_manuals import verify


ROOT = Path(__file__).resolve().parents[2]
HASH = re.compile(r'^[a-f0-9]{64}$')
POLICY = (
    'Un passage documentaire, une leçon guidée, un exercice déclaré et une '
    'exécution vérifiée sont des preuves distinctes. Aucun cours n’est déclaré '
    'exhaustif ou certifié par ces compteurs.'
)


def read_json(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def expected_sources(root):
    files = [
        *(root / 'app/lib/data').rglob('*.dart'),
        root / 'app/lib/platform/code_runner_types.dart',
        root / 'app/tool/export_course_completion.dart',
        root / 'app/pubspec.lock',
    ]
    return {path.relative_to(root).as_posix() for path in files if path.is_file()}


def validate_export(export, root):
    if export.get('schemaVersion') != 1 or not export.get('sourceFiles'):
        raise ValueError('Export compilé absent ou non identifié')
    if set(export['sourceFiles']) != expected_sources(root):
        raise ValueError('Inventaire des sources incomplet ou inattendu')
    for relative, expected in export['sourceFiles'].items():
        path = (root / relative).resolve()
        if (not isinstance(relative, str) or '\\' in relative or
                Path(relative).is_absolute() or not path.is_relative_to(root.resolve()) or
                not HASH.fullmatch(expected)):
            raise ValueError('Chemin ou empreinte de source invalide')
        if sha(path) != expected:
            raise ValueError('Export périmé : ' + relative)
    seen = set()
    all_lessons = set()
    for course in export['courses']:
        owner = course['id']
        if owner in seen:
            raise ValueError('Cours dupliqué : ' + owner)
        seen.add(owner)
        groups = [course[key] for key in
                  ('registeredLessonIds', 'guidedLessonIds', 'supplementaryLessonIds')]
        if any(len(group) != len(set(group)) for group in groups):
            raise ValueError('Identifiant de leçon dupliqué : ' + owner)
        registered, guided, optional = map(set, groups)
        if guided & optional or guided | optional != registered:
            raise ValueError('Sélection guidée incohérente : ' + owner)
        if all_lessons & registered:
            raise ValueError('Leçon rattachée à plusieurs cours : ' + owner)
        all_lessons.update(registered)
        foundations = [topic['id'] for topic in course['foundations']]
        if len(foundations) != len(set(foundations)) or not set(foundations) <= guided:
            raise ValueError('Premiers pas absents du parcours guidé : ' + owner)
        for topic in course['foundations']:
            if not HASH.fullmatch(topic['exampleSha256']):
                raise ValueError('Exemple non identifié : ' + topic['id'])
        for field in ('guidedQuizQuestions', 'guidedWorkspaces', 'guidedWorkshopContracts'):
            if type(course[field]) is not int or course[field] < 0:
                raise ValueError('Compteur invalide : ' + field)
        lessons = course['guidedLessons']
        if [row['id'] for row in lessons] != course['guidedLessonIds']:
            raise ValueError('Détail des étapes guidées incohérent : ' + owner)
        if any(type(row['quizQuestions']) is not int or row['quizQuestions'] < 0 or
               type(row['hasWorkspace']) is not bool or type(row['hasWorkshopContract']) is not bool
               for row in lessons):
            raise ValueError('Détail de leçon invalide : ' + owner)
        counts = {
            'guidedQuizQuestions': sum(row['quizQuestions'] for row in lessons),
            'guidedWorkspaces': sum(row['hasWorkspace'] for row in lessons),
            'guidedWorkshopContracts': sum(row['hasWorkshopContract'] for row in lessons),
        }
        if any(course[field] != count for field, count in counts.items()):
            raise ValueError('Compteurs non conformes au détail des leçons : ' + owner)


def export_current(root, output, dart):
    """Bracket VM compilation too; hashes collected only inside main are late."""
    before = {relative: sha(root / relative) for relative in expected_sources(root)}
    output = output.resolve()
    result = subprocess.run([
        str(dart), '--packages=.dart_tool/package_config.json',
        'tool/export_course_completion.dart', str(output),
    ], cwd=root / 'app', capture_output=True, text=True, encoding='utf-8', timeout=120)
    if result.returncode:
        raise ValueError('Export Dart en échec : ' + result.stdout + result.stderr)
    if set(before) != expected_sources(root) or any(sha(root / relative) != digest for relative, digest in before.items()):
        raise ValueError('Les sources ont changé pendant la compilation de l’export')
    export = read_json(output)
    if export.get('sourceFiles') != before:
        raise ValueError('Les empreintes ne correspondent pas aux sources compilées')
    validate_export(export, root)
    return result.stdout.strip()


def combine(export, coverage, index):
    """Join by stable identities; source rows never stand in for lesson counts."""
    if len(index['sources']) != len({row['id'] for row in index['sources']}):
        raise ValueError('Source dupliquée')
    measured = {row['id']: row for row in coverage['courses']}
    published = {row['id']: row for row in index['courses']}
    compiled = {row['id']: row for row in export['courses']}
    if any(len(rows) != len(keyed) for rows, keyed in (
        (coverage['courses'], measured), (index['courses'], published), (export['courses'], compiled),
    )):
        raise ValueError('Cours dupliqué dans un catalogue')
    if set(measured) != set(published) or set(measured) != set(compiled):
        raise ValueError('Les catalogues ne couvrent pas les mêmes cours')
    result = []
    for current in export['courses']:
        owner = current['id']
        documentary = measured[owner]
        projects = published[owner].get('projects', [])
        offline = documentary['offlineManuals']
        foundations = current['foundations']
        # A bare legacy `unavailable` is not an observed HTTP failure. Preserve
        # its lack of date and keep local passage availability separate.
        warnings = [{
            'id': project['id'], 'url': project['url'],
            'accessedAt': project.get('accessedAt'),
            'datedConsultation': bool(project.get('accessedAt')),
            'reason': project.get('error'),
        } for project in projects if project.get('accessStatus') == 'unavailable']
        gaps = ['complete_curriculum_review_not_established', 'independent_project_assessment_not_established']
        if not offline:
            gaps.append('no_offline_manual')
        if documentary['partialManuals']:
            gaps.append('partial_manuals')
        if not projects:
            gaps.append('no_sourced_project')
        if warnings:
            gaps.append('project_availability_to_recheck')
        if not current['guidedLessonIds']:
            gaps.append('no_guided_lessons')
        if not foundations:
            gaps.append('no_foundations')
        if not current['guidedQuizQuestions']:
            gaps.append('no_guided_quiz')
        missing_references = [topic['id'] for topic in foundations if not topic['documentTopics']]
        if missing_references:
            gaps.append('foundations_without_declared_reference')
        result.append({
            'id': owner, 'name': current['name'],
            'registeredLessons': len(current['registeredLessonIds']),
            'guidedLessons': len(current['guidedLessonIds']),
            'supplementaryLessons': len(current['supplementaryLessonIds']),
            'foundationLessons': len(foundations),
            'guidedQuizQuestions': current['guidedQuizQuestions'],
            'guidedWorkspaces': current['guidedWorkspaces'],
            'guidedWorkshopContracts': current['guidedWorkshopContracts'],
            'offlineManuals': offline,
            'originalSections': documentary['integratedSections'],
            'partialManuals': documentary['partialManuals'],
            'referenceOnly': documentary['referenceOnly'],
            'sourcedProjects': len(projects),
            'projectAvailabilityWarnings': warnings,
            'foundationsWithoutDeclaredReference': missing_references,
            'foundationExamples': sum(bool(topic['hasExample']) for topic in foundations),
            'foundationExamplesWithLocalEngine': sum(bool(topic['localExecutionAvailable']) for topic in foundations),
            'executionVerification': 'not_assessed_by_this_report',
            'referenceSupportReview': 'not_assessed_by_this_report',
            'pedagogicalReview': 'not_established_by_this_report',
            'completionStatus': 'not_established',
            'openItems': gaps,
        })
    return {
        'schemaVersion': 1, 'generatedAt': datetime.now(timezone.utc).isoformat(),
        'policy': POLICY, 'courses': result,
        'totals': {
            'courses': len(result),
            'coursesWithOfflineManual': sum(bool(row['offlineManuals']) for row in result),
            'uniqueOfflineManuals': coverage['uniqueOfflineManuals'],
            'originalSections': coverage['integratedSections'],
            'guidedLessons': sum(row['guidedLessons'] for row in result),
            'supplementaryLessons': sum(row['supplementaryLessons'] for row in result),
            'foundationLessons': sum(row['foundationLessons'] for row in result),
            'sourcedProjects': sum(row['sourcedProjects'] for row in result),
            'coursesWhoseCompletionIsEstablished': 0,
        },
    }


def generate(catalog_export, root=ROOT):
    root = Path(root).resolve()
    export_bytes = catalog_export.read_bytes()
    export_digest = hashlib.sha256(export_bytes).hexdigest()
    export = json.loads(export_bytes.decode('utf-8-sig'))
    validate_export(export, root)
    inputs = {relative: sha(root / relative) for relative in (
        'app/assets/manuals/index.json', 'docs/manuals/sources.json',
    )}
    coverage = verify(root)
    index = read_json(root / 'app/assets/manuals/index.json')
    data = combine(export, coverage, index)
    validate_export(export, root)
    if any(sha(root / relative) != digest for relative, digest in inputs.items()):
        raise ValueError('Le catalogue documentaire a changé pendant le bilan ; relancer')
    if sha(catalog_export) != export_digest:
        raise ValueError('Export modifié pendant le bilan ; relancer')
    data['inputHashes'] = {**export['sourceFiles'], **inputs}
    data['compiledExportSha256'] = export_digest
    return data


def markdown(data, catalog_export=Path('evidence/course-completion-0.11/catalog.json')):
    totals = data['totals']
    rows = [f"# État vérifiable des {totals['courses']} cours", '', data['policy'], '',
            f"Généré le {data['generatedAt']} depuis le catalogue Dart compilé et les textes locaux dont les octets ont été vérifiés.", '',
            f"{totals['courses']} cours ; {totals['coursesWithOfflineManual']} avec au moins un manuel local ; "
            f"{totals['uniqueOfflineManuals']} manuels distincts ; {totals['foundationLessons']} premiers pas ; "
            f"{totals['guidedLessons']} étapes guidées ; {totals['supplementaryLessons']} activités complémentaires ; "
            f"{totals['sourcedProjects']} projets sourcés.", '',
            '| Cours | Premiers pas | Étapes guidées | Compléments | Manuels locaux | Copies partielles | Projets sourcés |',
            '| --- | ---: | ---: | ---: | ---: | ---: | ---: |']
    for row in data['courses']:
        name = row['name'].replace('|', '\\|').replace('\n', ' ')
        rows.append(f"| {name} | {row['foundationLessons']} | {row['guidedLessons']} | "
                    f"{row['supplementaryLessons']} | {len(row['offlineManuals'])} | "
                    f"{len(row['partialManuals'])} | {row['sourcedProjects']} |")
    rows += ['', '## Travail restant mesuré', '',
             'Pour chacun des cours, la validation pédagogique de tous les objectifs et la correction indépendante des projets ne sont pas établies par les compteurs. Les moteurs locaux indiquent une possibilité d’exécution, pas des exemples exécutés ou des projets corrigés.', '',
             'Les relectures et exécutions partielles existantes restent détaillées dans [les fondations des langages](LECONS-LANGAGES-0.10.md), [la progression des frameworks](PROGRESSION-FRAMEWORKS-0.10.md), [les applications et sciences](PROGRESSION-APPLICATIONS-0.10.md) et [les mesures externes](EXECUTION-PROGRESSION-0.10.md). Elles gardent leur propre périmètre ; ce bilan ne les étend pas à toutes les leçons.', '',
             'Le JSON associé conserve les références sans texte local, les ateliers déclarés, les exemples disposant d’un moteur, les avertissements de projets et les empreintes des entrées. Un ancien avertissement sans date n’est pas présenté comme une panne HTTP observée.', '']
    for row in data['courses']:
        details = []
        if not row['offlineManuals']:
            details.append('aucun manuel local publié')
        if row['partialManuals']:
            details.append('copies partielles : ' + ', '.join(row['partialManuals']))
        if row['foundationsWithoutDeclaredReference']:
            details.append('premiers pas sans repère documentaire déclaré')
        for warning in row['projectAvailabilityWarnings']:
            date = warning['accessedAt'] or 'sans date de consultation'
            details.append(f"projet {warning['id']} à recontrôler ({date})")
        if details:
            rows.append(f"- **{row['name']}** : {' ; '.join(details)}.")
    rows += ['', '## Reproduction', '', 'Depuis la racine, avec le SDK Dart local :', '',
             '```powershell',
              "python -B -X utf8 tools/manuals/course_completion_report.py --refresh-export --dart 'D:\\tools\\flutter\\bin\\cache\\dart-sdk\\bin\\dart.exe' "
              f'--catalog-export "{catalog_export.as_posix()}" --json docs/manuals/course-completion-0.11.json --markdown docs/ETAT-COURS-0.11.md',
             '```', '',
             'Le bilan refuse un export périmé ou une source modifiée pendant le contrôle. Il ne réécrit ni les manuels ni leurs index et ne lance aucun Flutter/Gradle.', '']
    return '\n'.join(rows)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--catalog-export', type=Path, required=True)
    parser.add_argument('--refresh-export', action='store_true', help='Compile a fresh catalogue and verify source bytes before and after VM startup.')
    parser.add_argument('--dart', type=Path, help='Standalone Dart SDK executable; otherwise dart is located in PATH.')
    parser.add_argument('--json', type=Path)
    parser.add_argument('--markdown', type=Path)
    args = parser.parse_args()
    if args.refresh_export:
        dart = args.dart or shutil.which('dart')
        if not dart:
            parser.error('--refresh-export requires --dart or a Dart executable in PATH')
        export_current(ROOT, args.catalog_export, dart)
    result = generate(args.catalog_export)
    for path, text in (
        (args.json, json.dumps(result, ensure_ascii=False, indent=2) + '\n'),
        (args.markdown, markdown(result, args.catalog_export)),
    ):
        if path:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(text, encoding='utf-8')
    print(json.dumps(result['totals'], ensure_ascii=False))


if __name__ == '__main__':
    main()
