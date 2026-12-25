// Independent QA of an existing Flutter Web build. Never builds or downloads a browser.
// All navigation and HTTP traffic stay on one loopback origin, without a proxy.
import assert from 'node:assert/strict';
import { createHash } from 'node:crypto';
import { createServer } from 'node:http';
import { existsSync, mkdirSync, readFileSync, readdirSync, statSync, writeFileSync } from 'node:fs';
import { dirname, extname, join, relative, resolve, sep } from 'node:path';
import { fileURLToPath } from 'node:url';
import { chromium } from 'playwright-core';

const project = resolve(dirname(fileURLToPath(import.meta.url)), '../..');
const progressKey = 'dev.coderebuild.code_libre/progress-v1';
const defaultViewports = ['320x640', '390x844', '1280x900'];
const beginnerCourses = [
  { id: 'django', name: 'Django', introduction: 'Introduction à Django' },
  { id: 'php', name: 'PHP', introduction: 'Introduction à PHP' },
  { id: 'python', name: 'Python', introduction: 'Introduction à Python' },
];
const workspaces = [
  { id: 'python', name: 'Python', lessonId: 'py-variable',
    title: 'Nommer une valeur et rendre un résultat', indent: '    ' },
  { id: 'javascript', name: 'JavaScript', lessonId: 'javascript-zero-introduction',
    title: 'Introduction à JavaScript', indent: '  ' },
];
const suppliedDocumentCases = [
  { id: 'javascript-page18', courseId: 'javascript', name: 'JavaScript', documentId: 'javascript-2020', page: 18 },
  { id: 'python-page8', courseId: 'python', name: 'Python', documentId: 'python-2022', page: 8 },
];

function usage() {
  console.log(`Usage: node tools/web_validation/check_beginner_app.mjs --existing-build [options]

  --existing-build          Acknowledge that the parent has finished the web build.
  --build-dir PATH          Existing build directory (default: app/build/web).
  --target URL              Optional existing server; http://127.0.0.1 or localhost only.
  --evidence PATH           New evidence directory (default: local Temp/opencode).
  --suite all|beginners|editors|documents   Scope (default: all).
  --viewports LIST          Comma-separated WIDTHxHEIGHT (default: ${defaultViewports.join(',')}).
  --runtime auto|required|off    Missing run button => skipped/failed/skipped (default: auto).
  --documents auto|required|off  Separate JavaScript page-18 render checks (default: auto).
  --headed                 Show the installed/cached Chromium browser.
  --help                   Show this help; no application validation.

BROWSER_EXECUTABLE may select an existing Chrome/Edge/Chromium executable.
Exit codes: 0 all selected checks passed; 1 failure; 2 incomplete (skipped checks).
No build, browser install, external proxy, or external site is used.`);
}

function defaultEvidence() {
  const stamp = `${new Date().toISOString().replace(/[:.]/g, '-')}-${process.pid}`;
  const approvedTemp = join(process.env.LOCALAPPDATA ?? 'C:/Users/Eudes Johnson/AppData/Local', 'Temp/opencode');
  return resolve(approvedTemp, `qa-debutants-0.9-${stamp}`);
}

function options(argv) {
  const config = { existingBuild: false, buildDir: resolve(project, 'app/build/web'),
    evidence: defaultEvidence(), target: null,
    suite: 'all', viewports: defaultViewports, runtime: 'auto', documents: 'auto', headed: false };
  for (let index = 0; index < argv.length; index++) {
    const flag = argv[index];
    if (flag === '--existing-build') config.existingBuild = true;
    else if (flag === '--headed') config.headed = true;
    else if (flag === '--help' || flag === '-h') return null;
    else {
      const value = argv[++index];
      assert(value && !value.startsWith('--'), `Missing value for ${flag}`);
      if (flag === '--build-dir') config.buildDir = resolve(value);
      else if (flag === '--evidence') config.evidence = resolve(value);
      else if (flag === '--target') config.target = value;
      else if (flag === '--suite') config.suite = value;
      else if (flag === '--viewports') config.viewports = value.split(',');
      else if (flag === '--runtime') config.runtime = value;
      else if (flag === '--documents') config.documents = value;
      else throw new Error(`Unknown option: ${flag}`);
    }
  }
  assert(['all', 'beginners', 'editors', 'documents'].includes(config.suite), 'Invalid --suite');
  assert(['auto', 'required', 'off'].includes(config.runtime), 'Invalid --runtime');
  assert(['auto', 'required', 'off'].includes(config.documents), 'Invalid --documents');
  assert(config.suite !== 'documents' || config.documents !== 'off', '--suite documents conflicts with --documents off.');
  config.viewports = [...new Set(config.viewports)].map(value => {
    const match = /^(\d{3,4})x(\d{3,4})$/.exec(value);
    assert(match, `Invalid viewport: ${value}`);
    const width = Number(match[1]), height = Number(match[2]);
    assert(width >= 240 && height >= 320, `Viewport too small: ${value}`);
    return { id: value, width, height };
  });
  if (config.target) {
    const target = new URL(config.target);
    assert(target.protocol === 'http:' && ['127.0.0.1', 'localhost', '[::1]'].includes(target.hostname),
      '--target must be a loopback HTTP URL.');
    assert(!target.username && !target.password && !target.search && !target.hash && target.pathname === '/',
      '--target must be a plain loopback origin without credentials, query, hash, or path.');
    config.target = target.origin;
  }
  return config;
}

