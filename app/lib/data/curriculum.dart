part of 'catalog.dart';

// Authoring format: each record describes one distinct contract, explanation,
// misconception, transfer exercise and three executable reference cases.
// Presentation is shared; the subject matter and examples belong to the record.
class _Workshop {
  const _Workshop(
    this.id,
    this.title,
    this.concept,
    this.reasoning,
    this.pitfall,
    this.task,
    this.solution,
    this.cases,
    this.focus,
    this.distractor,
    this.transfer, {
    this.tokens = const [],
    this.typeChecks = '',
  });
  final String id, title, concept, reasoning, pitfall, task, solution;
  final List<CodeExample> cases;
  final String focus, distractor, transfer;
  final List<String> tokens;
  final String typeChecks;
}

List<Lesson> _workshops(
  String language,
  List<(String, List<_Workshop>)> chapters,
) {
  var position = 0;
  return List.unmodifiable([
    for (final (chapter, workshops) in chapters)
      for (final workshop in workshops)
        _workshopLesson(language, chapter, workshop, position++),
  ]);
}

Lesson _workshopLesson(
  String language,
  String chapter,
  _Workshop w,
  int index,
) {
  final python = language == 'Python';
  final comment = python ? '#' : '//';
  final signature = w.solution
      .split('\n')
      .firstWhere(
        (line) => python
            ? line.startsWith('def ')
            : line.startsWith('function ') ||
                  line.startsWith('async function '),
        orElse: () => '',
      );
  final starter = signature.isEmpty
      ? '$comment ${w.task}\n'
      : python
      ? '$signature\n    $comment À toi de construire le résultat\n    pass\n'
      : '$signature\n  $comment À toi de construire le résultat\n}\n';
  final correct = index % 3;
  List<String> choices(String good, String bad, String other, {int? at}) {
    final values = [bad, other];
    values.insert(at ?? correct, good);
    return values;
  }

  final tokens = (w.tokens.isNotEmpty ? w.tokens : ['return'])
      .where((token) => token != signature.trim())
      .toList();
  String pattern(String token) =>
      token.split(RegExp(r'\s+')).map(RegExp.escape).join(r'\s+');
  final signaturePattern = pattern(signature.trim());
  final first = w.cases.first;
  final last = w.cases.last;
  return Lesson(
    id: w.id,
    documentTopics: _lessonReferences[w.id]!,
    title: w.title,
    chapter: chapter,
    estimatedMinutes: index < 20
        ? 25
        : index < 70
        ? 35
        : 50,
    objectives: [
      w.task,
      w.focus,
      'Justifier le résultat des trois cas de vérification.',
    ],
    body: w.concept,
    example: w.solution,
    sections: [
      LessonSection('Raisonner pas à pas', w.reasoning),
      LessonSection('Erreur fréquente à comprendre', w.pitfall),
      LessonSection(
        'Méthode de travail',
        'Lis le contrat avant le code. Pour ${first.input}, écris les valeurs intermédiaires et prédis ${first.expected}. '
            'Reconstitue ensuite la solution dans l’onglet Code sans la recopier. Compare les trois cas attendus, '
            'puis change une entrée : explique quelle partie du résultat doit changer et pourquoi. '
            'Une réponse correcte au quiz seule ne termine pas cet atelier.',
      ),
    ],
    question: 'Dans l’exemple étudié, quel résultat donne ${first.input} ?',
    answers: choices(
      first.expected,
      w.distractor,
      'Une erreur est systématiquement levée',
    ),
    correct: correct,
    explanation:
        '${w.reasoning}\nPour cet appel, le résultat est ${first.expected}.',
    additionalQuestions: [
      QuizQuestion(
        'Quelle règle faut-il retenir pour cet atelier ?',
        choices(
          w.focus,
          'Le résultat doit être une constante, indépendante des entrées.',
          'Le premier exemple suffit pour garantir tous les cas.',
          at: (correct + 1) % 3,
        ),
        (correct + 1) % 3,
        '${w.focus}\n${w.pitfall}',
      ),
      QuizQuestion(
        'Pour le cas de contrôle ${last.input}, que doit-on obtenir ?',
        choices(
          last.expected,
          'Le même résultat que pour le premier cas, quelles que soient les entrées.',
          'Ce cas ne fait pas partie du contrat et doit être ignoré.',
          at: (correct + 2) % 3,
        ),
        (correct + 2) % 3,
        '${last.expected} est attendu. ${w.pitfall}',
      ),
    ],
    task:
        '${w.task}\n\nÉcris ta solution depuis le modèle. Respecte les trois cas de l’onglet Exemples. '
        'Le contrôle de l’application porte sur les constructions indiquées ; exécute aussi les cas dans $language pour vérifier le comportement.',
    solution: w.solution,
    typeChecks: w.typeChecks,
    independentPractice: w.transfer,
    challenge: CodeChallenge(
      language: language,
      starter: starter,
      hint: w.reasoning,
      review:
          '${w.focus}\n\n${w.pitfall}\n\nAprès tes essais, explique une autre façon de résoudre le problème '
          'et compare sa lisibilité ou son coût. La correction affichée est structurelle ; elle ne compile pas ton code.',
      checks: [
        CodeCheck(
          'La fonction demandée reçoit les paramètres prévus',
          signaturePattern,
        ),
        for (var i = 0; i < tokens.length; i++)
          CodeCheck(
            'Construction ${i + 1} : ${tokens[i]}',
            '(?=[\\s\\S]*$signaturePattern)[\\s\\S]*${pattern(tokens[i])}',
          ),
      ],
      examples: w.cases,
    ),
  );
}

final expandedCurricula = <String, List<Lesson>>{
  'python': _workshops('Python', _pythonChapters),
  'javascript': _workshops('JavaScript', _javascriptChapters),
  'typescript': _workshops('TypeScript', _typescriptChapters),
  for (final entry in professionalPrograms.entries)
    if (professionalStudyCourseIds.contains(entry.key))
      entry.key: _sequencedProgram(entry.key, entry.value),
};
