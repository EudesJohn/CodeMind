"""The delivery gate must inspect actual APK bytes, including lazy passages."""
import hashlib
import json
from pathlib import Path
import tempfile
import unittest
import warnings
import zipfile

from verify_manuals import verify_apk


class ApkManualsTest(unittest.TestCase):
    def test_a_stale_missing_or_duplicate_passage_cannot_pass_delivery(self):
        approved = Path(tempfile.gettempdir()) / 'opencode'
        with tempfile.TemporaryDirectory(dir=approved if approved.is_dir() else None) as folder:
            root = Path(folder)
            assets = root / 'app/assets/manuals'
            assets.mkdir(parents=True)
            passage = b'original code and explanations'
            part = 'assets/manuals/parts/guide-part.json'
            manual = json.dumps({'parts': [{'asset': part, 'sha256': hashlib.sha256(passage).hexdigest()}]}).encode()
            asset = 'assets/manuals/guide.json'
            index = json.dumps({'sources': [
                {'id': 'guide', 'offline': True, 'asset': asset, 'assetSha256': hashlib.sha256(manual).hexdigest()},
                {'id': 'alias', 'offline': True, 'asset': asset, 'assetSha256': hashlib.sha256(manual).hexdigest()},
                {'id': 'external', 'offline': False},
            ]}).encode()
            (assets / 'index.json').write_bytes(index)
            (assets / 'guide.json').write_bytes(manual)
            archive_path = root / 'delivery.apk'
            for mode in ('valid', 'modified', 'missing', 'duplicate'):
                with self.subTest(mode=mode):
                    with zipfile.ZipFile(archive_path, 'w') as archive:
                        prefix = 'assets/flutter_assets/'
                        archive.writestr(prefix + 'assets/manuals/index.json', index)
                        archive.writestr(prefix + asset, manual)
                        if mode != 'missing':
                            archive.writestr(prefix + part, passage if mode != 'modified' else b'old build')
                        if mode == 'duplicate':
                            with warnings.catch_warnings():
                                warnings.simplefilter('ignore', UserWarning)
                                archive.writestr(prefix + part, passage)
                    if mode == 'valid':
                        self.assertEqual(verify_apk(archive_path, root), {
                            'verifiedApkAssets': 3, 'verifiedApkBytes': len(index) + len(manual) + len(passage)})
                    else:
                        with self.assertRaises(ValueError):
                            verify_apk(archive_path, root)


if __name__ == '__main__':
    unittest.main()