function browserPath() {
  if (process.env.BROWSER_EXECUTABLE) {
    assert(existsSync(process.env.BROWSER_EXECUTABLE), 'BROWSER_EXECUTABLE does not exist.');
    return process.env.BROWSER_EXECUTABLE;
  }
  const local = process.env.LOCALAPPDATA ?? '';
  const cache = process.env.PLAYWRIGHT_BROWSERS_PATH || join(local, 'ms-playwright');
  const cached = existsSync(cache) ? readdirSync(cache).sort().reverse().flatMap(name => [
    join(cache, name, 'chrome-headless-shell-win64/chrome-headless-shell.exe'),
    join(cache, name, 'chrome-win64/chrome.exe'),
    join(cache, name, 'chrome-win/chrome.exe'),
  ]) : [];
  const found = [
    'C:/Program Files/Google/Chrome/Application/chrome.exe',
    'C:/Program Files (x86)/Google/Chrome/Application/chrome.exe',
    join(local, 'Google/Chrome/Application/chrome.exe'),
    'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',
    'C:/Program Files/Microsoft/Edge/Application/msedge.exe',
    ...cached,
  ].find(existsSync);
  assert(found, 'No existing Chromium browser. Set BROWSER_EXECUTABLE; this script does not install one.');
  return found;
}

function fingerprint(path) {
  if (!existsSync(path)) return null;
  const bytes = readFileSync(path);
  return { bytes: bytes.length, modified: statSync(path).mtime.toISOString(),
    sha256: createHash('sha256').update(bytes).digest('hex') };
}

async function serve(root) {
  const mime = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript; charset=utf-8',
    '.mjs': 'text/javascript; charset=utf-8', '.json': 'application/json', '.wasm': 'application/wasm',
    '.png': 'image/png', '.svg': 'image/svg+xml', '.ttf': 'font/ttf', '.otf': 'font/otf',
    '.woff': 'font/woff', '.woff2': 'font/woff2', '.zip': 'application/zip' };
  const server = createServer((request, response) => {
    try {
      if (!['GET', 'HEAD'].includes(request.method)) {
        response.writeHead(405); response.end(); return;
      }
      const pathname = decodeURIComponent(new URL(request.url, 'http://127.0.0.1').pathname);
      const candidate = resolve(root, `.${pathname}`);
      if (candidate !== root && !candidate.startsWith(root + sep)) {
        response.writeHead(403); response.end('Forbidden'); return;
      }
      const file = candidate === root ? resolve(root, 'index.html') : candidate;
      if (!existsSync(file) || !statSync(file).isFile()) {
        response.writeHead(404); response.end('Not found'); return;
      }
      response.setHeader('Cache-Control', 'no-store');
      response.setHeader('Content-Type', mime[extname(file)] ?? 'application/octet-stream');
      response.end(request.method === 'HEAD' ? undefined : readFileSync(file));
    } catch {
      response.writeHead(400); response.end('Bad request');
    }
  });
  await new Promise((done, reject) => {
    server.once('error', reject);
    server.listen(0, '127.0.0.1', done);
  });
  return { server, origin: `http://127.0.0.1:${server.address().port}` };
}

const escapeRegExp = value => value.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
const scrollInsets = new WeakMap();
const badLayout = /A RenderFlex overflowed|(?:BOTTOM|RIGHT) OVERFLOWED|EXCEPTION CAUGHT BY|RenderBox was not laid out|BoxConstraints forces|Another exception was thrown/i;
const runtimeSteps = ['runtime_output', 'runtime_error', 'runtime_syntax_error', 'runtime_stop', 'runtime_recovery'];

async function frame(page) {
  await page.evaluate(() => new Promise(done => requestAnimationFrame(() => requestAnimationFrame(done))));
}

async function scrollPage(page, delta) {
  // Stay outside the padded editor so a wheel gesture scrolls the page, not its textarea.
  await page.mouse.move((scrollInsets.get(page) ?? 0) + 4, Math.round(page.viewportSize().height * .6));
  await page.mouse.wheel(0, delta);
  await frame(page);
}

async function scrollToTop(page) {
  await scrollPage(page, -1000000);
  await scrollPage(page, -1000000);
}

async function semantics(page) {
  return page.locator('flt-semantics').evaluateAll(nodes => nodes.map(node => ({
    role: node.getAttribute('role'), label: node.getAttribute('aria-label') ?? node.textContent?.trim() ?? '',
    value: node.getAttribute('aria-valuetext'), selected: node.getAttribute('aria-selected'),
    rect: (() => { const r = node.getBoundingClientRect();
      return { x: r.x, y: r.y, width: r.width, height: r.height }; })(),
  })).filter(node => node.label || node.role));
}

async function expectLabel(page, text, { exact = false, timeout = 15000 } = {}) {
  await page.waitForFunction(({ text, exact }) => [...document.querySelectorAll('flt-semantics')]
    .some(node => {
      const label = node.getAttribute('aria-label') ?? node.textContent?.trim() ?? '';
      return exact ? label.trim() === text : label.includes(text);
    }), { text, exact }, { timeout });
}

async function enableSemantics(page) {
  await page.waitForFunction(() => document.querySelector('flt-semantics[role]') ||
    document.querySelector('flt-semantics-placeholder'), null, { timeout: 30000 });
  if (!await page.locator('flt-semantics[role]').count()) {
    const placeholder = page.locator('flt-semantics-placeholder');
    assert.equal(await placeholder.count(), 1, 'Flutter semantics activation placeholder missing or ambiguous.');
    await placeholder.evaluate(element => {
      const r = element.getBoundingClientRect();
      element.dispatchEvent(new MouseEvent('click', { bubbles: true,
        clientX: (r.left + r.right) / 2, clientY: (r.top + r.bottom) / 2 }));
    });
  }
  await page.locator('flt-semantics[role]').first().waitFor({ state: 'attached', timeout: 30000 });
  await page.getByRole('button', { name: 'Choisir un parcours', exact: true }).waitFor();
}

