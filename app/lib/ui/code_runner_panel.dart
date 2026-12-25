import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/example_environment.dart';
import '../platform/code_runner.dart';

/// Executes the controller's current text locally; it never grades the exercise.
class CodeRunnerPanel extends StatefulWidget {
  const CodeRunnerPanel({
    super.key,
    required this.controller,
    required this.language,
    this.courseId = '',
    this.enabled = true,
    this.showCopyAction = true,
    this.onResult,
  });

  final TextEditingController controller;
  final String language;

  /// Resolves ambiguous SQL and framework-specific examples without changing IDs.
  final String courseId;
  final bool enabled;

  /// Disable when the surrounding editor already provides its own copy action.
  final bool showCopyAction;

  /// Receives the real execution result for the current, unchanged source.
  /// It does not indicate that an exercise's expected behavior has been met.
  final ValueChanged<CodeRunResult>? onResult;

  @override
  State<CodeRunnerPanel> createState() => _CodeRunnerPanelState();
}

class _CodeRunnerPanelState extends State<CodeRunnerPanel> {
  final CodeRunner _runner = createCodeRunner();
  CodeRunResult? _result;
  CodeRunnerPhase? _phase;
  int _generation = 0;
  String _lastText = '';

  bool get _busy => _phase != null;

  CodeRunnerCapability get _capability {
    final environment = ExampleEnvironment.classify(
      language: widget.language,
      source: widget.controller.text,
      courseId: widget.courseId,
    );
    final language = environment.executionLanguage;
    return language == null
        ? CodeRunnerCapability(
            supported: false,
            language: normalizeCodeRunnerLanguage(widget.language),
            description: environment.description,
          )
        : _runner.supports(language);
  }

  @override
  void initState() {
    super.initState();
    _lastText = widget.controller.text;
    widget.controller.addListener(_edited);
  }

  @override
  void didUpdateWidget(CodeRunnerPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_edited);
      widget.controller.addListener(_edited);
      _lastText = widget.controller.text;
    }
    if (oldWidget.controller != widget.controller ||
        oldWidget.language != widget.language ||
        oldWidget.courseId != widget.courseId ||
        (oldWidget.enabled && !widget.enabled)) {
      _reset();
    }
  }

  void _edited() {
    if (_lastText == widget.controller.text) return;
    _lastText = widget.controller.text;
    setState(_reset);
  }

  void _reset() {
    _generation++;
    _runner.cancel();
    _phase = null;
    _result = null;
  }

  Future<void> _run() async {
    final capability = _capability;
    if (!widget.enabled || _busy || !capability.supported) return;
    final generation = ++_generation;
    setState(() {
      _phase = CodeRunnerPhase.loading;
      _result = null;
    });
    final result = await _runner.run(
      widget.controller.text,
      capability.language,
      onPhase: (phase) {
        if (mounted && _generation == generation) {
          setState(() => _phase = phase);
        }
      },
    );
    if (!mounted || _generation != generation) return;
    setState(() {
      _phase = null;
      _result = result;
    });
    widget.onResult?.call(result);
  }

  void _stop() {
    _generation++;
    _runner.cancel();
    const result = CodeRunResult(
      status: CodeRunStatus.cancelled,
      error: 'Exécution arrêtée.',
    );
    setState(() {
      _phase = null;
      _result = result;
    });
    widget.onResult?.call(result);
  }

  Future<void> _copy() async {
    try {
      await Clipboard.setData(ClipboardData(text: widget.controller.text));
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Code copié.')));
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Copie indisponible. Sélectionne ton code dans l’éditeur.',
            ),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_edited);
    _generation++;
    _runner.dispose();
    super.dispose();
  }

  String get _status => switch (_phase) {
    CodeRunnerPhase.loading => 'Chargement du moteur local…',
    CodeRunnerPhase.running => 'Exécution en cours…',
    null => switch (_result?.status) {
      CodeRunStatus.success => 'Exécution terminée',
      CodeRunStatus.error => 'Erreur d’exécution',
      CodeRunStatus.timeout => 'Délai dépassé',
      CodeRunStatus.cancelled => 'Exécution arrêtée',
      CodeRunStatus.outputLimit => 'Limite de sortie atteinte',
      CodeRunStatus.unsupported => 'Exécution indisponible',
      null => 'Console locale',
    },
  };

  @override
  Widget build(BuildContext context) {
    final capability = _capability;
    final result = _result;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (capability.supported)
              FilledButton.icon(
                onPressed: widget.enabled && !_busy ? _run : null,
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Exécuter'),
              ),
            if (_busy)
              OutlinedButton.icon(
                onPressed: _stop,
                icon: const Icon(Icons.stop_rounded),
                label: const Text('Arrêter'),
              ),
            if (!capability.supported && widget.showCopyAction)
              OutlinedButton.icon(
                onPressed: widget.enabled ? _copy : null,
                icon: const Icon(Icons.copy_rounded),
                label: const Text('Copier le code'),
              ),
            if (capability.supported)
              const Text('Sur cet appareil · 5 s maximum'),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          capability.description,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        if (capability.supported) ...[
          const SizedBox(height: 8),
          const Text(
            'Environnement neuf à chaque exécution. Le premier chargement peut prendre jusqu’à 45 s.',
          ),
          const SizedBox(height: 8),
          Semantics(
            liveRegion: true,
            child: Text(_status, style: Theme.of(context).textTheme.titleSmall),
          ),
          if (_busy) ...[
            const SizedBox(height: 8),
            const LinearProgressIndicator(),
          ],
          if (result != null) ...[
            const SizedBox(height: 8),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerLowest,
                border: Border.all(
                  color: Theme.of(context).colorScheme.outlineVariant,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 280),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      [
                        if (result.stdout.isNotEmpty) result.stdout,
                        if (result.stderr.isNotEmpty) result.stderr,
                        if (result.error.isNotEmpty) result.error,
                        if (result.status == CodeRunStatus.success &&
                            result.stdout.isEmpty &&
                            result.stderr.isEmpty)
                          'Programme terminé sans sortie. Utilise print() ou console.log() pour afficher un résultat.',
                      ].join('\n'),
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ],
    );
  }
}
