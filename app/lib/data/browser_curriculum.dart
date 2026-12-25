part of 'catalog.dart';

/// References run in Chromium by tools/web_validation, not inside Android.
class BrowserExercise {
  const BrowserExercise({
    required this.kind,
    required this.fixture,
    required this.selector,
    required this.property,
    required this.expected,
    this.action = '',
    this.width = 800,
  });
  final String kind, fixture, selector, property, expected, action;
  final int width;
}

class _WebUnit {
  const _WebUnit(
    this.title,
    this.principle,
    this.pitfall,
    this.code,
    this.selector,
    this.property,
    this.expected, {
    this.fixture = '',
    this.action = '',
    this.tokens = const [],
    this.width = 800,
  });
  final String title, principle, pitfall, code, selector, property, expected;
  final String fixture, action;
  final List<String> tokens;
  final int width;
}

final browserWorkshops = <String, List<_WebUnit>>{
  'html': _htmlUnits,
  'css': _cssUnits,
  'react': _reactUnits,
};

List<Lesson> _browserLessons(
  String id,
  ProfessionalProgram program,
  List<_WebUnit> units,
) => [
  for (var index = 0; index < units.length; index++)
    _browserLesson(id, program, units[index], index),
];

String _browserActionInstructions(String action) {
  if (action.startsWith('fill:') || action.startsWith('select:')) {
    final parts = action.split(':');
    final selector = parts[1];
    final value = parts.skip(2).join(':');
    return action.startsWith('fill:')
        ? 'Après le montage, saisis « $value » dans le champ $selector puis observe le résultat.'
        : 'Après le montage, choisis l’option de valeur « $value » dans $selector puis observe le résultat.';
  }
  return 'Après le montage, exécute le code ci-dessous dans la console du navigateur puis observe le résultat.';
}