async function boundsInViewport(page, locator, label) {
  const box = await locator.boundingBox();
  const viewport = page.viewportSize();
  assert(box && box.width > 0 && box.height > 0, `No rendered bounds: ${label}`);
  assert(box.x >= -1 && box.x + box.width <= viewport.width + 1,
    `Horizontal clipping: ${label} ${JSON.stringify(box)} at ${viewport.width}px`);
  assert(box.y >= -1 && box.y + box.height <= viewport.height + 1,
    `Vertical clipping/unreachable control: ${label} ${JSON.stringify(box)} at ${viewport.height}px`);
  return box;
}

// Canvas widgets are virtualized: use wheel input to reach controls, not DOM-only scrolling.
async function reach(page, locator, label, { maxScrolls = 40, bottom = false } = {}) {
  for (let attempt = 0; attempt <= maxScrolls; attempt++) {
    const count = await locator.count();
    assert(count <= 1, `Ambiguous control (${count} matches): ${label}`);
    const distance = bottom ? 1000000 : Math.round(page.viewportSize().height * .6);
    // If a virtualized control is absent above the current scroll position, a downward
    // sweep cannot discover it. Spend the second half of the bounded search going up.
    let delta = distance * (attempt < Math.ceil(maxScrolls / 2) ? 1 : -1);
    if (count === 1) {
      const box = await locator.boundingBox();
      if (box && box.y >= 0 && box.y + box.height <= page.viewportSize().height) {
        await boundsInViewport(page, locator, label);
        await locator.waitFor({ state: 'visible' });
        return locator;
      }
      if (box) delta = box.y < 0 ? -distance : distance;
    }
    if (attempt === maxScrolls) break;
    await scrollPage(page, delta);
  }
  throw new Error(`Control not reached after ${maxScrolls} scrolls: ${label}`);
}

async function button(page, name, options) {
  return reach(page, page.getByRole('button', { name, exact: typeof name === 'string' }), String(name), options);
}

async function clickButton(page, name, options) {
  const control = await button(page, name, options);
  assert(await control.isEnabled(), `Disabled control: ${String(name)}`);
  await control.click();
  await frame(page);
}

async function tab(page, name) {
  // Flutter versions expose Material tabs as either a tab or a button with a tab-position suffix.
  const pattern = new RegExp(`^${escapeRegExp(name)}(?:$|\\s)`);
  const target = page.getByRole('tab', { name: pattern }).or(page.getByRole('button', { name: pattern }));
  assert.equal(await target.count(), 1, `Missing or ambiguous ${name} tab`);
  await target.scrollIntoViewIfNeeded();
  await boundsInViewport(page, target, `tab ${name}`);
  assert(await target.isEnabled(), `Disabled ${name} tab`);
  await target.click();
  await frame(page);
}

async function focusedTextbox(page, name = null) {
  const locator = page.getByRole('textbox', name ? { name, exact: true } : {})
    .and(page.locator(':not([aria-readonly="true"]):not([readonly])'));
  // A lazily rendered editor above the console can be absent from semantics entirely.
  const box = await locator.count() === 1 ? await locator.boundingBox() : null;
  if (!box || box.y < 0) await scrollToTop(page);
  await reach(page, locator, name ?? 'code-editor (unique editable textbox)');
  await locator.click();
  // Flutter updates the real textarea and its restored value only after activation.
  await page.waitForFunction(() => {
    const active = document.activeElement;
    return ['TEXTAREA', 'INPUT'].includes(active?.tagName) && active.hasAttribute('autocorrect');
  });
  const active = page.locator('textarea:focus, input:focus');
  assert.equal(await active.count(), 1, 'The real Flutter text input did not receive focus.');
  assert(await active.isEditable(), 'Expected an editable input.');
  return active;
}

async function reachOutput(page, text) {
  // QA output markers contain only ASCII letters, digits and underscores.
  assert(/^[A-Za-z0-9_]+$/.test(text), 'Unsafe QA output marker.');
  const output = page.locator(`flt-semantics[aria-label*="${text}"]`);
  await reach(page, output, `console output ${text}`, { maxScrolls: 15 });
}

async function progress(page) {
  return page.evaluate(key => {
    const raw = localStorage.getItem(key);
    if (raw === null) throw new Error('Progress storage is missing.');
    return JSON.parse(raw);
  }, progressKey);
}

async function expectDraft(page, lessonId, source) {
  await page.waitForFunction(({ key, lessonId, source }) => {
    const raw = localStorage.getItem(key);
    return raw !== null && JSON.parse(raw).drafts?.[lessonId] === source;
  }, { key: progressKey, lessonId, source });
  const saved = await progress(page);
  assert.equal(saved.drafts[lessonId], source, 'Persisted draft differs from the actual editor text.');
  assert.equal(saved.xp, 0, 'Editing/execution must not grant quiz points.');
  assert.deepEqual(saved.completed, [], 'Editing/execution must not complete lessons.');
}

async function selectCourse(page, course) {
  await clickButton(page, 'Choisir un parcours');
  const search = await focusedTextbox(page, 'Rechercher');
  await search.fill(course.name);
  await clickButton(page, new RegExp(`\\b${escapeRegExp(course.name)}\\b`));
  await page.getByRole('button', { name: 'Choisir un parcours', exact: true }).waitFor();
  assert.equal((await progress(page)).course, course.id, 'The catalogue selected another course.');
  await expectLabel(page, 'TON COURS');
}

async function openWorkspace(page, workspace) {
  await clickButton(page, /^Voir le programme\b/);
  const search = await focusedTextbox(page, 'Rechercher dans ce cours');
  await search.fill(workspace.title);
  await clickButton(page, new RegExp(escapeRegExp(workspace.title)));
  await expectLabel(page, workspace.title);
  await tab(page, 'Code');
  return focusedTextbox(page);
}

async function reloadHome(page) {
  await page.reload({ waitUntil: 'domcontentloaded', timeout: 60000 });
  await enableSemantics(page);
}

