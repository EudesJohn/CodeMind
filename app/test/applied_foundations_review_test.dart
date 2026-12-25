import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/platform/code_runner_types.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('SQLite workshops select the real engine with SQL-only input', () {
    final lessons = foundationLessonsFor('sqlite');
    expect(lessons.first.id, 'sqlite-zero-introduction');
    for (final lesson in lessons.skip(1)) {
      expect(lesson.codeLanguage, 'SQLite', reason: lesson.id);
      final capability = codeRunnerCapability(lesson.codeLanguage);
      expect(capability.supported, isTrue, reason: lesson.id);
      expect(capability.language, 'sqlite', reason: lesson.id);
      final source = lesson.starter.isEmpty ? lesson.example : lesson.starter;
      expect(source.trim(), isNotEmpty, reason: lesson.id);
      expect(
        RegExp(
          r'^\s*(?:\.|sqlite3\b|Dans le terminal\s*:|Dans SQLite\s*:)',
          multiLine: true,
        ).hasMatch(source),
        isFalse,
        reason: '${lesson.id}: client commands need the external CLI',
      );
    }
  });

  test('PostgreSQL workshops retain their external SQL dialect', () {
    final lessons = foundationLessonsFor('postgresql');
    for (final lesson in lessons.skip(2)) {
      expect(lesson.codeLanguage, 'SQL', reason: lesson.id);
      expect(
        codeRunnerCapability(lesson.codeLanguage).supported,
        isFalse,
        reason: '${lesson.id}: SQLite cannot stand in for PostgreSQL',
      );
    }
  });
}
