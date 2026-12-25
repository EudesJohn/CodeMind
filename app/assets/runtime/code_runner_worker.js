// This file follows trusted vendored engine sources in a Blob Worker.
// No user program is interpolated into HTML, JS sources, or an import URL.
;(() => {
  'use strict';
  const send = globalThis.postMessage.bind(globalThis);
  const nativeTimeout = globalThis.setTimeout.bind(globalThis);
  const nativeClearTimeout = globalThis.clearTimeout.bind(globalThis);
  const nativeInterval = globalThis.setInterval.bind(globalThis);
  const nativeClearInterval = globalThis.clearInterval.bind(globalThis);
  const outputLimit = 32768;
  let outputSize = 0;
  let buffers = { stdout: '', stderr: '' };
  let lastFlush = performance.now();

  function flush() {
    for (const stream of ['stdout', 'stderr']) {
      if (buffers[stream]) send({ type: 'output', stream, text: buffers[stream] });
      buffers[stream] = '';
    }
    lastFlush = performance.now();
  }
  function write(stream, text) {
    text = String(text);
    const available = Math.max(0, outputLimit - outputSize);
    buffers[stream] += text.slice(0, available);
    outputSize += Math.min(available, text.length);
    // Preserve output emitted before a later infinite loop without flooding the
    // host with one message per character (CPython can write a byte at a time).
    if (buffers[stream].length >= 1024 || outputSize >= outputLimit ||
        (text.includes('\n') && (outputSize <= 256 || performance.now() - lastFlush >= 40))) flush();
    if (outputSize >= outputLimit) throw new Error('Limite de sortie atteinte.');
  }
  function format(value) {
    if (typeof value === 'string') return value;
    if (typeof value === 'number' || typeof value === 'boolean') return String(value);
    if (typeof value === 'bigint') return String(value) + 'n';
    if (typeof value === 'undefined') return 'undefined';
    if (value instanceof Error) return value.stack || String(value);
    try { return JSON.stringify(value) ?? String(value); }
    catch (_) { return String(value); }
  }
  function blocked() { throw new Error('Cette fonction est désactivée dans l’exécution locale isolée.'); }
  function fix(name, value) {
    try { Object.defineProperty(globalThis, name, { value, configurable: false, writable: false }); }
    catch (_) { globalThis[name] = value; }
  }
  function isolate() {
    // Defence in depth; opaque origins and CSP are the security boundary.
    for (const name of ['fetch', 'XMLHttpRequest', 'WebSocket', 'WebTransport',
      'EventSource', 'Worker', 'SharedWorker', 'importScripts', 'postMessage',
      'BroadcastChannel', 'indexedDB', 'caches']) fix(name, blocked);
    fix('console', Object.freeze(Object.fromEntries(
      ['log', 'info', 'debug', 'warn', 'error', 'dir', 'table'].map((name) => [name,
        (...args) => write(name === 'error' || name === 'warn' ? 'stderr' : 'stdout',
          args.map(format).join(' ') + '\n')]))));
  }

  async function javascript(source) {
    const pending = new Map();
    let wake = null;
    const changed = () => { if (wake) { const resolve = wake; wake = null; resolve(); } };
    fix('setTimeout', (callback, delay = 0, ...args) => {
      if (typeof callback !== 'function') throw new TypeError('setTimeout attend une fonction.');
      const id = nativeTimeout(() => {
        pending.delete(id);
        try { callback(...args); }
        catch (error) { fail(error); }
        finally { changed(); }
      }, delay);
      pending.set(id, false);
      return id;
    });
    fix('clearTimeout', (id) => { nativeClearTimeout(id); pending.delete(id); changed(); });
    fix('setInterval', (callback, delay = 0, ...args) => {
      if (typeof callback !== 'function') throw new TypeError('setInterval attend une fonction.');
      const id = nativeInterval(() => {
        try { callback(...args); } catch (error) { fail(error); }
      }, delay);
      pending.set(id, true);
      return id;
    });
    fix('clearInterval', (id) => { nativeClearInterval(id); pending.delete(id); changed(); });
    const AsyncFunction = Object.getPrototypeOf(async function () {}).constructor;
    await new AsyncFunction('"use strict";\n' + source + '\n//# sourceURL=programme.js')();
    // Timers scheduled by the program are part of its execution, bounded by the host.
    while (pending.size) await new Promise((resolve) => { wake = resolve; });
    // Let the browser dispatch unhandled promise rejections before reporting success.
    await new Promise((resolve) => nativeTimeout(resolve, 20));
  }

  let completed = false;
  function fail(error) {
    if (completed) return;
    completed = true;
    flush();
    send({ type: 'result', status: 'error', error: error?.message || String(error) });
  }
  addEventListener('error', (event) => { event.preventDefault(); fail(event.error || event.message); });
  addEventListener('unhandledrejection', (event) => { event.preventDefault(); fail(event.reason); });

  const sqlProgram = `
import sqlite3 as _sqlite, json as _json
_db = _sqlite.connect(":memory:")
def _execute_sql(statement):
    cursor = _db.execute(statement)
    if cursor.description:
        print(" | ".join(column[0] for column in cursor.description))
        for index, row in enumerate(cursor):
            if index >= 200:
                print("… résultat limité à 200 lignes par requête")
                break
            print(" | ".join("NULL" if value is None else str(value) for value in row))
    elif cursor.rowcount >= 0:
        print(str(cursor.rowcount) + " ligne(s) modifiée(s)")
_statement = ""
for _char in _source_sql:
    _statement += _char
    if _char == ";" and _sqlite.complete_statement(_statement):
        _execute_sql(_statement)
        _statement = ""
if _statement.strip():
    _execute_sql(_statement)
_db.close()
`;

  globalThis.onmessage = async (event) => {
    globalThis.onmessage = null;
    const { code, language, files } = event.data;
    try {
      let python = null;
      if (language === 'python' || language === 'sqlite') {
        if (typeof WebAssembly !== 'object') throw new Error('WebAssembly est indisponible. Mets à jour ton navigateur / Android System WebView.');
        // Pyodide only sees preloaded bytes. This replacement never performs I/O.
        globalThis.fetch = async (input) => {
          const url = new URL(typeof input === 'string' ? input : input.url || String(input));
          const name = url.pathname.slice(1);
          if (url.origin !== 'https://code-libre-runtime.invalid' || !Object.hasOwn(files, name)) {
            throw new Error('Asset local absent : ' + name);
          }
          return new Response(files[name], { status: 200, headers: {
            'Content-Type': name.endsWith('.wasm') ? 'application/wasm' : 'application/octet-stream',
          } });
        };
        python = await loadPyodide({
          indexURL: 'https://code-libre-runtime.invalid/',
          stdin: () => null,
          stdout: () => {}, stderr: () => {},
        });
        await python.loadPackage('sqlite3', { messageCallback: () => {}, errorCallback: () => {} });
        const outDecoder = new TextDecoder();
        const errDecoder = new TextDecoder();
        python.setStdout({ write(bytes) { write('stdout', outDecoder.decode(bytes, { stream: true })); return bytes.length; } });
        python.setStderr({ write(bytes) { write('stderr', errDecoder.decode(bytes, { stream: true })); return bytes.length; } });
      }
      let source = code;
      if (language === 'typescript') {
        const compilation = ts.transpileModule(code, {
          fileName: 'programme.ts', reportDiagnostics: true,
          compilerOptions: { target: ts.ScriptTarget.ES2022, module: ts.ModuleKind.None,
            isolatedModules: true, ignoreDeprecations: '6.0' },
        });
        const errors = (compilation.diagnostics || []).filter((d) => d.category === ts.DiagnosticCategory.Error);
        if (errors.length) throw new Error(errors.map((d) => {
          const location = d.file && d.start !== undefined ? d.file.getLineAndCharacterOfPosition(d.start) : null;
          return (location ? `Ligne ${location.line + 1}, colonne ${location.character + 1} : ` : '') +
            ts.flattenDiagnosticMessageText(d.messageText, '\n');
        }).join('\n'));
        source = compilation.outputText;
      }
      isolate();
      send({ type: 'ready' });
      if (language === 'python') {
        await python.runPythonAsync(code, { filename: 'programme.py' });
      } else if (language === 'sqlite') {
        python.globals.set('_source_sql', code);
        await python.runPythonAsync(sqlProgram, { filename: 'programme.sql' });
      } else if (language === 'javascript' || language === 'typescript') {
        await javascript(source);
      } else throw new Error('Langage non pris en charge par ce moteur local.');
      if (!completed) {
        completed = true;
        flush();
        send({ type: 'result', status: 'success', error: '' });
      }
    } catch (error) { fail(error); }
  };
})();
