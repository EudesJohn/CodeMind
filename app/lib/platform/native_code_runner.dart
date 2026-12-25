import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'code_runner_types.dart';

const _channel = MethodChannel('dev.coderebuild.code_libre/code_runner');
final _runners = <String, _AndroidCodeRunner>{};
var _nextRun = 0;
bool _listening = false;

CodeRunner createPlatformCodeRunner() => _AndroidCodeRunner();

class _AndroidCodeRunner implements CodeRunner {
  String? _id;
  Completer<CodeRunResult>? _pending;
  void Function(CodeRunnerPhase)? _onPhase;
  Timer? _watchdog;
  bool _disposed = false;

  @override
  CodeRunnerCapability supports(String language) => codeRunnerCapability(
    language,
    available: defaultTargetPlatform == TargetPlatform.android,
  );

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
    if (!_listening) {
      _channel.setMethodCallHandler((call) async {
        if (call.method != 'phase' || call.arguments is! Map) return;
        final value = call.arguments as Map;
        _runners[value['id']]?._onPhase?.call(
          value['phase'] == 'running'
              ? CodeRunnerPhase.running
              : CodeRunnerPhase.loading,
        );
      });
      _listening = true;
    }
    final id = '${DateTime.now().microsecondsSinceEpoch}-${_nextRun++}';
    final pending = Completer<CodeRunResult>();
    _id = id;
    _pending = pending;
    _onPhase = onPhase;
    _runners[id] = this;
    final timeoutMs = codeRunnerTimeoutMilliseconds(timeout);
    // Keep the editor recoverable even if the platform channel never replies.
    // Android's own deadline and the sandbox's execution timer remain primary.
    _watchdog = Timer(Duration(milliseconds: 47000 + timeoutMs), () {
      _finish(
        id,
        const CodeRunResult(
          status: CodeRunStatus.timeout,
          error:
              'Le moteur local n’a pas répondu. Mets à jour Android System WebView et réessaie.',
        ),
      );
      _cancelNative(id);
    });
    onPhase?.call(CodeRunnerPhase.loading);
    if (_id != id || pending.isCompleted) return pending.future;
    () async {
      CodeRunResult result;
      try {
        final value = await _channel.invokeMapMethod<Object?, Object?>('run', {
          'id': id,
          'source': source,
          'language': capability.language,
          'timeoutMs': timeoutMs,
        });
        result = value == null
            ? const CodeRunResult(
                status: CodeRunStatus.error,
                error: 'Le moteur local n’a pas renvoyé de résultat.',
              )
            : CodeRunResult.fromMap(value);
      } on MissingPluginException {
        result = const CodeRunResult(
          status: CodeRunStatus.error,
          error:
              'Moteur Android absent de cette installation. '
              'Installe une version de l’app incluant les moteurs locaux.',
        );
      } on PlatformException catch (error) {
        result = CodeRunResult(
          status: CodeRunStatus.error,
          error: error.message ?? 'Impossible de lancer le moteur local.',
        );
      } catch (_) {
        result = const CodeRunResult(
          status: CodeRunStatus.error,
          error: 'Le moteur local est indisponible.',
        );
      }
      _finish(id, result);
    }();
    return pending.future;
  }

  void _finish(String id, CodeRunResult result) {
    if (_id != id) return;
    _watchdog?.cancel();
    _watchdog = null;
    _id = null;
    _runners.remove(id);
    _onPhase = null;
    final pending = _pending;
    _pending = null;
    if (pending != null && !pending.isCompleted) {
      pending.complete(result);
    }
  }

  void _cancelNative(String id) {
    unawaited(
      _channel
          .invokeMethod<void>('cancel', {'id': id})
          .catchError((Object _) {}),
    );
  }

  @override
  void cancel() {
    final id = _id;
    if (id == null) return;
    _finish(
      id,
      const CodeRunResult(
        status: CodeRunStatus.cancelled,
        error: 'Exécution arrêtée.',
      ),
    );
    _cancelNative(id);
  }

  @override
  void dispose() {
    _disposed = true;
    cancel();
  }
}
