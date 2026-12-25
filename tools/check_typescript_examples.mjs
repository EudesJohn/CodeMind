// Verifies authored TypeScript solutions with the locally installed compiler,
// then executes their reference cases. No compiler or runtime is bundled in Android.
import {readFileSync, existsSync, readdirSync} from 'node:fs';
import {join, resolve} from 'node:path';
import {createRequire} from 'node:module';
import vm from 'node:vm';
import assert from 'node:assert/strict';

const require = createRequire(import.meta.url);
function findCompiler() {
  if (process.argv[3]) return resolve(process.argv[3]);
  if (process.env.TYPESCRIPT_COMPILER) return process.env.TYPESCRIPT_COMPILER;
  const vscode = join(process.env.LOCALAPPDATA ?? '', 'Programs', 'Microsoft VS Code');
  const candidates = [join(vscode, 'resources', 'app', 'extensions', 'node_modules', 'typescript', 'lib', 'typescript.js')];
  if (existsSync(vscode)) {
    for (const entry of readdirSync(vscode, {withFileTypes: true}).filter(entry => entry.isDirectory())) {
      candidates.push(join(vscode, entry.name, 'resources', 'app', 'extensions', 'node_modules', 'typescript', 'lib', 'typescript.js'));
    }
  }
  return candidates.find(existsSync);
}
const compilerPath = findCompiler();
if (!compilerPath) throw new Error('Compilateur TypeScript requis : argument 3 ou variable TYPESCRIPT_COMPILER.');
const ts = require(compilerPath);
const catalogue = JSON.parse(readFileSync(process.argv[2], 'utf8'));
const lessons = catalogue.find(course => course.id === 'typescript')?.lessons.filter(lesson => lesson.examples?.length);
assert.ok(lessons?.length, 'Ateliers TypeScript absents.');
const options = {
  strict: true, noUncheckedIndexedAccess: true, exactOptionalPropertyTypes: true,
  target: ts.ScriptTarget.ES2022, module: ts.ModuleKind.ESNext,
  moduleResolution: ts.ModuleResolutionKind.Bundler,
  noEmit: true, types: [], skipLibCheck: false,
};
const files = new Map(lessons.map(lesson => [resolve(`evidence/recovery/typescript/${lesson.id}.ts`),
  `export {};\n${lesson.solution}\n${lesson.typeChecks ?? ''}\n`]));
const host = ts.createCompilerHost(options);
const originalRead = host.readFile.bind(host);
const originalExists = host.fileExists.bind(host);
host.readFile = filename => files.get(resolve(filename)) ?? originalRead(filename);
host.fileExists = filename => files.has(resolve(filename)) || originalExists(filename);
const program = ts.createProgram([...files.keys()], options, host);
const diagnostics = ts.getPreEmitDiagnostics(program);
if (diagnostics.length) {
  console.error(ts.formatDiagnosticsWithColorAndContext(diagnostics, {
    getCanonicalFileName: filename => filename,
    getCurrentDirectory: () => process.cwd(), getNewLine: () => '\n',
  }));
  process.exitCode = 1;
} else {
  let checked = 0;
  for (const lesson of lessons) {
    const javascript = ts.transpileModule(lesson.solution, {compilerOptions: {
      target: ts.ScriptTarget.ES2022, module: ts.ModuleKind.None,
    }}).outputText;
    for (const example of lesson.examples) {
      const context = vm.createContext({URL, AbortController, structuredClone});
      let actual;
      try {
        const result = await new vm.Script(`"use strict";\n${javascript}\n(async () => (${example.input}))()`,
          {filename: lesson.id}).runInContext(context, {timeout: 1000});
        actual = result === undefined ? 'undefined' : JSON.stringify(result);
      } catch (error) { actual = error.name; }
      assert.equal(actual, example.expected, `${lesson.id}: ${example.input}`);
      checked += 1;
    }
  }
  console.log(`TypeScript ${ts.version} : ${lessons.length} solutions vérifiées en mode strict, ${checked} cas exécutés.`);
}
