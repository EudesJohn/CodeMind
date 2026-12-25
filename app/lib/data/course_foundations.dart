part of 'catalog.dart';

/// A small, explicit learning step before the reference and specialist material.
/// Documentary anchors are kept in data; the lesson itself stays focused on learning.
class FoundationTopic {
  const FoundationTopic({
    required this.id,
    required this.title,
    required this.explanation,
    required this.example,
    required this.walkthrough,
    required this.task,
    required this.question,
    required this.answers,
    required this.correct,
    required this.feedback,
    required this.documentTopics,
    this.language = '',
    this.starter = '',
    this.solution = '',
    this.checks = const [],
  });

  final String id, title, explanation, example, walkthrough, task;
  final String question, feedback, language, starter, solution;
  final List<String> answers, documentTopics;
  final int correct;
  final List<CodeCheck> checks;
}

final courseFoundationTopics = <String, List<FoundationTopic>>{
  for (final course in <String, List<FoundationTopic>>{
    ...languageFoundationTopics,
    ...frameworkFoundationTopics,
    ...appliedFoundationTopics,
  }.entries)
    course.key: [
      ...course.value,
      ...?languageSystemsExtensionTopics[course.key],
    ],
};

List<Lesson> foundationLessonsFor(String courseId) => List.unmodifiable([
  for (final topic in courseFoundationTopics[courseId] ?? <FoundationTopic>[])
    Lesson(
      id: '$courseId-zero-${topic.id}',
      title: topic.title,
      chapter: '00 · Introduction et premiers pas',
      body: topic.explanation,
      example: topic.example,
      codeLanguage: topic.language,
      documentTopics: topic.documentTopics,
      starter: topic.starter,
      objectives: [topic.task],
      sections: [
        LessonSection('Comprendre pas à pas', topic.walkthrough),
        LessonSection('À toi de jouer', topic.task),
      ],
      question: topic.question,
      answers: topic.answers,
      correct: topic.correct,
      explanation: topic.feedback,
      task: topic.task,
      solution: topic.solution,
      estimatedMinutes: 8,
      challenge: topic.checks.isEmpty
          ? null
          : CodeChallenge(
              language: topic.language,
              starter: topic.starter,
              hint: topic.walkthrough,
              review: topic.feedback,
              checks: topic.checks,
            ),
    ),
]);