async function runRuntime(qa, workspace) {
  if (qa.config.runtime === 'off') {
    for (const name of runtimeSteps) qa.skip(name, '--runtime off: intentionally not executed.');
    return;
  }
  let runControl;
  try { runControl = await button(qa.page, 'Exécuter', { bottom: true, maxScrolls: 12 }); }
  catch (error) {
    // An existing but clipped/ambiguous button is a defect, not an unavailable capability.
    if (await qa.page.getByRole('button', { name: 'Exécuter', exact: true }).count()) throw error;
    if (qa.config.runtime === 'required') throw error;
    for (const name of runtimeSteps) qa.skip(name, `Run button unavailable: ${error.message}`);
    return;
  }
  assert(await runControl.isEnabled(), 'The run button exists but is disabled.');
  const python = workspace.id === 'python';
  const token = `${python ? 'PY' : 'JS'}_${Date.now().toString(36)}`;
  const output = `QA_${token}_OK`;
  // The whole expected output must not occur in the editor, so source text cannot satisfy the assertion.
  const program = python ? `print("QA_" + "${token}_OK")` : `console.log("QA_" + "${token}_OK");`;
  const edit = async source => {
    const input = await focusedTextbox(qa.page);
    await input.fill(source);
    assert.equal(await input.inputValue(), source);
  };
  const run = async () => clickButton(qa.page, 'Exécuter', { bottom: true, maxScrolls: 15 });
  const terminal = async text => expectLabel(qa.page, text, { exact: true, timeout: 65000 });

  await qa.step('runtime_output', async () => {
    assert(!program.includes(output), 'Invalid QA marker: expected output occurs in source.');
    await edit(program);
    await run();
    await terminal('Exécution terminée');
    await expectLabel(qa.page, output, { timeout: 5000 });
    await reachOutput(qa.page, output);
    await qa.capture('runtime-output');
    return { expected: output, program };
  });
  await qa.step('runtime_error', async () => {
    const message = `QA_${token}_ERROR`;
    const source = python ? `raise ValueError("QA_" + "${token}_ERROR")`
      : `throw new Error("QA_" + "${token}_ERROR");`;
    assert(!source.includes(message));
    await edit(source);
    await run();
    await terminal('Erreur d’exécution');
    await expectLabel(qa.page, message);
    await reachOutput(qa.page, message);
    await qa.capture('runtime-error');
    return { expected: message };
  });
  await qa.step('runtime_syntax_error', async () => {
    await edit(python ? 'if True print("erreur")' : 'const = ;');
    await run();
    await terminal('Erreur d’exécution');
    await expectLabel(qa.page, 'SyntaxError');
  });
  await qa.step('runtime_stop', async () => {
    await edit(python ? 'while True:\n    pass' : 'while (true) {}');
    await run();
    // Warm runtime already executed above. Wait for actual running, then stop through the UI.
    await expectLabel(qa.page, 'Exécution en cours…', { exact: true, timeout: 65000 });
    await clickButton(qa.page, 'Arrêter', { maxScrolls: 2 });
    await terminal('Exécution arrêtée');
    await qa.page.getByRole('button', { name: 'Exécuter', exact: true }).waitFor();
    await qa.capture('runtime-stopped');
  });
  await qa.step('runtime_recovery', async () => {
    await edit(program);
    await run();
    await terminal('Exécution terminée');
    await expectLabel(qa.page, output);
    assert.equal((await progress(qa.page)).xp, 0);
    assert.deepEqual((await progress(qa.page)).completed, []);
  });
}

async function beginnerScenario(qa, course) {
  await qa.step('catalogue_selection', async () => {
    await selectCourse(qa.page, course);
    await qa.layout('home');
    await qa.capture('home');
  });
  await qa.step('home_starts_zero_introduction', async () => {
    await clickButton(qa.page, 'Commencer le cours');
    await expectLabel(qa.page, course.introduction, { exact: true });
    for (const name of ['Cours', 'Quiz', 'Code', 'Exemples']) {
      await tab(qa.page, name);
      if (name === 'Code') await focusedTextbox(qa.page);
    }
    await tab(qa.page, 'Cours');
    await qa.layout('introduction');
    await qa.capture('zero-introduction');
    await clickButton(qa.page, 'Fermer et sauvegarder le brouillon');
    return { expectedLessonId: `${course.id}-zero-introduction`, observedTitle: course.introduction,
      lessonIdentity: 'UI title and catalogue course; Dart keys are not DOM attributes.' };
  });
  await qa.step('home_has_one_start_action', async () => {
    await scrollToTop(qa.page);
    assert.equal(await qa.page.getByRole('button', { name: 'Commencer le cours', exact: true }).count(), 1);
    assert.equal(await qa.page.getByRole('button', { name: 'Introduction et mode d’emploi', exact: true }).count(), 0,
      'A fresh course must not duplicate its primary start action.');
  });
  await qa.step('outline_introduction', async () => {
    await clickButton(qa.page, /^Voir le programme\b/);
    await clickButton(qa.page, 'Commencer les leçons guidées');
    await expectLabel(qa.page, course.introduction, { exact: true });
    await qa.layout('outline-introduction');
    await clickButton(qa.page, 'Fermer et sauvegarder le brouillon');
  });
  await qa.step('documentation_at_end', async () => {
    await button(qa.page, 'Ouvrir la documentation', { bottom: true, maxScrolls: 80 });
    await expectLabel(qa.page, 'Documentation', { exact: true });
    await qa.layout('outline-footer');
    await qa.capture('outline-documentation-footer');
    await clickButton(qa.page, 'Ouvrir la documentation');
    await expectLabel(qa.page, 'Pour aller plus loin', { exact: true });
    await expectLabel(qa.page, `Les ressources de ${course.name}`);
    await button(qa.page, 'Manuels et parcours pas à pas');
    await qa.layout('documentation');
    await qa.capture('documentation');
  });
}

