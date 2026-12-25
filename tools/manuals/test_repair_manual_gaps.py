import hashlib
import json
import unittest

from repair_manual_gaps import append_recovered


def manual():
    return {
        'schemaVersion': 2, 'id': 'guide', 'title': 'Guide original',
        'url': 'https://example.org/guide/', 'scopes': ['https://example.org/guide/'],
        'snapshot': 'a' * 64, 'pages': 1,
        'sections': [{'id': 'old', 'title': 'Original', 'stage': 'Bases',
                      'url': 'https://example.org/guide/old.html#values',
                      'part': 'assets/manuals/parts/guide-old.json'}],
        'parts': [{'asset': 'assets/manuals/parts/guide-old.json', 'sha256': 'b' * 64, 'sections': 1}],
        'failedPages': [{'url': 'https://example.org/guide/new.html', 'reason': 'timeout'}],
        'pendingPages': ['https://example.org/guide/later.html'],
    }


def recovered(url='https://example.org/guide/new.html'):
    return {'status': 'accessed', 'url': url, 'sha256': 'c' * 64,
            'accessedAt': '2026-12-06T00:00:00Z', 'blocks': [
                {'kind': 'heading', 'text': 'Nouveau passage', 'anchor': 'loops', 'depth': 2},
                {'kind': 'code', 'text': '  indentation preserved\n', 'anchor': 'loops'},
            ]}


class RecoveryTest(unittest.TestCase):
    def test_appends_exact_bytes_without_rewriting_old_passages_or_readings(self):
        before = manual()
        updated, part, receipt = append_recovered(before, [(before['failedPages'][0]['url'], recovered())])
        self.assertEqual(updated['sections'][0], before['sections'][0])
        self.assertEqual(updated['parts'][0], before['parts'][0])
        self.assertEqual(updated['readingSnapshots'], {'old': before['snapshot']})
        self.assertNotEqual(updated['snapshot'], before['snapshot'])
        self.assertEqual(part['sections'][0]['blocks'][1]['text'], '  indentation preserved\n')
        self.assertEqual(updated['pendingPages'], before['pendingPages'])
        self.assertEqual(updated['failedPages'], [])
        self.assertEqual(receipt['addedSections'], 1)
        self.assertEqual(updated['pages'], 2)
        self.assertEqual(before['failedPages'][0]['reason'], 'timeout')
        raw = json.dumps(part, ensure_ascii=False, separators=(',', ':')).encode('utf-8')
        self.assertEqual(updated['parts'][-1]['sha256'], hashlib.sha256(raw).hexdigest())

    def test_failed_or_out_of_scope_pages_remain_missing(self):
        for page in [{'status': 'unavailable', 'error': '404', 'blocks': []},
                     recovered('https://other.example.org/guide/new.html')]:
            before = manual()
            updated, part, receipt = append_recovered(before, [(before['failedPages'][0]['url'], page)])
            self.assertIs(updated, before)
            self.assertIsNone(part)
            self.assertEqual(receipt['recoveredPages'], [])
            self.assertEqual(len(receipt['unresolved']), 1)

    def test_redirect_to_already_integrated_page_does_not_duplicate_sections(self):
        before = manual()
        updated, part, receipt = append_recovered(before, [
            (before['failedPages'][0]['url'], recovered('https://example.org/guide/old.html'))])
        self.assertIsNone(part)
        self.assertEqual(updated['sections'], before['sections'])
        self.assertEqual(updated['snapshot'], before['snapshot'])
        self.assertEqual(updated['pages'], 1)
        self.assertEqual(updated['failedPages'], [])
        self.assertEqual(len(receipt['recoveredPages']), 1)

    def test_second_append_retains_each_passages_actual_revision(self):
        before = manual()
        first, _, _ = append_recovered(before, [(before['failedPages'][0]['url'], recovered())])
        old_new_id = first['sections'][-1]['id']
        second, _, _ = append_recovered(first, [
            ('https://example.org/guide/later.html', recovered('https://example.org/guide/later.html'))])
        self.assertEqual(second['readingSnapshots']['old'], before['snapshot'])
        self.assertEqual(second['readingSnapshots'][old_new_id], first['snapshot'])
        self.assertEqual(second['pendingPages'], [])
        self.assertEqual(len(second['sections']), 3)


if __name__ == '__main__':
    unittest.main()
