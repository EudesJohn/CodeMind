import 'dart:convert';
import 'dart:io';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/documentary.dart';
import 'package:code_libre/data/progress.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  final originals = File('assets/documentary/library.json').readAsStringSync();
  final frenchCode = File(
    'assets/documentary/lesson_code_fr.json',
  ).readAsStringSync();
  final library = DocumentLibrary.decode(
    originals,
    lessonCodeTranslations: frenchCode,
  );

  test(
    'every beginner explanation retains its original passages and licence',
    () {
      for (final entry in beginnerLessons.entries) {
        for (final lesson in entry.value) {
          final excerpts = library.resolveReading(lesson.reading!);
          expect(excerpts, isNotEmpty, reason: lesson.id);
          expect(lesson.questions, isEmpty, reason: lesson.id);
          for (final excerpt in excerpts) {
            expect(excerpt.document.courseId, entry.key, reason: lesson.id);
            expect(excerpt.blocks, isNotEmpty, reason: lesson.id);
            expect(
              excerpt.blocks.any((b) => b.kind == 'text'),
              isTrue,
              reason: lesson.id,
            );
            expect(excerpt.document.noticeIds, isNotEmpty);
            for (final block in excerpt.blocks) {
              expect(excerpt.document.blocks, contains(block.original));
              if (block.kind != 'code') {
                expect(block.adapted, isFalse);
                expect(block.text, block.original.text);
              }
            }
          }
        }
      }
    },
  );

  test(
    'French code covers every translated example without changing originals',
    () {
      final adapted = [
        for (final lessons in beginnerLessons.values)
          for (final lesson in lessons)
            for (final excerpt in library.resolveReading(lesson.reading!))
              for (final block in excerpt.blocks)
                if (block.adapted) block,
      ];
      final translations = jsonDecode(frenchCode) as Map<String, dynamic>;
      expect(
        adapted.map((block) => block.id).toSet(),
        (translations['blocks'] as List)
            .map((entry) => entry['sourceBlockId'])
            .toSet(),
      );
      expect(adapted, hasLength(16));
      for (final block in adapted) {
        expect(block.text, isNot(block.original.text), reason: block.id);
        expect(
          RegExp(
            r'\b(this is|first comment|write the|call it|single quotes|second line|width|height|squares)\b',
            caseSensitive: false,
          ).hasMatch(block.text),
          isFalse,
          reason: block.id,
        );
      }
      final variables = adapted.firstWhere((block) => block.id.endsWith(':17'));
      expect(variables.text, contains('largeur * hauteur'));
      expect(variables.original.text, contains('width * height'));
      final error = adapted.firstWhere((block) => block.id.endsWith(':19'));
      expect(error.text, contains("NameError: name 'n' is not defined"));
      expect(error.explanation, contains("n n'a pas été défini"));
    },
  );

  test(
    'French examples reject missing, changed or duplicated source passages',
    () {
      for (final change in <void Function(Map<String, dynamic>)>[
        (data) => data['schemaVersion'] = 999,
        (data) => data['language'] = 'en',
        (data) => data['blocks'][0]['sourceBlockId'] = 'missing:5',
        (data) => data['blocks'][0]['sourceSha256'] = 'changed',
        (data) => data['blocks'][0]['text'] = '',
        (data) => data['blocks'][0]['explanation'] = 42,
        (data) => data['blocks'].add(data['blocks'][0]),
      ]) {
        final data = jsonDecode(frenchCode) as Map<String, dynamic>;
        change(data);
        expect(
          () => DocumentLibrary.decode(
            originals,
            lessonCodeTranslations: jsonEncode(data),
          ),
          throwsFormatException,
        );
      }
    },
  );

  test(
    'a missing source version or invalid passage cannot silently replace an explanation',
    () {
      for (final reading in [
        const LessonReading([
          ReadingExcerpt('missing-original', [0]),
        ]),
        LessonReading([
          ReadingExcerpt(library.documents.first.id, [-1]),
        ]),
        LessonReading([
          ReadingExcerpt(library.documents.first.id, [999999]),
        ]),
      ]) {
        expect(() => library.resolveReading(reading), throwsFormatException);
      }
    },
  );

  test('Python explains the language before asking for a function', () {
    final lessons = coursesById['python']!.lessons;
    expect(lessons.first.id, 'python-zero-introduction');
    final firstWorkshop = lessons.indexWhere(
      (lesson) => lesson.id == 'py-variable',
    );
    expect(firstWorkshop, greaterThan(5));
    final introductions = lessons.take(firstWorkshop).map((l) => l.id);
    expect(
      introductions,
      containsAllInOrder([
        'py-start-language',
        'py-start-interpreter',
        'py-start-numbers',
        'py-start-variables',
        'py-start-text',
        'py-start-print',
        'py-start-functions',
      ]),
    );
    expect(lessons[firstWorkshop].id, 'py-variable');
  });

  test('HTML explains markup and the document before the heading exercise', () {
    final lessons = coursesById['html']!.lessons;
    expect(lessons.first.id, 'html-zero-introduction');
    expect(
      lessons.map((l) => l.id),
      containsAllInOrder([
        'html-start-web',
        'html-start-tags',
        'html-start-attributes',
        'html-start-document',
        'html-start-file',
        'html-start-headings',
        'html-title',
      ]),
    );
  });

  test(
    'a saved course with earlier quizzes still resumes at its missing basics',
    () async {
      final storage = MemoryStorage()
        ..value =
            '{"version":1,"course":"python","xp":20,'
            '"completed":["py-variable"],"drafts":{"py-variable":"mon code"}}';
      final controller = LearningController(storage);
      await controller.load();
      expect(
        controller.nextLessonAfter('py-variable')?.lesson.id,
        'python-zero-introduction',
      );
      expect(controller.data.drafts['py-variable'], 'mon code');
      expect(controller.data.xp, 20);
    },
  );
}
