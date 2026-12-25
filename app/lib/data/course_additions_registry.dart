part of 'catalog.dart';

// Anchor and prerequisite decisions are preserved in first-additions-plan.json.
final _courseLessonInsertions = <String, List<_LessonInsertion>>{
  ..._operationsLessonInsertions,
  ..._coreLessonInsertions,
  ..._dataLessonInsertions,
  'html': [
    _LessonInsertion.after(
      "html-pro-5-8",
      _webCompletionLessons["html"]![0],
      prerequisites: ["html-zero-elements", "html-pro-5-8"],
    ),
  ],
  'css': [
    _LessonInsertion.after(
      "css-pro-10-2",
      _webCompletionLessons["css"]![0],
      prerequisites: ["css-pro-1-8", "css-pro-10-1", "css-pro-10-2"],
    ),
  ],
  'react': [
    _LessonInsertion.after(
      "react-pro-10-10",
      _webCompletionLessons["react"]![0],
      prerequisites: [
        "react-zero-environnement-local",
        "react-pro-3-1",
        "react-pro-10-1",
      ],
    ),
  ],
  'angular': [
    _LessonInsertion.after(
      "angular-pro-5-1",
      _webCompletionLessons["angular"]![0],
      prerequisites: [
        "angular-zero-typescript-classe",
        "angular-zero-saisie",
        "angular-pro-5-1",
      ],
    ),
  ],
  'vue': [
    _LessonInsertion.after(
      "vue-pro-3-1",
      _webCompletionLessons["vue"]![0],
      prerequisites: ["vue-zero-reactivite", "vue-pro-3-1"],
    ),
  ],
  'nodejs': [
    _LessonInsertion.after(
      "nodejs-pro-3-1",
      _webCompletionLessons["nodejs"]![0],
      prerequisites: ["nodejs-zero-fichier-asynchrone", "nodejs-pro-2-1"],
    ),
  ],
  'java': [
    _LessonInsertion.after(
      "java-pro-5-1",
      _languageCompletionLessons["java"]![0],
      prerequisites: ["java-pro-4-1", "java-pro-5-1"],
    ),
    _LessonInsertion.after(
      "java-pro-5-1",
      _languageCompletionLessons["java"]![1],
      prerequisites: ["java-pro-3-1", "java-pro-5-1"],
    ),
  ],
  'csharp': [
    _LessonInsertion.after(
      "csharp-pro-5-1",
      _languageCompletionLessons["csharp"]![0],
      prerequisites: [
        "csharp-zero-functions",
        "csharp-zero-classes",
        "csharp-pro-5-1",
      ],
    ),
    _LessonInsertion.after(
      "csharp-deep-delegates-events",
      _languageCompletionLessons["csharp"]![1],
      prerequisites: ["csharp-deep-delegates-events", "csharp-pro-5-1"],
    ),
  ],
  'go': [
    _LessonInsertion.after(
      "go-pro-4-1",
      _languageCompletionLessons["go"]![0],
      prerequisites: ["go-zero-functions", "go-pro-3-1", "go-pro-4-1"],
    ),
  ],
  'ruby': [
    _LessonInsertion.after(
      "ruby-pro-3-1",
      _languageCompletionLessons["ruby"]![0],
      prerequisites: ["ruby-zero-methods", "ruby-pro-3-1"],
    ),
    _LessonInsertion.after(
      "ruby-pro-9-1",
      _languageCompletionLessons["ruby"]![1],
      prerequisites: ["ruby-deep-proc-lambda", "ruby-zero-handled-exceptions"],
    ),
  ],
  'kotlin': [
    _LessonInsertion.after(
      "kotlin-pro-6-1",
      _languageCompletionLessons["kotlin"]![0],
      prerequisites: ["kotlin-pro-4-1", "kotlin-pro-5-1", "kotlin-pro-6-1"],
    ),
    _LessonInsertion.after(
      "kotlin-pro-4-1",
      _languageCompletionLessons["kotlin"]![1],
      prerequisites: ["kotlin-zero-lambdas-filter", "kotlin-pro-4-1"],
    ),
  ],
  'lua': [
    _LessonInsertion.after(
      "lua-pro-9-1",
      _languageCompletionLessons["lua"]![0],
      prerequisites: ["lua-pro-5-1", "lua-pro-8-1", "lua-pro-9-1"],
    ),
    _LessonInsertion.after(
      "lua-pro-8-1",
      _languageCompletionLessons["lua"]![1],
      prerequisites: [
        "lua-pro-2-1",
        "lua-pro-3-1",
        "lua-pro-6-1",
        "lua-pro-8-1",
      ],
    ),
  ],
  'cobol': [
    _LessonInsertion.after(
      "cobol-pro-4-1",
      _languageCompletionLessons["cobol"]![0],
      prerequisites: [
        "cobol-zero-group-record",
        "cobol-pro-2-1",
        "cobol-pro-4-1",
      ],
    ),
    _LessonInsertion.after(
      "cobol-pro-8-1",
      _languageCompletionLessons["cobol"]![1],
      prerequisites: ["cobol-pro-6-1", "cobol-pro-8-1"],
    ),
    _LessonInsertion.after(
      "cobol-pro-4-1",
      _languageCompletionLessons["cobol"]![2],
      prerequisites: ["cobol-pro-2-1", "cobol-pro-4-1"],
    ),
  ],
};
