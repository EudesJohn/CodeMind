part of 'catalog.dart';

/// A module is one authored subject and one main lesson. Historical practice
/// variants remain addressable as optional activities, outside progression.
class ProfessionalModule {
  const ProfessionalModule(
    this.title,
    this.principle,
    this.example,
    this.assignment,
    this.pitfall, {
    this.documentTopics = const [],
    this.sections = const [],
    this.questions = const [],
  });
  final String title, principle, example, assignment, pitfall;
  final List<String> documentTopics;
  final List<LessonSection> sections;
  final List<QuizQuestion> questions;
}

class ProfessionalProgram {
  const ProfessionalProgram({
    required this.prerequisites,
    required this.environment,
    required this.reference,
    required this.project,
    required this.requirements,
    required this.modules,
  });
  final List<String> prerequisites;
  final String environment, reference, project;
  final List<String> requirements;
  final List<ProfessionalModule> modules;
}

const _activityStages = <({String title, String task, String proof})>[
  (
    title: 'Définir le contrat',
    task:
        'Décris le problème avant de modifier l’exemple. Nomme les entrées, '
        'les résultats, les unités ou types, les hypothèses et les erreurs '
        'possibles. Distingue une garantie de l’outil d’une règle du projet.',
    proof: 'Un contrat précis avec un exemple accepté et un exemple refusé.',
  ),
  (
    title: 'Lire et expliquer l’exemple',
    task:
        'Annote chaque ligne utile de l’exemple. Prédis le résultat avant '
        'exécution ou simulation, relève les valeurs intermédiaires, puis '
        'compare ta prédiction au résultat observé dans le bon environnement.',
    proof:
        'Une trace commentée et la différence éventuelle entre prévision et observation.',
  ),
  (
    title: 'Reconstruire sans copier',
    task:
        'Ferme l’exemple et reconstruis son comportement depuis le contrat. '
        'Change les données pour éviter de mémoriser un résultat. Exécute ou '
        'simule ta production et explique les éléments que tu as dû rechercher.',
    proof:
        'Une production personnelle et deux essais avec des données différentes.',
  ),
  (
    title: 'Explorer une frontière',
    task:
        'Choisis une frontière réelle du contrat : collection vide, valeur '
        'limite, dimension minimale, absence de ressource ou début de cycle. '
        'Définis le résultat attendu et vérifie les cas juste avant, sur et '
        'après cette frontière lorsque cela a un sens.',
    proof:
        'Une frontière justifiée, trois observations et leur interprétation.',
  ),
  (
    title: 'Traiter un échec',
    task:
        'Provoque une entrée invalide ou une dépendance indisponible dans un '
        'environnement d’essai. Décris comment détecter l’échec, informer '
        'l’utilisateur et préserver les données. Explique ce qui doit être '
        'refusé, corrigé ou propagé.',
    proof:
        'Un échec reproduit, un traitement explicite et un nouvel essai après correction.',
  ),
  (
    title: 'Diagnostiquer un défaut',
    task:
        'Construis un petit contre-exemple à partir du piège présenté. '
        'Rédige une hypothèse, réduis la reproduction, change une seule cause '
        'et vérifie le comportement corrigé. Garde un test ou une procédure '
        'qui détecterait le retour du défaut.',
    proof:
        'Une reproduction avant/après et une preuve que la correction vise la cause.',
  ),
  (
    title: 'Réaliser une variante',
    task:
        'Réalise la consigne autonome du module sans suivre l’exemple ligne '
        'par ligne. Écris d’abord les critères de réussite, puis découpe '
        'le travail. Compare au moins deux choix de conception et justifie '
        'celui que tu retiens.',
    proof:
        'La variante exécutée ou simulée, ses critères et un compromis expliqué.',
  ),
  (
    title: 'Construire les vérifications',
    task:
        'Prépare une vérification reproductible pour un cas courant, un '
        'cas limite et un échec. Écris les résultats attendus avant les essais. '
        'Utilise un test automatisé lorsque l’environnement le permet, '
        'sinon une procédure détaillée et des mesures traçables.',
    proof:
        'Trois cas avec attendu, obtenu, environnement et commande ou procédure.',
  ),
  (
    title: 'Intégrer au projet',
    task:
        'Réutilise la notion dans le projet du parcours. Définis son interface '
        'avec un autre module, vérifie les hypothèses de chaque côté et '
        'documente une panne possible. Vérifie ensuite que les fonctionnalités '
        'déjà présentes fonctionnent toujours.',
    proof: 'Une intégration démontrable et une vérification de non-régression.',
  ),
  (
    title: 'Soutenir et consolider',
    task:
        'Présente ta solution comme dans une revue : besoin, fonctionnement, '
        'preuves, coût et limites. Refais une petite variante le lendemain '
        'sans consulter ta production. Note ce qui reste fragile et le '
        'prochain exercice qui permettrait de le vérifier.',
    proof:
        'Une explication autonome, une alternative et une limite concrète à examiner.',
  ),
];

