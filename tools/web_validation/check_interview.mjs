import {chromium} from 'playwright-core';
import {readFileSync, readdirSync} from 'node:fs';
import {join} from 'node:path';
import assert from 'node:assert/strict';

const cache = join(process.env.LOCALAPPDATA, 'ms-playwright');
const shell = readdirSync(cache).filter(n => n.startsWith('chromium_headless_shell-')).sort().at(-1);
const browser = await chromium.launch({executablePath: process.env.BROWSER_EXECUTABLE ?? join(cache, shell, 'chrome-headless-shell-win64', 'chrome-headless-shell.exe')});
const runtime = name => readFileSync(new URL('../../app/assets/runtime/' + name, import.meta.url));
const html = runtime('code_runner_frame.html').toString().replace('<!--CODE_RUNNER_HOST-->', () => `<script>${runtime('code_runner_host.js')}</script>`);
const lessons = JSON.parse(readFileSync(process.argv[2], 'utf8')).flatMap(c => c.lessons);
try {
  const page = await browser.newPage();
  for (const id of ['py-variable','py-deep-variables','py-arithmetic','js-const','js-types','js-coercion','ts-types','ts-inference','ts-string']) {
    const lesson = lessons.find(l => l.id === id);
    const language = {py:'python', js:'javascript', ts:'typescript'}[id.slice(0,2)];
    const python = language === 'python';
    const scripts = python ? ['pyodide.asm.js','pyodide.js'] : language === 'typescript' ? ['typescript.js'] : [];
    const sources = [...scripts,'code_runner_worker.js'].map(n => runtime(n).toString()+'\n');
    const files = {};
    if (python) for (const n of ['pyodide-lock.json','pyodide.asm.wasm','python_stdlib.zip','sqlite3-1.0.0-cp312-cp312-pyodide_2024_0_wasm32.whl']) files[n] = runtime(n).toString('base64');
    const code = [lesson.solution,...lesson.examples.map(c => python ? `print(repr(${c.input}))` : `;console.log(JSON.stringify(${c.input}));`)].join('\n');
    const result = await page.evaluate(({html,files,code,sources,language}) => new Promise((resolve,reject) => {
      const frame = document.createElement('iframe');
      frame.sandbox = 'allow-scripts';
      frame.srcdoc = html;
      const timeout = setTimeout(() => reject(Error('Délai dépassé')), 60000);
      window.onmessage = e => {
        if(e.source !== frame.contentWindow || e.data.type !== 'result') return;
        clearTimeout(timeout);
        frame.remove();
        resolve(e.data);
      };
      frame.onload = () => {
        for (const n in files) files[n] = Uint8Array.fromBase64(files[n]);
        frame.contentWindow.postMessage({tag:'code-libre-runner',nonce:idForRun(),code,language,files,sources,timeoutMs:5000},'*');
      };
      function idForRun(){return Math.random().toString(36);}
      document.body.append(frame);
    }),{html,files,code,language,sources});
    assert.equal(result.status,'success',result.error);
    assert.deepEqual(result.stdout.trimEnd().split('\n'),lesson.examples.map(c=>c.expected));
    console.log(id,lesson.examples.length,'OK');
  }
} finally { await browser.close(); }
