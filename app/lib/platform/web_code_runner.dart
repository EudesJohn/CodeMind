import 'dart:async';
import 'dart:js_interop';
import 'dart:math';

import 'package:web/web.dart' as web;

import 'code_runner_assets.dart';
import 'code_runner_types.dart';

CodeRunner createPlatformCodeRunner() => _WebCodeRunner();

class _WebCodeRunner implements CodeRunner {
  Completer<CodeRunResult>? _pending;
  web.HTMLIFrameElement? _frame;
  JSFunction? _listener;
  Timer? _timer;
  bool _disposed = false;
  int _generation = 0;

  @override
  CodeRunnerCapability supports(String language) =>
      codeRunnerCapability(language);

  @override
  Future<CodeRunResult> run(
    String source,
    String language, {
    Duration timeout = const Duration(seconds: 5),
    void Function(CodeRunnerPhase)? onPhase,
  }) async {
    cancel();
    final capability = supports(language);
    final invalid = validateCodeRun(source, capability);
    if (invalid != null) return invalid;
    if (_disposed) {
      return const CodeRunResult(
        status: CodeRunStatus.cancelled,
        error: 'Exécuteur fermé.',
      );
    }
    final generation = ++_generation;
    final pending = Completer<CodeRunResult>();
    _pending = pending;
    onPhase?.call(CodeRunnerPhase.loading);
    if (_generation != generation || pending.isCompleted) return pending.future;
    final timeoutMs = codeRunnerTimeoutMilliseconds(timeout);
    // This outer deadline also covers missing/corrupt assets and a dead iframe.
    _timer = Timer(Duration(milliseconds: 47000 + timeoutMs), () {
      _finish(
        const CodeRunResult(
          status: CodeRunStatus.timeout,
          error:
              'Le moteur local n’a pas répondu. Mets à jour ton navigateur et réessaie.',
        ),
      );
    });
    () async {
      try {
        final assets = await CodeRunnerAssets.load(capability.language);
        if (_generation != generation || pending.isCompleted) return;
        final random = Random.secure();
        final nonce = List.generate(
          4,
          (_) => random.nextInt(1 << 30).toRadixString(36),
        ).join('-');
        final frame = web.HTMLIFrameElement()
          ..setAttribute('sandbox', 'allow-scripts')
          ..setAttribute('aria-hidden', 'true')
          ..setAttribute('hidden', '')
          ..title = 'Exécution locale isolée';
        _frame = frame;
        final listener = ((web.MessageEvent event) {
          if (_generation != generation || pending.isCompleted) return;
          if (!event.source.strictEquals(frame.contentWindow).toDart) return;
          final decoded = event.data.dartify();
          if (decoded is! Map ||
              decoded['nonce'] != nonce ||
              decoded['tag'] != 'code-libre-runner') {
            return;
          }
          if (decoded['type'] == 'phase') {
            onPhase?.call(
              decoded['phase'] == 'running'
                  ? CodeRunnerPhase.running
                  : CodeRunnerPhase.loading,
            );
          } else if (decoded['type'] == 'result') {
            _finish(CodeRunResult.fromMap(decoded.cast<Object?, Object?>()));
          }
        }).toJS;
        _listener = listener;
        web.window.addEventListener('message', listener);
        var sent = false;
        frame.addEventListener(
          'load',
          ((web.Event _) {
            if (sent || pending.isCompleted || _generation != generation) {
              return;
            }
            sent = true;
            // Dart2js can implement `!` by reading .toString on a foreign
            // WindowProxy; that property is forbidden for this opaque origin.
            final target = frame.contentWindow;
            if (target == null) {
              _finish(
                const CodeRunResult(
                  status: CodeRunStatus.error,
                  error: 'Impossible de créer la console locale isolée.',
                ),
              );
              return;
            }
            target.postMessage(
              {
                'tag': 'code-libre-runner',
                'nonce': nonce,
                'code': source,
                'language': capability.language,
                'timeoutMs': timeoutMs,
                'sources': assets.sources,
                'files': assets.files,
              }.jsify(),
              '*'.toJS,
            );
          }).toJS,
        );
        frame.srcdoc = assets.html.toJS;
        web.document.body!.appendChild(frame);
      } catch (_) {
        if (_generation == generation && !pending.isCompleted) {
          _finish(
            const CodeRunResult(
              status: CodeRunStatus.error,
              error:
                  'Impossible de charger les fichiers du moteur local. '
                  'Vérifie que cette installation inclut les assets runtime.',
            ),
          );
        }
      }
    }();
    return pending.future;
  }

  void _finish(CodeRunResult result) {
    _timer?.cancel();
    _timer = null;
    if (_listener != null) web.window.removeEventListener('message', _listener);
    _listener = null;
    // Removing the frame destroys its Worker, even when the program is looping.
    _frame?.remove();
    _frame = null;
    final pending = _pending;
    _pending = null;
    if (pending != null && !pending.isCompleted) pending.complete(result);
  }

  @override
  void cancel() {
    _generation++;
    _finish(
      const CodeRunResult(
        status: CodeRunStatus.cancelled,
        error: 'Exécution arrêtée.',
      ),
    );
  }

  @override
  void dispose() {
    _disposed = true;
    cancel();
  }
}
