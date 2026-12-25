import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/progress.dart';
import '../platform/preview_view.dart';
import 'code_runner_panel.dart';
import 'theme.dart';

String exampleSource(String source, String language) {
  if (language != 'Python' ||
      !RegExp(r'^>>> ', multiLine: true).hasMatch(source)) {
    return source;
  }
  // An interactive transcript contains inputs and printed results. Only inputs
  // become editable source; the transcript itself stays unchanged in the reader.
  return source
      .split('\n')
      .where(
        (line) =>
            line.startsWith('>>> ') || line.startsWith('... ') || line == '...',
      )
      .map((line) => line == '...' ? '' : line.substring(4))
      .join('\n');
}

String exampleLanguage(String courseId, String source) {
  if (RegExp(r'^>>> ', multiLine: true).hasMatch(source)) return 'Python';
  if (source.trimLeft().startsWith('<?php')) return 'PHP';
  if (RegExp(
    r'^\s*<(?:!doctype|html|h[1-6]|p|div|form|main|span)\b',
    caseSensitive: false,
  ).hasMatch(source)) {
    return 'HTML';
  }
  if (RegExp(
    r'^\s*(?:\$ )?(?:python[\d.]*|pip[\d.]*|django-admin|npm|npx|node|dotnet|flutter|dart|git|docker|kubectl)\s',
    multiLine: true,
  ).hasMatch(source)) {
    return 'Terminal';
  }
  return const {
        'python': 'Python',
        'django': 'Python',
        'pygame': 'Python',
        'pyspark': 'Python',
        'machine-learning': 'Python',
        'html': 'HTML',
        'css': 'CSS',
        'javascript': 'JavaScript',
        'nodejs': 'JavaScript',
        'typescript': 'TypeScript',
        'react': 'React',
        'php': 'PHP',
        'sqlite': 'SQLite',
        'postgresql': 'PostgreSQL',
        'java': 'Java',
        'csharp': 'C#',
        'aspnet-core': 'C#',
        'go': 'Go',
        'ruby': 'Ruby',
        'kotlin': 'Kotlin',
        'lua': 'Lua',
        'luau': 'Luau',
        'c': 'C',
        'cpp': 'C++',
        'rust': 'Rust',
        'swift': 'Swift',
        'swiftui': 'Swift',
        'dart': 'Dart',
        'flutter': 'Dart',
        'r': 'R',
        'powershell': 'PowerShell',
        'terminal': 'Bash',
        'git': 'Terminal',
        'docker': 'Terminal',
        'kubernetes': 'Terminal',
      }[courseId] ??
      'Texte';
}

class ExampleWorkbench extends StatefulWidget {
  const ExampleWorkbench({
    super.key,
    required this.title,
    required this.studyId,
    required this.initialCode,
    required this.language,
    required this.controller,
    this.courseId = '',
  });
  final String title, studyId, initialCode, language;

  /// The example's course, which can differ from the learner's selected course.
  final String courseId;
  final LearningController controller;
  @override
  State<ExampleWorkbench> createState() => _ExampleWorkbenchState();
}

