part of 'catalog.dart';

/// Adds a distinct notion at its prerequisite anchor, preserving every old ID.
class _LessonInsertion {
  const _LessonInsertion.after(
    this.anchor,
    this.lesson, {
    this.prerequisites = const [],
  }) : before = false;

  const _LessonInsertion.before(
    this.anchor,
    this.lesson, {
    this.prerequisites = const [],
  }) : before = true;

  final String anchor;
  final Lesson lesson;
  final bool before;
  final List<String> prerequisites;
}

List<Lesson> _withCourseAdditions(String courseId, List<Lesson> original) {
  final insertions = <_LessonInsertion>[
    ...?_courseLessonInsertions[courseId],
    ...?_extensionLessonInsertions[courseId],
    ...?_mobileLessonInsertions[courseId],
    ...?_libraryLessonInsertions[courseId],
    ...?_supplementLessonInsertions[courseId],
    ...?_operationsV4Insertions[courseId],
    ...?_accelerationInsertions[courseId],
    ...?_commonCoreInsertions20261213[courseId],
  ];
  if (insertions.isEmpty) {
    return original.map(_withAccelerationFieldEdits).toList(growable: false);
  }

  final known = {for (final lesson in original) lesson.id};
  final before = <String, List<Lesson>>{};
  final after = <String, List<Lesson>>{};
  for (final insertion in insertions) {
    if (!known.add(insertion.lesson.id)) {
      throw StateError('Duplicate lesson ${insertion.lesson.id} in $courseId');
    }
    final positions = insertion.before ? before : after;
    (positions[insertion.anchor] ??= []).add(insertion.lesson);
  }
  for (final insertion in insertions) {
    if (!known.contains(insertion.anchor)) {
      throw StateError('Missing anchor ${insertion.anchor} in $courseId');
    }
  }

  final result = <Lesson>[];
  final emitted = <String>{};
  final visiting = <String>{};
  void emit(Lesson lesson) {
    if (!visiting.add(lesson.id) || emitted.contains(lesson.id)) {
      throw StateError('Cyclic lesson insertion ${lesson.id} in $courseId');
    }
    for (final preceding in before[lesson.id] ?? const <Lesson>[]) {
      emit(preceding);
    }
    result.add(lesson);
    emitted.add(lesson.id);
    for (final following in after[lesson.id] ?? const <Lesson>[]) {
      emit(following);
    }
    visiting.remove(lesson.id);
  }

  for (final lesson in original) {
    emit(lesson);
  }
  if (result.length != original.length + insertions.length) {
    throw StateError('Unreachable lesson insertion in $courseId');
  }
  final positions = {
    for (var index = 0; index < result.length; index++) result[index].id: index,
  };
  for (final insertion in insertions) {
    for (final prerequisite in insertion.prerequisites) {
      final position = positions[prerequisite];
      if (position == null || position >= positions[insertion.lesson.id]!) {
        throw StateError(
          'Prerequisite $prerequisite must precede ${insertion.lesson.id}',
        );
      }
    }
  }
  return result.map(_withAccelerationFieldEdits).toList(growable: false);
}
