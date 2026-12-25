import 'package:code_libre/data/assessment.dart';
import 'package:code_libre/data/catalog.dart';
import 'package:code_libre/data/progress.dart';
import 'package:code_libre/data/domain_acceptance.dart';
import 'package:flutter_test/flutter_test.dart';
import 'progress_test.dart' show MemoryStorage;

void main() {
  test('every course has three concrete final acceptance scenarios', () {
    expect(domainAcceptance.keys.toSet(), coursesById.keys.toSet());
    expect(domainAcceptance.values.every((cases) => cases.length == 3), isTrue);
  });
  test(
    'every domain has three progressive projects with verifiable criteria',
    () {
      expect(capstoneProjects, hasLength(courses.length * 3));
      expect(capstoneProjectsById.length, capstoneProjects.length);
      for (final course in courses) {
        final projects = capstoneProjects
            .where((p) => p.courseId == course.id)
            .toList();
        expect(projects.map((p) => p.moduleCount), [3, 7, 10]);
        expect(projects.map((p) => p.stage), [1, 2, 3]);
        expect(
          projects.last.criteria.length,
          greaterThan(projects.first.criteria.length),
        );
        for (final project in projects) {
          expect(
            project.criteria.map((c) => c.id).toSet().length,
            project.criteria.length,
          );
          expect(
            project.brief,
            contains(professionalPrograms[course.id]!.project),
          );
          expect(
            project.criteria.map((c) => c.id),
            containsAll(['tests', 'diagnosis', 'defence']),
          );
        }
      }
    },
  );

  test(
    'evidence persists alongside legacy progress without awarding competence or XP',
    () async {
      final storage = MemoryStorage()
        ..value =
            '{"version":1,"completed":["html-title"],"xp":20,"drafts":{"html-title":"ancien brouillon"}}';
      final controller = LearningController(storage);
      await controller.load();
      final project = capstoneProjectsById['react-milestone-3']!;
      final notes = {
        for (final criterion in project.criteria)
          criterion.id:
              'Preuve ${criterion.id} : code et commande avec attendu et obtenu.',
      };
      final evidence = ProjectEvidence(
        notes: notes,
        reviewNotes: 'Relecture à refaire : tester une réponse obsolète.',
      );
      await Future.wait([
        controller.saveProjectEvidence(project.id, evidence),
        controller.draft('react-pro-1-1:practice', 'Brouillon autonome'),
      ]);
      notes['tests'] = 'Modification externe après sauvegarde';
      final restarted = LearningController(storage);
      await restarted.load();
      final actual = restarted.data.portfolios[project.id]!;
      expect(actual.notes['tests'], contains('Preuve tests'));
      expect(actual.isDocumented(project), isTrue);
      expect(restarted.data.xp, 20);
      expect(restarted.data.completed, {'html-title'});
      expect(restarted.data.drafts['html-title'], 'ancien brouillon');
      expect(
        restarted.data.drafts['react-pro-1-1:practice'],
        'Brouillon autonome',
      );
      expect(
        actual.export(project),
        contains('ne constituent pas une correction indépendante'),
      );
      expect(actual.export(project), contains(actual.reviewNotes));
      for (final criterion in project.criteria) {
        expect(actual.export(project), contains(criterion.expected));
        expect(actual.export(project), contains(actual.notes[criterion.id]!));
      }
    },
  );

  test(
    'failed and invalid portfolio writes preserve the last saved production',
    () async {
      final storage = MemoryStorage();
      final controller = LearningController(storage);
      const id = 'html-milestone-1';
      await controller.saveProjectEvidence(
        id,
        ProjectEvidence(notes: {'tests': 'Version conservée'}),
      );
      storage.failNext = true;
      await expectLater(
        controller.saveProjectEvidence(
          id,
          ProjectEvidence(notes: {'tests': 'Nouvelle version'}),
        ),
        throwsStateError,
      );
      expect(
        controller.data.portfolios[id]!.notes['tests'],
        'Version conservée',
      );
      await expectLater(
        controller.saveProjectEvidence('absent', ProjectEvidence()),
        throwsArgumentError,
      );
      await expectLater(
        controller.saveProjectEvidence(
          id,
          ProjectEvidence(notes: {'invented': 'x'}),
        ),
        throwsArgumentError,
      );
      expect(
        ProjectEvidence(
          notes: {'tests': '  '},
        ).documentedCount(capstoneProjectsById[id]!),
        0,
      );
      await controller.saveProjectEvidence(
        id,
        ProjectEvidence(notes: {'tests': 'Après reprise'}),
      );
      final restarted = LearningController(storage);
      await restarted.load();
      expect(restarted.data.portfolios[id]!.notes['tests'], 'Après reprise');
    },
  );
}
