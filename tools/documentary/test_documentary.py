"""Offline tests of inventory and consultation boundaries; no teaching fixtures."""
from __future__ import annotations

from pathlib import Path
from email.message import Message
import socket
import tempfile
import unittest
from unittest.mock import MagicMock, patch

import audit_project
import probe_sources


class SourceBoundaryTest(unittest.TestCase):
    def test_private_and_special_destinations_are_refused(self):
        for address in ['127.0.0.1', '10.0.0.1', '169.254.169.254', '::1',
                        'fc00::1', '224.0.0.1', 'ff02::1']:
            with self.subTest(address=address):
                family = socket.AF_INET6 if ':' in address else socket.AF_INET
                records = [(family, socket.SOCK_STREAM, 6, '', (address, 443))]
                with patch.object(socket, 'getaddrinfo', return_value=records):
                    with self.assertRaises(ValueError):
                        probe_sources.public_https('https://docs.test/', {'docs.test'})

    def test_bad_scheme_credentials_port_and_host_are_refused_before_dns(self):
        for url in ['http://docs.test/', 'file:///etc/passwd', 'https://user@docs.test/',
                    'https://docs.test:444/', 'https://docs.test.evil.test/']:
            with self.subTest(url=url), patch.object(socket, 'getaddrinfo') as dns:
                with self.assertRaises(ValueError):
                    probe_sources.public_https(url, {'docs.test'})
                dns.assert_not_called()

    def test_one_disallowed_dns_answer_blocks_all(self):
        records = [(socket.AF_INET, socket.SOCK_STREAM, 6, '', (ip, 443))
                   for ip in ['8.8.8.8', '127.0.0.1']]
        with patch.object(socket, 'getaddrinfo', return_value=records):
            with self.assertRaises(ValueError):
                probe_sources.public_https('https://docs.test/', {'docs.test'})

    def test_failed_access_cannot_approve_source(self):
        with patch.object(probe_sources, 'public_https', side_effect=ValueError('blocked')):
            result = probe_sources.probe({'id':'test', 'url':'https://docs.test/', 'kind':'test'})
        self.assertEqual(result['access_result'], 'not_consulted')
        self.assertEqual(result['source_status'], 'a_confirmer')
        self.assertEqual(result['editorial_state'], 'brouillon')
        self.assertIs(result['publication_allowed'], False)

    def test_metadata_does_not_infer_a_licence(self):
        parser = probe_sources.Metadata()
        parser.feed('<title>Test</title><h1>Heading</h1><a href="/license">Terms</a>')
        self.assertEqual(parser.headings, ['Heading'])
        self.assertEqual(parser.links, ['/license'])
        self.assertEqual(parser.metadata, [])

    def test_successful_http_access_still_does_not_approve_source(self):
        response = MagicMock()
        response.status = 200
        response.headers = Message()
        response.headers['Content-Type'] = 'text/html; charset=utf-8'
        response.read.return_value = b'<title>Metadata test only</title><h1>Heading</h1>'
        response.geturl.return_value = 'https://docs.test/'
        response.__enter__.return_value = response
        opener = MagicMock()
        opener.open.return_value = response
        with patch.object(probe_sources, 'public_https'), \
                patch.object(probe_sources.urllib.request, 'build_opener', return_value=opener):
            result = probe_sources.probe({'id':'test', 'url':'https://docs.test/', 'kind':'test'})
        self.assertEqual(result['access_result'], 'consulted')
        self.assertEqual(result['http_status'], 200)
        self.assertEqual(result['source_status'], 'a_confirmer')
        self.assertEqual(result['editorial_state'], 'brouillon')
        self.assertEqual(result['rights_assessment'], 'pending')
        self.assertIs(result['publication_allowed'], False)

    def test_oversized_response_never_gets_an_integrity_fingerprint(self):
        response = MagicMock()
        response.status = 200
        response.headers = Message()
        response.headers['Content-Type'] = 'text/html'
        response.read.return_value = b'a' * (probe_sources.MAX_BYTES + 1)
        response.geturl.return_value = 'https://docs.test/'
        response.__enter__.return_value = response
        opener = MagicMock()
        opener.open.return_value = response
        with patch.object(probe_sources, 'public_https'), \
                patch.object(probe_sources.urllib.request, 'build_opener', return_value=opener):
            result = probe_sources.probe({'id':'test', 'url':'https://docs.test/', 'kind':'test'})
        self.assertEqual(result['access_result'], 'not_consulted')
        self.assertFalse(result['response_complete'])
        self.assertNotIn('response_sha256', result)
        self.assertIs(result['publication_allowed'], False)


class InventoryTest(unittest.TestCase):
    def test_fingerprints_identify_bytes_only(self):
        self.assertEqual(audit_project.digest(b'test'),
                         '9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08')
        self.assertNotEqual(audit_project.digest(b'test'), audit_project.digest(b'Test'))

    def test_duplicate_groups_do_not_suggest_content_validation(self):
        groups = audit_project.duplicates({'a':['first'], 'b':['second','third']})
        self.assertEqual(groups, [{'fingerprint':'b','count':2,'lesson_ids':['second','third']}])

    def test_pdf_inventory_never_grants_rights(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / 'Les cours en pdf').mkdir()
            (root / 'Les cours en pdf' / 'broken.pdf').write_bytes(b'not a PDF')
            with patch.object(audit_project, 'ROOT', root):
                records = audit_project.inspect_pdfs()
        self.assertEqual(len(records), 1)
        self.assertFalse(records[0]['publication_allowed'])
        self.assertEqual(records[0]['rights'], 'unknown')
        self.assertIn('inspection_error', records[0])


if __name__ == '__main__':
    unittest.main()
