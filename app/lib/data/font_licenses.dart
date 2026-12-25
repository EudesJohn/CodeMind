import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

void registerFontLicenses() {
  LicenseRegistry.addLicense(() async* {
    for (final entry in const {
      'Roboto': 'LICENSE.txt',
      'Noto Sans': 'OFL-NotoSans.txt',
      'Noto Sans Symbols': 'OFL-NotoSansSymbols.txt',
      'Noto Sans Symbols 2': 'OFL-NotoSansSymbols2.txt',
      'Noto Emoji': 'OFL-NotoEmoji.txt',
      'Noto Sans JP': 'OFL-NotoSansJP.txt',
    }.entries) {
      yield LicenseEntryWithLineBreaks([
        entry.key,
      ], await rootBundle.loadString('assets/fonts/${entry.value}'));
    }
    for (final entry in const {
      'Pyodide': ['PYODIDE-LICENSE'],
      'CPython': ['CPYTHON-LICENSE'],
      'TypeScript': ['TYPESCRIPT-LICENSE', 'TYPESCRIPT-NOTICES'],
    }.entries) {
      final notices = await Future.wait([
        for (final file in entry.value)
          rootBundle.loadString('assets/runtime/$file'),
      ]);
      yield LicenseEntryWithLineBreaks([entry.key], notices.join('\n\n'));
    }
  });
}
