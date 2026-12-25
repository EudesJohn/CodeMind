// Reproduce the vendored runtime. Run with Node >= 20 from any directory.
// This is a build-time tool; the application never downloads runtimes or code.
import { mkdir, writeFile } from 'node:fs/promises';
import { createHash } from 'node:crypto';
import { fileURLToPath } from 'node:url';

const directory = fileURLToPath(new URL('.', import.meta.url));
const pyodide = 'https://cdn.jsdelivr.net/pyodide/v0.27.7/full/';
const typescript = 'https://cdn.jsdelivr.net/npm/typescript@6.0.3/';
const files = [
  ['pyodide.js', pyodide + 'pyodide.js'],
  ['pyodide.asm.js', pyodide + 'pyodide.asm.js'],
  ['pyodide.asm.wasm', pyodide + 'pyodide.asm.wasm'],
  ['python_stdlib.zip', pyodide + 'python_stdlib.zip'],
  ['pyodide-lock.json', pyodide + 'pyodide-lock.json'],
  ['sqlite3-1.0.0-cp312-cp312-pyodide_2024_0_wasm32.whl',
    pyodide + 'sqlite3-1.0.0-cp312-cp312-pyodide_2024_0_wasm32.whl'],
  ['PYODIDE-LICENSE', 'https://raw.githubusercontent.com/pyodide/pyodide/0.27.7/LICENSE'],
  ['CPYTHON-LICENSE', 'https://raw.githubusercontent.com/python/cpython/v3.12.7/LICENSE'],
  ['typescript.js', typescript + 'lib/typescript.js'],
  ['TYPESCRIPT-LICENSE', typescript + 'LICENSE.txt'],
  ['TYPESCRIPT-NOTICES', typescript + 'ThirdPartyNoticeText.txt'],
];

await mkdir(directory, { recursive: true });
const manifest = await Promise.all(files.map(async ([file, url]) => {
  const response = await fetch(url);
  if (!response.ok) throw new Error(`${response.status}: ${url}`);
  const bytes = Buffer.from(await response.arrayBuffer());
  const sha256 = createHash('sha256').update(bytes).digest('hex');
  if (file.endsWith('.whl') && sha256 !==
      '43061928762b03482676a1e11dcef99a003148e59fe914b6a3e41180c382cfc3') {
    throw new Error('SQLite wheel differs from the upstream Pyodide lockfile');
  }
  await writeFile(new URL(file, import.meta.url), bytes);
  console.log(`${file}: ${bytes.length} bytes`);
  return { file, url, bytes: bytes.length, sha256 };
}));
await writeFile(new URL('vendor-manifest.json', import.meta.url),
  JSON.stringify({ pyodide: '0.27.7', python: '3.12.7', typescript: '6.0.3', files: manifest }, null, 2) + '\n');
