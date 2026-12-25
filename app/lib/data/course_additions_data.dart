part of 'catalog.dart';

final _dataLessonInsertions = <String, List<_LessonInsertion>>{
  'ai-engineering': [
    _LessonInsertion.after(
      "ai-engineering-pro-4-1",
      _dataCompletionLessons["ai-engineering"]![0],
      prerequisites: ["ai-engineering-pro-4-1"],
    ),
    _LessonInsertion.after(
      "ai-engineering-pro-2-1",
      _dataCompletionLessons["ai-engineering"]![1],
      prerequisites: ["ai-engineering-pro-2-1"],
    ),
  ],
  'ai-prompts': [
    _LessonInsertion.after(
      "ai-prompts-pro-6-1",
      _dataCompletionLessons["ai-prompts"]![0],
      prerequisites: ["ai-prompts-pro-6-1"],
    ),
    _LessonInsertion.after(
      "ai-prompts-pro-4-1",
      _dataCompletionLessons["ai-prompts"]![1],
      prerequisites: ["ai-prompts-pro-4-1"],
    ),
  ],
  'excel': [
    _LessonInsertion.after(
      "excel-pro-2-1",
      _dataCompletionLessons["excel"]![0],
      prerequisites: ["excel-pro-2-1"],
    ),
  ],
  'machine-learning': [
    _LessonInsertion.after(
      "machine-learning-pro-3-1",
      _dataCompletionLessons["machine-learning"]![0],
      prerequisites: ["machine-learning-pro-3-1"],
    ),
    _LessonInsertion.after(
      "machine-learning-pro-4-1",
      _dataCompletionLessons["machine-learning"]![1],
      prerequisites: ["machine-learning-pro-4-1"],
    ),
    _LessonInsertion.after(
      "machine-learning-pro-7-1",
      _dataCompletionLessons["machine-learning"]![2],
      prerequisites: ["machine-learning-pro-7-1"],
    ),
    _LessonInsertion.after(
      "machine-learning-pro-7-1",
      _dataCompletionLessons["machine-learning"]![3],
      prerequisites: ["machine-learning-pro-7-1"],
    ),
  ],
  'postgresql': [
    _LessonInsertion.after(
      "postgresql-pro-4-1",
      _dataCompletionLessons["postgresql"]![0],
      prerequisites: ["postgresql-pro-4-1"],
    ),
    _LessonInsertion.after(
      "postgresql-pro-8-1",
      _dataCompletionLessons["postgresql"]![1],
      prerequisites: ["postgresql-pro-8-1"],
    ),
  ],
  'power-bi': [
    _LessonInsertion.after(
      "power-bi-pro-4-1",
      _dataCompletionLessons["power-bi"]![0],
      prerequisites: ["power-bi-pro-4-1"],
    ),
    _LessonInsertion.after(
      "power-bi-pro-5-1",
      _dataCompletionLessons["power-bi"]![1],
      prerequisites: ["power-bi-pro-5-1"],
    ),
  ],
  'pyspark': [
    _LessonInsertion.after(
      "pyspark-pro-9-1",
      _dataCompletionLessons["pyspark"]![0],
      prerequisites: ["pyspark-pro-9-1"],
    ),
    _LessonInsertion.after(
      "pyspark-pro-6-1",
      _dataCompletionLessons["pyspark"]![1],
      prerequisites: ["pyspark-pro-6-1"],
    ),
  ],
  'r': [
    _LessonInsertion.after(
      "r-pro-4-1",
      _dataCompletionLessons["r"]![0],
      prerequisites: ["r-pro-4-1"],
    ),
    _LessonInsertion.after(
      "r-pro-3-1",
      _dataCompletionLessons["r"]![1],
      prerequisites: ["r-pro-3-1"],
    ),
  ],
  'sqlite': [
    _LessonInsertion.after(
      "sqlite-pro-5-1",
      _dataCompletionLessons["sqlite"]![0],
      prerequisites: ["sqlite-pro-5-1"],
    ),
    _LessonInsertion.after(
      "sqlite-pro-7-1",
      _dataCompletionLessons["sqlite"]![1],
      prerequisites: ["sqlite-pro-7-1"],
    ),
  ],
};
