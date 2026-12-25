import 'package:code_libre/data/foundation_references.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/supplied_documents.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FoundationReferences references;
  setUpAll(() async {
    references = FoundationReferences(
      await SuppliedDocuments.load(),
      await ManualCatalog.load(reload: true),
    );
  });

  test(
    'Django can open the real Python and HTML prerequisite passages',
    () async {
      for (final locator in references.documents.supportMappings['django']!) {
        final matches = await references.resolve('django', locator);
        expect(matches, hasLength(1), reason: locator);
        final match = matches.single;
        final page = await match.document!.page(match.page!);
        expect(page.number, match.page);
        expect(page.text.trim(), isNotEmpty, reason: locator);
        expect(match.document!.courseIds, isNot(contains('django')));
      }
    },
  );

  test(
    'an exact Django section opens locally without guessing a heading',
    () async {
      final matches = await references.resolve(
        'django',
        'django-manual-cd39f880be26100463ff',
      );
      expect(matches, hasLength(1));
      expect(matches.single.section!.url, contains('/intro/tutorial01/'));
      expect(
        await matches.single.manual!.blocksFor(matches.single.section!),
        isNotEmpty,
      );
      expect(
        await references.resolve('django', 'Créer un projet probablement'),
        isEmpty,
      );
      expect(references.documents.passage('python-2022/inconnu'), isNull);
    },
  );

  test(
    'an original URL opens only its exact bundled passage or page',
    () async {
      final manual = await references.catalog.document('django-manual');
      final section = manual.sections.firstWhere(
        (row) => row.url.contains('/intro/tutorial01/#'),
      );
      final exact = await references.resolve('django', section.url);
      expect(exact.map((row) => row.section!.id), [section.id]);

      final page = Uri.parse(section.url).removeFragment().toString();
      final pageMatches = await references.resolve('django', page);
      expect(
        pageMatches.map((row) => row.section!.id),
        manual.sections
            .where(
              (row) =>
                  Uri.parse(row.url).removeFragment().toString() == page,
            )
            .map((row) => row.id),
      );
      expect(pageMatches.length, greaterThan(1));
      expect(
        await references.resolve('django', '$page#missing-original-heading'),
        isEmpty,
      );
      expect(await references.resolve('java', section.url), isEmpty);
    },
  );
}
