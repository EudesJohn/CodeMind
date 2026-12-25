// Exercise the actual Dart JS-interop transport from the standalone Flutter build.
// flutter build web --target=test/code_runner_platform_smoke.dart --output=build/code_runner_web_smoke --no-web-resources-cdn
// node test/code_runner_flutter_web_smoke.mjs  (from app/)
import assert from 'node:assert/strict';
import { createServer } from 'node:http';
import { readFileSync, existsSync, readdirSync } from 'node:fs';
import { join, resolve, sep } from 'node:path';
import { createRequire } from 'node:module';
import { fileURLToPath } from 'node:url';
import { createHash } from 'node:crypto';

const app = fileURLToPath(new URL('../', import.meta.url));
const root = resolve(app, 'build/code_runner_web_smoke');
assert.ok(!process.argv.includes('--runtime-fixture'),
  '--runtime-fixture was removed: this smoke must verify the actual Flutter bundle. Declare assets/runtime/ and rebuild the standalone target.');
const bundledRuntime = join(root, 'assets/assets/runtime');
const sourceRuntime = join(app, 'assets/runtime');
const runtimeManifest = JSON.parse(readFileSync(join(sourceRuntime, 'vendor-manifest.json'), 'utf8'));
for (const file of [
  ...runtimeManifest.files,
  ...['code_runner_android.html', 'code_runner_android.js', 'code_runner_frame.html',
    'code_runner_host.js', 'code_runner_worker.js', 'vendor-manifest.json'].map((file) => {
    const content = readFileSync(join(sourceRuntime, file));
    return { file, bytes: content.length, sha256: createHash('sha256').update(content).digest('hex') };
  }),
]) {
  const path = join(bundledRuntime, file.file);
  assert.ok(existsSync(path), `Missing runtime asset in the real Flutter bundle: ${file.file}`);
  const content = readFileSync(path);
  assert.equal(content.length, file.bytes, `Bundled runtime size: ${file.file}`);
  assert.equal(createHash('sha256').update(content).digest('hex'), file.sha256,
    `Bundled runtime SHA-256: ${file.file}`);
}
console.log('PASS: actual Flutter bundle contains all 17 verified runtime assets.');
const require = createRequire(new URL('../../tools/web_validation/package.json', import.meta.url));
const { chromium } = require('playwright-core');
const server = createServer((request, response) => {
  const pathname = decodeURIComponent(new URL(request.url, 'http://localhost').pathname);
  const path = resolve(root, '.' + (pathname === '/' ? '/index.html' : pathname));
  if (!path.startsWith(root + sep) || !existsSync(path)) {
    response.writeHead(404).end();
    return;
  }
  response.writeHead(200, { 'Content-Type': path.endsWith('.html') ? 'text/html' :
    path.endsWith('.js') ? 'text/javascript' : path.endsWith('.json') ? 'application/json' :
      path.endsWith('.wasm') ? 'application/wasm' : 'application/octet-stream' });
  response.end(readFileSync(path));
});
await new Promise((resolve) => server.listen(0, '127.0.0.1', resolve));
const cache = join(process.env.LOCALAPPDATA ?? '', 'ms-playwright');
const cached = existsSync(cache) ? readdirSync(cache).filter((name) => name.startsWith('chromium_headless_shell-'))
  .sort().reverse().map((name) => join(cache, name, 'chrome-headless-shell-win64', 'chrome-headless-shell.exe')) : [];
const executablePath = process.env.BROWSER_EXECUTABLE ?? [...cached,
  'C:/Program Files/Google/Chrome/Application/chrome.exe',
  'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',
].find(existsSync);
const browser = await chromium.launch({ executablePath, headless: true });
try {
  const page = await browser.newPage();
  if (process.argv.includes('--debug')) {
    await page.addInitScript(() => {
      addEventListener('message', (event) => console.log('DEBUG_MESSAGE ' + location.href + ' ' +
        JSON.stringify({ type: event.data?.type, tag: event.data?.tag, language: event.data?.language,
          phase: event.data?.phase, error: event.data?.error })));
    });
  }
  let finish;
  const outcome = new Promise((resolve) => { finish = resolve; });
  const requests = [];
  const errors = [];
  await page.route('**/*', (route) => {
    if (!route.request().url().startsWith(`http://127.0.0.1:${server.address().port}/`)) {
      requests.push(route.request().url());
      return route.abort();
    }
    return route.continue();
  });
  page.on('pageerror', (error) => {
    errors.push(error.message);
    if (process.argv.includes('--debug')) console.log('DEBUG_PAGE_ERROR', error.message);
  });
  page.on('console', (message) => {
    const text = message.text();
    if (text.includes('CODE_RUNNER_PLATFORM') || process.argv.includes('--debug')) console.log(text);
    if (text.includes('CODE_RUNNER_PLATFORM_SMOKE_PASS')) finish(true);
    if (text.includes('CODE_RUNNER_PLATFORM_SMOKE_FAIL')) finish(false);
  });
  await page.goto(`http://127.0.0.1:${server.address().port}/`);
  if (process.argv.includes('--debug')) {
    await page.waitForTimeout(5000);
    console.log('DEBUG_DOM', await page.evaluate(() => [...document.querySelectorAll('iframe')].map((frame) =>
      ({ htmlLength: frame.srcdoc.length, sandbox: frame.getAttribute('sandbox') }))));
    console.log('DEBUG_FRAMES', page.frames().map((frame) => frame.url()));
    for (const frame of page.frames()) console.log('DEBUG_STATE', await frame.evaluate(() => ({
      url: location.href, ready: document.readyState, worker: typeof Worker, scripts: document.scripts.length,
    })));
  }
  const timeout = setTimeout(() => finish(false), process.argv.includes('--debug') ? 10000 : 150000);
  try { assert.equal(await outcome, true, 'Flutter platform smoke must report PASS'); }
  finally { clearTimeout(timeout); }
  assert.deepEqual(requests, [], 'No non-local HTTP requests');
  assert.deepEqual(errors, [], 'No Flutter web/page errors');
  console.log('PASS: real Flutter Web transport, all four engines, cancel and rerun.');
} finally {
  await browser.close();
  server.close();
}
