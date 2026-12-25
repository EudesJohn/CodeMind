// Real Chromium/Worker/CPython/SQLite/TypeScript smoke tests. No Flutter suite.
// node app/test/code_runner_runtime_smoke.mjs
import assert from 'node:assert/strict';
import { existsSync, readFileSync, readdirSync } from 'node:fs';
import { createRequire } from 'node:module';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { createHash } from 'node:crypto';

const require = createRequire(new URL('../../tools/web_validation/package.json', import.meta.url));
const { chromium } = require('playwright-core');
const directory = fileURLToPath(new URL('../assets/runtime/', import.meta.url));
const manifest = JSON.parse(readFileSync(join(directory, 'vendor-manifest.json'), 'utf8'));
for (const file of manifest.files) {
  const bytes = readFileSync(join(directory, file.file));
  assert.equal(bytes.length, file.bytes, file.file);
  assert.equal(createHash('sha256').update(bytes).digest('hex'), file.sha256, file.file);
}
const cache = join(process.env.LOCALAPPDATA ?? '', 'ms-playwright');
const cached = existsSync(cache) ? readdirSync(cache).filter((name) => name.startsWith('chromium_headless_shell-'))
  .sort().reverse().map((name) => join(cache, name, 'chrome-headless-shell-win64', 'chrome-headless-shell.exe')) : [];
