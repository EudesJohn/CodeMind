// Parse examples and strictly type-check standalone TypeScript. Framework
// dependencies are never replaced by fake declarations or reported as built.
import {readFileSync, existsSync, readdirSync, writeFileSync, mkdirSync} from 'node:fs';
import {createRequire} from 'node:module';
import {join, resolve, dirname} from 'node:path';
import {spawnSync} from 'node:child_process';

const input = process.argv[2];
if (!input) throw new Error('Usage: node tools/check_foundation_examples.mjs foundations.json [report.json]');
const topics = JSON.parse(readFileSync(input, 'utf8')).flatMap(course => course.topics);
const failures = [];
const fieldChecks = [];
function sourceFields(topic) {
  return ['example', 'starter'].filter(field => (topic[field] ?? '').trim())
    .map(field => ({field, source: topic[field]}));
}

let javascriptSyntaxChecked = 0;
for (const topic of topics.filter(topic => topic.language === 'JavaScript')) {
  const checks = [];
  for (const {field, source} of sourceFields(topic)) {
    const result = spawnSync(process.execPath, ['--check', '--input-type=module'], {
      input: source, encoding: 'utf8', timeout: 5000,
    });
    checks.push({id: topic.id, field, language: topic.language, syntax: result.status === 0 ? 'passed' : 'failed'});
    if (result.status !== 0) failures.push({id: topic.id, field, message: result.error?.message ?? result.stderr.trim()});
  }
  fieldChecks.push(...checks);
  if (checks.length && checks.every(check => check.syntax === 'passed')) javascriptSyntaxChecked++;
}

const vscode = join(process.env.LOCALAPPDATA ?? '', 'Programs', 'Microsoft VS Code');
const candidates = [process.env.TYPESCRIPT_COMPILER,
  join(vscode, 'resources', 'app', 'extensions', 'node_modules', 'typescript', 'lib', 'typescript.js')];
if (existsSync(vscode)) {
  for (const entry of readdirSync(vscode, {withFileTypes: true}).filter(entry => entry.isDirectory())) {
    candidates.push(join(vscode, entry.name, 'resources', 'app', 'extensions', 'node_modules', 'typescript', 'lib', 'typescript.js'));
  }
}
const compilerPath = candidates.filter(Boolean).find(existsSync);
if (!compilerPath) throw new Error('Compilateur TypeScript local requis.');
const ts = createRequire(import.meta.url)(compilerPath);
const typed = topics.filter(topic => topic.language === 'TypeScript');
const react = topics.filter(topic => topic.language === 'React');
const standalone = [];
const frameworkProjectsRequired = [];
let typescriptSyntaxChecked = 0, reactSyntaxChecked = 0;
for (const topic of [...typed, ...react]) {
  const jsx = topic.language === 'React';
  const checks = [];
  for (const {field, source} of sourceFields(topic)) {
    const fileName = `${topic.id}.${field}.${jsx ? 'jsx' : 'ts'}`;
    const result = ts.transpileModule(source, {
      fileName,
      reportDiagnostics: true,
      compilerOptions: {
        target: ts.ScriptTarget.ES2022, module: ts.ModuleKind.ESNext,
        jsx: ts.JsxEmit.Preserve, experimentalDecorators: true,
      },
    });
    const errors = (result.diagnostics ?? []).filter(d => d.category === ts.DiagnosticCategory.Error);
    const record = {id: topic.id, field, language: topic.language,
      syntax: errors.length ? 'failed' : 'passed', typeCheck: 'not_checked'};
    checks.push(record);
    for (const diagnostic of errors) failures.push({id: topic.id, field,
      message: ts.flattenDiagnosticMessageText(diagnostic.messageText, '\n')});
    if (jsx) continue;
    const parsed = ts.createSourceFile(fileName, source, ts.ScriptTarget.Latest, true);
    const dependencies = parsed.statements.filter(statement =>
      (ts.isImportDeclaration(statement) || ts.isExportDeclaration(statement)) &&
      statement.moduleSpecifier && ts.isStringLiteral(statement.moduleSpecifier))
      .map(statement => statement.moduleSpecifier.text);
    if (dependencies.length) {
      record.typeCheck = 'project_required';
      frameworkProjectsRequired.push({id: topic.id, field, dependencies,
        checked: 'syntax only', pending: 'Compile and run in the real framework project'});
    } else {
      record.typeCheck = 'passed';
      standalone.push({id: topic.id, field, source, record});
    }
  }
  fieldChecks.push(...checks);
  if (checks.length && checks.every(check => check.syntax === 'passed')) {
    if (jsx) reactSyntaxChecked++;
    else typescriptSyntaxChecked++;
  }
}
const options = {
  strict: true, target: ts.ScriptTarget.ES2022, module: ts.ModuleKind.ESNext,
  moduleResolution: ts.ModuleResolutionKind.Bundler, noEmit: true, types: [],
};
const entries = new Map(standalone.map(entry => [resolve(`evidence/foundations/${entry.id}.${entry.field}.ts`), entry]));
const files = new Map([...entries].map(([filename, entry]) => [filename, `export {};\n${entry.source}\n`]));
const host = ts.createCompilerHost(options);
const originalRead = host.readFile.bind(host);
const originalExists = host.fileExists.bind(host);
host.readFile = filename => files.get(resolve(filename)) ?? originalRead(filename);
host.fileExists = filename => files.has(resolve(filename)) || originalExists(filename);
const program = ts.createProgram([...files.keys()], options, host);
for (const diagnostic of ts.getPreEmitDiagnostics(program)) {
  const entry = diagnostic.file && entries.get(resolve(diagnostic.file.fileName));
  if (entry) entry.record.typeCheck = 'failed';
  else for (const item of standalone) item.record.typeCheck = 'failed';
  failures.push({
    id: entry?.id ?? diagnostic.file?.fileName,
    field: entry?.field ?? null,
    message: ts.flattenDiagnosticMessageText(diagnostic.messageText, '\n'),
    line: diagnostic.file && diagnostic.start !== undefined
      ? Math.max(1, diagnostic.file.getLineAndCharacterOfPosition(diagnostic.start).line) : null,
  });
}
const result = {javascriptSyntaxChecked, typescriptSyntaxChecked,
  typescriptStandaloneTypeChecked: new Set(standalone.map(entry => entry.id)).size, reactSyntaxChecked,
  frameworkProjectsRequired, compiler: ts.version, failures, fieldChecks};
if (process.argv[3]) {
  mkdirSync(dirname(resolve(process.argv[3])), {recursive: true});
  writeFileSync(process.argv[3], JSON.stringify(result, null, 2));
}
console.log(JSON.stringify(result, null, 2));
if (failures.length) process.exitCode = 1;
