part of 'catalog.dart';

final _operationsV4Insertions = <String, List<_LessonInsertion>>{
  "kubernetes": [
    _LessonInsertion.after("kubernetes-pro-6-1", _operationsV4Lessons["kubernetes"]![0],
      prerequisites: ["kubernetes-pro-6-1"]),
    _LessonInsertion.after("kubernetes-finish-stockage-controleurs", _operationsV4Lessons["kubernetes"]![1],
      prerequisites: ["kubernetes-pro-7-1", "kubernetes-finish-jobs-chronologie", "kubernetes-finish-stockage-controleurs"]),
  ],
};
