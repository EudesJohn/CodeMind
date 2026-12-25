part of 'catalog.dart';

final _coreLessonInsertions = <String, List<_LessonInsertion>>{
  'python': [
    _LessonInsertion.after(
      "py-variable",
      _coreCompletionLessons["python"]![0],
      prerequisites: ["python-zero-variables", "python-zero-functions"],
    ),
    _LessonInsertion.after(
      "py-break",
      _coreCompletionLessons["python"]![1],
      prerequisites: ["py-loop", "py-break"],
    ),
    _LessonInsertion.after(
      "py-scope",
      _coreCompletionLessons["python"]![2],
      prerequisites: ["py-scope"],
    ),
    _LessonInsertion.after(
      "py-project-release",
      _coreCompletionLessons["python"]![3],
      prerequisites: [
        "py-environment",
        "py-comprehensions",
        "py-project-release",
      ],
    ),
    _LessonInsertion.after(
      "python-finish-numpy-shape",
      _coreCompletionLessons["python"]![4],
      prerequisites: ["python-finish-numpy-shape", "py-copy-deep"],
    ),
    _LessonInsertion.after(
      "python-finish-numpy-view",
      _coreCompletionLessons["python"]![5],
      prerequisites: ["python-finish-numpy-shape", "py-class", "py-context"],
    ),
    _LessonInsertion.after(
      "python-finish-numpy-view",
      _coreCompletionLessons["python"]![6],
      prerequisites: ["python-finish-numpy-shape", "py-project-report"],
    ),
  ],
  'typescript': [
    _LessonInsertion.after(
      "ts-rest-tuple",
      _coreCompletionLessons["typescript"]![0],
      prerequisites: ["ts-arrays", "ts-rest-tuple"],
    ),
    _LessonInsertion.after(
      "ts-generic-map",
      _coreCompletionLessons["typescript"]![1],
      prerequisites: ["ts-generic-map", "ts-objects"],
    ),
    _LessonInsertion.after(
      "ts-rest-tuple",
      _coreCompletionLessons["typescript"]![2],
      prerequisites: ["ts-tuples", "ts-generic", "ts-rest-tuple"],
    ),
    _LessonInsertion.after(
      "ts-class-implements",
      _coreCompletionLessons["typescript"]![3],
      prerequisites: ["ts-class-private", "ts-class-implements"],
    ),
    _LessonInsertion.after(
      "typescript-finish-abstract-class",
      _coreCompletionLessons["typescript"]![4],
      prerequisites: ["ts-class-private", "typescript-finish-abstract-class"],
    ),
    _LessonInsertion.after(
      "ts-generic-default",
      _coreCompletionLessons["typescript"]![5],
      prerequisites: ["ts-generic", "ts-literals", "ts-generic-default"],
    ),
  ],
};