async function editorScenario(qa, workspace) {
  let source;
  await qa.step('workspace_reached_from_catalogue', async () => {
    await selectCourse(qa.page, workspace);
    await openWorkspace(qa.page, workspace);
    await qa.layout('editor-initial');
  });
  await qa.step('unicode_input_and_indent', async () => {
    const comment = workspace.id === 'python' ? '#' : '//';
    source = `${comment} QA : éèà — e\u0301 太郎 😀 ★ H₂ 10⁶\n${comment}\tTabulation conservée\n` +
      `${comment} ${'mot_sans_espace_'.repeat(18)}\n` +
      (workspace.id === 'python' ? 'print("Bonjour, étoile 🌟")' : 'console.log("Bonjour, étoile 🌟");');
    const input = await focusedTextbox(qa.page);
    await input.fill(source);
    await input.press('Control+Home');
    await clickButton(qa.page, 'Indenter');
    source = workspace.indent + source;
    assert.equal(await (await focusedTextbox(qa.page)).inputValue(), source,
      'Indent must preserve exact Unicode and insert spaces at the caret.');
    await tab(qa.page, 'Quiz');
    await tab(qa.page, 'Code');
    assert.equal(await (await focusedTextbox(qa.page)).inputValue(), source, 'Tab change lost the draft.');
    await qa.layout('editor-unicode');
    await qa.capture('editor-unicode');
    return { utf16Length: source.length, includesTab: source.includes('\t'),
      includesCombiningAccent: source.includes('e\u0301') };
  });
  await qa.step('explicit_save', async () => {
    await clickButton(qa.page, 'Enregistrer');
    await expectLabel(qa.page, 'Ton code est enregistré.');
    await expectDraft(qa.page, workspace.lessonId, source);
  });
  await qa.step('copy_exact_text', async () => {
    await clickButton(qa.page, 'Copier');
    await expectLabel(qa.page, 'Code copié.');
    assert.equal(await qa.page.evaluate(() => navigator.clipboard.readText()), source,
      'The clipboard must contain the actual Unicode draft.');
  });
  await qa.step('saved_unicode_survives_reload', async () => {
    await reloadHome(qa.page);
    assert.equal((await progress(qa.page)).course, workspace.id);
    const input = await openWorkspace(qa.page, workspace);
    assert.equal(await input.inputValue(), source, 'Reload/reopen lost or normalized Unicode.');
    await expectDraft(qa.page, workspace.lessonId, source);
    await qa.layout('editor-restored');
    await qa.capture('editor-restored-after-reload');
  });
  await qa.step('internal_close_saves_latest_draft', async () => {
    source += workspace.id === 'python' ? '\n# Dernière saisie avant fermeture 🌙' : '\n// Dernière saisie avant fermeture 🌙';
    await (await focusedTextbox(qa.page)).fill(source);
    await clickButton(qa.page, 'Fermer et sauvegarder le brouillon');
    await expectDraft(qa.page, workspace.lessonId, source);
    const search = await focusedTextbox(qa.page, 'Rechercher dans ce cours');
    await search.fill(workspace.title);
    await clickButton(qa.page, new RegExp(escapeRegExp(workspace.title)));
    await tab(qa.page, 'Code');
    assert.equal(await (await focusedTextbox(qa.page)).inputValue(), source, 'Internal close/reopen lost the final edit.');
  });
  await runRuntime(qa, workspace);
}

function builtAsset(config, asset) {
  assert(/^assets\/[a-zA-Z0-9_./-]+$/.test(asset) && !asset.split('/').includes('..'), 'Unsafe bundled asset path.');
  return [join(config.buildDir, 'assets', asset), join(config.buildDir, asset)].find(existsSync) ?? null;
}

