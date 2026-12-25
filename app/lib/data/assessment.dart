import 'catalog.dart';
import 'domain_acceptance.dart';

class ProjectCriterion {
  const ProjectCriterion(this.id, this.title, this.expected);
  final String id, title, expected;
}

class CapstoneProject {
  const CapstoneProject({
    required this.id,
    required this.courseId,
    required this.stage,
    required this.title,
    required this.brief,
    required this.criteria,
    required this.moduleCount,
  });
  final String id, courseId, title, brief;
  final int stage, moduleCount;
  final List<ProjectCriterion> criteria;
}

const _sharedCriteria = [
  ProjectCriterion(
    'contract',
    'Contrat et choix de conception',
    'Décrire le besoin, les entrées, les résultats et les hypothèses ; '
        'justifier une alternative avec ses coûts et limites.',
  ),
  ProjectCriterion(
    'production',
    'Production reproductible',
    'Fournir le code ou document de travail, sa version et la procédure '
        'permettant à une autre personne de l’exécuter ou de le simuler.',
  ),
  ProjectCriterion(
    'tests',
    'Cas courant, frontière et échec',
    'Donner les entrées, résultats attendus, résultats observés et commandes '
        'ou procédures pour trois cas distincts ; analyser les écarts.',
  ),
  ProjectCriterion(
    'diagnosis',
    'Diagnostic d’un défaut',
    'Présenter une reproduction, une hypothèse, la cause identifiée et '
        'la vérification avant/après avec un contrôle de non-régression.',
  ),
  ProjectCriterion(
    'defence',
    'Explication et transfert autonome',
    'Expliquer la solution sans lire un modèle, réaliser une variante '
        'et nommer une limite concrète que les preuves ne couvrent pas.',
  ),
];

final capstoneProjects = <CapstoneProject>[
  for (final entry in professionalPrograms.entries)
    for (var stage = 1; stage <= 3; stage++)
      CapstoneProject(
        id: '${entry.key}-milestone-$stage',
        courseId: entry.key,
        stage: stage,
        title:
            '${const ['Prototype', 'Intégration', 'Livraison et soutenance'][stage - 1]} · ${entry.value.project}',
        moduleCount: const [3, 7, 10][stage - 1],
        brief:
            '${entry.value.project}. '
            '${const ['Construis une première version depuis un contrat écrit avec les '
                'trois premiers modules. Délimite une fonction utile et '
                'vérifie-la sur des données différentes de celles du cours.', 'Assemble les sept premiers modules en un résultat utilisable. '
                'Définis leurs interfaces, traite les échecs et conserve '
                'les vérifications du prototype.', 'Livre le projet complet depuis le cahier des charges ci-dessous. '
                'Fais reproduire tes résultats par une autre personne, puis '
                'défends tes choix et réalise une modification imprévue.'][stage - 1]}',
        criteria: [
          ..._sharedCriteria,
          if (stage == 3)
            for (var i = 0; i < domainAcceptance[entry.key]!.length; i++)
              ProjectCriterion(
                'acceptance-$i',
                'Scénario de réception ${i + 1}',
                'Situation : ${domainAcceptance[entry.key]![i].$1}.\n'
                    'Attendu : ${domainAcceptance[entry.key]![i].$2}\n'
                    'Fournis la procédure ou commande, l’observation et la preuve de '
                    'non-régression. Une explication seule ne remplace pas un essai.',
              ),
          for (
            var i = 0;
            i <
                (stage == 1
                    ? 1
                    : stage == 2
                    ? 2
                    : entry.value.requirements.length);
            i++
          )
            ProjectCriterion(
              'subject-$i',
              'Exigence du domaine ${i + 1}',
              entry.value.requirements[i],
            ),
        ],
      ),
];

final capstoneProjectsById = {
  for (final project in capstoneProjects) project.id: project,
};

/// Evidence is written by the learner. Its presence is never an external grade.
class ProjectEvidence {
  ProjectEvidence({Map<String, String>? notes, this.reviewNotes = ''})
    : notes = Map.unmodifiable(notes ?? {});
  final Map<String, String> notes;
  final String reviewNotes;

  factory ProjectEvidence.decode(Map<String, dynamic> value) => ProjectEvidence(
    notes: Map<String, String>.from(value['notes'] as Map? ?? {}),
    reviewNotes: value['reviewNotes'] as String? ?? '',
  );

  Map<String, dynamic> encode() => {'notes': notes, 'reviewNotes': reviewNotes};

  int documentedCount(CapstoneProject project) => project.criteria
      .where((criterion) => notes[criterion.id]?.trim().isNotEmpty ?? false)
      .length;

  bool isDocumented(CapstoneProject project) =>
      documentedCount(project) == project.criteria.length;

  String export(CapstoneProject project) {
    final course = coursesById[project.courseId]!;
    return [
      '# Dossier de projet — ${course.name}',
      '',
      project.title,
      '',
      project.brief,
      '',
      'Environnement : ${professionalPrograms[project.courseId]!.environment}',
      '',
      'Documentation : ${professionalPrograms[project.courseId]!.reference}',
      '',
      for (final criterion in project.criteria) ...[
        '## ${criterion.title}',
        '',
        criterion.expected,
        '',
        notes[criterion.id]?.trim().isNotEmpty == true
            ? notes[criterion.id]!.trim()
            : 'Preuve à compléter.',
        '',
      ],
      '## Retours de revue à vérifier',
      '',
      reviewNotes.trim().isEmpty
          ? 'Aucun retour consigné.'
          : reviewNotes.trim(),
      '',
      'Dossier déclaré par l’apprenant. Les notes et retours consignés ne '
          'constituent pas une correction indépendante ni une certification.',
    ].join('\n');
  }
}
