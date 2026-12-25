// End-to-end checks of the built app, with the operator's proxy for originals.
// Run after flutter build web --no-web-resources-cdn. No credentials are logged.
import assert from 'node:assert/strict';
import { createServer } from 'node:http';
import { readFileSync, existsSync, mkdirSync, writeFileSync } from 'node:fs';
import { resolve, dirname, extname, sep } from 'node:path';
import { fileURLToPath } from 'node:url';
import { chromium } from 'playwright-core';

const project = resolve(dirname(fileURLToPath(import.meta.url)), '../..');
const root = resolve(project, 'app/build/web');
const evidence = resolve(process.argv[2] ?? resolve(project, 'evidence/delivery-0.8/web'));
mkdirSync(evidence, { recursive: true });
assert(existsSync(resolve(root, 'index.html')), 'Build the web app first.');
const proxyValue = process.env.HTTPS_PROXY ?? process.env.HTTP_PROXY ?? process.env.ALL_PROXY;
assert(proxyValue, 'Set HTTPS_PROXY; this test must not navigate directly to external sources.');
const proxyUri = new URL(proxyValue.includes('://') ? proxyValue : `http://${proxyValue}`);
const proxy = { server: `${proxyUri.protocol}//${proxyUri.host}`, bypass: '127.0.0.1,localhost' };
if (proxyUri.username) proxy.username = decodeURIComponent(proxyUri.username);
if (proxyUri.password) proxy.password = decodeURIComponent(proxyUri.password);
const executablePath = process.env.BROWSER_EXECUTABLE ?? [
  'C:/Program Files/Google/Chrome/Application/chrome.exe',
  'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',
].find(existsSync);
assert(executablePath, 'A Chromium browser is required.');
const mime = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript', '.json': 'application/json',
  '.wasm': 'application/wasm', '.png': 'image/png', '.ttf': 'font/ttf', '.otf': 'font/otf' };
const server = createServer((request, response) => {
  try {
    const path = resolve(root, '.' + decodeURIComponent(new URL(request.url, 'http://127.0.0.1').pathname));
    if (path !== root && !path.startsWith(root + sep)) throw new Error('Invalid path');
    const file = path === root ? resolve(root, 'index.html') : path;
    response.setHeader('Content-Type', mime[extname(file)] ?? 'application/octet-stream');
    response.end(readFileSync(file));
  } catch {
    response.statusCode = 404;
    response.end('Not found');
  }
});
await new Promise(done => server.listen(0, '127.0.0.1', done));
const origin = `http://127.0.0.1:${server.address().port}`;
const browser = await chromium.launch({ executablePath, headless: true, proxy });
const context = await browser.newContext({ viewport: { width: 390, height: 844 }, reducedMotion: 'reduce' });
const page = await context.newPage();
page.setDefaultTimeout(30000);
const errors = [];
const checks = [];
const externalHosts = new Set();
const externalResources = new Map();
page.on('pageerror', error => errors.push(error.message));
page.on('request', request => {
  const url = new URL(request.url());
  if (url.protocol !== 'http:' && url.protocol !== 'https:') return;
  if (url.hostname !== '127.0.0.1') {
    externalHosts.add(url.hostname);
    // Keep useful diagnostics without query strings, credentials or proxy settings.
    const resource = { host: url.hostname, path: url.pathname, type: request.resourceType() };
    externalResources.set(JSON.stringify(resource), resource);
  }
});
async function labels() {
  return page.locator('flt-semantics').evaluateAll(nodes => nodes
    .map(node => node.getAttribute('aria-label') ?? node.textContent?.trim())
    .filter(Boolean));
}
async function expectLabel(fragment) {
  await page.waitForFunction(text => [...document.querySelectorAll('flt-semantics')]
    .some(node => (node.getAttribute('aria-label') ?? node.textContent ?? '').includes(text)), fragment);
}
async function enableAccessibility() {
  const placeholder = page.locator('flt-semantics-placeholder');
  await placeholder.waitFor({ state: 'attached', timeout: 15000 });
  await placeholder.evaluate(element => {
    const bounds = element.getBoundingClientRect();
    element.dispatchEvent(new MouseEvent('click', {
      bubbles: true,
      clientX: (bounds.left + bounds.right) / 2,
      clientY: (bounds.top + bounds.bottom) / 2,
    }));
  });
  await page.waitForSelector('flt-semantics[role]', { state: 'attached', timeout: 15000 });
}
async function focusNotesEditor(label) {
  const editor = page.getByRole('textbox', { name: label, exact: true });
  await editor.click();
  // Flutter initializes the DOM value and input handlers on activation. Before
  // this update, a restored value can be visible on canvas while the DOM is empty.
  await page.waitForFunction(text => document.activeElement?.getAttribute('aria-label') === text
    && document.activeElement.getAttribute('autocorrect') === 'on', label);
  return editor;
}
async function scrollTo(role, name) {
  for (let attempt = 0; attempt < 12; attempt++) {
    // A string identifies one control. Substring matching would also select
    // "Fermer et enregistrer mes notes" when looking for the save button.
    const target = page.getByRole(role, { name, exact: typeof name === 'string' });
    if (await target.count()) {
      await target.first().scrollIntoViewIfNeeded();
      return target.first();
    }
    await page.mouse.move(190, 550);
    await page.mouse.wheel(0, 600);
    // Wait on a browser animation frame, not an arbitrary timer.
    await page.evaluate(() => new Promise(done => requestAnimationFrame(() => requestAnimationFrame(done))));
  }
  throw new Error(`Control not reached: ${String(name)}`);
}