async function documentScenario(qa, spec) {
  const prefix = `page${spec.page}`;
  const names = [`${prefix}_metadata`, `${prefix}_navigation`, `${prefix}_render_capture`];
  const unavailable = (name, reason) => {
    if (qa.config.documents === 'required') throw new Error(reason);
    qa.skip(name, reason);
  };
  const indexPath = builtAsset(qa.config, 'assets/documentary/course_documents.json');
  if (!indexPath) {
    for (const name of names) unavailable(name, 'Supplied-document index is absent from this build.');
    return;
  }
  let document, part, suppliedPage, chapter;
  await qa.step(`${prefix}_metadata`, async () => {
    const index = JSON.parse(readFileSync(indexPath, 'utf8'));
    document = index.documents.find(row => row.id === spec.documentId && row.courseIds.includes(spec.courseId));
    assert(document, `Supplied document ${spec.documentId} is missing from the built index.`);
    part = document.parts.find(row => row.firstPage <= spec.page && row.lastPage >= spec.page);
    assert(part, `Page ${spec.page} is missing from the built document index.`);
    const partPath = builtAsset(qa.config, part.asset);
    assert(partPath, `Built document text part missing: ${part.asset}`);
    assert.equal(fingerprint(partPath).sha256, part.sha256, 'Built document part checksum differs from the index.');
    suppliedPage = JSON.parse(readFileSync(partPath, 'utf8')).pages.find(row => row.number === spec.page);
    assert(suppliedPage, `Built text part has no page ${spec.page}.`);
    chapter = document.chapters.filter(row => row.page <= spec.page).sort((a, b) => b.page - a.page)[0];
    assert(chapter && chapter.page >= spec.page - 4, 'No nearby chapter entry can reach the target page with a few reader actions.');
    return { documentId: document.id, title: document.title, chapter: chapter.title, chapterPage: chapter.page,
      imageBoxes: suppliedPage.imageBoxes?.length ?? 0, renderMetadataPresent: Boolean(suppliedPage.render),
      partSha256: part.sha256 };
  });
  await qa.step(`${prefix}_navigation`, async () => {
    await selectCourse(qa.page, { id: spec.courseId, name: spec.name });
    await clickButton(qa.page, /^Voir le programme\b/);
    await clickButton(qa.page, 'Ouvrir la documentation', { bottom: true, maxScrolls: 80 });
    await expectLabel(qa.page, 'Les documents de ton cours', { exact: true });
    await clickButton(qa.page, new RegExp(escapeRegExp(document.title)));
    await expectLabel(qa.page, 'Chapitre par chapitre', { exact: true });
    await clickButton(qa.page, new RegExp(escapeRegExp(chapter.title)));
    // The reader itself is constrained to 850px; scroll inside its left padding on desktop.
    scrollInsets.set(qa.page, Math.max(0, (qa.page.viewportSize().width - 850) / 2));
    for (let number = chapter.page; number < spec.page; number++) {
      await expectLabel(qa.page, `Page ${number} sur ${document.pages}`, { exact: true });
      await clickButton(qa.page, 'J’ai lu, page suivante', { bottom: true, maxScrolls: 40 });
    }
    await expectLabel(qa.page, `Page ${spec.page} sur ${document.pages}`, { exact: true });
    if (suppliedPage.render) await expectLabel(qa.page, 'Lire et sélectionner le texte', { exact: true });
    else {
      const fragment = suppliedPage.text.trim().split('\n')[0].slice(0, 90);
      assert(fragment.length > 10, 'The target page has no meaningful extracted text to identify the loaded page.');
      await expectLabel(qa.page, fragment);
    }
    await qa.layout(`supplied-${spec.id}`);
    await qa.capture(`${spec.id}-reader`);
  });
  const renderPath = suppliedPage.render ? builtAsset(qa.config, suppliedPage.render.asset) : null;
  if (!renderPath) {
    unavailable(`${prefix}_render_capture`, `Page ${spec.page} text is available, but its page image is not bundled yet; the layout of the PDF example is not validated.`);
    qa.result.observations.push('Selectable text alone does not demonstrate the layout of the original example code.');
    return;
  }
  await qa.step(`${prefix}_render_capture`, async () => {
    assert.equal(fingerprint(renderPath).sha256, suppliedPage.render.sha256, 'Page render checksum differs from metadata.');
    const image = qa.page.getByRole('img', { name: `Page ${spec.page}, texte et illustrations du document`, exact: true });
    await image.waitFor({ state: 'attached', timeout: 30000 });
    await reach(qa.page, image, `${spec.id} document image`, { maxScrolls: 25 });
    const before = await image.boundingBox();
    await qa.capture(`${spec.id}-render`);
    await image.hover();
    await qa.page.mouse.wheel(0, -160);
    await frame(qa.page);
    await qa.capture(`${spec.id}-code-zoom`);
    const after = await image.boundingBox();
    qa.result.observations.push(`Inspect ${spec.id}-render and code-zoom screenshots for readable code; glyph recognition is not automated.`);
    return { renderSha256: suppliedPage.render.sha256, beforeZoomGesture: before, afterZoomGesture: after,
      visualReviewRequired: true };
  });
  if (spec.courseId === 'python') {
    await qa.step('page8_example_execution', async () => {
      await clickButton(qa.page, 'Expérimenter cette page', { bottom: true });
      const input = await focusedTextbox(qa.page);
      const source = await input.inputValue();
      assert(source.includes('\n    somme = somme + i\nprint(somme)'),
        'The PDF example lost its indentation on the way to the editor.');
      await clickButton(qa.page, 'Exécuter', { bottom: true, maxScrolls: 20 });
      await expectLabel(qa.page, 'Exécution terminée', { exact: true, timeout: 65000 });
      await expectLabel(qa.page, '55', { exact: true });
      await qa.capture('python-page8-execution');
      assert.equal((await progress(qa.page)).xp, 0);
      return { expected: '55', indentationPreserved: true };
    });
  }
}

