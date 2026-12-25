// Runs authored reference code only. This is not a service for user programs.
import { readFileSync, existsSync, writeFileSync, mkdirSync, readdirSync } from 'node:fs';
import { dirname, resolve, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { chromium } from 'playwright-core';
import { build } from 'esbuild';
import assert from 'node:assert/strict';

const input = process.argv[2];
if (!input) throw new Error('Usage: node check_browser_examples.mjs curricula.json [report.json]');
const catalogue = JSON.parse(readFileSync(input, 'utf8'));
const allLessons = catalogue.flatMap(course => course.lessons).filter(lesson => lesson.browser);
assert.equal(allLessons.length, 300, 'Expected 100 authored references per web course.');
const lessons = process.env.WEB_REFERENCE_FILTER
  ? allLessons.filter(lesson => new RegExp(process.env.WEB_REFERENCE_FILTER).test(lesson.id)) : allLessons;
const browserCache = join(process.env.LOCALAPPDATA ?? '', 'ms-playwright');
const cachedBrowsers = existsSync(browserCache) ? readdirSync(browserCache)
  .filter(name => name.startsWith('chromium_headless_shell-')).sort().reverse()
  .map(name => join(browserCache, name, 'chrome-headless-shell-win64', 'chrome-headless-shell.exe')) : [];
const executablePath = process.env.BROWSER_EXECUTABLE ?? [...cachedBrowsers,
  'C:/Program Files/Google/Chrome/Application/chrome.exe',
  'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',
].find(existsSync);
if (!executablePath) throw new Error('Set BROWSER_EXECUTABLE to a Chromium executable.');
const browser = await chromium.launch({ executablePath, headless: true });
const context = await browser.newContext({ viewport: { width: 800, height: 700 }, reducedMotion: 'reduce' });
// References must work without sending requests or accessing a remote service.
await context.route('**/*', route => route.abort());
const results = [];
let failures = 0;

function readResult({ selector, property }) {
  const [query, pseudo] = selector.split('::');
  const element = document.querySelector(query);
  if (!element) return '__missing_element__';
  if (property.startsWith('@')) return element.getAttribute(property.slice(1));
  if (property === 'isFocused') return String(document.activeElement === element);
  let value;
  if (window.__kind === 'css') {
    const [name, predicate] = property.split('?');
    value = getComputedStyle(element, pseudo ? `::${pseudo}` : null)[name];
    if (predicate === 'positive') return String(Number.isFinite(parseFloat(value)) && parseFloat(value) > 0);
  } else {
    value = property.split('.').reduce((object, key) => object?.[key], element);
  }
  return typeof value === 'string' ? value.trim() : String(value);
}

async function mount(page, lesson, source, strict) {
  const b = lesson.browser;
  await page.setViewportSize({ width: b.width, height: 700 });
  if (b.kind === 'html') {
    await page.setContent(source, { waitUntil: 'domcontentloaded' });
  } else if (b.kind === 'css') {
    await page.setContent(`<!doctype html><html><head><style>body{margin:0;font:16px/1.5 sans-serif}.zone{width:600px}</style></head><body>${b.fixture}</body></html>`);
    await page.addStyleTag({ content: source });
  } else {
    await page.setContent('<!doctype html><html><head><title></title></head><body><div id="root"></div></body></html>');
    const output = await build({
      stdin: { contents: `import React,{useState,useEffect,useRef,useLayoutEffect,useReducer,useContext,createContext,useMemo,useCallback,useTransition,useDeferredValue,useId,memo,lazy,Suspense,Profiler} from 'react';
import {createRoot} from 'react-dom/client';
${source}
function Ready(){useEffect(()=>{window.__referenceReady=true},[]);return <App/>;}
createRoot(document.getElementById('root')).render(${strict ? '<React.StrictMode><Ready/></React.StrictMode>' : '<Ready/>'});`,
        loader: 'jsx', resolveDir: dirname(fileURLToPath(import.meta.url)) },
      bundle: true, write: false, format: 'iife', logLevel: 'silent',
      define: { 'process.env.NODE_ENV': JSON.stringify('development') },
    });
    await page.addScriptTag({ content: output.outputFiles[0].text });
    await page.waitForFunction(() => window.__referenceReady === true);
  }
  await page.evaluate(kind => { window.__kind = kind; }, b.kind);
}

async function interact(page, action) {
  if (!action) return;
  if (action.startsWith('fill:') || action.startsWith('select:')) {
    const [type, selector, ...values] = action.split(':');
    const value = values.join(':');
    if (type === 'fill') await page.locator(selector).fill(value);
    else await page.locator(selector).selectOption(value);
  } else {
    await page.evaluate(`(async()=>{${action}})()`);
  }
}

try {
  for (const lesson of lessons) {
    const b = lesson.browser;
    const modes = b.kind === 'react' ? [false, true] : [false];
    for (const strict of modes) {
      const page = await context.newPage();
      try {
        await mount(page, lesson, lesson.solution, strict);
        await interact(page, b.action);
        // Polling a browser assertion is bounded and observes actual React commits.
        await page.waitForFunction(({reader, spec}) => (0,eval)(`(${reader})`)(spec) === spec.expected,
          {reader: readResult.toString(), spec:b}, { timeout: 4000 });
        const actual = await page.evaluate(readResult, b);
        assert.equal(actual, b.expected);
        results.push({id:lesson.id, strict, expected:b.expected, actual, passed:true});
      } catch (error) {
        failures++;
        const actual = await page.evaluate(readResult, b).catch(() => '__page_error__');
        results.push({id:lesson.id, strict, expected:b.expected, actual, passed:false, error:error.message});
        console.error(`${lesson.id}${strict?' strict':''}: expected ${JSON.stringify(b.expected)}, got ${JSON.stringify(actual)}\n${error.message}`);
      } finally { await page.close(); }
    }
  }
} catch (error) {
  failures++;
  results.push({passed:false, error:`Browser execution interrupted: ${error.message}`});
  console.error(error.message);
} finally { await browser.close(); }
const report = { browser: executablePath, react:'18.3.1', references:lessons.length,
  checks:results.length, failed:failures, results };
if (process.argv[3]) {
  const output = resolve(process.argv[3]);
  mkdirSync(dirname(output), {recursive:true});
  writeFileSync(output, JSON.stringify(report,null,2));
}
console.log(`${lessons.length} références HTML/CSS/React, ${results.length} vérifications Chromium, ${failures} échec(s).`);
if (failures) process.exitCode = 1;
