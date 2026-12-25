import 'dart:convert';

import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/ui/manual_provenance.dart';
import 'package:code_libre/ui/manuals_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const _original =
    'https://en.wikibooks.org/w/index.php?title=Exemple&oldid=123';
const _history =
    'https://en.wikibooks.org/w/index.php?title=Exemple&action=history';

Map<String, dynamic> _provenance() => {
  'version': 'Révision 123, consultée le 6 décembre 2026.',
  'attribution': 'Contributeurs Wikibooks, sous CC BY-SA 4.0.',
  'modifications': 'Conversion technique des titres, sans traduction.',
  'pageInventory': [
    {
      'title': 'Une page d’origine',
      'sourceUrl': _original,
      'historyUrl': _history,
    },
  ],
};

Future<void> _show(
  WidgetTester tester,
  Map<String, dynamic> data, {
  ValueChanged<String>? onOpenOriginal,
  double textScale = 1,
}) => tester.pumpWidget(
  MaterialApp(
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    ),
    home: Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ManualProvenance(
          data: data,
          onOpenOriginal: onOpenOriginal ?? (_) {},
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets('source attribution, edition and changes are selectable', (
    tester,
  ) async {
    await _show(tester, _provenance());
    for (final text in [
      'Révision 123, consultée le 6 décembre 2026.',
      'Contributeurs Wikibooks, sous CC BY-SA 4.0.',
      'Conversion technique des titres, sans traduction.',
    ]) {
      expect(find.widgetWithText(SelectableText, text), findsOneWidget);
    }
    expect(find.text('Conditions de réutilisation'), findsNothing);
  });

  testWidgets('page edition and author history open their exact originals', (
    tester,
  ) async {
    final opened = <String>[];
    await _show(tester, _provenance(), onOpenOriginal: opened.add);
    await tester.tap(find.byKey(const Key('manual-page-histories')));
    await tester.pumpAndSettle();

    for (final label in ['Ouvrir cette édition', 'Historique des auteurs']) {
      await tester.ensureVisible(find.text(label));
      await tester.tap(find.text(label));
    }
    expect(opened, [_original, _history]);
    expect(find.widgetWithText(SelectableText, _original), findsOneWidget);
    expect(find.widgetWithText(SelectableText, _history), findsOneWidget);
  });

  testWidgets(
    'unknown and unsafe provenance never creates an external action',
    (tester) async {
      final data = _provenance();
      data['pageInventory'] = [
        {'title': 'Invalide', 'historyUrl': 'javascript:alert(1)'},
        {'title': 'Locale', 'historyUrl': 'https://127.0.0.1/history'},
        {
          'title': 'Identifiants',
          'historyUrl': 'https://user:secret@example.org/',
        },
        {'title': 'Sans historique', 'sourceUrl': _original},
        {
          'title': 'Historique public',
          'sourceUrl': 'http://example.org/unsafe',
          'historyUrl': _history,
        },
        {
          'title': 'Même historique, autre entrée',
          'sourceUrl': _original,
          'historyUrl': _history,
        },
      ];
      final opened = <String>[];
      await _show(tester, data, onOpenOriginal: opened.add);
      expect(find.text('Source et auteurs de la page'), findsOneWidget);
      await tester.tap(find.byKey(const Key('manual-page-histories')));
      await tester.pumpAndSettle();
      expect(find.text('Ouvrir cette édition'), findsNothing);
      expect(find.text('Historique des auteurs'), findsOneWidget);
      await tester.ensureVisible(find.text('Historique des auteurs'));
      await tester.tap(find.text('Historique des auteurs'));
      expect(opened, [_history]);
    },
  );

  testWidgets(
    'Unity reuse restrictions remain explicit on a narrow enlarged screen',
    (tester) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final data = _provenance()
        ..['rightsRestrictions'] = {
          'nonCommercialOnly': true,
          'distributedAdaptationsAllowed': false,
          'distributedTranslationsAllowed': false,
        };
      await _show(tester, data, textScale: 2);
      for (final text in [
        'Diffusion non commerciale uniquement.',
        'La licence ne permet pas de distribuer des adaptations.',
        'La licence ne permet pas de distribuer des traductions.',
      ]) {
        expect(find.text(text), findsOneWidget);
      }
      await tester.ensureVisible(
        find.byKey(const Key('manual-page-histories')),
      );
      await tester.tap(find.byKey(const Key('manual-page-histories')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Historique des auteurs'));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('a manual without extra metadata has no invented provenance', (
    tester,
  ) async {
    await _show(tester, const {});
    expect(find.byKey(const Key('manual-provenance')), findsNothing);
    expect(find.byType(OutlinedButton), findsNothing);
  });

  testWidgets(
    'the existing source and license screen exposes supplied attribution',
    (tester) async {
      final manual = ManualDocument.decode(
        jsonEncode({
          ..._provenance(),
          'schemaVersion': 1,
          'id': 'book',
          'title': 'Livre source',
          'url': 'https://example.org/book',
          'license': 'CC BY-SA 4.0',
          'licenseUrl': 'https://creativecommons.org/licenses/by-sa/4.0/',
          'licenseText': 'Texte de la licence de la fixture.',
          'snapshot': 'a' * 64,
          'pages': 1,
          'sections': [
            {
              'id': 'start',
              'title': 'Début',
              'stage': 'Bases',
              'url': 'https://example.org/book#start',
              'blocks': [
                {'kind': 'text', 'text': 'Passage original.'},
              ],
            },
          ],
        }),
      );
      await tester.pumpWidget(
        MaterialApp(home: ManualInfoScreen(manual: manual)),
      );
      await tester.scrollUntilVisible(
        find.text('Auteurs et attribution'),
        250,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.widgetWithText(
          SelectableText,
          'Contributeurs Wikibooks, sous CC BY-SA 4.0.',
        ),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );
}
