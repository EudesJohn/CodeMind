import 'dart:async';
import 'dart:convert';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/ui/lesson_screen.dart';
import 'package:code_libre/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'learning_helpers.dart';
import 'progress_test.dart' show MemoryStorage;

class EditorAuditStorage implements ProgressStorage {
  EditorAuditStorage(this.inner);
  final ProgressStorage inner;
  bool failNext = false;
  Future<void>? pendingWrite;

  @override
  Future<String?> read() => inner.read();

  @override
  Future<void> write(String value) async {
    if (failNext) {
      failNext = false;
      throw StateError('Échec de sauvegarde simulé pour cet essai.');
    }
    if (pendingWrite != null) await pendingWrite;
    await inner.write(value);
  }
}

List<Map<String, Object?>> registerEditorAudit({
  bool onDevice = false,
  ProgressStorage Function()? backingStorage,
  Future<void> Function(String, WidgetTester)? capture,
  Set<String>? courseIds,
}) {
  final passed = <Map<String, Object?>>[];
  final platform = TargetPlatformVariant.only(
    onDevice ? TargetPlatform.android : TargetPlatform.linux,
  );

  void record(String course, String lesson, String surface) {
    final row = {
      'course': course,
      'lesson': lesson,
      'surface': surface,
      'status': 'passed',
    };
    passed.add(row);
    debugPrint('EDITOR_AUDIT ${jsonEncode(row)}');
  }

  void configure(WidgetTester tester) {
    if (onDevice) return;
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  Future<EditorAuditStorage> storageFor(Course course) async {
    final storage = EditorAuditStorage(
      backingStorage?.call() ?? MemoryStorage(),
    );
    await storage.write(ProgressData(course: course.id).encode());
    return storage;
  }

  Future<LearningController> open(
    WidgetTester tester,
    Lesson lesson,
    EditorAuditStorage storage,
  ) async {
    final controller = LearningController(storage);
    await controller.load();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(
      MaterialApp(
        theme: learningTheme(0xFF26AFE4),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: FilledButton(
                key: const Key('audit-open-lesson'),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        LessonScreen(lesson: lesson, controller: controller),
                  ),
                ),
                child: const Text('Ouvrir la leçon à vérifier'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const Key('audit-open-lesson')));
    await tester.pumpAndSettle();
    return controller;
  }

  Future<void> tab(WidgetTester tester, String name) async {
    final target = find.widgetWithText(Tab, name);
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
    if (name == 'Code' &&
        find.byKey(const Key('code-editor')).evaluate().isEmpty) {
      await showInList(
        tester,
        find.byKey(const Key('code-editor')),
        'code-workspace',
      );
    }
  }

  Future<void> reveal(WidgetTester tester, Finder target, String list) async {
    // The result criteria have their own scroll view. Move the specified outer
    // list so that a drag over the inner criteria cannot consume the movement.
    final scrollable = find
        .descendant(
          of: find.byKey(Key(list)),
          matching: find.byType(Scrollable),
        )
        .first;
    final position = tester.state<ScrollableState>(scrollable).position;
    if (target.evaluate().isEmpty) {
      position.jumpTo(0);
      await tester.pumpAndSettle();
    }
    for (var step = 0; target.evaluate().isEmpty && step < 100; step++) {
      final next = (position.pixels + 300)
          .clamp(0.0, position.maxScrollExtent)
          .toDouble();
      if (next == position.pixels) break;
      position.jumpTo(next);
      await tester.pumpAndSettle();
    }
    expect(target, findsOneWidget);
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
  }

  Future<void> show(WidgetTester tester, String key, String list) =>
      reveal(tester, find.byKey(Key(key)), list);

  String value(WidgetTester tester, String key) =>
      tester.widget<TextField>(find.byKey(Key(key))).controller!.text;

  Future<void> dismissFeedback(WidgetTester tester) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final scaffold = find.byType(Scaffold).last;
    ScaffoldMessenger.of(tester.element(scaffold)).removeCurrentSnackBar();
    await tester.pumpAndSettle();
  }

  Future<void> checkCode(WidgetTester tester, String source) async {
    await tab(tester, 'Code');
    await show(tester, 'code-editor', 'code-workspace');
    await tester.enterText(find.byKey(const Key('code-editor')), source);
    await dismissFeedback(tester);
    await show(tester, 'check-code', 'code-workspace');
    expect(find.byKey(const Key('check-code')).hitTestable(), findsOneWidget);
    await tester.tap(find.byKey(const Key('check-code')));
    await tester.pumpAndSettle();
  }

  for (final course in courses.where(
    (course) => courseIds == null || courseIds.contains(course.id),
  )) {
    final codeLessons = course.lessons
        .where((lesson) => lesson.hasCode)
        .toList();
    final selected = <Lesson>{
      if (codeLessons.isNotEmpty) ...[codeLessons.first, codeLessons.last],
      if (course.id == 'html')
        course.lessons.firstWhere((lesson) => lesson.browserExercise != null),
    };
    for (final lesson in selected) {
      testWidgets(
        '${course.id}/${lesson.id}: éditeur, brouillon, réinitialisation et correction',
        (tester) async {
          configure(tester);
          final storage = await storageFor(course);
          var controller = await open(tester, lesson, storage);
          await tab(tester, 'Code');
          final field = tester.widget<TextField>(
            find.byKey(const Key('code-editor')),
          );
          expect(field.autocorrect, isFalse);
          expect(field.enableSuggestions, isFalse);
          expect(field.keyboardType, TextInputType.multiline);
          expect(value(tester, 'code-editor'), lesson.starter);
          var draft =
              '${lesson.starter}\n\tBrouillon éàç → 😀 太郎\n  indentation conservée\n';
          await tester.enterText(find.byKey(const Key('code-editor')), draft);
          expect(value(tester, 'code-editor'), draft);
          await reveal(tester, find.text('Réinitialiser'), 'code-workspace');
          await tester.tap(find.text('Réinitialiser'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('ANNULER'));
          await tester.pumpAndSettle();
          expect(value(tester, 'code-editor'), draft);

          // The dialog may have let autosave finish. Make a fresh change so
          // closing must persist it and the simulated failure tests that write.
          draft = '${draft}Dernière modification avant fermeture\n';
          await show(tester, 'code-editor', 'code-workspace');
          await tester.enterText(find.byKey(const Key('code-editor')), draft);
          storage.failNext = true;
          await tester.tap(
            find.byTooltip('Fermer et sauvegarder le brouillon'),
          );
          await tester.pumpAndSettle();
          expect(find.byKey(const Key('code-editor')), findsOneWidget);
          expect(value(tester, 'code-editor'), draft);
          expect(controller.data.completed, isEmpty);
          await dismissFeedback(tester);
          await tester.tap(
            find.byTooltip('Fermer et sauvegarder le brouillon'),
          );
          await tester.pumpAndSettle();
          expect(find.byKey(const Key('audit-open-lesson')), findsOneWidget);
          controller = await open(tester, lesson, storage);
          await tab(tester, 'Code');
          expect(value(tester, 'code-editor'), draft);
          await reveal(tester, find.text('Réinitialiser'), 'code-workspace');
          await tester.tap(find.text('Réinitialiser'));
          await tester.pumpAndSettle();
          await tester.tap(find.text('RÉINITIALISER'));
          await tester.pumpAndSettle();
          expect(value(tester, 'code-editor'), lesson.starter);

          await checkCode(tester, '');
          expect(controller.data.mistakes, contains(lesson.id));
          expect(controller.data.completed, isEmpty);
          expect(controller.data.xp, 0);
          await checkCode(tester, lesson.solution);
          expect(controller.data.drafts[lesson.id], lesson.solution);
          expect(controller.data.completed, isEmpty);
          final correct = find.text(
            lesson.hasHtmlPreview
                ? 'Éléments HTML demandés trouvés. Valide aussi le quiz pour terminer.'
                : 'Critères guidés validés. Valide aussi le quiz pour terminer.',
          );
          await reveal(tester, correct, 'code-workspace');
          expect(correct, findsOneWidget);
          if (capture != null && lesson == selected.first) {
            await capture('${course.id}-code', tester);
          }
          final preview =
              lesson.hasHtmlPreview || lesson.challenge?.language == 'CSS';
          await tab(tester, preview ? 'Vue web' : 'Exemples');
          if (!preview) {
            await reveal(
              tester,
              find.text('Exemples à vérifier toi-même'),
              'code-examples',
            );
          }
          expect(
            find.text(
              preview
                  ? 'Aperçu local · JavaScript et chargements réseau désactivés'
                  : 'Exemples à vérifier toi-même',
            ),
            findsOneWidget,
          );
          await tab(tester, 'Code');
          expect(value(tester, 'code-editor'), lesson.solution);
          await show(tester, 'code-editor', 'code-workspace');
          await tester.enterText(find.byKey(const Key('code-editor')), draft);
          await passLessonQuiz(tester, lesson);
          expect(
            controller.data.completed,
            isEmpty,
            reason: 'Modifier une solution doit annuler sa vérification.',
          );
          await checkCode(tester, lesson.solution);
          if (lesson.requiresPractice) {
            await tab(tester, 'Pratique');
            await show(tester, 'practice-notes', 'practice-workspace');
            await tester.enterText(
              find.byKey(const Key('practice-notes')),
              'Essais de ${course.name} : cas courant, limite et erreur consignés.',
            );
            await show(tester, 'save-practice', 'practice-workspace');
            await tester.tap(find.byKey(const Key('save-practice')));
            await tester.pumpAndSettle();
          }
          expect(controller.data.completed, {lesson.id});
          expect(controller.data.xp, 20);
          final restored = LearningController(storage);
          await restored.load();
          expect(restored.data.completed, {lesson.id});
          expect(restored.data.drafts[lesson.id], lesson.solution);
          expect(tester.takeException(), isNull);
          record(course.id, lesson.id, 'code');
        },
        timeout: const Timeout(Duration(minutes: 3)),
        variant: platform,
      );
    }

    final practice = course.lessons.lastWhere(
      (lesson) => lesson.independentPractice.isNotEmpty,
    );
    testWidgets(
      '${course.id}: carnet, Unicode, sauvegarde et reprise sans validation inventée',
      (tester) async {
        configure(tester);
        final storage = await storageFor(course);
        var controller = await open(tester, practice, storage);
        await tab(tester, 'Pratique');
        await show(tester, 'practice-notes', 'practice-workspace');
        final notes =
            'Essais ${course.name}\n\tfrançais éàç, guillemets « » et 😀 太郎\n${List.generate(30, (i) => 'ligne $i : attendu → obtenu').join('\n')}';
        await tester.enterText(find.byKey(const Key('practice-notes')), notes);
        await dismissFeedback(tester);
        await show(tester, 'save-practice', 'practice-workspace');
        storage.failNext = true;
        await tester.tap(find.byKey(const Key('save-practice')));
        await tester.pumpAndSettle();
        expect(controller.data.drafts['${practice.id}:practice'], isNull);
        expect(controller.data.completed, isEmpty);
        await dismissFeedback(tester);
        await show(tester, 'save-practice', 'practice-workspace');
        await tester.tap(find.byKey(const Key('save-practice')));
        await tester.pumpAndSettle();
        expect(controller.data.drafts['${practice.id}:practice'], notes);
        expect(controller.data.completed, isEmpty);
        expect(controller.data.xp, 0);
        await dismissFeedback(tester);
        await tester.tap(find.byTooltip('Fermer et sauvegarder le brouillon'));
        await tester.pumpAndSettle();
        controller = await open(tester, practice, storage);
        await tab(tester, 'Pratique');
        await show(tester, 'practice-notes', 'practice-workspace');
        expect(value(tester, 'practice-notes'), notes);
        if (capture != null && course.id == 'java') {
          await capture('java-carnet', tester);
        }
        expect(controller.data.completed, isEmpty);
        expect(controller.data.xp, 0);
        expect(tester.takeException(), isNull);
        record(course.id, practice.id, 'practice');
      },
      timeout: const Timeout(Duration(minutes: 2)),
      variant: platform,
    );

    for (final lesson in course.lessons.where(
      (lesson) => lesson.exercise != null,
    )) {
      testWidgets(
        '${course.id}/${lesson.id}: exercice guidé, erreur, sauvegarde et réussite',
        (tester) async {
          configure(tester);
          final storage = await storageFor(course);
          final controller = await open(tester, lesson, storage);
          await passLessonQuiz(tester, lesson);
          expect(controller.data.completed, isEmpty);
          await tab(tester, 'Exercice');
          final input = find.byKey(const Key('exercise-answer'));
          await tester.ensureVisible(input);
          await tester.enterText(input, 'incorrect 7823');
          await tester.ensureVisible(find.byKey(const Key('check-exercise')));
          await tester.tap(find.byKey(const Key('check-exercise')));
          await tester.pumpAndSettle();
          expect(controller.data.mistakes, contains(lesson.id));
          expect(controller.data.completed, isEmpty);
          await tester.ensureVisible(input);
          await tester.enterText(input, lesson.exercise!.accepted.first);
          await tester.ensureVisible(find.byKey(const Key('check-exercise')));
          storage.failNext = true;
          await tester.tap(find.byKey(const Key('check-exercise')));
          await tester.pumpAndSettle();
          expect(controller.data.completed, isEmpty);
          expect(controller.data.xp, 0);
          await dismissFeedback(tester);
          await tester.ensureVisible(find.byKey(const Key('check-exercise')));
          await tester.tap(find.byKey(const Key('check-exercise')));
          await tester.pumpAndSettle();
          expect(controller.data.completed, {lesson.id});
          expect(controller.data.mistakes, isEmpty);
          expect(controller.data.xp, 20);
          final restored = LearningController(storage);
          await restored.load();
          expect(
            restored.data.drafts['${lesson.id}:exercise'],
            lesson.exercise!.accepted.first,
          );
          expect(restored.data.completed, {lesson.id});
          expect(tester.takeException(), isNull);
          record(course.id, lesson.id, 'guided-exercise');
        },
        timeout: const Timeout(Duration(minutes: 2)),
        variant: platform,
      );
    }
  }
  final python = coursesById['python']!;
  final java = coursesById['java']!;
  final angular = coursesById['angular']!;
  final codeLesson = lessonsById['py-variable']!;
  final practiceLesson = java.lessons.lastWhere(
    (lesson) => lesson.independentPractice.isNotEmpty,
  );
  final exerciseLesson = angular.lessons.firstWhere(
    (lesson) => lesson.exercise != null,
  );
  for (final (course, lesson, tabName, fieldKey, draftKey) in [
    (python, codeLesson, 'Code', 'code-editor', codeLesson.id),
    (
      java,
      practiceLesson,
      'Pratique',
      'practice-notes',
      '${practiceLesson.id}:practice',
    ),
    (
      angular,
      exerciseLesson,
      'Exercice',
      'exercise-answer',
      '${exerciseLesson.id}:exercise',
    ),
  ]) {
    testWidgets(
      '$fieldKey : aucune saisie perdue pendant une fermeture avec sauvegarde lente',
      (tester) async {
        configure(tester);
        final storage = await storageFor(course);
        await open(tester, lesson, storage);
        await tab(tester, tabName);
        final input = find.byKey(Key(fieldKey));
        if (fieldKey == 'practice-notes') {
          await show(tester, fieldKey, 'practice-workspace');
        } else {
          await tester.ensureVisible(input);
        }
        await tester.enterText(input, 'Brouillon à conserver éàç 😀');
        final gate = Completer<void>();
        storage.pendingWrite = gate.future;
        await tester.tap(find.byTooltip('Fermer et sauvegarder le brouillon'));
        await tester.pump();
        late final String visibleBeforeClosing;
        try {
          final editable = tester.state<EditableTextState>(
            find.descendant(of: input, matching: find.byType(EditableText)),
          );
          // Simulate a keyboard update arriving while persistence is pending.
          editable.updateEditingValue(
            const TextEditingValue(
              text: 'Dernière saisie reçue pendant l’écriture',
            ),
          );
          await tester.pump();
          visibleBeforeClosing = value(tester, fieldKey);
        } finally {
          gate.complete();
          await tester.pumpAndSettle();
          storage.pendingWrite = null;
        }
        expect(find.byKey(const Key('audit-open-lesson')), findsOneWidget);
        final restored = LearningController(storage);
        await restored.load();
        expect(
          restored.data.drafts[draftKey],
          visibleBeforeClosing,
          reason: 'Tout texte accepté avant la fermeture doit être conservé.',
        );
        expect(restored.data.completed, isEmpty);
        expect(restored.data.xp, 0);
        expect(tester.takeException(), isNull);
        record(course.id, lesson.id, '$fieldKey-slow-close');
      },
      timeout: const Timeout(Duration(minutes: 2)),
      variant: platform,
    );
  }

  testWidgets(
    'projet HTML/CSS : aperçu, échec, saisie verrouillée pendant sauvegarde et reprise',
    (tester) async {
      configure(tester);
      final storage = await storageFor(coursesById['html']!);
      var controller = LearningController(storage);
      await controller.load();
      const name = 'Projet de vérification';
      const initial = '<h1>Avant</h1>';
      const edited =
          '<!doctype html>\n<html lang="fr"><style>h1 { color: navy; }</style>\n<h1>Éditeur français 😀 太郎</h1></html>';
      await controller.project(name, initial);

      Future<void> showProject() async {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpWidget(
          MaterialApp(
            theme: learningTheme(0xFF26AFE4),
            home: Builder(
              builder: (context) => Scaffold(
                body: Center(
                  child: FilledButton(
                    key: const Key('audit-open-project'),
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            ProjectEditor(name: name, controller: controller),
                      ),
                    ),
                    child: const Text('Ouvrir le projet'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.byKey(const Key('audit-open-project')));
        await tester.pumpAndSettle();
      }

      await showProject();
      await tester.enterText(find.byType(TextField), edited);
      await tab(tester, 'Vue web');
      expect(
        tester.widget<HtmlPreview>(find.byType(HtmlPreview)).source,
        edited,
      );
      await tab(tester, 'Code HTML / CSS');
      storage.failNext = true;
      await tester.tap(find.byTooltip('Sauvegarder et fermer'));
      await tester.pumpAndSettle();
      expect(find.byType(ProjectEditor), findsOneWidget);
      expect(controller.data.projects[name], initial);
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        edited,
      );
      await dismissFeedback(tester);

      final gate = Completer<void>();
      storage.pendingWrite = gate.future;
      await tester.tap(find.byTooltip('Sauvegarder et fermer'));
      await tester.pump();
      try {
        expect(
          tester.widget<TextField>(find.byType(TextField)).readOnly,
          isTrue,
          reason:
              'Une saisie pendant la sauvegarde puis fermeture ne doit pas être perdue.',
        );
      } finally {
        gate.complete();
        await tester.pumpAndSettle();
        storage.pendingWrite = null;
      }
      expect(find.byKey(const Key('audit-open-project')), findsOneWidget);
      controller = LearningController(storage);
      await controller.load();
      expect(controller.data.projects[name], edited);
      expect(controller.data.xp, 0);
      await showProject();
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        edited,
      );
      if (capture != null) await capture('projet-html-css', tester);
      expect(tester.takeException(), isNull);
      record('html-css-project', name, 'project');
    },
    timeout: const Timeout(Duration(minutes: 2)),
    variant: platform,
  );
  return passed;
}