async function main(config) {
  // Refuse to replace an earlier campaign's evidence.
  assert(!existsSync(config.evidence) || readdirSync(config.evidence).length === 0,
    `Evidence directory must be new or empty: ${config.evidence}`);
  mkdirSync(config.evidence, { recursive: true });
  const report = { schemaVersion: 1, scope: 'beginner-web-0.9', status: 'running', coreStatus: 'not_run',
    started: new Date().toISOString(), config, origin: null, browser: null,
    networkPolicy: 'one loopback origin only; direct browser connection; service workers blocked',
    build: {}, scenarios: [], fatal: null, limits: [
      'Existing web build only; no Android/iOS device or virtual keyboard tested.',
      'Canvas layout: document width, requested control bounds, semantics/error logs, and screenshots; visual review still required.',
      'The UI title identifies introductions; Flutter Dart keys are not exposed as DOM test IDs.',
      'Reload persistence is asserted after successful explicit save; unsaved browser refresh is not autosave coverage.',
      'Selected courses/workspaces only; this is not a pedagogical or professional certification.',
      'PDF image checks are separate from core scenarios; screenshots require visual confirmation of readable code.',
    ] };
  const saveReport = () => writeFileSync(join(config.evidence, 'report.json'), JSON.stringify(report, null, 2));
  saveReport();
  let server, browser;
  try {
    assert(config.existingBuild, 'Application not run: --existing-build is required after the parent finishes building.');
    assert(existsSync(join(config.buildDir, 'index.html')), `Existing web build missing: ${config.buildDir}`);
    assert(existsSync(join(config.buildDir, 'main.dart.js')), 'Existing web build is missing main.dart.js.');
    report.build = { directory: config.buildDir, index: fingerprint(join(config.buildDir, 'index.html')),
      main: fingerprint(join(config.buildDir, 'main.dart.js')),
      sourceLessonScreenAtRun: fingerprint(join(project, 'app/lib/ui/lesson_screen.dart')),
      targetCorrespondence: config.target ? 'Not established: external local server selected.' : 'Served directly from the recorded build directory.' };
    const executablePath = browserPath();
    if (config.target) report.origin = config.target;
    else ({ server, origin: report.origin } = await serve(config.buildDir));
    browser = await chromium.launch({ executablePath, headless: !config.headed,
      proxy: { server: 'direct://' }, args: ['--no-proxy-server', '--disable-background-networking', '--disable-component-update'] });
    report.browser = { executablePath, version: browser.version() };

    for (const viewport of config.viewports) {
      const specs = [
        ...(['all', 'beginners'].includes(config.suite) ? beginnerCourses.map(course => ({ kind: 'beginner', course,
          steps: ['boot', 'catalogue_selection', 'home_starts_zero_introduction', 'home_introduction_shortcut',
            'outline_introduction', 'documentation_at_end', 'browser_and_layout_errors'] })) : []),
        ...(['all', 'editors'].includes(config.suite) ? workspaces.map(course => ({ kind: 'editor', course,
          steps: ['boot', 'workspace_reached_from_catalogue', 'unicode_input_and_indent', 'explicit_save', 'copy_exact_text',
            'saved_unicode_survives_reload', 'internal_close_saves_latest_draft', ...runtimeSteps, 'browser_and_layout_errors'] })) : []),
        ...(['all', 'documents'].includes(config.suite) && config.documents !== 'off' ? suppliedDocumentCases.map(course => ({ kind: 'document',
          course, steps: ['boot', `page${course.page}_metadata`, `page${course.page}_navigation`, `page${course.page}_render_capture`,
            ...(course.courseId === 'python' ? ['page8_example_execution'] : []), 'browser_and_layout_errors'] })) : []),
      ];
      for (const spec of specs) {
        const result = { id: `${spec.kind}-${spec.course.id}-${viewport.id}`, kind: spec.kind, viewport,
          status: 'running', checks: [], screenshots: [], layouts: [], observations: [],
          consoleErrors: [], pageErrors: [], failedRequests: [], httpErrors: [], blockedNetwork: [] };
        report.scenarios.push(result);
        const folder = join(config.evidence, result.id);
        mkdirSync(folder, { recursive: true });
        let context, page;
        const qa = { config, result, page: null,
          async capture(name) {
            const path = join(folder, `${name}.png`);
            await page.screenshot({ path });
            result.screenshots.push(relative(config.evidence, path));
          },
          skip(name, reason) { result.checks.push({ name, status: 'skipped', reason }); },
          async step(name, work) {
            const started = Date.now();
            try {
              const details = await work();
              result.checks.push({ name, status: 'passed', milliseconds: Date.now() - started, details });
            } catch (error) {
              result.checks.push({ name, status: 'failed', milliseconds: Date.now() - started,
                error: error.message, stack: error.stack });
              throw error;
            }
          },
          async layout(stage) {
            await frame(page);
            const dimensions = await page.evaluate(() => ({ width: innerWidth, height: innerHeight,
              documentWidth: Math.max(document.documentElement.scrollWidth, document.body.scrollWidth) }));
            assert.equal(dimensions.width, viewport.width, 'Unexpected effective viewport width.');
            assert.equal(dimensions.height, viewport.height, 'Unexpected effective viewport height.');
            assert(dimensions.documentWidth <= dimensions.width + 1, `Document overflow at ${stage}: ${JSON.stringify(dimensions)}`);
            const errors = (await semantics(page)).filter(node => badLayout.test(node.label));
            assert.deepEqual(errors, [], `Flutter layout/error text at ${stage}`);
            result.layouts.push({ stage, ...dimensions });
          },
        };
        try {
          context = await browser.newContext({ viewport: { width: viewport.width, height: viewport.height },
            reducedMotion: 'reduce', locale: 'fr-FR', serviceWorkers: 'block' });
          await context.grantPermissions(['clipboard-read', 'clipboard-write'], { origin: report.origin });
          await context.tracing.start({ screenshots: true, snapshots: true, sources: false });
          await context.route('**/*', async route => {
            const url = new URL(route.request().url());
            if (!['http:', 'https:'].includes(url.protocol) || url.origin === report.origin) return route.continue();
            result.blockedNetwork.push({ origin: url.origin, pathname: url.pathname,
              type: route.request().resourceType() });
            await route.abort('blockedbyclient');
          });
          await context.routeWebSocket('**/*', socket => {
            const url = new URL(socket.url());
            result.blockedNetwork.push({ origin: url.origin, pathname: url.pathname, type: 'websocket' });
            socket.close({ code: 1008, reason: 'Local QA: WebSockets disabled' });
          });
          page = await context.newPage(); qa.page = page;
          page.setDefaultTimeout(15000);
          page.on('pageerror', error => result.pageErrors.push(error.message));
          page.on('console', message => {
            if (message.type() === 'error' || badLayout.test(message.text())) result.consoleErrors.push(message.text());
          });
          page.on('requestfailed', request => {
            const url = new URL(request.url());
            if (url.origin === report.origin) result.failedRequests.push({ pathname: url.pathname, error: request.failure()?.errorText });
          });
          page.on('response', response => {
            if (response.status() >= 400) {
              const url = new URL(response.url());
              result.httpErrors.push({ pathname: url.pathname, status: response.status() });
            }
          });
          context.on('page', popup => {
            if (popup !== page) {
              result.pageErrors.push('Unexpected popup; no external page is part of this campaign.');
              void popup.close().catch(() => {});
            }
          });
          await qa.step('boot', async () => {
            await page.goto(report.origin, { waitUntil: 'domcontentloaded', timeout: 60000 });
            await enableSemantics(page);
            await qa.layout('initial-home');
          });
          if (spec.kind === 'beginner') await beginnerScenario(qa, spec.course);
          else if (spec.kind === 'editor') await editorScenario(qa, spec.course);
          else await documentScenario(qa, spec.course);
          await qa.step('browser_and_layout_errors', async () => {
            await qa.layout('final');
            assert.deepEqual(result.blockedNetwork, [], 'The app requested a resource outside its local origin.');
            assert.deepEqual(result.httpErrors, [], 'Local HTTP errors occurred.');
            assert.deepEqual(result.failedRequests, [], 'Local resource loads failed.');
            assert.deepEqual(result.pageErrors, [], 'Uncaught browser errors occurred.');
            assert.deepEqual(result.consoleErrors, [], 'Browser console/layout errors occurred.');
          });
        } catch (error) {
          result.failure = error.message;
          if (!result.checks.some(check => check.status === 'failed')) {
            result.checks.push({ name: 'scenario_setup_or_runtime', status: 'failed', error: error.message, stack: error.stack });
          }
          if (page && !page.isClosed()) {
            await qa.capture('failure').catch(captureError => result.observations.push(`Screenshot failed: ${captureError.message}`));
            const snapshot = await semantics(page).catch(snapshotError => [{ error: snapshotError.message }]);
            writeFileSync(join(folder, 'failure-semantics.json'), JSON.stringify(snapshot, null, 2));
          }
        } finally {
          for (const name of spec.steps) {
            if (!result.checks.some(check => check.name === name)) result.checks.push({ name, status: 'blocked',
              reason: result.failure ?? 'Scenario ended before this required check.' });
          }
          result.status = result.checks.some(check => ['failed', 'blocked'].includes(check.status)) ? 'failed'
            : result.checks.some(check => check.status === 'skipped') ? 'incomplete' : 'passed';
          if (context) {
            await context.tracing.stop(result.status === 'failed' ? { path: join(folder, 'failure-trace.zip') } : {})
              .catch(error => result.observations.push(`Trace unavailable: ${error.message}`));
            await context.close().catch(error => result.observations.push(`Browser context cleanup: ${error.message}`));
          }
          saveReport();
          console.log(`${result.status.toUpperCase()} ${result.id}${result.failure ? `: ${result.failure}` : ''}`);
        }
      }
    }
    assert(report.scenarios.length > 0, 'No scenarios executed.');
    report.status = report.scenarios.some(result => result.status === 'failed') ? 'failed'
      : report.scenarios.some(result => result.status === 'incomplete') ? 'incomplete' : 'passed';
    const core = report.scenarios.filter(result => result.kind !== 'document');
    report.coreStatus = core.length === 0 ? 'not_selected' : core.some(result => result.status === 'failed') ? 'failed'
      : core.some(result => result.status === 'incomplete') ? 'incomplete' : 'passed';
  } catch (error) {
    report.fatal = { error: error.message, stack: error.stack };
    report.status = 'failed';
    console.error(error.message);
  } finally {
    if (browser) await browser.close().catch(() => {});
    if (server) await new Promise(done => server.close(done));
    report.finished = new Date().toISOString();
    report.summary = { scenarios: report.scenarios.length,
      passed: report.scenarios.filter(result => result.status === 'passed').length,
      failed: report.scenarios.filter(result => result.status === 'failed').length,
      incomplete: report.scenarios.filter(result => result.status === 'incomplete').length,
      checks: report.scenarios.flatMap(result => result.checks).reduce((counts, check) => {
        counts[check.status] = (counts[check.status] ?? 0) + 1; return counts;
      }, {}),
      fullRequestedMatrix: config.suite === 'all' && defaultViewports.every(id => config.viewports.some(v => v.id === id)),
      fullMatrixExecuted: config.suite === 'all' && defaultViewports.every(id =>
        [...beginnerCourses.map(course => `beginner-${course.id}-${id}`),
          ...workspaces.map(course => `editor-${course.id}-${id}`)]
          .every(expected => report.scenarios.some(result => result.id === expected && result.checks.some(check => check.name === 'boot')))),
    };
    saveReport();
  }
  console.log(JSON.stringify({ status: report.status, coreStatus: report.coreStatus, ...report.summary, evidence: config.evidence }));
  process.exitCode = report.status === 'passed' ? 0 : report.status === 'incomplete' ? 2 : 1;
}

