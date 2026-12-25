import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../platform/services.dart' as platform;
import 'catalog.dart';
import 'learning_paths.dart';
import 'assessment.dart';

abstract interface class ProgressStorage {
  Future<String?> read();
  Future<void> write(String value);
}

abstract final class BackupFiles {
  static Future<bool> export(String source) => platform.exportBackup(source);
  static Future<String?> pick() => platform.pickBackup();
}

class DeviceStorage implements ProgressStorage {
  @override
  Future<String?> read() => platform.readProgress();
  @override
  Future<void> write(String value) => platform.writeProgress(value);
}

String dayKey(DateTime date) =>
    '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

class ProgressData {
  ProgressData({
    this.course = 'html',
    this.path,
    this.accent = 0xFF26AFE4,
    this.xp = 0,
    Set<String>? completed,
    Set<String>? mistakes,
    Set<String>? activeDays,
    Set<String>? cards,
    Map<String, String>? drafts,
    Map<String, String>? projects,
    Map<String, List<String>>? daily,
    Map<String, ProjectEvidence>? portfolios,
    Set<String>? documentReads,
    Set<String>? sourceBookmarks,
    Map<String, String>? sourceNotes,
  }) : completed = completed ?? {},
       mistakes = mistakes ?? {},
       activeDays = activeDays ?? {},
       cards = cards ?? {},
       drafts = drafts ?? {},
       projects = projects ?? {},
       daily = daily ?? {},
       portfolios = portfolios ?? {},
       documentReads = documentReads ?? {},
       sourceBookmarks = sourceBookmarks ?? {},
       sourceNotes = sourceNotes ?? {};
  String course;
  String? path;
  int accent, xp;
  final Set<String> completed, mistakes, activeDays, cards;
  final Map<String, String> drafts, projects;
  final Map<String, List<String>> daily;
  final Map<String, ProjectEvidence> portfolios;
  final Set<String> documentReads, sourceBookmarks;
  final Map<String, String> sourceNotes;

  factory ProgressData.decode(String? source) {
    if (source == null) return ProgressData();
    final data = jsonDecode(source) as Map<String, dynamic>;
    if (data['version'] != 1) {
      throw const FormatException('Version de sauvegarde non prise en charge.');
    }
    Set<String> strings(String key) =>
        Set<String>.from(data[key] as List? ?? []);
    return ProgressData(
      course: data['course'] as String? ?? 'html',
      path: data['path'] as String?,
      accent: data['accent'] as int? ?? 0xFF26AFE4,
      xp: data['xp'] as int? ?? 0,
      completed: strings('completed'),
      mistakes: strings('mistakes'),
      activeDays: strings('activeDays'),
      cards: strings('cards'),
      documentReads: strings('documentReads'),
      sourceBookmarks: strings('sourceBookmarks'),
      sourceNotes: Map<String, String>.from(data['sourceNotes'] as Map? ?? {}),
      drafts: Map<String, String>.from(data['drafts'] as Map? ?? {}),
      projects: Map<String, String>.from(data['projects'] as Map? ?? {}),
      daily: (data['daily'] as Map<String, dynamic>? ?? {}).map(
        (key, value) => MapEntry(key, List<String>.from(value as List)),
      ),
      portfolios: (data['portfolios'] as Map<String, dynamic>? ?? {}).map(
        (key, value) => MapEntry(
          key,
          ProjectEvidence.decode(value as Map<String, dynamic>),
        ),
      ),
    );
  }

  String encode() => jsonEncode({
    'version': 1,
    'course': course,
    'path': path,
    'accent': accent,
    'xp': xp,
    'completed': completed.toList(),
    'mistakes': mistakes.toList(),
    'activeDays': activeDays.toList(),
    'cards': cards.toList(),
    'documentReads': documentReads.toList(),
    'sourceBookmarks': sourceBookmarks.toList(),
    'sourceNotes': sourceNotes,
    'drafts': drafts,
    'projects': projects,
    'daily': daily,
    'portfolios': portfolios.map((key, value) => MapEntry(key, value.encode())),
  });
}