Lesson _browserLesson(
  String id,
  ProfessionalProgram program,
  _WebUnit unit,
  int index,
) {
  final module = program.modules[index ~/ 10];
  final number = index % 10 + 1;
  final lessonId = '$id-pro-${index ~/ 10 + 1}-$number';
  final correct = index % 3;
  List<String> choices(String good, String bad, String other, int offset) {
    final result = [bad, other];
    result.insert((correct + offset) % 3, good);
    return result;
  }

  final language = const {'html': 'HTML', 'css': 'CSS', 'react': 'React'}[id]!;
  final expectedLabel = unit.expected.isEmpty
      ? 'une chaîne vide ("")'
      : unit.expected;
  final isHtml = id == 'html';
  final fixture = id == 'css' && unit.fixture.isEmpty
      ? _cssFixture
      : unit.fixture;
  final starter = isHtml
      ? '<!-- Construis le document demandé. -->'
      : id == 'css'
      ? '/* Écris les règles demandées. */'
      : 'function App() { return null; }';
  final tokens = unit.tokens.isEmpty ? [unit.code.trim()] : unit.tokens;
  final rules = isHtml
      ? [
          HtmlRule(
            unit.selector,
            'Élément ${unit.selector} présent',
            text: unit.property == 'textContent' ? unit.expected : null,
            attribute: unit.property.startsWith('@')
                ? unit.property.substring(1)
                : null,
            value: unit.property.startsWith('@') ? unit.expected : null,
            compatMode: unit.property == 'ownerDocument.compatMode'
                ? unit.expected
                : null,
          ),
        ]
      : <HtmlRule>[];
  final challenge = isHtml
      ? null
      : CodeChallenge(
          language: language,
          starter: starter,
          hint: unit.principle,
          review:
              '${unit.pitfall} Le navigateur de référence vérifie '
              'le comportement attendu sur le poste. Le correcteur Android vérifie les constructions demandées.',
          checks: [
            for (final token in tokens)
              CodeCheck(
                'Construction : $token',
                token.split(RegExp(r'\s+')).map(RegExp.escape).join(r'\s+'),
              ),
          ],
          examples: [
            CodeExample(
              '${unit.selector} → ${unit.property}${unit.action.isEmpty ? "" : " après l’action décrite"}',
              unit.expected,
            ),
          ],
        );
  return Lesson(
    id: lessonId,
    documentTopics: _lessonReferences[lessonId]!,
    title: unit.title,
    chapter:
        '${(index ~/ 10 + 1).toString().padLeft(2, '0')} · ${module.title}',
    body: '${unit.principle}\n\n${module.principle}',
    example: unit.code,
    solution: unit.code,
    starter: starter,
    rules: rules,
    challenge: challenge,
    task:
        'Construis « ${unit.title} ». Le contrat du navigateur est : '
        'l’élément ${unit.selector} expose ${unit.property} = $expectedLabel. '
        '${unit.action.isEmpty ? "" : "${_browserActionInstructions(unit.action)} "}'
        '${id == "css" ? "Le HTML de travail figure dans la section Contexte de l’atelier. " : ""}'
        'Lis les critères, écris ta solution puis vérifie une variante dans ton environnement.',
    objectives: [
      unit.title,
      unit.principle,
      'Reproduire le comportement et expliquer le piège.',
    ],
    sections: [
      LessonSection('Contrat et raisonnement', unit.principle),
      LessonSection('Défaut à diagnostiquer', unit.pitfall),
      LessonSection(
        'Vérification reproductible',
        'À une largeur de ${unit.width} px et avec la préférence de mouvement réduit activée, '
            'observe ${unit.property} de ${unit.selector}. '
            'Le résultat attendu est $expectedLabel. Modifie une donnée ou retire la '
            'construction essentielle et explique la différence observée. Le résultat '
            'de référence ne remplace pas tes essais ni une revue de ton projet.',
      ),
      if (fixture.isNotEmpty)
        LessonSection(
          'Contexte de l’atelier',
          'Utilise ce document avec ta feuille de style ou ton composant.',
          code: fixture,
        ),
      if (unit.action.isNotEmpty)
        LessonSection(
          'Scénario à reproduire',
          _browserActionInstructions(unit.action),
          code:
              unit.action.startsWith('fill:') ||
                  unit.action.startsWith('select:')
              ? ''
              : unit.action,
        ),
      LessonSection(
        'Référence et environnement',
        '${program.reference}\n${program.environment}',
      ),
    ],
    question:
        'Pour cet atelier, quelle valeur de ${unit.property} est attendue sur ${unit.selector} ?',
    answers: choices(
      expectedLabel,
      '__valeur absente__',
      '__construction ignorée__',
      0,
    ),
    correct: correct,
    explanation: '${unit.principle} Le contrat attend $expectedLabel.',
    additionalQuestions: [
      QuizQuestion(
        'Quel défaut doit-on rechercher dans cet atelier ?',
        choices(
          unit.pitfall,
          'Le navigateur impose toujours la même sortie à toutes les entrées.',
          'Une solution visuellement correcte ne nécessite aucun contrôle.',
          1,
        ),
        (correct + 1) % 3,
        unit.pitfall,
      ),
      QuizQuestion(
        'Quel contrat faut-il savoir justifier ?',
        choices(
          unit.principle,
          'Le code n’a besoin de fonctionner que pour la capture du cours.',
          'Les attributs et événements servent uniquement de commentaires.',
          2,
        ),
        (correct + 2) % 3,
        '${unit.principle}\n${unit.pitfall}',
      ),
    ],
    independentPractice:
        'Recrée « ${unit.title} » dans une autre page ou avec '
        'd’autres données, sans reprendre la solution. ${module.assignment} '
        'Consigne la version, les commandes, le résultat attendu et observé, '
        'puis un défaut reproduit et corrigé. Explique pourquoi ${unit.pitfall} '
        'Intègre ensuite ce travail à ${program.project}.',
    requiresPractice: true,
    estimatedMinutes: index < 30 ? 35 : 60,
    browserExercise: BrowserExercise(
      kind: id,
      fixture: fixture,
      selector: unit.selector,
      property: unit.property,
      expected: unit.expected,
      action: unit.action,
      width: unit.width,
    ),
  );
}
