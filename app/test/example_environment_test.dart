import 'package:code_libre/data/example_environment.dart';
import 'package:code_libre/data/catalog.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  ExampleEnvironment classify(
    String language,
    String source, {
    String courseId = 'python',
  }) => ExampleEnvironment.classify(
    language: language,
    source: source,
    courseId: courseId,
  );

  test(
    'local engines expose canonical execution languages and retain source',
    () {
      const source = 'raw = r"\$HOME\\dossier"\nprint(raw)\n';
      final python = classify('Python', source);
      expect(python.allowsLocalExecution, isTrue);
      expect(python.executionLanguage, 'python');
      expect(python.filenameHint, 'programme.py');
      expect(python.source, source);

      final javascript = classify('JS', 'console.log("\$5");');
      expect(javascript.allowsLocalExecution, isTrue);
      expect(javascript.executionLanguage, 'javascript');
      expect(javascript.filenameHint, 'programme.js');

      final typescript = classify(
        'TS',
        'type Item = { label?: string };\nconst text = item?.label ?? "";',
      );
      expect(typescript.allowsLocalExecution, isTrue);
      expect(typescript.executionLanguage, 'typescript');
      expect(typescript.filenameHint, 'programme.ts');
      expect(
        typescript.description,
        contains('Sans vérification complète des types'),
      );

      final stdlib = classify(
        'Python',
        'import math\nimport sqlite3\nprint(math.factorial(5))',
      );
      expect(stdlib.allowsLocalExecution, isTrue);
      expect(stdlib.executionLanguage, 'python');
    },
  );

  test('Python imports need a real bundled dependency', () {
    for (final source in [
      'import requests\nrequests.get("https://example.invalid")',
      'import pandas as pd\nprint(pd.__version__)',
    ]) {
      final environment = classify('Python', source);
      expect(environment.allowsLocalExecution, isFalse);
      expect(environment.executionLanguage, isNull);
      expect(
        environment.description,
        contains('pas fourni par le moteur local'),
      );
      expect(environment.filenameHint, 'programme.py');
    }

    final djangoImport = classify(
      'Python',
      'from django.http import HttpResponse\ndef home(request):\n    return HttpResponse("OK")',
      courseId: 'django',
    );
    expect(djangoImport.allowsLocalExecution, isFalse);
    expect(djangoImport.description, contains('pas le paquet Django'));
    expect(djangoImport.filenameHint, 'views.py');

    final djangoProjectCode = classify(
      'Python',
      'class Article(models.Model):\n    titre = models.CharField(max_length=80)',
      courseId: 'django',
    );
    expect(djangoProjectCode.allowsLocalExecution, isFalse);
    expect(djangoProjectCode.filenameHint, 'models.py');

    final plainPythonInDjangoCourse = classify(
      'Python',
      'def doubler(n):\n    return n * 2',
      courseId: 'django',
    );
    expect(plainPythonInDjangoCourse.allowsLocalExecution, isTrue);
    expect(plainPythonInDjangoCourse.executionLanguage, 'python');
  });

  test('JSON notebook and script copies need a real Python program file', () {
    final notebook = languageFoundationTopics['python']!.singleWhere(
      (topic) => topic.id == 'json-notebook',
    );
    for (final source in [
      notebook.example,
      '''import json
import shutil
from pathlib import Path

script = Path(__file__)
copie = script.with_suffix(".py.bak")
shutil.copy2(script, copie)
print(json.dumps({"copie": copie.name}))''',
    ]) {
      final environment = classify('Python', source);
      expect(environment.allowsLocalExecution, isFalse, reason: source);
      expect(environment.executionLanguage, isNull);
      expect(environment.filenameHint, 'programme.py');
      expect(environment.description, contains('__file__'));
      expect(environment.description, contains('fichier du programme'));
      expect(environment.description, contains('python programme.py'));
      expect(environment.description, contains('CPython sur ordinateur'));
      expect(environment.description, isNot(contains('threads')));
      expect(environment.description, isNot(contains('réseau')));
      expect(environment.source, source);
    }
  });

  test('Python file references ignore comments, strings and longer names', () {
    for (final source in [
      '# chemin = Path(__file__)\nprint(42)',
      'print("__file__")',
      'print(\'Path(__file__)\')',
      'texte = """__file__\nPath(__file__)"""\nprint(texte)',
      "texte = '''__file__\nPath(__file__)'''\nprint(texte)",
      r'print(r"dossier\__file__")',
      'mon__file__ = 1\nprint(mon__file__)',
      '__file__backup = 2\nprint(__file__backup)',
      '__file___ = 3\nprint(__file___)',
    ]) {
      final environment = classify('Python', source);
      expect(environment.allowsLocalExecution, isTrue, reason: source);
      expect(environment.executionLanguage, 'python', reason: source);
      expect(environment.source, source);
    }
  });

  test('a file path assignment does not supply a Python script to read', () {
    const source = '''from pathlib import Path
__file__ = "programme.py"
print(Path(__file__).read_text(encoding="utf-8"))''';
    final environment = classify('Python', source);
    expect(environment.allowsLocalExecution, isFalse);
    expect(environment.executionLanguage, isNull);
    expect(environment.description, contains('__file__'));
    expect(environment.description, contains('CPython sur ordinateur'));
    expect(environment.source, source);
  });

  test('thread and process examples require real CPython on a host system', () {
    final workshop = lessonsById['py-executor']!;
    for (final source in [
      '${workshop.solution}\nprint(carres_threads([3, 1, 2]))',
      'from concurrent.futures import ThreadPoolExecutor as Pool\nwith Pool() as pool: pass',
      'import concurrent.futures as jobs\nwith jobs.ProcessPoolExecutor() as pool: pass',
      'import threading\nprint(threading.active_count())',
      'import socket\nserver = socket.socket()',
      'import os\nos.fork()',
    ]) {
      final environment = classify('Python', source);
      expect(environment.allowsLocalExecution, isFalse, reason: source);
      expect(environment.executionLanguage, isNull);
      expect(environment.description, contains('CPython sur ordinateur'));
      expect(environment.source, source);
    }
    for (final source in [
      'from concurrent.futures import Future\nf = Future()\nf.set_result(3)\nprint(f.result())',
      '# from concurrent.futures import ThreadPoolExecutor\nprint("ThreadPoolExecutor")',
      'import os\nprint(os.path.basename("note.txt"))',
    ]) {
      expect(
        classify('Python', source).allowsLocalExecution,
        isTrue,
        reason: source,
      );
    }
  });

  test('host process operations follow os import aliases', () {
    for (final source in [
      'import os as host\nhost.system("echo bonjour")',
      'from os import fork as start\nstart()',
      'from os import system\nsystem("echo bonjour")',
      'import os as host\nhost.execv("/absent", ["absent"])',
      'import os as host\nhost.posix_spawn("/absent", ["absent"], {})',
    ]) {
      final environment = classify('Python', source);
      expect(environment.allowsLocalExecution, isFalse, reason: source);
      expect(environment.executionLanguage, isNull, reason: source);
      expect(environment.description, contains('CPython sur ordinateur'));
      expect(environment.source, source);
    }
  });

  test('asyncio process calls and imported pool aliases require CPython', () {
    for (final source in [
      'from asyncio import (\n    create_subprocess_exec as launch,\n)\nawait launch("echo", "bonjour")',
      'import asyncio\nawait asyncio.create_subprocess_shell("echo bonjour")',
      'from concurrent.futures import *\nwith ThreadPoolExecutor(1) as pool:\n    print(list(pool.map(abs, [-2])))',
      'from concurrent.futures import (\n    ProcessPoolExecutor as Pool,\n)\nwith Pool(1) as pool: pass',
    ]) {
      final environment = classify('Python', source);
      expect(environment.allowsLocalExecution, isFalse, reason: source);
      expect(environment.description, contains('CPython sur ordinateur'));
      expect(environment.source, source);
    }
  });

  test('network clients require external CPython but URL parsing stays local', () {
    for (final source in [
      'import urllib.request as client\nclient.urlopen("https://example.invalid")',
      'from urllib import request as client\nclient.urlopen("https://example.invalid")',
      'import http.client\nhttp.client.HTTPConnection("example.invalid").connect()',
      'from http import server\nserver.HTTPServer(("", 8000), server.BaseHTTPRequestHandler)',
    ]) {
      final environment = classify('Python', source);
      expect(environment.allowsLocalExecution, isFalse, reason: source);
      expect(environment.description, contains('CPython sur ordinateur'));
    }
    for (final source in [
      'from urllib.parse import urlencode\nprint(urlencode({"nom": "Mina"}))',
      'from http import HTTPStatus\nprint(HTTPStatus.OK.value)',
    ]) {
      expect(
        classify('Python', source).allowsLocalExecution,
        isTrue,
        reason: source,
      );
    }
  });

  test('unavailable bundled system modules name the CPython destination', () {
    for (final module in ['ssl', 'lzma', 'resource', 'fcntl', 'pty', 'tty']) {
      final environment = classify('Python', 'import $module');
      expect(environment.allowsLocalExecution, isFalse, reason: module);
      expect(environment.description, contains('CPython sur ordinateur'));
    }
  });

  test('compatible stdlib and cooperative tasks are not blocked by names', () {
    for (final source in [
      'import asyncio\nawait asyncio.sleep(0)\nprint("ok")',
      'from asyncio import to_thread as offload\nprint(await offload(abs, -2))',
      'import asyncio\nprint(await asyncio.get_running_loop().run_in_executor(None, abs, -2))',
      'from concurrent.futures import Future\nf = Future()\nf.set_result(3)\nprint(f.result())',
      'import os as host\nprint(host.path.basename("note.txt"))',
      'from pathlib import Path\np = Path("note.txt")\np.write_text("Bonjour")\nprint(p.read_text())',
      'import math, hashlib, decimal\nprint(math.factorial(5))',
      'import os\nprint("os.system()")\n# os.fork()',
      'import asyncio\nprint("to_thread")\n# asyncio.create_subprocess_exec("echo")',
      'import concurrent.futures\nprint("ThreadPoolExecutor")',
      'class Demo:\n    def to_thread(self):\n        return 3\nprint(Demo().to_thread())',
    ]) {
      expect(
        classify('Python', source).allowsLocalExecution,
        isTrue,
        reason: source,
      );
    }
  });

  test('Node modules and framework/package imports are external-only', () {
    for (final source in [
      'const fs = require("fs");\nconsole.log(fs.readFileSync("x"));',
      'import fs from "node:fs";\nconsole.log(fs);',
      'console.log(process.version);',
      'const express = require("express");',
    ]) {
      final environment = classify('JavaScript', source, courseId: 'nodejs');
      expect(environment.allowsLocalExecution, isFalse);
      expect(environment.executionLanguage, isNull);
      expect(environment.description, contains('Node.js'));
      expect(environment.filenameHint, 'index.js');
    }

    final react = classify(
      'React',
      'function App() { return <main><h1>Salut</h1></main>; }',
      courseId: 'react',
    );
    expect(react.allowsLocalExecution, isFalse);
    expect(react.description, contains('React/JSX'));
    expect(react.filenameHint, 'App.jsx');

    final bundledNothing = classify(
      'JavaScript',
      'import { useState } from "react";\nconsole.log(useState);',
      courseId: 'react',
    );
    expect(bundledNothing.allowsLocalExecution, isFalse);
    expect(
      bundledNothing.description,
      contains('modules ou fichiers du projet'),
    );

    final tagLikeString = classify(
      'JavaScript',
      'console.log("<h1>texte</h1>");',
    );
    expect(tagLikeString.allowsLocalExecution, isTrue);
  });

  test('shell commands are not mistaken for Python or JavaScript programs', () {
    for (final source in [
      'python --version',
      'python bonjour.py',
      'python -m venv .venv',
      'pip install django',
    ]) {
      final environment = classify('Python', source, courseId: 'django');
      expect(environment.allowsLocalExecution, isFalse, reason: source);
      expect(environment.executionLanguage, isNull, reason: source);
      expect(environment.description, contains('terminal'), reason: source);
      expect(environment.filenameHint, 'commandes.sh');
      expect(environment.source, source);
    }

    final rawDollar = classify('Python', 'prix = r"\$5"\nprint(prix)');
    expect(rawDollar.allowsLocalExecution, isTrue);
  });

  test('SQLite SQL is local only in the SQLite course, not PostgreSQL', () {
    final sqlite = classify(
      'SQL',
      'SELECT 6 * 7 AS resultat;',
      courseId: 'sqlite',
    );
    expect(sqlite.allowsLocalExecution, isTrue);
    expect(sqlite.executionLanguage, 'sqlite');
    expect(sqlite.filenameHint, 'requete.sql');

    final sqliteClient = classify(
      'SQL',
      '.headers on\nSELECT 6 * 7 AS resultat;',
      courseId: 'sqlite',
    );
    expect(sqliteClient.allowsLocalExecution, isFalse);
    expect(sqliteClient.description, contains('client SQLite'));
    expect(sqliteClient.filenameHint, 'commandes-sqlite.txt');

    final postgres = classify(
      'SQL',
      'SELECT id, titre FROM livres;',
      courseId: 'postgresql',
    );
    expect(postgres.allowsLocalExecution, isFalse);
    expect(postgres.executionLanguage, isNull);
    expect(postgres.description, contains('pas un serveur PostgreSQL'));

    final postgresNamed = classify(
      'PostgreSQL',
      'SELECT 1;',
      courseId: 'postgresql',
    );
    expect(postgresNamed.allowsLocalExecution, isFalse);
    expect(postgresNamed.executionLanguage, isNull);
    expect(postgresNamed.description, contains('pas un serveur PostgreSQL'));
  });

  test('HTML and CSS are preview-only rather than executable runtimes', () {
    final html = classify('HTML', '<h1>Bonjour</h1>');
    expect(html.allowsLocalExecution, isFalse);
    expect(html.executionLanguage, isNull);
    expect(html.filenameHint, 'index.html');
    expect(html.description, contains('aperçu local restreint'));

    final css = classify('CSS', 'h1 { color: navy; }');
    expect(css.allowsLocalExecution, isFalse);
    expect(css.executionLanguage, isNull);
    expect(css.filenameHint, 'style.css');
    expect(css.description, contains('désactive JavaScript'));
  });

  test(
    'shell language and external-only languages have explicit destinations',
    () {
      final shell = classify('Bash', 'echo "bonjour"');
      expect(shell.allowsLocalExecution, isFalse);
      expect(shell.filenameHint, 'commandes.sh');

      final php = classify('PHP', '<?php echo "bonjour";');
      expect(php.allowsLocalExecution, isFalse);
      expect(php.executionLanguage, isNull);
      expect(php.filenameHint, 'index.php');
      expect(php.description, contains('pas de moteur embarqué'));
    },
  );
}