final professionalPrograms =
    <String, ProfessionalProgram>{
      ..._webPrograms,
      ..._languagePrograms,
      ..._systemPrograms,
      ..._mobilePrograms,
      ..._dataPrograms,
      ..._operationsPrograms,
      ..._sciencePrograms,
      for (final (id, reference, chapters) in [
        ('python', 'https://docs.python.org/3/', _pythonChapters),
        (
          'javascript',
          'https://developer.mozilla.org/fr/docs/Web/JavaScript',
          _javascriptChapters,
        ),
        (
          'typescript',
          'https://www.typescriptlang.org/docs/',
          _typescriptChapters,
        ),
      ])
        id: ProfessionalProgram(
          prerequisites: [],
          environment: id == 'python'
              ? 'Python 3, environnement virtuel isolé, unittest et un dépôt Git. '
                    'Exécute les exemples avec la version indiquée dans ton README.'
              : id == 'typescript'
              ? 'Node.js LTS, TypeScript en mode strict, noUncheckedIndexedAccess '
                    'et exactOptionalPropertyTypes ; navigateur pour les modules DOM.'
              : 'Node.js LTS, navigateur récent et outils de développement ; '
                    'sépare explicitement les API du navigateur et celles de Node.',
          reference: reference,
          project: 'Gestionnaire de commandes et de stocks',
          requirements: [
            'Valider les commandes, quantités, identifiants et transitions d’état sans perdre une erreur.',
            'Persister et relire des données versionnées, avec un traitement explicite des fichiers invalides.',
            'Tester les frontières, les doublons, les erreurs d’entrée-sortie et les accès concurrents applicables.',
            'Fournir une interface utilisable, une installation reproductible et un dossier de décisions techniques.',
          ],
          modules: [
            for (final (title, workshops) in chapters)
              ProfessionalModule(
                title,
                workshops.first.concept,
                workshops.first.solution,
                workshops.last.transfer,
                workshops.first.pitfall,
                documentTopics: {
                  ..._lessonReferences[workshops.first.id]!,
                  ..._lessonReferences[workshops.last.id]!,
                }.toList(growable: false),
              ),
          ],
        ),
    }.map(
      (courseId, program) =>
          MapEntry(courseId, _withAccelerationProgramEdits(courseId, program)),
    );

final professionalStudyCourseIds = professionalPrograms.keys
    .where((id) => !const {'python', 'javascript', 'typescript'}.contains(id))
    .toSet();

List<Lesson> _legacyLessons(String id) {
  final course = baseCourses.firstWhere((course) => course.id == id);
  final introductions = [...course.lessons, ...?discoveryExtensions[id]];
  return [
    for (final lesson in introductions)
      if (_lessonReferences[lesson.id] case final topics?)
        _copyAccelerationLesson(lesson, documentTopics: topics)
      else
        lesson,
  ];
}

// Put historical introductions beside the subject they introduce. Keeping all
// of them at the front exposed forms, state and indexes before earlier chapters.
const _introductionPositions = <String, int>{
  'html-title': 0,
  'html-lists': 13,
  'html-links': 20,
  'html-images': 30,
  'html-semantic': 40,
  'html-form': 50,
  'css-rule': 0,
  'css-box': 10,
  'css-flex': 30,
  'java-types': 0,
  'java-methods': 10,
  'java-equality': 20,
  'flutter-widget': 0,
  'flutter-layout': 10,
  'flutter-list': 10,
  'flutter-state': 20,
  'flutter-input': 30,
  'flutter-capstone': 100,
  'pg-schema': 0,
  'pg-leftjoin': 10,
  'pg-aggregate': 20,
  'pg-transaction': 30,
  'pg-index': 50,
  'pg-capstone': 100,
};

List<Lesson> _sequencedProgram(String id, ProfessionalProgram program) {
  final introductions = _legacyLessons(id);
  final activities = _professionalActivities(id, program);
  return [
    for (var position = 0; position <= activities.length; position++) ...[
      for (final lesson in introductions)
        if ((_introductionPositions[lesson.id] ?? 0) == position) lesson,
      if (position < activities.length) activities[position],
    ],
  ];
}

List<Lesson> _professionalActivities(String id, ProfessionalProgram program) =>
    browserWorkshops.containsKey(id)
    ? _browserLessons(id, program, browserWorkshops[id]!)
    : [
        for (
          var moduleIndex = 0;
          moduleIndex < program.modules.length;
          moduleIndex++
        )
          for (
            var stageIndex = 0;
            stageIndex < _activityStages.length;
            stageIndex++
          )
            _professionalActivity(id, program, moduleIndex, stageIndex),
      ];