class LearningController extends ChangeNotifier {
  LearningController(this.storage, {DateTime Function()? clock})
    : clock = clock ?? DateTime.now;
  final ProgressStorage storage;
  final DateTime Function() clock;
  ProgressData data = ProgressData();
  Future<void> _queue = Future<void>.value();

  Future<void> load() async {
    data = ProgressData.decode(await storage.read());
    notifyListeners();
  }

  Course get course => courses.firstWhere(
    (course) => course.id == data.course,
    orElse: () => courses.first,
  );
  LearningPath? get learningPath => pathsById[data.path];
  int get learningLessonCount =>
      courses.fold(0, (count, course) => count + course.learningLessons.length);
  int get completedLearningLessonCount => courses.fold(
    0,
    (count, course) =>
        count + course.completedLearningLessonCount(data.completed),
  );
  ({Course course, Lesson lesson})? nextLessonAfter(String id) {
    final owner = courses
        .where((item) => item.lessons.any((lesson) => lesson.id == id))
        .firstOrNull;
    if (owner == null) return null;
    final path = learningPath;
    final sequence = path != null && path.courseIds.contains(owner.id)
        ? path.courses
        : [owner];
    final lessons = [
      for (final item in sequence)
        for (final lesson in item.learningLessons)
          (course: item, lesson: lesson),
    ];
    // Resume from the beginning of the sequence, including newly added basics
    // in existing saves, even when the learner opened a later lesson manually.
    for (final item in lessons) {
      if (!data.completed.contains(item.lesson.id)) return item;
    }
    return null;
  }

  String get today => dayKey(clock());
  int get todayCount => data.daily[today]?.length ?? 0;
  int get streak {
    var date = DateUtilsLocal.dateOnly(clock());
    if (!data.activeDays.contains(dayKey(date))) {
      date = DateTime(date.year, date.month, date.day - 1);
    }
    var count = 0;
    while (data.activeDays.contains(dayKey(date))) {
      count++;
      date = DateTime(date.year, date.month, date.day - 1);
    }
    return count;
  }

  // Serialize writes and publish state only after Android confirms persistence.
  Future<void> change(void Function(ProgressData next) update) {
    final operation = _queue.then((_) async {
      final next = ProgressData.decode(data.encode());
      update(next);
      await storage.write(next.encode());
      data = next;
      notifyListeners();
    });
    _queue = operation.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return operation;
  }

  Future<void> selectCourse(String id, {String? pathId}) => change((next) {
    if (!coursesById.containsKey(id)) throw ArgumentError('Cours inconnu');
    if (pathId != null &&
        !(pathsById[pathId]?.courseIds.contains(id) ?? false)) {
      throw ArgumentError('Cours absent du parcours');
    }
    next.course = id;
    next.path = pathId;
  });
  Future<void> selectPath(String id) => change((next) {
    final path = pathsById[id];
    if (path == null) throw ArgumentError('Parcours inconnu');
    next.path = id;
    next.course = path.courses
        .firstWhere(
          (course) => course.nextLearningLesson(next.completed) != null,
          orElse: () => path.courses.first,
        )
        .id;
  });
  Future<void> selectAccent(int value) => change((next) => next.accent = value);
  Future<void> draft(String id, String code) =>
      change((next) => next.drafts[id] = code);
  Future<void> reveal(String id) => change((next) => next.cards.add(id));
  Future<void> project(String name, String code) =>
      change((next) => next.projects[name] = code);
  Future<void> removeProject(String name) =>
      change((next) => next.projects.remove(name));

  Future<void> markDocumentRead(String id, bool read) => change((next) {
    if (id.isEmpty || id.length > 256) throw ArgumentError('Document inconnu');
    if (read) {
      next.documentReads.add(id);
    } else {
      next.documentReads.remove(id);
    }
  });
  Future<void> saveManualStudy(String id, String note, {bool read = false}) =>
      change((next) {
        if (id.isEmpty || id.length > 256 || note.length > 100000) {
          throw ArgumentError('Carnet de lecture invalide');
        }
        next.sourceNotes[id] = note;
        if (read) next.documentReads.add(id);
      });
  Future<void> bookmarkSource(String id, bool saved) => change((next) {
    if (id.isEmpty || id.length > 256) throw ArgumentError('Source inconnue');
    if (saved) {
      next.sourceBookmarks.add(id);
    } else {
      next.sourceBookmarks.remove(id);
    }
  });
  Future<void> noteSource(String id, String note) => change((next) {
    if (id.isEmpty || id.length > 256 || note.length > 100000) {
      throw ArgumentError('Note documentaire invalide');
    }
    next.sourceNotes[id] = note;
  });

