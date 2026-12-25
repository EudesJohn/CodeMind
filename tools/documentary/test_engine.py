"""Contract tests with synthetic markers, not invented learning material."""
import hashlib
import json
from pathlib import Path
import socket
import tempfile
import unittest
from unittest.mock import patch
import urllib.request

import build_library
from extract import extract_html
from network import CheckedRedirect, fetch, validate_destination
from registry import CRITERIA, EditorialError, Registry


class ExtractionTest(unittest.TestCase):
    def test_nested_lists_do_not_drop_following_blocks_and_code_stays_indented(self):
        result = extract_html('<title>Fixture</title><main><section id="one"><h1>Heading</h1>'
                              '<ul><li><p>First</p><ul><li>Nested</li></ul></li><li>Second</li></ul>'
                              '<pre>if marker:\n    value = 1\n</pre><p>After</p></section></main>')
        self.assertEqual([b['text'] for b in result['blocks']],
                         ['Heading', 'First', 'Nested', 'Second', 'if marker:\n    value = 1', 'After'])
        self.assertTrue(all(b['anchor'] == 'one' for b in result['blocks']))

    def test_scripts_navigation_and_heading_permalink_are_excluded(self):
        result = extract_html('<title>T</title><main><h1 id="x">Title<a class="headerlink">¶</a></h1>'
                              '<nav><p>hidden</p></nav><script>untrusted()</script><p>Visible</p></main>')
        self.assertEqual([b['text'] for b in result['blocks']], ['Title', 'Visible'])

    def test_access_challenges_and_empty_documents_fail_closed(self):
        for html in ['<title>Just a moment</title><main><p>Challenge</p></main>', '<title>T</title>']:
            with self.assertRaises(ValueError):
                extract_html(html)


class ProxyTest(unittest.TestCase):
    @patch('network.configured_proxies', return_value={'https': 'http://proxy.test:8080'})
    @patch('urllib.request.proxy_bypass', return_value=False)
    def test_proxy_resolves_public_allowlisted_host_without_local_dns(self, *_):
        with patch.object(socket, 'getaddrinfo', side_effect=AssertionError('Direct DNS is not allowed')):
            validate_destination('https://docs.test/path', {'docs.test'})

    def test_proxy_is_required_without_any_direct_fallback(self):
        with patch('network.proxy_route', return_value=False), patch('network.urllib.request.build_opener') as opener:
            with self.assertRaisesRegex(ValueError, 'proxy is required'):
                fetch('https://docs.test/', {'docs.test'}, require_proxy=True)
            opener.assert_not_called()

    def test_proxy_does_not_allow_private_literal_destinations(self):
        with patch('network.proxy_route', return_value=True):
            with self.assertRaises(ValueError):
                validate_destination('https://127.0.0.1/', {'127.0.0.1'})

    def test_redirect_cannot_escape_allowlist_or_proxy(self):
        redirect = CheckedRedirect({'docs.test'}, require_proxy=True)
        request = urllib.request.Request('https://docs.test/')
        with self.assertRaises(ValueError):
            redirect.redirect_request(request, None, 302, '', {}, 'https://evil.test/')
        with patch('network.validate_destination') as validate, patch('network.proxy_route', return_value=False):
            with self.assertRaisesRegex(ValueError, 'bypass'):
                redirect.redirect_request(request, None, 302, '', {}, 'https://docs.test/new')
            validate.assert_not_called()


