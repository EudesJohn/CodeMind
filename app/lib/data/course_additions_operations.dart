part of 'catalog.dart';

final _operationsLessonInsertions = <String, List<_LessonInsertion>>{
  'terminal': [
    _LessonInsertion.after(
      "terminal-pro-2-1",
      _operationsCompletionLessons["terminal"]![0],
      prerequisites: ["terminal-pro-2-1"],
    ),
    _LessonInsertion.after(
      "terminal-finish-conditions-boucles",
      _operationsCompletionLessons["terminal"]![1],
      prerequisites: ["terminal-finish-conditions-boucles"],
    ),
    _LessonInsertion.after(
      "terminal-finish-fonctions-arguments",
      _operationsCompletionLessons["terminal"]![2],
      prerequisites: ["terminal-finish-fonctions-arguments"],
    ),
    _LessonInsertion.after(
      "terminal-pro-4-1",
      _operationsCompletionLessons["terminal"]![3],
      prerequisites: ["terminal-pro-4-1", "terminal-finish-conditions-boucles"],
    ),
  ],
  'git': [
    _LessonInsertion.after(
      "git-pro-10-1",
      _operationsCompletionLessons["git"]![0],
      prerequisites: ["git-pro-7-1", "git-pro-10-1"],
    ),
    _LessonInsertion.after(
      "git-finish-stash-worktree",
      _operationsCompletionLessons["git"]![1],
      prerequisites: ["git-finish-stash-worktree"],
    ),
    _LessonInsertion.after(
      "git-finish-attributs-hooks",
      _operationsCompletionLessons["git"]![2],
      prerequisites: ["git-finish-attributs-hooks"],
    ),
    _LessonInsertion.after(
      "git-finish-bundle-objets",
      _operationsCompletionLessons["git"]![3],
      prerequisites: ["git-finish-bundle-objets"],
    ),
  ],
  'powershell': [
    _LessonInsertion.after(
      "powershell-pro-3-1",
      _operationsCompletionLessons["powershell"]![0],
      prerequisites: ["powershell-pro-3-1"],
    ),
    _LessonInsertion.after(
      "powershell-pro-4-1",
      _operationsCompletionLessons["powershell"]![1],
      prerequisites: ["powershell-pro-4-1", "powershell-finish-controle-types"],
    ),
    _LessonInsertion.after(
      "powershell-pro-10-1",
      _operationsCompletionLessons["powershell"]![2],
      prerequisites: [
        "powershell-pro-10-1",
        "powershell-finish-pipeline-avance",
      ],
    ),
  ],
  'docker': [
    _LessonInsertion.after(
      "docker-pro-3-1",
      _operationsCompletionLessons["docker"]![0],
      prerequisites: ["docker-pro-3-1"],
    ),
    _LessonInsertion.after(
      "docker-finish-multi-etapes",
      _operationsCompletionLessons["docker"]![1],
      prerequisites: ["docker-finish-multi-etapes"],
    ),
    _LessonInsertion.after(
      "docker-pro-8-1",
      _operationsCompletionLessons["docker"]![2],
      prerequisites: ["docker-pro-8-1", "docker-pro-5-1"],
    ),
  ],
  'kubernetes': [
    _LessonInsertion.after(
      "kubernetes-pro-4-1",
      _operationsCompletionLessons["kubernetes"]![0],
      prerequisites: ["kubernetes-pro-4-1"],
    ),
    _LessonInsertion.after(
      "kubernetes-pro-8-1",
      _operationsCompletionLessons["kubernetes"]![1],
      prerequisites: ["kubernetes-pro-8-1"],
    ),
    _LessonInsertion.after(
      "kubernetes-pro-9-1",
      _operationsCompletionLessons["kubernetes"]![2],
      prerequisites: ["kubernetes-pro-9-1"],
    ),
  ],
};
