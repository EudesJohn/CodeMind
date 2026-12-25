from copy import deepcopy
import hashlib
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
from types import SimpleNamespace

import course_completion_report as report


APPROVED_TEMP = Path(tempfile.gettempdir()) / 'opencode'
TEMP_ROOT = APPROVED_TEMP if APPROVED_TEMP.is_dir() else None


class CourseCompletionReportTest(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory(prefix='course-completion-report-', dir=TEMP_ROOT)
        self.addCleanup(self.temporary.cleanup)
        self.root = Path(self.temporary.name).resolve()
        self.source = self.root / 'app/lib/data/catalog.dart'
        self.source.parent.mkdir(parents=True)
        self.source.write_text('catalogue fixture', encoding='utf-8')
        for relative in ('app/lib/platform/code_runner_types.dart',
                         'app/tool/export_course_completion.dart', 'app/pubspec.lock'):
            path = self.root / relative
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text('source fixture', encoding='utf-8')
        self.index_path = self.root / 'app/assets/manuals/index.json'
        self.index_path.parent.mkdir(parents=True)
        manifest = self.root / 'docs/manuals/sources.json'
        manifest.parent.mkdir(parents=True)
        manifest.write_text('{}', encoding='utf-8')
        self.export_path = self.root / 'compiled-export.json'
        self.export = {
            'schemaVersion': 1,
            'sourceFiles': {relative: report.sha(self.root / relative)
                            for relative in report.expected_sources(self.root)},
            'courses': [{
                'id': 'python', 'name': 'Python',
                'registeredLessonIds': ['python-zero-first', 'python-optional'],
                'guidedLessonIds': ['python-zero-first'],
                'guidedLessons': [{
                    'id': 'python-zero-first', 'quizQuestions': 1,
                    'hasWorkspace': True, 'hasWorkshopContract': True,
                }],
                'supplementaryLessonIds': ['python-optional'],
                'guidedQuizQuestions': 1, 'guidedWorkspaces': 1,
                'guidedWorkshopContracts': 1,
                'foundations': [{
                    'id': 'python-zero-first', 'documentTopics': ['manual-first'],
                    'exampleSha256': hashlib.sha256(b'print(1)').hexdigest(),
                    'hasExample': True, 'localExecutionAvailable': True,
                }],
            }],
        }
        self.coverage = {
            'uniqueOfflineManuals': 1, 'integratedSections': 500000,
            'courses': [{
                'id': 'python', 'offlineManuals': ['manual'],
                'integratedSections': 500000, 'partialManuals': [],
                'referenceOnly': ['packaging'],
            }],
        }
        self.index = {
            'sources': [{'id': 'manual'}],
            'courses': [{
                'id': 'python',
                'projects': [{
                    'id': 'project', 'url': 'https://example.org/project',
                    'accessStatus': 'unavailable',
                }],
            }],
        }
        self.write_inputs()

    def write_inputs(self):
        self.index_path.write_text(json.dumps(self.index), encoding='utf-8')
        self.export_path.write_text(json.dumps(self.export), encoding='utf-8')

    def test_sources_quizzes_and_local_engines_never_establish_course_completion(self):
        data = report.combine(self.export, self.coverage, self.index)
        row = data['courses'][0]
        self.assertEqual(row['originalSections'], 500000)
        self.assertEqual(row['foundationExamplesWithLocalEngine'], 1)
        self.assertEqual(row['guidedWorkshopContracts'], 1)
        self.assertEqual(row['executionVerification'], 'not_assessed_by_this_report')
        self.assertEqual(row['completionStatus'], 'not_established')
        self.assertEqual(data['totals']['coursesWhoseCompletionIsEstablished'], 0)

    def test_saved_optional_activities_are_not_added_to_guided_counts(self):
        data = report.combine(self.export, self.coverage, self.index)
        self.assertEqual(data['totals']['guidedLessons'], 1)
        self.assertEqual(data['totals']['supplementaryLessons'], 1)
        self.assertEqual(data['courses'][0]['registeredLessons'], 2)

    def test_legacy_availability_warning_without_date_does_not_become_an_http_observation(self):
        data = report.combine(self.export, self.coverage, self.index)
        warning = data['courses'][0]['projectAvailabilityWarnings'][0]
        self.assertFalse(warning['datedConsultation'])
        self.assertIsNone(warning['accessedAt'])
        self.assertIsNone(warning['reason'])
        self.assertIn('sans date de consultation', report.markdown(data))

    def test_stale_compiled_catalogue_is_rejected_before_manual_verification(self):
        self.source.write_text('changed course', encoding='utf-8')
        with patch.object(report, 'verify') as verify:
            with self.assertRaisesRegex(ValueError, 'Export périmé'):
                report.generate(self.export_path, self.root)
        verify.assert_not_called()

    def test_manual_integrity_failure_is_not_reported_as_available_content(self):
        with patch.object(report, 'verify', side_effect=ValueError('Partie altérée')):
            with self.assertRaisesRegex(ValueError, 'Partie altérée'):
                report.generate(self.export_path, self.root)

    def test_course_mutation_during_verification_invalidates_the_export(self):
        def change(_):
            self.source.write_text('changed during validation', encoding='utf-8')
            return self.coverage
        with patch.object(report, 'verify', side_effect=change):
            with self.assertRaisesRegex(ValueError, 'Export périmé'):
                report.generate(self.export_path, self.root)

    def test_index_mutation_during_verification_is_rejected(self):
        def change(_):
            self.index['generatedAt'] = 'different snapshot'
            self.index_path.write_text(json.dumps(self.index), encoding='utf-8')
            return self.coverage
        with patch.object(report, 'verify', side_effect=change):
            with self.assertRaisesRegex(ValueError, 'changé pendant le bilan'):
                report.generate(self.export_path, self.root)

    def test_partial_copies_missing_references_and_projects_remain_explicit(self):
        self.coverage['courses'][0]['partialManuals'] = ['manual']
        self.export['courses'][0]['foundations'][0]['documentTopics'] = []
        self.index['courses'][0]['projects'] = []
        data = report.combine(self.export, self.coverage, self.index)
        self.assertTrue({'partial_manuals', 'no_sourced_project',
                         'foundations_without_declared_reference'} <= set(data['courses'][0]['openItems']))

    def test_duplicates_foreign_foundations_and_guided_optional_overlap_are_rejected(self):
        cases = []
        duplicate = deepcopy(self.export)
        duplicate['courses'].append(deepcopy(duplicate['courses'][0]))
        cases.append(duplicate)
        foreign = deepcopy(self.export)
        foreign['courses'][0]['foundations'][0]['id'] = 'another-course-first'
        cases.append(foreign)
        overlap = deepcopy(self.export)
        overlap['courses'][0]['guidedLessonIds'].append('python-optional')
        cases.append(overlap)
        for export in cases:
            with self.subTest(export=export), self.assertRaises(ValueError):
                report.validate_export(export, self.root)

    def test_missing_courses_and_escaped_source_paths_are_rejected(self):
        with self.assertRaisesRegex(ValueError, 'mêmes cours'):
            report.combine(self.export, self.coverage, {**self.index, 'courses': []})
        self.export['sourceFiles'] = {'../outside.dart': 'a' * 64}
        with self.assertRaisesRegex(ValueError, 'Inventaire|Chemin'):
            report.validate_export(self.export, self.root)

    def test_omitting_a_changed_source_hash_does_not_bypass_staleness(self):
        self.source.write_text('changed course', encoding='utf-8')
        self.export['sourceFiles'].pop('app/lib/data/catalog.dart')
        with self.assertRaisesRegex(ValueError, 'Inventaire'):
            report.validate_export(self.export, self.root)

    def test_counts_must_be_recomputed_from_the_exact_guided_lesson_details(self):
        for field in ('guidedQuizQuestions', 'guidedWorkspaces', 'guidedWorkshopContracts'):
            export = deepcopy(self.export)
            export['courses'][0][field] = 1000000000
            with self.subTest(field=field), self.assertRaisesRegex(ValueError, 'Compteurs'):
                report.validate_export(export, self.root)

    def test_export_replacement_during_verification_cannot_change_published_hash(self):
        def replace(_):
            replacement = deepcopy(self.export)
            replacement['generatedAt'] = 'another compilation'
            self.export_path.write_text(json.dumps(replacement), encoding='utf-8')
            return self.coverage
        with patch.object(report, 'verify', side_effect=replace):
            with self.assertRaisesRegex(ValueError, 'Export modifié'):
                report.generate(self.export_path, self.root)

    def test_source_change_during_vm_compilation_is_rejected(self):
        def compile_export(*args, **kwargs):
            self.source.write_text('changed while VM compiled', encoding='utf-8')
            return SimpleNamespace(returncode=0, stdout='', stderr='')
        with patch.object(report.subprocess, 'run', side_effect=compile_export):
            with self.assertRaisesRegex(ValueError, 'compilation'):
                report.export_current(self.root, self.export_path, 'dart')

    def test_fresh_export_uses_the_existing_package_config_without_running_flutter(self):
        with patch.object(report.subprocess, 'run', return_value=SimpleNamespace(
                returncode=0, stdout='one course', stderr='')) as run:
            self.assertEqual(report.export_current(self.root, self.export_path, 'dart'), 'one course')
        command = run.call_args.args[0]
        self.assertEqual(command[:3], ['dart', '--packages=.dart_tool/package_config.json',
                                      'tool/export_course_completion.dart'])
        self.assertEqual(Path(command[3]), self.export_path)

    def test_unchanged_inputs_generate_a_traceable_report(self):
        before = self.index_path.read_bytes()
        with patch.object(report, 'verify', return_value=self.coverage) as verify:
            data = report.generate(self.export_path, self.root)
        verify.assert_called_once_with(self.root)
        self.assertEqual(data['compiledExportSha256'], report.sha(self.export_path))
        self.assertEqual(data['inputHashes']['app/lib/data/catalog.dart'], report.sha(self.source))
        self.assertEqual(before, self.index_path.read_bytes())


if __name__ == '__main__':
    unittest.main()