class RegistryTest(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.path = Path(self.temp.name) / 'registry.sqlite3'
        self.registry = Registry(self.path)
        self.registry.bootstrap('owner')
        for role in ['collector', 'rights', 'documentalist', 'reviewer', 'pedagogue', 'publisher']:
            self.registry.grant('owner', role, role)
        text = 'marker'
        self.payload = {'url': 'https://docs.test/original', 'raw_sha256': 'a' * 64,
                        'operations': ['retain_text', 'redistribute'],
                        'blocks': [{'text': text, 'anchor': 'section', 'sha256': hashlib.sha256(text.encode()).hexdigest()}]}
        self.version = self.registry.create('collector', 'source', self.payload)

    def tearDown(self):
        self.registry.close()
        self.temp.cleanup()

    def advance(self, target, actor=None):
        roles = {'documentary_analysis': 'documentalist', 'verification': 'reviewer',
                 'pedagogical_validation': 'pedagogue', 'published': 'publisher'}
        self.registry.transition(actor or roles[target], self.version, target, self.registry.get(self.version)['revision'])

    def prepare(self):
        for op in self.payload['operations']:
            self.registry.decide_right('rights', self.version, op, 'allowed', 'fixture permission')
        for criterion in CRITERIA:
            actor = 'rights' if criterion == 'rights' else 'pedagogue' if criterion == 'curriculum' else 'reviewer' if criterion in {'accuracy', 'depth', 'currency', 'relevance'} else 'documentalist'
            self.registry.review(actor, self.version, criterion, 'satisfied', 'fixture evidence')
        for target in ['documentary_analysis', 'verification', 'pedagogical_validation']:
            self.advance(target)

    def test_import_stays_draft_and_unknown_rights_block(self):
        self.assertEqual(self.registry.get(self.version)['state'], 'draft')
        self.assertIn('rights_missing:redistribute', self.registry.blockers(self.version))
        self.assertEqual(self.registry.published(), [])

    def test_collector_cannot_assign_roles_review_or_publish(self):
        with self.assertRaises(EditorialError):
            self.registry.grant('collector', 'collector', 'publisher')
        with self.assertRaises(EditorialError):
            self.registry.review('collector', self.version, 'accuracy', 'satisfied', 'fixture')
        with self.assertRaises(EditorialError):
            self.advance('published', 'collector')

    def test_no_state_skips_or_stale_concurrent_transition(self):
        with self.assertRaisesRegex(EditorialError, 'forbidden'):
            self.advance('verification')
        revision = self.registry.get(self.version)['revision']
        self.advance('documentary_analysis')
        with self.assertRaisesRegex(EditorialError, 'concurrent'):
            self.registry.transition('reviewer', self.version, 'verification', revision)

    def test_publication_missing_reviews_fails_inside_transaction(self):
        for target in ['documentary_analysis', 'verification', 'pedagogical_validation']:
            self.advance(target)
        with self.assertRaisesRegex(EditorialError, 'review_missing'):
            self.advance('published')
        self.assertEqual(self.registry.get(self.version)['state'], 'pedagogical_validation')
        self.assertEqual(self.registry.db.execute('SELECT count(*) FROM publications').fetchone()[0], 0)

    def test_immutable_versions_publication_rights_revocation_and_restore(self):
        self.prepare()
        self.advance('published')
        self.assertEqual(self.registry.published(), [self.payload])
        with self.assertRaises(EditorialError):
            self.registry.review('reviewer', self.version, 'accuracy', 'satisfied', 'changed')
        changed = self.registry.create('collector', 'source', {**self.payload, 'edition': 'new'})
        self.assertNotEqual(changed, self.version)
        self.assertEqual(self.registry.get(self.version)['state'], 'published')
        backup = Path(self.temp.name) / 'backup.sqlite3'
        self.registry.backup(backup)
        self.registry.decide_right('rights', self.version, 'redistribute', 'denied', 'fixture revocation')
        self.assertEqual(self.registry.published(), [])
        restored = Registry(backup)
        try:
            self.assertEqual(restored.published(), [self.payload])
        finally:
            restored.close()

    def test_withdrawal_retains_audit_and_hides_source(self):
        self.prepare()
        self.advance('published')
        self.registry.withdraw('publisher', self.version, 'fixture reason')
        self.assertEqual(self.registry.published(), [])
        self.assertEqual(self.registry.get(self.version)['state'], 'published')
        self.assertEqual(self.registry.db.execute("SELECT count(*) FROM events WHERE action='withdraw'").fetchone()[0], 1)

    def test_tampered_passage_cannot_be_published(self):
        self.prepare()
        payload = json.loads(self.registry.get(self.version)['payload'])
        payload['blocks'][0]['text'] = 'changed'
        self.registry.db.execute('UPDATE versions SET payload=? WHERE id=?', (json.dumps(payload), self.version))
        with self.assertRaisesRegex(EditorialError, 'integrity'):
            self.advance('published')


class BundledPackageTest(unittest.TestCase):
    @unittest.skipUnless(build_library.ASSET.exists(), 'Run the explicit source acquisition first.')
    def test_real_package_integrity_and_no_fabricated_approval(self):
        payload = build_library.verify_asset()
        self.assertEqual(len(payload['sources']), 56)
        self.assertEqual(len(payload['documents']), 19)
        for doc in payload['documents']:
            self.assertIsNone(doc['reviewedAt'])
            self.assertFalse(doc['rights']['sendToModel'])
            self.assertGreater(len(doc['blocks']), 2)


if __name__ == '__main__':
    unittest.main()
