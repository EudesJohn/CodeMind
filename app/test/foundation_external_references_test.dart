import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/documentary.dart';
import 'package:code_libre/data/foundation_references.dart';
import 'package:code_libre/data/manuals.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/data/supplied_documents.dart';
import 'package:code_libre/ui/documentary_screen.dart';
import 'package:code_libre/ui/foundation_references_screen.dart';
import 'package:code_libre/ui/manuals_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

Future<void> _awaitReferenceScreen(WidgetTester tester) async {
  // The screen also decodes the supplied-document index outside the fake clock.
  // Await its real future so errors are reported before attempting to scroll.
  final loading = tester.widget<FutureBuilder<FoundationReferences>>(
    find.byType(FutureBuilder<FoundationReferences>),
  );
  await tester.runAsync(() => loading.future!);
  await tester.pumpAndSettle();
  expect(
    find.byKey(const Key('foundation-references-content')),
    findsOneWidget,
    reason: 'The cached catalogue must load without showing the retry screen.',
  );
}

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
    'each guided lesson offers a passage, a reading or an original URL',
    () async {
      final library = await DocumentLibrary.load();
      final pending = <(String, Lesson)>[];
      for (final course in courses) {
        for (final lesson in course.learningLessons) {
          if (lesson.reading case final reading?) {
            expect(
              library.resolveReading(reading),
              isNotEmpty,
              reason: lesson.id,
            );
            continue;
          }
          final topics = FoundationReferences.forLesson(lesson);
          expect(topics, isNotEmpty, reason: lesson.id);
          if (topics.any(
            (topic) => FoundationReferences.originalsFor(topic).isNotEmpty,
          )) {
            continue;
          }
          pending.add((course.id, lesson));
        }
      }
      // Resolve neighbouring passages together to reuse the small manual cache.
      pending.sort(
        (a, b) => FoundationReferences.forLesson(
          a.$2,
        ).first.compareTo(FoundationReferences.forLesson(b.$2).first),
      );
      final missing = <String>[];
      for (final (course, lesson) in pending) {
        var found = false;
        for (final topic in FoundationReferences.forLesson(lesson)) {
          if ((await references.resolve(course, topic)).isNotEmpty) {
            found = true;
            break;
          }
        }
        if (!found) missing.add(lesson.id);
      }
      expect(missing, isEmpty);
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  testWidgets('search finds a workshop beyond the introductory lessons', (
    tester,
  ) async {
    final controller = LearningController(MemoryStorage());
    addTearDown(controller.dispose);
    final before = controller.data.encode();
    await tester.pumpWidget(
      MaterialApp(
        home: FoundationReferencesScreen(
          course: coursesById['vue']!,
          controller: controller,
        ),
      ),
    );
    await _awaitReferenceScreen(tester);
    final search = find.byKey(const Key('lesson-reference-search'));
    final lesson = find.byKey(
      const Key('references-vue-local-v4-http-promises'),
    );
    await tester.enterText(search, '  PRELIMINAIRES ASYNCHRONES  ');
    await tester.pumpAndSettle();
    expect(lesson, findsOneWidget);
    expect(
      find.byKey(const Key('references-vue-zero-reactivite')),
      findsNothing,
    );
    await tester.enterText(search, 'absence-de-resultat');
    await tester.pumpAndSettle();
    expect(lesson, findsNothing);
    expect(find.textContaining('Aucune leçon trouvée'), findsOneWidget);
    await tester.enterText(search, 'lecture HTTP et ses deux attentes');
    await tester.pumpAndSettle();
    expect(lesson, findsOneWidget);
    expect(controller.data.encode(), before);
  });

  testWidgets(
    'reading source opens the original passage without completing it',
    (tester) async {
      final controller = LearningController(MemoryStorage());
      addTearDown(controller.dispose);
      final before = controller.data.encode();
      final library = await tester.runAsync(() => DocumentLibrary.load());
      final lesson = lessonsById['py-start-numbers']!;
      final excerpt = library!.resolveReading(lesson.reading!).single;
      await tester.pumpWidget(
        MaterialApp(
          home: FoundationReferencesScreen(
            course: coursesById['python']!,
            controller: controller,
          ),
        ),
      );
      await _awaitReferenceScreen(tester);
      await tester.enterText(
        find.byKey(const Key('lesson-reference-search')),
        lesson.title,
      );
      await tester.pumpAndSettle();
      final row = find.byKey(Key('references-${lesson.id}'));
      await tester.tap(row);
      await tester.pump();
      // The cached library was loaded in the real async zone. Let its
      // listeners resolve the excerpt before waiting for the tile animation.
      await tester.runAsync(() => DocumentLibrary.load());
      await tester.pumpAndSettle();
      final source = find.descendant(
        of: row,
        matching: find.widgetWithText(OutlinedButton, excerpt.document.title),
      );
      await tester.ensureVisible(source);
      await tester.tap(source);
      await tester.pumpAndSettle();
      final reader = tester.widget<DocumentReaderScreen>(
        find.byType(DocumentReaderScreen),
      );
      expect(reader.document.id, excerpt.document.id);
      expect(reader.initialBlockId, excerpt.blocks.first.id);
      expect(controller.data.encode(), before);
    },
  );

  test('precise HTTPS originals retain labels, fragments and query versions', () {
    const url =
        'https://learn.microsoft.com/en-us/aspnet/core/tutorials/first-web-api?view=aspnetcore-10.0#run';
    for (final locator in [
      url,
      'Microsoft Learn: API Todo — $url',
      'Documentation: $url',
    ]) {
      final originals = FoundationReferences.originalsFor(locator);
      expect(originals, hasLength(1), reason: locator);
      expect(originals.single.url, url);
    }
    expect(
      FoundationReferences.originalsFor(
        'Microsoft Learn: API Todo — $url',
      ).single.title,
      'Microsoft Learn: API Todo',
    );
  });

  test('unsafe or ambiguous locators never expose an original action', () {
    for (final locator in [
      'http://docs.example.org/guide',
      'javascript:alert(1)',
      'Documentation — javascript:alert(1)',
      'https://user:secret@docs.example.org/guide',
      'Documentation: https://docs.example.org:8443/guide',
      'https://docs.example.org:invalid/guide',
      'Documentation — https://docs.example.org:invalid/guide',
      'https://127.0.0.1/guide',
      'https://docs.local/guide',
      'https://docs.localhost/guide',
      'https://docs.example.org/guide\nhttps://other.example.org/',
      'https://docs.example.org/guide — https://other.example.org/',
      'Documentation — https://docs.example.org/guide trailing prose',
      r'https://docs.example.org\@other.example.org/guide',
      'Documentation — https://docs.example.org/\u007fguide',
    ]) {
      expect(
        FoundationReferences.originalsFor(locator),
        isEmpty,
        reason: locator,
      );
    }
  });

  test(
    'labeled originals use exact local pages and never a neighboring anchor',
    () async {
      final manual = await references.catalog.document('aspnet-start');
      final section = manual.sections.firstWhere(
        (row) =>
            row.url.contains('/tutorials/first-web-api?') &&
            Uri.parse(row.url).fragment.isNotEmpty,
      );
      final exact = await references.resolve(
        'aspnet-core',
        'Microsoft Learn: API Todo — ${section.url}',
      );
      expect(exact.map((row) => row.section!.id), [section.id]);

      final uri = Uri.parse(section.url);
      final page = uri.removeFragment().toString();
      final pageMatches = await references.resolve('aspnet-core', page);
      expect(
        pageMatches.map((row) => row.section!.id),
        manual.sections
            .where(
              (row) => Uri.parse(row.url).removeFragment().toString() == page,
            )
            .map((row) => row.id),
      );
      expect(pageMatches.length, greaterThan(1));
      for (final missing in [
        uri.replace(fragment: 'not-a-reviewed-anchor').toString(),
        uri.replace(query: 'view=aspnetcore-999.0').toString(),
      ]) {
        expect(await references.resolve('aspnet-core', missing), isEmpty);
        expect(FoundationReferences.originalsFor(missing).single.url, missing);
      }
      expect(await references.resolve('java', section.url), isEmpty);
      expect(
        await references.resolve(
          'aspnet-core',
          'Tutorial: Create an API probably',
        ),
        isEmpty,
      );
    },
  );

  test(
    'reviewed legacy locators lead to intact passages or explicit originals',
    () async {
      const prefixes = [
        'iverilog-manual: ',
        'solidity-manual: ',
        'powerbi-start: ',
        'powerbi-manual: ',
        'docker-start: ',
        'docker-manual: ',
        'plc-manual: ',
      ];
      final checked = <String>{};
      var local = 0;
      var external = 0;
      for (final course in courseFoundationTopics.entries) {
        for (final topic in course.value) {
          for (final locator in topic.documentTopics.where(
            (value) => prefixes.any(value.startsWith),
          )) {
            final passages = await references.resolve(course.key, locator);
            final originals = FoundationReferences.originalsFor(locator);
            expect(
              passages.isNotEmpty || originals.isNotEmpty,
              isTrue,
              reason: '${course.key}/${topic.id}: $locator',
            );
            for (final passage in passages) {
              final section = passage.section!;
              if (!checked.add('${passage.manual!.id}:${section.id}')) continue;
              final blocks = await passage.manual!.blocksFor(section);
              expect(
                blocks.any(
                  (block) =>
                      block.kind != 'heading' && block.text.trim().isNotEmpty,
                ),
                isTrue,
                reason: locator,
              );
              local++;
            }
            for (final original in originals) {
              if (passages.any((row) => original.matches(row.section!.url))) {
                continue;
              }
              external++;
            }
          }
        }
      }
      expect(local, greaterThan(0));
      expect(external, greaterThan(0));
      expect(
        FoundationReferences.originalsFor(
          'powerbi-manual: Découvrir les principes fondamentaux de DAX dans Power BI Desktop / Contexte de filtre probablement',
        ),
        isEmpty,
      );
    },
  );

  test(
    'unimported Docker CLI and OpenPLC never resolve to replacement manuals',
    () async {
      const docker = 'docker-manual: docker container run / Description';
      const plc = 'plc-manual: Autonomy Edge Documentation / OpenPLC Editor';
      expect(await references.resolve('docker', docker), isEmpty);
      expect(await references.resolve('plc', plc), isEmpty);
      expect(
        FoundationReferences.originalsFor(docker).single.url,
        'https://docs.docker.com/reference/cli/docker/container/run/#description',
      );
      expect(
        FoundationReferences.originalsFor(plc).single.url,
        'https://edge.autonomylogic.com/docs/#openplc-editor',
      );
    },
  );

  testWidgets(
    'with a cached catalogue an external labeled reference opens only its safe URL',
    (tester) async {
      const url =
          'https://learn.microsoft.com/en-us/dax/countrows-function-dax';
      const channel = MethodChannel('dev.coderebuild.code_libre/originals');
      final calls = <MethodCall>[];
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add(call);
            return null;
          });
      addTearDown(
        () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null),
      );
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final controller = LearningController(MemoryStorage());
      addTearDown(controller.dispose);
      final before = controller.data.encode();
      // Create asset/isolate work outside the fake clock, before widget loads
      // reuse it. Keep the real cached catalogue to exercise the warm-load bug.
      await tester.runAsync(() async {
        final catalog = await ManualCatalog.load();
        for (final source in catalog.courses['power-bi']!['sources'] as List) {
          if (catalog.sources[source]?['offline'] == true) {
            await catalog.document(source as String);
          }
        }
      });
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: FoundationReferencesScreen(
            course: coursesById['power-bi']!,
            controller: controller,
          ),
        ),
      );
      await _awaitReferenceScreen(tester);
      final lesson = find.byKey(
        const Key('references-power-bi-zero-moyenne-par-vente'),
      );
      await showInList(tester, lesson, 'foundation-references-content');
      await tester.tap(lesson);
      await tester.pump();
      await tester.runAsync(() async {
        for (final locator
            in lessonsById['power-bi-zero-moyenne-par-vente']!.documentTopics) {
          await references.resolve('power-bi', locator);
        }
      });
      await tester.pumpAndSettle();
      final action = find.byKey(
        const ValueKey('foundation-open-original-$url'),
      );
      await showInList(tester, action, 'foundation-references-content');
      expect(
        tester
            .widget<SelectableText>(
              find.byKey(const ValueKey('foundation-original-url-$url')),
            )
            .data,
        url,
      );
      await tester.tap(action);
      await tester.pumpAndSettle();
      expect(calls, hasLength(1));
      expect(calls.single.method, 'open');
      expect(calls.single.arguments, url);
      expect(controller.data.encode(), before);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'with a cached catalogue a legacy title opens its local body without an external button',
    (tester) async {
      final controller = LearningController(MemoryStorage());
      addTearDown(controller.dispose);
      await tester.runAsync(() async {
        final catalog = await ManualCatalog.load();
        for (final source in catalog.courses['power-bi']!['sources'] as List) {
          if (catalog.sources[source]?['offline'] == true) {
            await catalog.document(source as String);
          }
        }
      });
      await tester.pumpWidget(
        MaterialApp(
          theme: learningTheme(0xFF26AFE4),
          home: FoundationReferencesScreen(
            course: coursesById['power-bi']!,
            controller: controller,
          ),
        ),
      );
      await _awaitReferenceScreen(tester);
      final lesson = find.byKey(const Key('references-power-bi-zero-mesure'));
      await showInList(tester, lesson, 'foundation-references-content');
      await tester.tap(lesson);
      await tester.pump();
      await tester.runAsync(() async {
        for (final locator
            in lessonsById['power-bi-zero-mesure']!.documentTopics) {
          await references.resolve('power-bi', locator);
        }
      });
      await tester.pumpAndSettle();
      final local = find.descendant(
        of: lesson,
        matching: find.widgetWithText(OutlinedButton, 'Syntax'),
      );
      await showInList(tester, local, 'foundation-references-content');
      expect(
        find.descendant(of: lesson, matching: find.byType(SelectableText)),
        findsNothing,
      );
      // Start the real part decoder outside fake async. Waiting on an isolate
      // first started by the reader under the fake clock can deadlock.
      late List<ManualBlock> blocks;
      await tester.runAsync(() async {
        final matches = await references.resolve(
          'power-bi',
          'powerbi-manual: Découvrir les principes fondamentaux de DAX dans Power BI Desktop / Syntaxe',
        );
        blocks = await matches.single.manual!.blocksFor(
          matches.single.section!,
        );
      });
      await tester.tap(local);
      final readerFinder = find.byType(ManualReadingScreen);
      for (
        var frame = 0;
        frame < 30 && readerFinder.evaluate().isEmpty;
        frame++
      ) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(readerFinder, findsOneWidget);
      final reader = tester.widget<ManualReadingScreen>(readerFinder);
      await tester.runAsync(() => reader.manual.blocksFor(reader.section));
      await tester.pumpAndSettle();
      expect(reader.section.id, 'powerbi-manual-d1aedae67b5c369d9322');
      expect(reader.manual.id, 'powerbi-manual');
      expect(find.byKey(const Key('manual-reading-content')), findsOneWidget);
      expect(
        find.text(blocks.firstWhere((block) => block.kind == 'text').text),
        findsOneWidget,
      );
      expect(controller.data.documentReads, isEmpty);
      expect(controller.data.xp, 0);
      expect(tester.takeException(), isNull);
    },
  );
}