let failed = null;
try {
  await page.goto(origin, { waitUntil: 'networkidle', timeout: 90000 });
  await enableAccessibility();
  await page.getByRole('button', { name: 'BIBLIOTHÈQUE DE SOURCES' }).click();
  await expectLabel('19 document(s) hors connexion');
  await page.screenshot({ path: resolve(evidence, '01-library-mobile.png') });
  checks.push('library_mobile');
  assert.equal(externalHosts.size, 0, 'The bundled app must not need an external CDN.');

  await context.setOffline(true);
  await page.getByRole('textbox').fill('fichier');
  await expectLabel('passage(s) retrouvé(s)');
  const result = await scrollTo('button', /fichier/i);
  await result.click();
  await page.getByRole('button', { name: 'Mes notes de lecture' }).waitFor();
  await page.screenshot({ path: resolve(evidence, '02-passage-offline.png') });
  checks.push('offline_passage_search_and_reading');

  await page.getByRole('button', { name: 'Ajouter aux favoris' }).click();
  await page.getByRole('button', { name: 'Mes notes de lecture' }).click();
  await page.getByRole('button', { name: 'Fermer et enregistrer mes notes' }).waitFor();
  const note = 'Observation de test : note locale liée à la version documentaire. → ★ H₂ 10⁶ 😀 太郎 景';
  const editorLabel = 'Mes observations, essais et questions';
  const editor = await focusNotesEditor(editorLabel);
  await editor.fill(note);
  // The framework's character counter confirms it received the input event.
  const noteLength = [...new Intl.Segmenter('fr', { granularity: 'grapheme' }).segment(note)].length;
  await expectLabel(`${100000 - noteLength} characters remaining`);
  await (await scrollTo('button', 'ENREGISTRER MES NOTES')).click();
  await expectLabel('Notes de lecture enregistrées.');
  const saved = await page.evaluate(() => JSON.parse(localStorage.getItem('dev.coderebuild.code_libre/progress-v1')));
  assert.equal(saved.xp, 0);
  assert.equal(saved.completed.length, 0);
  assert.equal(saved.sourceBookmarks.length, 1);
  assert(Object.values(saved.sourceNotes).includes(note));
  checks.push('notes_bookmarks_persist_without_quiz_points');

  await page.getByRole('button', { name: 'Fermer et enregistrer mes notes' }).click();
  await editor.waitFor({ state: 'hidden' });
  await page.getByRole('button', { name: 'Provenance et licence' }).click();
  // The previous reader also has an original button. Let its route leave before
  // searching the lazily rendered provenance page for that control.
  await page.getByRole('button', { name: 'Mes notes de lecture', exact: true }).waitFor({ state: 'hidden' });
  const original = await scrollTo('button', 'OUVRIR L’ORIGINAL');
  await page.screenshot({ path: resolve(evidence, '03-provenance.png') });
  await context.setOffline(false);
  const [popup] = await Promise.all([context.waitForEvent('page'), original.click()]);
  // A new tab initially has no committed destination. Wait for the original
  // itself, since the blank tab can already report DOMContentLoaded.
  await popup.waitForURL('https://docs.python.org/**', { waitUntil: 'domcontentloaded', timeout: 60000 });
  assert.equal(new URL(popup.url()).hostname, 'docs.python.org');
  assert((await popup.title()).includes('Python'));
  checks.push('original_opened_through_configured_browser_proxy');
  await popup.close();

  await page.reload({ waitUntil: 'networkidle' });
  await enableAccessibility();
  await page.getByRole('button', { name: 'BIBLIOTHÈQUE DE SOURCES' }).click();
  await expectLabel('16 document(s) hors connexion');
  await page.getByRole('checkbox', { name: 'Mes favoris', exact: true }).click();
  await page.getByRole('checkbox', { name: 'Mes favoris', exact: true, checked: true }).waitFor();
  await expectLabel('1 document(s) hors connexion');
  await page.setViewportSize({ width: 320, height: 640 });
  await page.screenshot({ path: resolve(evidence, '04-favorites-small.png') });
  checks.push('favorites_survive_reload_and_small_viewport');
  await page.getByRole('button', { name: /Original hors connexion/ }).click();
  await page.getByRole('button', { name: 'Mes notes de lecture', exact: true }).click();
  await focusNotesEditor(editorLabel);
  assert.equal(await editor.inputValue(), note);
  await page.screenshot({ path: resolve(evidence, '05-notes-restored-small.png') });
  checks.push('notes_survive_reload_and_reopening');
  assert.equal(externalHosts.size, 0, 'Reading and editing notes must not request external fonts.');
  assert.deepEqual(errors, []);
} catch (error) {
  failed = error.message;
  await page.screenshot({ path: resolve(evidence, 'failure.png') }).catch(() => {});
  writeFileSync(resolve(evidence, 'semantics.json'), JSON.stringify(await labels().catch(() => []), null, 2));
  console.error(error.stack ?? error.message);
} finally {
  writeFileSync(resolve(evidence, 'report.json'), JSON.stringify({
    status: failed ? 'failed' : 'passed', proxy: 'configured; secrets omitted',
    checks, errors, externalHosts: [...externalHosts], externalResources: [...externalResources.values()],
    failure: failed, at: new Date().toISOString(),
  }, null, 2));
  await browser.close();
  await new Promise(done => server.close(done));
}
console.log(JSON.stringify({ passed: checks.length, failure: failed, evidence }));
if (failed) process.exitCode = 1;
