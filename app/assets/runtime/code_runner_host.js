// Trusted frame controller. User code only runs in its disposable Worker.
// The opaque-origin frame and its CSP enforce isolation independently of JS guards.
(() => {
  'use strict';
  let active = null;
  const outputLimit = 32768;
  const send = parent.postMessage.bind(parent);

  addEventListener('message', (event) => {
    if (event.source !== parent) return;
    const job = event.data;
    if (!job || job.tag !== 'code-libre-runner' || active) return;
    const nonce = job.nonce;
    let worker;
    let timer;
    let url;
    let done = false;
    let stdout = '';
    let stderr = '';
    let running = false;
    const notify = (message) => send({ ...message, nonce, tag: job.tag }, '*');
    const finish = (status, error = '') => {
      if (done) return;
      done = true;
      clearTimeout(timer);
      if (worker) worker.terminate();
      if (url) URL.revokeObjectURL(url);
      notify({ type: 'result', status, stdout, stderr, error });
    };
    active = { finish };
    try {
      notify({ type: 'phase', phase: 'loading' });
      timer = setTimeout(() => finish('error',
        'Le moteur local n’a pas pu démarrer dans le délai de 45 secondes. Réessaie ou mets à jour ton navigateur / Android System WebView.'), 45000);
      url = URL.createObjectURL(new Blob(job.sources, { type: 'text/javascript' }));
      worker = new Worker(url);
      worker.onerror = (error) => {
        error.preventDefault();
        finish('error', error.message || 'Le moteur local est indisponible.');
      };
      worker.onmessageerror = () => finish('error', 'Réponse illisible du moteur local.');
      worker.onmessage = (message) => {
        const data = message.data;
        if (done || !data || typeof data !== 'object') return;
        if (data.type === 'ready' && !running) {
          running = true;
          clearTimeout(timer);
          notify({ type: 'phase', phase: 'running' });
          timer = setTimeout(() => finish('timeout',
            `Exécution arrêtée : délai de ${job.timeoutMs / 1000} secondes dépassé.`), job.timeoutMs);
        } else if (data.type === 'output' && typeof data.text === 'string') {
          const remaining = outputLimit - stdout.length - stderr.length;
          if (data.stream === 'stderr') stderr += data.text.slice(0, remaining);
          else stdout += data.text.slice(0, remaining);
          if (stdout.length + stderr.length >= outputLimit) {
            finish('outputLimit', 'Exécution arrêtée : limite de sortie de 32 768 caractères atteinte.');
          }
        } else if (data.type === 'result') {
          finish(data.status === 'success' ? 'success' : 'error',
            typeof data.error === 'string' ? data.error.slice(0, outputLimit) : 'Erreur d’exécution.');
        }
      };
      worker.postMessage({ code: job.code, language: job.language, files: job.files });
    } catch (error) {
      finish('error', 'Impossible de démarrer le moteur local : ' + String(error));
    }
  });
})();