class _ExampleWorkbenchState extends State<ExampleWorkbench>
    with WidgetsBindingObserver {
  late final initialCode = exampleSource(widget.initialCode, widget.language);
  late final editor = TextEditingController(
    text: widget.controller.data.sourceNotes[widget.studyId] ?? initialCode,
  );
  bool busy = false;
  bool closing = false;
  bool _disposed = false;
  Timer? _autosave;
  Future<bool>? _saving;
  String? _saveError;
  late String _observedText;

  bool get _dirty =>
      editor.text !=
      (widget.controller.data.sourceNotes[widget.studyId] ?? initialCode);

  @override
  void initState() {
    super.initState();
    _observedText = editor.text;
    editor.addListener(_edited);
    WidgetsBinding.instance.addObserver(this);
  }

  void _edited() {
    if (editor.text == _observedText) return;
    _observedText = editor.text;
    _autosave?.cancel();
    setState(() => _saveError = null);
    if (_dirty) {
      _autosave = Timer(const Duration(milliseconds: 650), () {
        unawaited(save());
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      unawaited(save());
    }
  }

  @override
  void dispose() {
    _disposed = true;
    WidgetsBinding.instance.removeObserver(this);
    _autosave?.cancel();
    editor.removeListener(_edited);
    // Normal navigation awaits save(). This also preserves the last revision
    // when an ancestor removes the route, after any already queued disk write.
    if (_dirty) {
      unawaited(
        widget.controller
            .saveManualStudy(widget.studyId, editor.text)
            .catchError((Object _) {}),
      );
    }
    editor.dispose();
    super.dispose();
  }

  Future<bool> save({bool feedback = false}) async {
    _autosave?.cancel();
    if (feedback) FocusScope.of(context).unfocus();
    final saved = await (_saving ??= _persist().whenComplete(
      () => _saving = null,
    ));
    if (!mounted) return saved;
    if (feedback) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            saved
                ? 'Ton essai est enregistré.'
                : 'La sauvegarde a échoué. Réessaie avant de quitter cet écran.',
          ),
        ),
      );
    }
    return saved;
  }

  Future<bool> _persist() async {
    if (!_dirty) return true;
    setState(() {
      busy = true;
      _saveError = null;
    });
    try {
      do {
        final revision = editor.text;
        await widget.controller.saveManualStudy(widget.studyId, revision);
        // Editing stays available while the disk is busy. Drain the most recent
        // revision before resolving a save or allowing the route to close.
      } while (!_disposed && _dirty);
      return true;
    } catch (_) {
      if (!_disposed) {
        _saveError = 'Essai non enregistré. Réessaie avec « Enregistrer ».';
      }
      return false;
    } finally {
      if (!_disposed && mounted) setState(() => busy = false);
    }
  }

  Future<void> close() async {
    if (closing) return;
    FocusScope.of(context).unfocus();
    setState(() => closing = true);
    final saved = await save();
    if (!mounted) return;
    if (!saved) {
      setState(() => closing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'La sauvegarde a échoué. Réessaie avant de quitter cet écran.',
          ),
        ),
      );
      return;
    }
    Navigator.pop(context);
  }

  Future<void> copy() async {
    try {
      await Clipboard.setData(ClipboardData(text: editor.text));
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Code copié.')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Copie indisponible. Sélectionne ton code dans l’éditeur.',
          ),
        ),
      );
    }
  }

  Future<void> reset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reprendre l’exemple de départ ?'),
        content: const Text(
          'Ton code dans ce laboratoire sera remplacé par l’exemple de la lecture.',
        ),
        actionsOverflowButtonSpacing: 12,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Garder mon essai'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reprendre l’exemple'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) editor.text = initialCode;
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) close();
    },
    child: Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Enregistrer et fermer le laboratoire',
          onPressed: closing ? null : close,
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Mon laboratoire'),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: ListView(
            key: const Key('example-workbench'),
            padding: const EdgeInsets.all(20),
            children: [
              SectionTitle(
                widget.title,
                subtitle:
                    'Change une valeur, prédis le résultat et observe ce qui se passe.',
              ),
              Text(
                widget.language,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 16),
              TextField(
                key: const Key('example-code-editor'),
                controller: editor,
                readOnly: closing,
                minLines: 12,
                maxLines: 32,
                maxLength: 100000,
                keyboardType: TextInputType.multiline,
                autocorrect: false,
                enableSuggestions: false,
                smartDashesType: SmartDashesType.disabled,
                smartQuotesType: SmartQuotesType.disabled,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 15,
                  height: 1.6,
                ),
                decoration: const InputDecoration(
                  labelText: 'Mon code',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  OutlinedButton.icon(
                    key: const Key('save-example-code'),
                    onPressed: busy || closing
                        ? null
                        : () => save(feedback: true),
                    icon: const Icon(Icons.save_outlined),
                    label: const Text('Enregistrer'),
                  ),
                  OutlinedButton.icon(
                    onPressed: closing ? null : copy,
                    icon: const Icon(Icons.copy_outlined),
                    label: const Text('Copier'),
                  ),
                  TextButton.icon(
                    onPressed: busy || closing ? null : reset,
                    icon: const Icon(Icons.restart_alt),
                    label: const Text('Recommencer'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Semantics(
                liveRegion: true,
                child: Text(
                  _saveError ??
                      (busy
                          ? 'Enregistrement en cours…'
                          : _dirty
                          ? 'Modifications en attente de sauvegarde automatique…'
                          : 'Aucune modification à enregistrer.'),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: _saveError == null
                        ? null
                        : Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (widget.language == 'HTML' || widget.language == 'CSS') ...[
                Text(
                  'Aperçu de ton essai',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Text(
                  'Aperçu local, sans scripts ni ressources distantes.',
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 340,
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: editor,
                    builder: (_, value, _) => LocalHtmlView(
                      widget.language == 'CSS'
                          ? '<!doctype html><html lang="fr"><head><style>${value.text}</style></head><body><main class="carte"><h1>Mon atelier</h1><p>Mon premier style.</p><button>À toi de jouer</button></main></body></html>'
                          : value.text,
                    ),
                  ),
                ),
              ] else
                CodeRunnerPanel(
                  controller: editor,
                  language: widget.language,
                  courseId: widget.courseId,
                  enabled: !closing,
                  showCopyAction: false,
                ),
              const SizedBox(height: 24),
              const Text(
                'Essaie aussi une autre valeur. Qu’est-ce qui change ? Qu’est-ce qui reste identique ?',
                style: TextStyle(color: muted),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
