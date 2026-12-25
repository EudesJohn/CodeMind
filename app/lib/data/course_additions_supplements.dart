part of 'catalog.dart';

final _supplementLessonInsertions = <String, List<_LessonInsertion>>{
  "sqlite": [
    _LessonInsertion.after("sqlite-pro-3-1", _dataOperationsSupplementLessons["sqlite"]![0],
      prerequisites: ["sqlite-pro-3-1"]),
    _LessonInsertion.after("sqlite-v3-text-functions", _dataOperationsSupplementLessons["sqlite"]![1],
      prerequisites: ["sqlite-v3-text-functions"]),
    _LessonInsertion.after("sqlite-v3-numeric-contracts", _dataOperationsSupplementLessons["sqlite"]![2],
      prerequisites: ["sqlite-v3-numeric-contracts"]),
    _LessonInsertion.before("sqlite-finish-json-type-contract", _dataOperationsSupplementLessons["sqlite"]![3],
      prerequisites: ["sqlite-pro-7-1"]),
    _LessonInsertion.after("sqlite-v3-upsert-revisions", _dataOperationsSupplementLessons["sqlite"]![4],
      prerequisites: ["sqlite-v3-upsert-revisions"]),
    _LessonInsertion.after("sqlite-v3-time-units", _dataOperationsSupplementLessons["sqlite"]![5],
      prerequisites: ["sqlite-v3-time-units", "sqlite-pro-3-1"]),
    _LessonInsertion.after("sqlite-v3-live-view", _dataOperationsSupplementLessons["sqlite"]![6],
      prerequisites: ["sqlite-v3-live-view", "sqlite-v3-numeric-contracts"]),
    _LessonInsertion.after("sqlite-v3-conflict-policies", _dataOperationsSupplementLessons["sqlite"]![7],
      prerequisites: ["sqlite-v3-conflict-policies", "sqlite-pro-6-1"]),
  ],
  "terminal": [
    _LessonInsertion.after("terminal-pro-7-1", _dataOperationsSupplementLessons["terminal"]![0],
      prerequisites: ["terminal-finish-fonctions-arguments", "terminal-pro-7-1"]),
  ],
  "git": [
    _LessonInsertion.after("git-pro-6-1", _dataOperationsSupplementLessons["git"]![0],
      prerequisites: ["git-pro-6-1"]),
    _LessonInsertion.after("git-finish-bundle-objets", _dataOperationsSupplementLessons["git"]![1],
      prerequisites: ["git-finish-bundle-objets"]),
  ],
  "powershell": [
    _LessonInsertion.after("powershell-pro-6-1", _dataOperationsSupplementLessons["powershell"]![0],
      prerequisites: ["powershell-finish-controle-types", "powershell-pro-6-1"]),
    _LessonInsertion.after("powershell-pro-8-1", _dataOperationsSupplementLessons["powershell"]![1],
      prerequisites: ["powershell-pro-5-1", "powershell-pro-8-1"]),
  ],
  "docker": [
    _LessonInsertion.after("docker-finish-secrets-registre", _dataOperationsSupplementLessons["docker"]![0],
      prerequisites: ["docker-finish-secrets-registre"]),
  ],
  "kubernetes": [
    _LessonInsertion.after("kubernetes-finish-jobs-chronologie", _dataOperationsSupplementLessons["kubernetes"]![0],
      prerequisites: ["kubernetes-finish-jobs-chronologie"]),
  ],
  "csharp": [
    _LessonInsertion.after("csharp-pro-7-1", _csharpJsonLesson["csharp"]![0],
      prerequisites: ["csharp-pro-5-1", "csharp-pro-7-1"]),
  ],
};