try {
  const config = options(process.argv.slice(2));
  if (!config) usage();
  else await main(config);
} catch (error) {
  console.error(error.stack ?? error.message);
  // Invalid CLI arguments and an already occupied evidence path must also leave an explicit report.
  const evidenceIndex = process.argv.indexOf('--evidence');
  const requestedEvidence = evidenceIndex >= 0 ? process.argv[evidenceIndex + 1] : null;
  let evidence = requestedEvidence && !requestedEvidence.startsWith('--') ? resolve(requestedEvidence) : defaultEvidence();
  if (existsSync(evidence) && (!statSync(evidence).isDirectory() || readdirSync(evidence).length > 0)) evidence = defaultEvidence();
  try {
    mkdirSync(evidence, { recursive: true });
    writeFileSync(join(evidence, 'report.json'), JSON.stringify({ schemaVersion: 1, scope: 'beginner-web-0.9',
      status: 'failed', phase: 'startup', at: new Date().toISOString(), scenarios: [],
      fatal: { error: error.message, stack: error.stack },
      summary: { scenarios: 0, passed: 0, fullMatrixExecuted: false } }, null, 2));
    console.error(JSON.stringify({ status: 'failed', phase: 'startup', evidence }));
  } catch (reportError) { console.error(`Cannot write failure report: ${reportError.message}`); }
  process.exitCode = 1;
}