  /// Merge into a cloned state; persist before publishing, retaining local work
  /// on collisions. Importing a record never awards an assessment verdict.
  Future<void> mergeBackup(String source) {
    final imported = ProgressData.decode(source);
    if (imported.xp < 0) throw const FormatException('XP invalides.');
    return change((next) {
      next.completed.addAll(imported.completed);
      next.mistakes.addAll(imported.mistakes);
      next.mistakes.removeAll(next.completed);
      next.activeDays.addAll(imported.activeDays);
      next.cards.addAll(imported.cards);
      next.documentReads.addAll(imported.documentReads);
      next.sourceBookmarks.addAll(imported.sourceBookmarks);
      for (final entry in imported.sourceNotes.entries) {
        if ((next.sourceNotes[entry.key] ?? '').trim().isEmpty) {
          next.sourceNotes[entry.key] = entry.value;
        }
      }
      for (final entry in imported.drafts.entries) {
        if ((next.drafts[entry.key] ?? '').trim().isEmpty) {
          next.drafts[entry.key] = entry.value;
        }
      }
      for (final entry in imported.projects.entries) {
        var name = entry.key;
        var suffix = 1;
        while (next.projects.containsKey(name) &&
            next.projects[name] != entry.value) {
          name = '${entry.key} (restauré $suffix)';
          suffix++;
        }
        next.projects[name] = entry.value;
      }
      for (final entry in imported.portfolios.entries) {
        final local = next.portfolios[entry.key];
        final notes = {...entry.value.notes};
        if (local != null) {
          for (final note in local.notes.entries) {
            if (note.value.trim().isNotEmpty) notes[note.key] = note.value;
          }
        }
        final reviews = {
          ...?(local?.reviewNotes
              .split('\n\n')
              .map((text) => text.trim())
              .where((text) => text.isNotEmpty)),
          ...entry.value.reviewNotes
              .split('\n\n')
              .map((text) => text.trim())
              .where((text) => text.isNotEmpty),
        };
        next.portfolios[entry.key] = ProjectEvidence(
          notes: notes,
          reviewNotes: reviews.join('\n\n'),
        );
      }
      for (final entry in imported.daily.entries) {
        next.daily[entry.key] = {
          ...?next.daily[entry.key],
          ...entry.value,
        }.toList();
      }
      next.xp = next.xp > imported.xp ? next.xp : imported.xp;
    });
  }

  Future<void> wrong(String id) => change((next) => next.mistakes.add(id));
  Future<void> saveProjectEvidence(String id, ProjectEvidence evidence) =>
      change((next) {
        final project = capstoneProjectsById[id];
        if (project == null) throw ArgumentError('Projet inconnu');
        final allowed = project.criteria
            .map((criterion) => criterion.id)
            .toSet();
        if (evidence.notes.keys.any((key) => !allowed.contains(key))) {
          throw ArgumentError('Critère inconnu');
        }
        next.portfolios[id] = evidence;
      });
  Future<void> complete(String id) => change((next) {
    final lesson = lessonsById[id];
    if (lesson == null) throw ArgumentError('Leçon inconnue');
    if (lesson.requiresPractice &&
        (next.drafts['$id:practice'] ?? '').trim().isEmpty) {
      throw StateError(
        'Enregistre ton travail de pratique avant de terminer cette activité.',
      );
    }
    final added = next.completed.add(id);
    if (lesson.reading != null) return;
    if (added) next.xp += 20;
    next.mistakes.remove(id);
    next.activeDays.add(today);
    final solved = next.daily.putIfAbsent(today, () => []);
    if (!solved.contains(id)) solved.add(id);
  });
}

abstract final class DateUtilsLocal {
  static DateTime dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);
}
