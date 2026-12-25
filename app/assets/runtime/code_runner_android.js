// Trusted Android parent, served only from APK assets by WebViewClient.
// There is deliberately no JavascriptInterface or platform bridge in this WebView.
(() => {
  'use strict';
  const events = [];
  let frame = null;
  let nonce = null;
  const base = 'https://code-libre-runtime.invalid/';
  const text = async (file) => {
    const response = await fetch(base + file);
    if (!response.ok) throw new Error('Asset local absent : ' + file);
    return response.text();
  };
  const binary = async (file) => {
    const response = await fetch(base + file);
    if (!response.ok) throw new Error('Asset local absent : ' + file);
    return [file, new Uint8Array(await response.arrayBuffer())];
  };
  window.codeRunnerPoll = () => events.splice(0, 8);
  window.codeRunnerStart = async (job) => {
    nonce = job.nonce;
    try {
      const python = job.language === 'python' || job.language === 'sqlite';
      const scripts = python ? ['pyodide.asm.js', 'pyodide.js'] :
        job.language === 'typescript' ? ['typescript.js'] : [];
      scripts.push('code_runner_worker.js');
      const binaries = python ? ['pyodide-lock.json', 'pyodide.asm.wasm', 'python_stdlib.zip',
        'sqlite3-1.0.0-cp312-cp312-pyodide_2024_0_wasm32.whl'] : [];
      const [template, host, sources, pairs] = await Promise.all([
        text('code_runner_frame.html'), text('code_runner_host.js'),
        Promise.all(scripts.map(text)), Promise.all(binaries.map(binary)),
      ]);
      frame = document.createElement('iframe');
      frame.setAttribute('sandbox', 'allow-scripts');
      frame.setAttribute('aria-hidden', 'true');
      frame.hidden = true;
      frame.onload = () => frame.contentWindow.postMessage({
        ...job, tag: 'code-libre-runner', sources, files: Object.fromEntries(pairs),
      }, '*');
      frame.srcdoc = template.replace('<!--CODE_RUNNER_HOST-->',
        '<script>' + host.replace(/<\/script/gi, '<\\/script') + '<' + '/script>');
      document.body.appendChild(frame);
    } catch (error) {
      events.push({ type: 'result', nonce, status: 'error', stdout: '', stderr: '',
        error: 'Impossible de charger les fichiers du moteur embarqué : ' + String(error) });
    }
  };
  addEventListener('message', (event) => {
    if (frame && event.source === frame.contentWindow && event.data?.nonce === nonce &&
        event.data?.tag === 'code-libre-runner' && events.length < 16) {
      events.push(event.data);
    }
  });
})();
