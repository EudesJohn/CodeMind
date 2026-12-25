// Real CLI regressions for source fields, syntax and standalone type checking.
import assert from 'node:assert/strict';
import {mkdtempSync, writeFileSync, rmSync} from 'node:fs';
import {tmpdir} from 'node:os';
import {join} from 'node:path';
import {spawnSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
import test, {after} from 'node:test';

const temporary = mkdtempSync(join(process.env.LOCALAPPDATA
  ? join(process.env.LOCALAPPDATA, 'Temp/opencode') : tmpdir(), 'foundation-check-'));
const checker = fileURLToPath(new URL('./check_foundation_examples.mjs', import.meta.url));
function checkTopics(topics) {
  const input = join(temporary, 'input.json');
  writeFileSync(input, JSON.stringify([{topics}]));
  const run = spawnSync(process.execPath, [checker, input], {encoding: 'utf8', timeout: 60000});
  assert(!run.error, run.error?.message);
  assert.equal(run.stderr, '', run.stderr);
  return {status: run.status, report: JSON.parse(run.stdout)};
}

function check(example) {
  return checkTopics([{id: 'fixture', language: 'TypeScript', example}]);
}

after(() => {
  // Only files created by this process live in this dedicated temporary folder.
  rmSync(temporary, {recursive: true});
});

test('standalone valid TypeScript keeps the historical topic counter', () => {
  const run = check('const score: number = 3; console.log(score);');
  assert.equal(run.status, 0);
  assert.equal(run.report.typescriptStandaloneTypeChecked, 1);
  assert.deepEqual(run.report.frameworkProjectsRequired, []);
});

test('standalone TypeScript type errors fail', () => {
  const run = check('const score: number = "trois";');
  assert.equal(run.status, 1, 'A standalone type error must fail');
  assert(run.report.failures.some(row => row.message.includes('not assignable')));
});

test('framework TypeScript stays explicitly limited to syntax', () => {
  const run = check('import { Component } from "@angular/core";\n@Component({selector:"app-root", template:"Salut"})\nexport class App {}');
  assert.equal(run.status, 0);
  assert.equal(run.report.typescriptSyntaxChecked, 1);
  assert.equal(run.report.typescriptStandaloneTypeChecked, 0);
  assert.deepEqual(run.report.frameworkProjectsRequired[0].dependencies, ['@angular/core']);
  assert.equal(run.report.frameworkProjectsRequired[0].checked, 'syntax only');
});

test('framework TypeScript syntax errors fail', () => {
  const run = check('import { Component } from "@angular/core";\nconst = ;');
  assert.equal(run.status, 1, 'Framework syntax errors must still fail');
  assert(run.report.failures.length > 0);
});

const languages = [
  {language: 'JavaScript', valid: 'const score = 3;', invalid: 'const = ;'},
  {language: 'TypeScript', valid: 'const score: number = 3;', invalid: 'const = ;'},
  {language: 'React', valid: 'const App = () => <p>Salut</p>;', invalid: 'const App = () => <p>;'},
];

for (const {language, valid, invalid} of languages) {
  for (const field of ['example', 'starter']) {
    test(`${language}: invalid ${field} fails even when the other field is valid`, () => {
      const topic = {id: 'field-fixture', language, example: valid, starter: valid, [field]: invalid};
      const run = checkTopics([topic]);
      assert.equal(run.status, 1, `The ${field} syntax error must fail`);
      assert(run.report.failures.length > 0);
      assert(run.report.failures.every(row => row.field === field), JSON.stringify(run.report.failures));
      assert(run.report.failures.every(row => row.id === topic.id), JSON.stringify(run.report.failures));
    });
  }
}

test('standalone TypeScript type errors cannot be hidden in either field', () => {
  const run = checkTopics([
    {id: 'invalid-example', language: 'TypeScript', example: 'const score: number = "trois";', starter: 'const score: number = 3;'},
    {id: 'invalid-starter', language: 'TypeScript', example: 'const score: number = 3;', starter: 'const score: number = "trois";'},
  ]);
  assert.equal(run.status, 1);
  assert.deepEqual(new Set(run.report.failures.map(row => `${row.id}:${row.field}`)),
    new Set(['invalid-example:example', 'invalid-starter:starter']));
  assert(run.report.failures.every(row => row.message.includes('not assignable')));
});

test('TypeScript dependencies are classified separately for each field', () => {
  const run = checkTopics([
    {id: 'framework-example', language: 'TypeScript', example: 'import { Component } from "@angular/core"; export class App {}', starter: 'const score: number = "trois";'},
    {id: 'framework-starter', language: 'TypeScript', example: 'const score: number = "trois";', starter: 'import { Component } from "@angular/core"; export class App {}'},
  ]);
  assert.equal(run.status, 1);
  assert.deepEqual(new Set(run.report.failures.map(row => `${row.id}:${row.field}`)),
    new Set(['framework-example:starter', 'framework-starter:example']));
  assert.deepEqual(new Set(run.report.frameworkProjectsRequired.map(row => `${row.id}:${row.field}`)),
    new Set(['framework-example:example', 'framework-starter:starter']));
});

test('identical and distinct valid fields preserve topic counters and represent every field', () => {
  const topics = languages.flatMap(({language, valid}, index) => [
    {id: `identical-${index}`, language, example: valid, starter: valid},
    {id: `distinct-${index}`, language, example: valid, starter: `${valid}\n// starter`},
  ]);
  const run = checkTopics(topics);
  assert.equal(run.status, 0);
  for (const counter of ['javascriptSyntaxChecked', 'typescriptSyntaxChecked', 'typescriptStandaloneTypeChecked', 'reactSyntaxChecked']) {
    assert.equal(run.report[counter], 2, `${counter} must count topics, not fields`);
  }
  assert.equal(run.report.fieldChecks.length, 12);
  for (const topic of topics) {
    assert.deepEqual(new Set(run.report.fieldChecks.filter(row => row.id === topic.id).map(row => row.field)),
      new Set(['example', 'starter']));
  }
});

test('nonempty starter-only fields are checked for all three languages', () => {
  const run = checkTopics(languages.map(({language, invalid}, index) =>
    ({id: `starter-only-${index}`, language, example: index ? '' : ' \n', starter: invalid})));
  assert.equal(run.status, 1);
  assert.deepEqual(new Set(run.report.failures.map(row => row.id)),
    new Set(['starter-only-0', 'starter-only-1', 'starter-only-2']));
  assert(run.report.failures.every(row => row.field === 'starter'));
});

test('whitespace-only and missing starters do not hide valid examples', () => {
  const run = checkTopics(languages.flatMap(({language, valid}, index) => [
    {id: `whitespace-${index}`, language, example: valid, starter: ' \n'},
    {id: `missing-${index}`, language, example: valid},
    {id: `empty-${index}`, language, example: ' \n', starter: '\t'},
  ]));
  assert.equal(run.status, 0);
  assert.deepEqual(run.report.failures, []);
  assert.equal(run.report.fieldChecks.length, 6);
  assert(run.report.fieldChecks.every(row => row.field === 'example'));
});
