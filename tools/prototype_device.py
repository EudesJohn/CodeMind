"""Capture only our independent Android prototype, keeping evidence local."""
from __future__ import annotations

import argparse
from datetime import datetime
import json
import re
import sys
import xml.etree.ElementTree as ET

from coddy_device import ROOT, device_serial, find_adb, focus, run, text

PACKAGE = 'dev.coderebuild.code_libre'


def main() -> int:
    sys.stdout.reconfigure(encoding='utf-8')
    sys.stderr.reconfigure(encoding='utf-8')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--label', required=True)
    parser.add_argument('--xml', action='store_true')
    args = parser.parse_args()
    try:
        if not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9_-]{0,79}', args.label):
            raise ValueError('Label invalide')
        adb = find_adb(None)
        serial = device_serial(adb, None)
        if f'{PACKAGE}/' not in focus(adb, serial):
            raise RuntimeError('Afficher Code Libre Dev avant de capturer.')
        stamp = datetime.now().astimezone().strftime('%Y%m%d-%H%M%S-%f')
        target = ROOT / 'evidence' / 'prototype' / f'{stamp}-{args.label}'
        target.parent.mkdir(parents=True, exist_ok=True)
        png = run(adb, serial, 'exec-out', 'screencap', '-p')
        if not png.startswith(b'\x89PNG\r\n\x1a\n'):
            raise RuntimeError('Capture PNG invalide')
        if f'{PACKAGE}/' not in focus(adb, serial):
            raise RuntimeError('Le premier plan a changé pendant la capture.')
        target.with_suffix('.png').write_bytes(png)
        result = {'package': PACKAGE, 'png': str(target.with_suffix('.png').relative_to(ROOT)),
                  'captured_at': datetime.now().astimezone().isoformat()}
        if args.xml:
            remote = f'/data/local/tmp/code-libre-{stamp}.xml'
            try:
                report = text(adb, serial, 'shell', 'uiautomator', 'dump', remote)
                if 'ERROR:' in report:
                    raise RuntimeError(report)
                source = run(adb, serial, 'exec-out', 'cat', remote)
                tree = ET.fromstring(source)
                if not any(n.get('package') == PACKAGE for n in tree.iter('node')):
                    raise RuntimeError('Arbre UI inattendu')
                target.with_suffix('.xml').write_bytes(source)
                result['xml'] = str(target.with_suffix('.xml').relative_to(ROOT))
                result['labels'] = [{'label': node.get('text') or node.get('content-desc'),
                                     'bounds': node.get('bounds')}
                                    for node in tree.iter('node') if node.get('text') or node.get('content-desc')]
            except (RuntimeError, ET.ParseError) as error:
                result['xml_warning'] = str(error)
            finally:
                run(adb, serial, 'shell', 'rm', '-f', remote)
        target.with_suffix('.json').write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
        print(json.dumps(result, ensure_ascii=False, indent=2))
        return 0
    except (OSError, ValueError, RuntimeError) as error:
        print(f'Erreur : {error}', file=sys.stderr)
        return 1


if __name__ == '__main__':
    raise SystemExit(main())