Lesson _professionalActivity(
  String courseId,
  ProfessionalProgram program,
  int moduleIndex,
  int stageIndex,
) {
  final module = program.modules[moduleIndex];
  final stage = _activityStages[stageIndex];
  final supplementary = stageIndex > 0;
  final chapter =
      '${(moduleIndex + 1).toString().padLeft(2, '0')} · ${module.title}';
  final correct = (moduleIndex + stageIndex) % 3;
  List<String> choices(String good, String bad, String other, int offset) {
    final options = [bad, other];
    options.insert((correct + offset) % 3, good);
    return options;
  }

  return Lesson.quiz(
    '$courseId-pro-${moduleIndex + 1}-${stageIndex + 1}',
    supplementary ? '${module.title} · ${stage.title}' : module.title,
    '${module.principle}\n\n${supplementary ? stage.task : module.assignment}',
    module.example,
    module.questions.isEmpty
        ? 'Quelle règle guide ce module « ${module.title} » ?'
        : module.questions.first.prompt,
    module.questions.isEmpty
        ? choices(
            module.principle,
            'Le même résultat convient à toutes les entrées et tous les environnements.',
            'Un exemple qui fonctionne une fois suffit pour garantir tous les usages.',
            0,
          )
        : module.questions.first.answers,
    module.questions.isEmpty ? correct : module.questions.first.correct,
    module.questions.isEmpty
        ? '${module.principle}\nLe résultat doit être confronté au contrat et aux observations.'
        : module.questions.first.explanation,
    chapter: chapter,
    documentTopics: module.documentTopics,
    supplementaryPractice: supplementary,
    objectives: supplementary
        ? [stage.title, module.assignment, stage.proof]
        : [
            'Comprendre et appliquer la notion : ${module.title}.',
            module.assignment,
            'Consigner une production et ses essais dans un seul carnet.',
          ],
    sections: [
      LessonSection('Notion et contrat', module.principle),
      ...module.sections,
      LessonSection('Piège à diagnostiquer', module.pitfall),
      LessonSection('Travail autonome du module', module.assignment),
      if (supplementary)
        LessonSection('Preuve attendue pour cette activité', stage.proof)
      else
        const LessonSection(
          'Un carnet pour cette notion',
          'Dans Pratique, choisis les manipulations utiles à ta production : '
              'lecture, reconstruction, cas limite, diagnostic ou intégration. '
              'Leurs sous-étapes partagent ce carnet et une seule validation '
              'de leçon. Tu peux approfondir une manipulation séparément '
              'dans la pratique complémentaire du programme.',
        ),
      LessonSection('Environnement de travail', program.environment),
    ],
    additionalQuestions: module.questions.isNotEmpty
        ? module.questions.skip(1).toList(growable: false)
        : [
            QuizQuestion(
              'Quel risque faut-il examiner dans ce module ?',
              choices(
                module.pitfall,
                'Une donnée externe devient fiable dès qu’elle a un nom de variable.',
                'Le format d’affichage prouve à lui seul la validité du résultat.',
                1,
              ),
              (correct + 1) % 3,
              '${module.pitfall}\nConstruis une reproduction avant de choisir une correction.',
            ),
            QuizQuestion(
              supplementary
                  ? 'Quelle production est attendue pour « ${stage.title} » ?'
                  : 'Quelle réalisation met en pratique « ${module.title} » ?',
              choices(
                supplementary ? stage.proof : module.assignment,
                'Une copie de l’exemple sans exécution ni explication.',
                'Seulement le nombre de points gagné dans le parcours.',
                2,
              ),
              (correct + 2) % 3,
              supplementary
                  ? '${stage.proof}\n${stage.task}'
                  : '${module.assignment}\nVérifie ta production avec des essais et explique ses limites.',
            ),
          ],
    independentPractice:
        '${supplementary ? stage.task : 'Réalise la consigne du module et conserve ta production, tes essais et tes explications dans ce carnet.'}\n\n'
        'Sujet : ${module.title}. ${module.assignment}\n\n'
        'Projet de fil rouge : ${program.project}.\n\n'
        '${supplementary ? 'À consigner : ${stage.proof}\n\n' : _moduleNotebookSteps()}'
        'Garde la commande ou procédure, la version des outils, les résultats '
        'et les limites. Une note enregistrée constitue une déclaration de '
        'travail ; elle ne vaut pas correction de la production.',
    requiresPractice: true,
    estimatedMinutes: !supplementary
        ? 60
        : stageIndex == 6 || stageIndex == 8
        ? 90
        : 35,
  );
}

String _moduleNotebookSteps() =>
    'Sous-étapes du carnet : choisis celles qui aident à comprendre ou à '
    'vérifier ta production, puis reviens aux autres selon tes besoins.\n\n'
    '${[for (var index = 0; index < _activityStages.length; index++) '${index + 1}. ${_activityStages[index].title}\n'
          '${_activityStages[index].task}\n'
          'À consigner : ${_activityStages[index].proof}'].join('\n\n')}\n\n';
