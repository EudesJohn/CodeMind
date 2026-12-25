import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/lesson_projects.dart';
import '../platform/project_export.dart';

class LessonProjectButton extends StatefulWidget {
  const LessonProjectButton({
    super.key,
    required this.lessonId,
    this.asBottomBar = false,
    this.bundle,
    this.exporter,
  });

  final String lessonId;
  final bool asBottomBar;
  final AssetBundle? bundle;
  final ProjectExporter? exporter;

  @override
  State<LessonProjectButton> createState() => _LessonProjectButtonState();
}

class _LessonProjectButtonState extends State<LessonProjectButton> {
  late Future<LessonProjects> _index;
  bool _busy = false;
  String? _message;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _index = _loadIndex();
  }

  Future<LessonProjects> _loadIndex() async => LessonProjects.decode(
    await (widget.bundle ?? rootBundle).loadString(LessonProjects.indexAsset),
  );

  @override
  void didUpdateWidget(LessonProjectButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.bundle != widget.bundle) _index = _loadIndex();
    if (oldWidget.lessonId != widget.lessonId ||
        oldWidget.bundle != widget.bundle) {
      _message = null;
      _failed = false;
    }
  }

  Future<LessonProject?> _choose(List<LessonProject> projects) async {
    if (projects.length == 1) return projects.single;
    return showDialog<LessonProject>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: const Text('Quel projet exporter ?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final project in projects)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, project),
                  child: Text(project.title, textAlign: TextAlign.center),
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ANNULER'),
          ),
        ],
      ),
    );
  }

  Future<void> _export(List<LessonProject> projects) async {
    if (_busy) return;
    final lessonId = widget.lessonId;
    final bundle = widget.bundle ?? rootBundle;
    final exporter = widget.exporter ?? exportProjectZip;
    setState(() {
      _busy = true;
      _message = null;
      _failed = false;
    });
    try {
      final project = await _choose(projects);
      if (!mounted || widget.lessonId != lessonId) return;
      if (project == null) {
        setState(() => _message = 'Export annulé.');
        return;
      }
      final bytes = project.verifiedBytes(await bundle.load(project.asset));
      if (!mounted || widget.lessonId != lessonId) return;
      final result = await exporter(bytes, project.fileName);
      if (!mounted || widget.lessonId != lessonId) return;
      setState(() {
        _message = switch (result) {
          ProjectExportResult.saved =>
            'Projet écrit dans le fichier ZIP choisi.',
          ProjectExportResult.cancelled => 'Export annulé.',
          ProjectExportResult.downloadStarted =>
            'Téléchargement du ZIP lancé. Retrouve-le dans les téléchargements de ton navigateur.',
        };
      });
    } on FormatException {
      _showError(
        lessonId,
        'Les fichiers du projet sont incomplets ou endommagés. L’export n’a pas été lancé.',
      );
    } on PlatformException catch (error) {
      _showError(
        lessonId,
        error.code == 'BUSY'
            ? 'Un export est déjà en cours. Réessaie quand il sera terminé.'
            : 'Impossible d’exporter le projet. Réessaie en choisissant un autre emplacement.',
      );
    } catch (_) {
      _showError(
        lessonId,
        'Impossible d’exporter les fichiers du projet. Réessaie.',
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _showError(String lessonId, String message) {
    if (!mounted || widget.lessonId != lessonId) return;
    setState(() {
      _message = message;
      _failed = true;
    });
  }

  Widget _layout(Widget child) => widget.asBottomBar
      ? Material(
          child: SafeArea(
            top: false,
            child: Padding(padding: const EdgeInsets.all(16), child: child),
          ),
        )
      : Padding(padding: const EdgeInsets.only(top: 16), child: child);

  @override
  Widget build(BuildContext context) => FutureBuilder<LessonProjects>(
    future: _index,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return _layout(
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Les fichiers du projet sont indisponibles.',
                key: Key('lesson-project-index-error'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => setState(() => _index = _loadIndex()),
                child: const Text('RÉESSAYER'),
              ),
            ],
          ),
        );
      }
      final projects = snapshot.data?.forLesson(widget.lessonId);
      if (projects == null || projects.isEmpty) return const SizedBox.shrink();
      return _layout(
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            OutlinedButton.icon(
              key: const Key('export-lesson-project'),
              onPressed: _busy ? null : () => _export(projects),
              icon: const Icon(Icons.download_outlined),
              label: Text(
                _busy ? 'Export en cours…' : 'Exporter les fichiers du projet',
                textAlign: TextAlign.center,
              ),
            ),
            if (_message != null) ...[
              const SizedBox(height: 12),
              Semantics(
                liveRegion: true,
                child: Text(
                  _message!,
                  key: const Key('lesson-project-feedback'),
                  style: _failed
                      ? TextStyle(color: Theme.of(context).colorScheme.error)
                      : null,
                ),
              ),
            ],
          ],
        ),
      );
    },
  );
}
