import hashlib
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from integrate_parallel import (PROJECT_DOCUMENTS, PROJECT_URL_REPAIRS,
                                apply_project_extension, apply_projects,
                                apply_sources, canonical_project, integrate,
                                project_passages)


def fixture():
    return ({'courses': [{'id': 'java', 'sources': [['java-learn', 'Java', 'https://dev.java/learn/']]}],
             'pythonProjects': [], 'courseProjects': {}},
            {'courses': [{'id': 'java', 'sources': ['java-learn'], 'projects': []}],
             'sources': [{'id': 'java-learn', 'offline': False}]})


class ParallelIntegrationTest(unittest.TestCase):
    def test_reviewed_url_repairs_keep_identity_and_never_substitute_another_project(self):
        for identity, (old_url, new_url) in PROJECT_URL_REPAIRS.items():
            owner, project_id = identity
            source = {'pygame': 'pygame-start', 'docker': 'docker-start',
                      'arduino': 'arduino-start', 'flutter': 'flutter-start'}[owner]
            original = {'id': project_id, 'title': 'Titre conservé', 'url': old_url,
                        'source': source, 'requires': [owner]}
            project = canonical_project(owner, original)
            self.assertEqual(project['id'], project_id)
            self.assertEqual(project['url'], new_url)
            self.assertEqual(project['title'], original['title'])
            self.assertEqual(project['requires'], original['requires'])
            self.assertEqual(original['url'], old_url)
            self.assertEqual(canonical_project(owner, project), project)
            unrelated = original | {'url': 'https://example.org/another-project'}
            self.assertEqual(canonical_project(owner, unrelated)['url'], unrelated['url'])
            if owner == 'docker':
                self.assertTrue(project['scope'].endswith('/docs/tutorial/'))
            elif owner == 'flutter':
                self.assertEqual(project['scope'], new_url)

    def test_project_documents_keep_existing_carnet_ids_and_all_other_fields(self):
        for (owner, project_id), (old_source, new_source, scope) in PROJECT_DOCUMENTS.items():
            original = {'id': project_id, 'title': 'Projet conservé',
                        'url': 'https://example.org/original-instructions',
                        'source': old_source, 'requires': [owner],
                        'review': {'executionStatus': 'not_run'}}
            result = canonical_project(owner, original)
            self.assertEqual(result['source'], new_source)
            self.assertEqual(result['scope'], scope)
            for key in ('id', 'title', 'url', 'requires', 'review'):
                self.assertEqual(result[key], original[key])
            self.assertEqual(canonical_project(owner, result), result)

    def test_angular_introduction_is_selected_separately_from_its_fourteen_lessons(self):
        project = {'id': 'first-app', 'source': 'angular-homes-project',
                   'url': 'https://angular.dev/tutorials/first-app',
                   'scope': 'https://angular.dev/tutorials/first-app/'}
        sources = {'angular-homes-project': {'documentId': 'angular-homes-project'}}
        document = {'sections': [
            {'id': 'overview', 'url': project['url']},
            {'id': 'setup', 'url': project['url'] + '#prerequisites'},
            {'id': 'hello', 'url': project['scope'] + '01-hello-world'},
        ]}
        selected = project_passages('angular', project, sources,
                                    {'angular-homes-project': document})
        self.assertEqual(selected['setupSectionIds'], ['overview', 'setup'])
        self.assertEqual(selected['scope'], project['scope'])
        self.assertNotIn('setupSectionIds', project)
        document['sections'] = document['sections'][2:]
        with self.assertRaisesRegex(ValueError, 'introduction is absent'):
            project_passages('angular', project, sources, {'angular-homes-project': document})

    def test_changed_project_url_drops_old_receipt_and_checks_new_bytes_before_writing(self):
        temp_root = Path(tempfile.gettempdir()) / 'opencode'
        with (tempfile.TemporaryDirectory(dir=temp_root if temp_root.is_dir() else None) as folder,
              patch('integrate_parallel.validate_manifest')):
            root = Path(folder)
            (root / 'docs/manuals').mkdir(parents=True)
            (root / 'app/assets/manuals').mkdir(parents=True)
            evidence = root / 'evidence'
            (evidence / 'responses').mkdir(parents=True)
            old_url, new_url = PROJECT_URL_REPAIRS['flutter', 'first-app']
            original = {'id': 'first-app', 'title': 'Première app', 'url': old_url,
                        'source': 'flutter-start', 'requires': ['flutter']}
            manifest = {'courses': [{'id': 'flutter', 'sources': [
                ['flutter-start', 'Flutter', 'https://docs.flutter.dev/']]}],
                'pythonProjects': [], 'courseProjects': {'flutter': [original]}}
            index = {'courses': [{'id': 'flutter', 'sources': ['flutter-start'],
                'projects': [original | {'accessStatus': 'unavailable',
                    'error': 'Ancienne réponse', 'accessedAt': '2026-12-01T12:00:00+00:00'}]}],
                'sources': [{'id': 'flutter-start', 'title': 'Flutter',
                    'url': 'https://docs.flutter.dev/', 'offline': False}]}
            manifest_path = root / 'docs/manuals/sources.json'
            index_path = root / 'app/assets/manuals/index.json'
            manifest_path.write_text(json.dumps(manifest), encoding='utf-8')
            index_path.write_text(json.dumps(index), encoding='utf-8')
            body = b'<title>Create an app</title><p>Create and run Birdle</p>'
            asset = 'responses/' + hashlib.sha256(b'flutter:first-app').hexdigest() + '.body'
            (evidence / asset).write_bytes(body)
            receipt = {'courseId': 'flutter', 'projectId': 'first-app', 'url': new_url,
                'accessStatus': 'accessed', 'accessedAt': '2026-12-07T00:00:00+00:00',
                'observedTitle': 'Create an app', 'sha256': hashlib.sha256(body).hexdigest(),
                'bodyAsset': asset, 'error': None}
            bundle = {'schemaVersion': 1, 'publishable': True, 'receipts': [receipt]}
            bundle_path = evidence / 'consultations.json'
            bundle_path.write_text(json.dumps(bundle), encoding='utf-8')
            before = manifest_path.read_bytes(), index_path.read_bytes()
            checked = integrate(root, [], publish=False, project_receipts_path=bundle_path)
            self.assertEqual(checked['mergedProjectReceipts'], 1)
            self.assertEqual((manifest_path.read_bytes(), index_path.read_bytes()), before)
            (evidence / asset).write_bytes(b'altered')
            with self.assertRaisesRegex(ValueError, 'altered'):
                integrate(root, [], project_receipts_path=bundle_path)
            self.assertEqual((manifest_path.read_bytes(), index_path.read_bytes()), before)
            # Without a new consultation an old failure must not follow the URL.
            integrate(root, [])
            published = json.loads(index_path.read_text(encoding='utf-8'))
            project = published['courses'][0]['projects'][0]
            self.assertEqual(project['url'], new_url)
            self.assertNotIn('accessStatus', project)
            self.assertNotIn('error', project)
            (evidence / asset).write_bytes(body)
            integrate(root, [], project_receipts_path=bundle_path)
            first = json.loads(index_path.read_text(encoding='utf-8'))
            course = first['courses'][0]
            self.assertEqual(course['projects'][0]['accessStatus'], 'accessed')
            self.assertIsNone(course['projects'][0]['error'])
            self.assertEqual(course['stages'][-1]['projects'], course['projects'])
            integrate(root, [], project_receipts_path=bundle_path)
            second = json.loads(index_path.read_text(encoding='utf-8'))
            first.pop('generatedAt')
            second.pop('generatedAt')
            self.assertEqual(second, first)

    def test_notebook_project_retains_its_public_url_and_includes_verified_setup(self):
        project = {'id': 'tutor', 'title': 'Tuteur', 'source': 'notebook',
                   'url': 'https://example.org/tutorial#tutor',
                   'scope': 'https://example.org/tutorial#tutor',
                   'until': 'https://example.org/tutorial#next', 'requires': []}
        original = dict(project)
        mapping = {'courseId': 'demo', 'projectId': 'tutor',
                   'publishedScope': project['scope'], 'publishedUntil': project['until'],
                   'scope': 'https://example.org/snapshot#tutor',
                   'until': 'https://example.org/snapshot#next',
                   'sectionIds': ['tutor'], 'setupSectionIds': ['setup']}
        document = {'projectScopeMappings': [mapping], 'sections': [
            {'id': 'setup', 'url': 'https://example.org/snapshot#setup'},
            {'id': 'tutor', 'url': mapping['scope']},
            {'id': 'next', 'url': mapping['until']},
        ]}
        sources = {'notebook': {'documentId': 'notebook'}}
        selected = project_passages('demo', project, sources, {'notebook': document})
        self.assertEqual(project, original)
        self.assertEqual(selected['url'], original['url'])
        self.assertEqual(selected['scope'], mapping['scope'])
        self.assertEqual(selected['until'], mapping['until'])
        self.assertEqual(selected['setupSectionIds'], ['setup'])
        self.assertEqual(project_passages('demo', selected, sources,
                                         {'notebook': document}), selected)
        self.assertEqual(project_passages('other-course', project, sources,
                                         {'notebook': document}), original)
        document['sections'].pop(0)
        with self.assertRaisesRegex(ValueError, 'passages are absent'):
            project_passages('demo', project, sources, {'notebook': document})

    def test_sources_are_explicitly_attached_to_the_course_and_not_claimed_offline(self):
        manifest, index = fixture()
        row = {'id': 'java-open', 'title': 'Java ouvert', 'url': 'https://example.org/java/', 'courseIds': ['java']}
        apply_sources(manifest, index, [row])
        self.assertEqual(index['courses'][0]['sources'], ['java-learn', 'java-open'])
        self.assertFalse(index['sources'][-1]['offline'])
        apply_sources(manifest, index, [row])
        self.assertEqual(len(index['sources']), 2)

    def test_imported_source_updates_the_label_and_original_url_consistently(self):
        manifest, index = fixture()
        row = {'id': 'java-learn', 'title': 'Tutoriels historiques Java',
               'url': 'https://dev.java/learn/getting-started/', 'courseIds': ['java']}
        apply_sources(manifest, index, [row])
        self.assertEqual(manifest['courses'][0]['sources'][0],
                         [row['id'], row['title'], row['url']])
        self.assertEqual(index['sources'][0]['title'], row['title'])
        self.assertEqual(index['sources'][0]['url'], row['url'])

    def test_nested_project_extension_and_its_reviews_are_merged_idempotently(self):
        manifest, index = fixture()
        project = {'id': 'hello', 'title': 'Programme Java',
                   'url': 'https://example.org/hello', 'requires': ['java'],
                   'source': 'java-projects'}
        review = {'executionStatus': 'not_run', 'limitations': ['JDK requis.']}
        extension = {'sourceAdditions': [{
            'courseId': 'java',
            'source': ['java-projects', 'Projets Java', 'https://example.org/'],
            'reason': 'Consignes originales consultées.', 'projects': [project]}],
            'courseProjects': {'java': []}, 'projectReviews': {'java:hello': review}}
        self.assertEqual(apply_project_extension(manifest, index, extension), 1)
        self.assertEqual(apply_project_extension(manifest, index, extension), 0)
        self.assertEqual(manifest['courseProjects']['java'], [project])
        self.assertEqual(manifest['projectReviews']['java:hello'], review)
        self.assertFalse(index['sources'][-1]['offline'])

    def test_reused_project_source_is_attached_to_its_new_course(self):
        manifest, index = fixture()
        index['sources'].append({'id': 'shared-guide', 'title': 'Guide partagé',
                                 'url': 'https://example.org/guide', 'offline': False})
        project = {'id': 'shared', 'title': 'Projet partagé',
                   'url': 'https://example.org/project', 'requires': ['java'],
                   'source': 'shared-guide'}
        extension = {'sourceAdditions': [], 'courseProjects': {'java': [project]}}
        self.assertEqual(apply_project_extension(manifest, index, extension), 1)
        self.assertIn('shared-guide', index['courses'][0]['sources'])
        self.assertIn(['shared-guide', 'Guide partagé', 'https://example.org/guide'],
                      manifest['courses'][0]['sources'])

    def test_sources_reject_path_traversal_and_unknown_owners(self):
        for changes in [{'id': '../outside'}, {'courseIds': ['missing']}, {'documentId': '../outside'}]:
            manifest, index = fixture()
            row = {'id': 'java-open', 'title': 'Java', 'url': 'https://example.org/java/', 'courseIds': ['java']} | changes
            with self.assertRaises(ValueError):
                apply_sources(manifest, index, [row])

    def test_project_keeps_its_existing_identity_and_cannot_be_replaced(self):
        manifest, index = fixture()
        project = {'id': 'hello', 'title': 'Première application', 'url': 'https://dev.java/learn/first-steps/',
                   'source': 'java-learn', 'requires': ['java']}
        self.assertEqual(apply_projects(manifest, index, {'java': [project]}), 1)
        self.assertEqual(apply_projects(manifest, index, {'java': [project]}), 0)
        with self.assertRaises(ValueError):
            apply_projects(manifest, index, {'java': [project | {'title': 'Remplacement'}]})

    def test_foreign_project_sources_and_unsafe_urls_are_rejected(self):
        for changes in [{'source': 'unrelated'}, {'url': 'javascript:alert(1)'}, {'url': 'https://user:password@example.org/'}]:
            manifest, index = fixture()
            project = {'id': 'hello', 'title': 'Projet', 'url': 'https://dev.java/learn/',
                       'source': 'java-learn', 'requires': ['java']} | changes
            with self.assertRaises(ValueError):
                apply_projects(manifest, index, {'java': [project]})

    def test_notebook_scopes_follow_the_bundled_revision_and_keep_the_exclusive_end(self):
        from integrate_parallel import canonical_project
        project = {'id': 'topical-prompt-guardrail', 'title': 'Filtre',
                   'source': 'openai-cookbook', 'requires': ['python'],
                   'url': 'https://developers.openai.com/cookbook/examples/how_to_use_guardrails#1-input-guardrails',
                   'scope': 'https://developers.openai.com/cookbook/examples/how_to_use_guardrails#1-input-guardrails',
                   'until': 'https://developers.openai.com/cookbook/examples/how_to_use_guardrails#2-output-guardrails'}
        published = canonical_project('ai-prompts', project)
        self.assertEqual(published['url'], project['url'])
        self.assertIn('dfd760b4de0bd175b51ad05b9b5260c36dfea09c', published['scope'])
        self.assertTrue(published['scope'].endswith('#1-input-guardrails'))
        self.assertTrue(published['until'].endswith('#2-output-guardrails'))
        self.assertEqual(canonical_project('ai-prompts', published), published)

    def test_publishing_a_real_import_preserves_notebook_ids_and_can_be_repeated(self):
        temp_root = Path(tempfile.gettempdir()) / 'opencode'
        # The complete 56-course manifest is checked by verify_manuals.py. This
        # fixture isolates publication using just one real document and course.
        with (tempfile.TemporaryDirectory(dir=temp_root if temp_root.is_dir() else None) as folder,
              patch('integrate_parallel.validate_manifest')):
            root = Path(folder)
            (root / 'docs/manuals').mkdir(parents=True)
            (root / 'app/assets/manuals').mkdir(parents=True)
            manifest, index = fixture()
            manifest.update(pythonEcosystem=[], pythonProjects=[])
            manifest['courseProjects']['java'] = [{
                'id': 'first-application', 'title': 'Première application Java',
                'url': 'https://dev.java/learn/first-steps/first-java-code/',
                'source': 'java-learn', 'requires': ['java']}]
            index['sources'][0].update(title='Ancien titre', url='https://dev.java/learn/')
            document = {
                'schemaVersion': 1, 'id': 'java-learn', 'title': 'Tutoriels Java',
                'url': 'https://dev.java/learn/', 'license': 'UPL-1.0',
                'licenseUrl': 'https://oss.oracle.com/licenses/upl/', 'licenseText': 'Original notice',
                'snapshot': 'a' * 64, 'pages': 1, 'pendingPages': ['https://dev.java/learn/another/'],
                'sections': [{'id': 'first-program', 'title': 'Getting started',
                              'stage': 'Original', 'url': 'https://dev.java/learn/getting-started/',
                              'blocks': [{'kind': 'text', 'text': 'Original instructions.'}]}],
            }
            paths = {root / 'docs/manuals/sources.json': manifest,
                     root / 'app/assets/manuals/index.json': index,
                     root / 'app/assets/manuals/java-learn.json': document}
            for path, data in paths.items():
                path.write_text(json.dumps(data), encoding='utf-8')
            before = {path: path.read_bytes() for path in paths}
            checked = integrate(root, [], publish=False)
            self.assertFalse(checked['published'])
            self.assertEqual({path: path.read_bytes() for path in paths}, before)
            result = integrate(root, [])
            self.assertEqual(result['newOfflineSources'], ['java-learn'])
            published_path = root / 'app/assets/manuals/index.json'
            first = json.loads(published_path.read_text(encoding='utf-8'))
            source = first['sources'][0]
            self.assertEqual(source['assetSha256'], hashlib.sha256(before[root / 'app/assets/manuals/java-learn.json']).hexdigest())
            self.assertEqual(source['coverage'], 'partial_snapshot')
            project = first['courses'][0]['projects'][0]
            self.assertEqual(project['id'], 'first-application')
            self.assertEqual(project['scope'], document['sections'][0]['url'])
            self.assertEqual(first['courses'][0]['stages'][0]['readings'][0]['sectionIds'], ['first-program'])
            self.assertEqual(integrate(root, [])['newOfflineSources'], [])
            second = json.loads(published_path.read_text(encoding='utf-8'))
            first.pop('generatedAt')
            second.pop('generatedAt')
            self.assertEqual(second, first)
            self.assertEqual((root / 'app/assets/manuals/java-learn.json').read_bytes(),
                             before[root / 'app/assets/manuals/java-learn.json'])
            prior = {'courses': [{'id': 'java', 'projects': [{
                **project, 'accessStatus': 'unavailable', 'error': 'HTTP 503',
                'accessedAt': '2026-12-06T12:00:00+00:00'}]}]}
            self.assertEqual(integrate(root, [], prior_index=prior)['restoredProjectReceipts'], 1)
            recovered = json.loads(published_path.read_text(encoding='utf-8'))
            self.assertEqual(recovered['courses'][0]['projects'][0]['accessStatus'], 'unavailable')
            self.assertEqual(integrate(root, [], prior_index=prior)['restoredProjectReceipts'], 0)


if __name__ == '__main__':
    unittest.main()