const executablePath = process.env.BROWSER_EXECUTABLE ?? [...cached,
  'C:/Program Files/Google/Chrome/Application/chrome.exe',
  'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',
].find(existsSync);
assert.ok(executablePath, 'Set BROWSER_EXECUTABLE to a Chromium browser');
const browser = await chromium.launch({ executablePath, headless: true });
const context = await browser.newContext();
const externalRequests = [];
await context.route('**/*', async (route) => {
  const url = new URL(route.request().url());
  const name = url.pathname.slice(1);
  if (url.origin === 'https://code-libre-runtime.invalid' && /^[a-zA-Z0-9_.-]+$/.test(name) &&
      existsSync(join(directory, name))) {
    await route.fulfill({ body: readFileSync(join(directory, name)), contentType:
      name.endsWith('.html') ? 'text/html' : name.endsWith('.js') ? 'text/javascript' :
        name.endsWith('.json') ? 'application/json' : name.endsWith('.wasm') ? 'application/wasm' : 'application/octet-stream' });
  } else {
    externalRequests.push(route.request().url());
    await route.abort();
  }
});
const page = await context.newPage();
const errors = [];
page.on('pageerror', (error) => errors.push(error.message));
let count = 0;
async function run(language, code, timeoutMs = 5000) {
  await page.goto('https://code-libre-runtime.invalid/code_runner_android.html');
  const nonce = String(++count);
  await page.evaluate(({ language, code, timeoutMs, nonce }) => {
    window.__events = [];
    setInterval(() => window.__events.push(...window.codeRunnerPoll()), 10);
    window.codeRunnerStart({ language, code, timeoutMs, nonce });
  }, { language, code, timeoutMs, nonce });
  await page.waitForFunction(() => window.__events.some((e) => e.type === 'result'), null, { timeout: 60000 });
  const events = await page.evaluate(() => window.__events);
  const result = events.find((event) => event.type === 'result');
  console.log(`${language} #${nonce}: ${result.status} ${JSON.stringify(result.stdout.slice(0, 120))} ${result.error.slice(0, 150)}`);
  return { ...result, events };
}
try {
  let result = await run('javascript', `
    class Compteur { #n = 0; suivant() { return ++this.#n; } }
    const compteur = new Compteur();
    console.log([1, 2, 3].map(() => compteur.suivant()).reduce((a,b) => a+b, 0));
    console.error('avertissement'); console.log('été 日本語 🐍');
  `);
  assert.equal(result.status, 'success');
  assert.equal(result.stdout, '6\nété 日本語 🐍\n');
  assert.equal(result.stderr, 'avertissement\n');
  assert.ok(result.events.some((event) => event.phase === 'running'));

  result = await run('javascript', `setTimeout(() => console.log('minuterie'), 20); await Promise.resolve();`);
  assert.equal(result.status, 'success');
  assert.equal(result.stdout, 'minuterie\n');
  result = await run('javascript', `throw new Error('vraie erreur');`);
  assert.equal(result.status, 'error');
  assert.match(result.error, /vraie erreur/);
  result = await run('javascript', `let = ;`);
  assert.equal(result.status, 'error');
  result = await run('javascript', `Promise.reject(new Error('rejet asynchrone'));`);
  assert.equal(result.status, 'error');
  assert.match(result.error, /rejet asynchrone/);

  result = await run('javascript', `
    for (const name of ['fetch', 'WebSocket', 'XMLHttpRequest', 'Worker', 'SharedWorker', 'importScripts', 'indexedDB', 'caches', 'postMessage', 'BroadcastChannel']) {
      try { self[name]('https://example.com/' + name); console.log(name + ':ECHEC'); }
      catch(e) { console.log(name + ':bloqué'); }
    }
    try { await navigator.storage.getDirectory(); console.log('opfs:ECHEC'); }
    catch(e) { console.log('opfs:bloqué'); }
    console.log(typeof document, typeof localStorage);
    try { await import('https://example.com/vol.js'); console.log('import:ECHEC'); }
    catch(e) { console.log('import:bloqué'); }
    // Bypass the convenience guard and test the actual CSP boundary too.
    try { await WorkerGlobalScope.prototype.fetch.call(self, 'https://example.com/prototype'); console.log('csp:ECHEC'); }
    catch(e) { console.log('csp:bloqué'); }
  `);
  assert.equal(result.status, 'success');
  assert.doesNotMatch(result.stdout, /ECHEC/);
  assert.match(result.stdout, /undefined undefined/);
  assert.match(result.stdout, /opfs:bloqué/);
  assert.match(result.stdout, /csp:bloqué/);

  result = await run('javascript', `for (;;) {}`, 150);
  assert.equal(result.status, 'timeout');
  result = await run('javascript', `console.log('avant la boucle'); for (;;) {}`, 150);
  assert.equal(result.status, 'timeout');
  assert.equal(result.stdout, 'avant la boucle\n');
  // A timed-out run must leave the host responsive and permit a fresh execution.
  result = await run('javascript', `console.log(21 * 2)`);
  assert.equal(result.stdout, '42\n');
  result = await run('javascript', `while (true) console.log('x'.repeat(1000));`);
  assert.equal(result.status, 'outputLimit');
  assert.equal(result.stdout.length + result.stderr.length, 32768);
  result = await run('javascript', `globalThis.secret = 7; console.log('créé');`);
  assert.equal(result.status, 'success');
  result = await run('javascript', `console.log(typeof secret);`);
  assert.equal(result.stdout, 'undefined\n');

  result = await run('typescript', `interface Item { nom: string }; const a: Item = {nom:'TypeScript'}; console.log(a.nom);`);
  assert.equal(result.status, 'success');
  assert.equal(result.stdout, 'TypeScript\n');
  result = await run('typescript', `function identity<T>(value: T): T { return value; } console.log(identity(42));`);
  assert.equal(result.status, 'success');
  assert.equal(result.stdout, '42\n');
  result = await run('typescript', `const a: = ;`);
  assert.equal(result.status, 'error');
  assert.match(result.error, /Ligne 1/);

  result = await run('python', `
import sys, math, json, sqlite3
class Compteur:
    def __init__(self): self.n = 0
    def suivant(self):
        self.n += 1
        return self.n
c = Compteur()
print(sum(c.suivant() for _ in range(3)))
print(math.factorial(10))
print(json.dumps({'texte': 'été 日本語 🐍'}, ensure_ascii=False))
print(sys.version.split()[0])
print(sqlite3.connect(':memory:').execute('select 6 * 7').fetchone()[0])
`);
  assert.equal(result.status, 'success');
  assert.equal(result.stdout, '6\n3628800\n{"texte": "été 日本語 🐍"}\n3.12.7\n42\n');
  result = await run('python', `print('avant'); raise ValueError('erreur Python réelle')`);
  assert.equal(result.status, 'error');
  assert.equal(result.stdout, 'avant\n');
  assert.match(result.error, /ValueError: erreur Python réelle/);
  result = await run('python', `def cassée(:\n  pass`);
  assert.equal(result.status, 'error');
  assert.match(result.error, /SyntaxError/);
  result = await run('python', `while True: pass`, 150);
  assert.equal(result.status, 'timeout');
  result = await run('python', `print('avant la boucle')\nwhile True: pass`, 150);
  assert.equal(result.status, 'timeout');
  assert.equal(result.stdout, 'avant la boucle\n');
  result = await run('python', `import js\ntry:\n js.fetch('https://example.com/code')\nexcept Exception:\n print('réseau bloqué')\nprint('ok')`);
  assert.equal(result.status, 'success');
  assert.equal(result.stdout, 'réseau bloqué\nok\n');
  result = await run('python', `input('nom ? ')`);
  assert.equal(result.status, 'error');
  assert.match(result.error, /EOFError/);

  result = await run('sqlite', `
CREATE TABLE noms (nom TEXT, valeur INTEGER);
INSERT INTO noms VALUES ('été; 日本語', 6), ('autre', 7);
SELECT nom, valeur * 2 AS double FROM noms ORDER BY valeur;
SELECT SUM(valeur) AS total FROM noms
`);
  assert.equal(result.status, 'success');
  assert.match(result.stdout, /été; 日本語 \| 12/);
  assert.match(result.stdout, /total\n13/);
  result = await run('sqlite', `SELECT * FROM absente;`);
  assert.equal(result.status, 'error');
  assert.match(result.error, /no such table/);
  result = await run('sqlite', `CREATE TABLE test(n); CREATE TRIGGER t AFTER INSERT ON test BEGIN UPDATE test SET n = n+1; END; INSERT INTO test VALUES(4); SELECT n FROM test;`);
  assert.equal(result.status, 'success');
  assert.match(result.stdout, /n\n5/);
  result = await run('sqlite', `SELECT * FROM test;`);
  assert.equal(result.status, 'error');
  assert.match(result.error, /no such table/);
  result = await run('sqlite', `WITH RECURSIVE nombres(n) AS (VALUES(1) UNION ALL SELECT n + 1 FROM nombres WHERE n < 205) SELECT n FROM nombres;`);
  assert.equal(result.status, 'success');
  assert.equal(result.stdout, 'n\n' + Array.from({ length: 200 }, (_, i) => i + 1).join('\n') +
    '\n… résultat limité à 200 lignes par requête\n');
  assert.deepEqual(externalRequests, [], 'Learner code must never make a network request');
  assert.deepEqual(errors, [], 'No page errors');
  console.log(`PASS: ${count} real runtime cases; vendored SHA-256 verified; no external requests.`);
} finally {
  await browser.close();
}
