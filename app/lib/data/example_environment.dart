import '../platform/code_runner_types.dart';

/// Describes the smallest honest environment in which an example can run.
///
/// This is a pure classifier: it does not rewrite or execute [source], inspect
/// the device, or infer installed framework packages from [courseId].
class ExampleEnvironment {
  const ExampleEnvironment._({
    required this.description,
    required this.allowsLocalExecution,
    required this.executionLanguage,
    required this.filenameHint,
    this.source = '',
  });

  /// A learner-facing explanation of the selected environment and its limits.
  final String description;

  /// Whether the bundled CodeRunner can execute this source as-is.
  final bool allowsLocalExecution;

  /// Canonical CodeRunner language, or `null` when no bundled engine applies.
  final String? executionLanguage;

  /// A suggested filename for copying the example into its real environment.
  final String filenameHint;

  /// The exact input snippet, retained unchanged for a downstream editor/runner.
  final String source;

  /// Classifies one snippet using its declared language, exact source and course.
  ///
  /// A course name alone never disables a general-purpose language. For
  /// example, plain Python remains runnable in a Django course; importing
  /// Django itself does not, because that package is not bundled.
  static ExampleEnvironment classify({
    required String language,
    required String source,
    required String courseId,
  }) => _classify(
    language: language,
    source: source,
    courseId: courseId,
  )._withSource(source);

  static ExampleEnvironment _classify({
    required String language,
    required String source,
    required String courseId,
  }) {
    final declaredLanguage = normalizeCodeRunnerLanguage(language);
    final course = _normalizeCourseId(courseId);

    final shellLanguage = _shellLanguageIn(source);
    if (shellLanguage != null) {
      return _external(
        description:
            'Ce texte contient des commandes destinées au terminal, pas un '
            'programme $language. Elles ne sont pas lancées par la console '
            'locale ; utilise le terminal et les outils indiqués par le cours.',
        filenameHint: _shellFilename(shellLanguage),
      );
    }

    if (_isShellLanguage(declaredLanguage)) {
      return _external(
        description:
            'Cette étape contient des commandes pour un terminal. Elles ne '
            'sont pas lancées par la console de code locale ; utilise le '
            'terminal et les outils indiqués par le cours.',
        filenameHint: _shellFilename(declaredLanguage),
      );
    }

    if (declaredLanguage == 'html' || declaredLanguage == 'css') {
      return _external(
        description:
            'Cet exemple HTML/CSS peut être affiché dans l’aperçu local '
            'restreint. Cet aperçu ne lance pas le code comme un programme '
            'et désactive JavaScript et les chargements réseau.',
        filenameHint: declaredLanguage == 'html' ? 'index.html' : 'style.css',
      );
    }

    if (declaredLanguage == 'sql' && course == 'sqlite') {
      return _classifySql(source, language: 'sqlite');
    }
    if (declaredLanguage == 'sql' && course == 'postgresql') {
      return _external(
        description:
            'Cette requête appartient au cours PostgreSQL. Le moteur local '
            'est SQLite, pas un serveur PostgreSQL ; exécute-la dans '
            'l’environnement PostgreSQL du cours.',
        filenameHint: 'requete.sql',
      );
    }
    if (declaredLanguage == 'postgresql') {
      return _external(
        description:
            'Ce fragment cible PostgreSQL. Le moteur local est SQLite, pas '
            'un serveur PostgreSQL ; exécute-le avec les outils du cours.',
        filenameHint: 'requete.sql',
      );
    }

    if (declaredLanguage == 'sqlite') {
      return _classifySql(source, language: 'sqlite');
    }

    if (declaredLanguage == 'python') {
      final code = _maskPythonCommentsAndStrings(source);
      // Rebinding __file__ alone does not supply a real script file. Keep this
      // lexical check conservative instead of inferring Python name bindings.
      if (RegExp(r'\b__file__\b').hasMatch(code)) {
        return _external(
          description:
              'Cet exemple Python fait référence à __file__, le chemin du '
              'fichier du programme. La console locale exécute du texte sans '
              'fichier de programme et ne définit pas __file__. Enregistre le '
              'code dans programme.py et lance python programme.py avec '
              'CPython sur ordinateur, dans le dossier de travail indiqué '
              'par le cours.',
          filenameHint: 'programme.py',
        );
      }
      final bindings = _pythonImportBindings(code);
      final imports = bindings.values
          .map(
            (module) => module.startsWith('.') ? '.' : module.split('.').first,
          )
          .toSet();
      final requiresHostSystem =
          imports.any(
            (module) => const {
              'threading',
              '_thread',
              'multiprocessing',
              'subprocess',
              'socket',
              'ssl',
              'resource',
            }.contains(module),
          ) ||
          (imports.contains('concurrent') &&
              RegExp(
                r'\b(?:ThreadPoolExecutor|ProcessPoolExecutor)\b',
              ).hasMatch(code)) ||
          bindings.values.any(
            (module) =>
                module == 'concurrent.futures.*' ||
                module == 'urllib.request' ||
                module.startsWith('urllib.request.') ||
                module == 'http.client' ||
                module.startsWith('http.client.') ||
                module == 'http.server' ||
                module.startsWith('http.server.'),
          ) ||
          _hasPythonHostCall(code, bindings);
      if (requiresHostSystem) {
        return _external(
          description:
              'Cet exemple Python utilise des threads, des processus ou des '
              'services du système ou du réseau qui ne fonctionnent pas dans le moteur '
              'WebAssembly local. Enregistre-le dans programme.py et lance '
              'python programme.py avec CPython sur ordinateur, dans le dossier '
              'de travail indiqué par le cours.',
          filenameHint: 'programme.py',
        );
      }
      final unavailable =
          imports
              .where((module) => !_pythonStandardLibrary.contains(module))
              .toSet()
              .toList()
            ..sort();
      if (unavailable.isNotEmpty) {
        final packages = unavailable.join(', ');
        final djangoNote = course == 'django' && unavailable.contains('django')
            ? ' Le contexte Django ne fournit pas le paquet Django dans '
                  'l’application.'
            : '';
        return _external(
          description:
              'Ce fragment Python importe un module qui n’est pas fourni par '
              'le moteur local ($packages). Aucun paquet tiers n’est installé '
              'ou simulé ; utilise un environnement CPython sur ordinateur qui possède ces '
              'dépendances.$djangoNote',
          filenameHint: course == 'django' && unavailable.contains('django')
              ? 'views.py'
              : 'programme.py',
        );
      }
      if (course == 'django' && _looksLikeDjangoProjectCode(source)) {
        return _external(
          description:
              'Ce fragment dépend de la structure et des paquets d’un projet '
              'Django. Le moteur local fournit Python, pas Django ni les '
              'fichiers du projet ; utilise un projet Django configuré.',
          filenameHint: _djangoFilename(source),
        );
      }
      return _local('python', 'programme.py');
    }

    final isReactLabel = declaredLanguage == 'react';
    final runnerLanguage = isReactLabel ? 'javascript' : declaredLanguage;
    if (runnerLanguage == 'javascript' || runnerLanguage == 'typescript') {
      final tokens = _javascriptTokens(source);
      final modules = _javascriptImports(tokens);
      final hasModuleSyntax = _hasJavaScriptModuleSyntax(tokens);
      final nodeGlobals =
          tokens
              .where((token) => token.kind == _TokenKind.identifier)
              .map((token) => token.value)
              .where(_nodeOnlyGlobals.contains)
              .toSet()
              .toList()
            ..sort();
      final browserGlobals =
          tokens
              .where((token) => token.kind == _TokenKind.identifier)
              .map((token) => token.value)
              .where(_browserOnlyGlobals.contains)
              .toSet()
              .toList()
            ..sort();
      final hasJsx = _containsJsx(source);
      final hasReactReference = tokens.any(
        (token) =>
            token.kind == _TokenKind.identifier && token.value == 'React',
      );

      if (modules.isNotEmpty ||
          hasModuleSyntax ||
          nodeGlobals.isNotEmpty ||
          browserGlobals.isNotEmpty ||
          hasJsx ||
          hasReactReference ||
          isReactLabel) {
        final reasons = <String>[];
        if (modules.isNotEmpty) {
          reasons.add('imports ${modules.toSet().join(', ')}');
        } else if (hasModuleSyntax) {
          reasons.add('un module avec import/export');
        }
        if (nodeGlobals.isNotEmpty) {
          reasons.add('les API Node.js ${nodeGlobals.join(', ')}');
        }
        if (browserGlobals.isNotEmpty) {
          reasons.add('les API de page web ${browserGlobals.join(', ')}');
        }
        if (hasJsx || hasReactReference || isReactLabel) {
          reasons.add('code React/JSX');
        }
        final extension = runnerLanguage == 'typescript' ? 'tsx' : 'jsx';
        return _external(
          description:
              'Ce fragment ${runnerLanguage == 'typescript' ? 'TypeScript' : 'JavaScript'} '
              'nécessite ${reasons.join(', ')}. Le moteur local ne fournit ni '
              'DOM, ni Node.js, ni React/JSX, ni les modules ou fichiers du projet ; '
              'utilise le projet et les dépendances prévus par le cours.',
          filenameHint: hasJsx || hasReactReference
              ? 'App.$extension'
              : runnerLanguage == 'typescript'
              ? 'index.ts'
              : 'index.js',
        );
      }

      return _local(
        runnerLanguage,
        runnerLanguage == 'typescript' ? 'programme.ts' : 'programme.js',
      );
    }

    final capability = codeRunnerCapability(declaredLanguage);
    return _external(
      description: capability.description,
      filenameHint: _filenameForLanguage(declaredLanguage),
    );
  }

  static ExampleEnvironment _local(String language, String filename) {
    final capability = codeRunnerCapability(language);
    return ExampleEnvironment._(
      description: 'Exécution locale de $language. ${capability.description}',
      allowsLocalExecution: capability.supported,
      executionLanguage: capability.supported ? capability.language : null,
      filenameHint: filename,
    );
  }

  static ExampleEnvironment _classifySql(
    String source, {
    required String language,
  }) {
    if (_hasSqliteClientCommand(source)) {
      return _external(
        description:
            'Ce texte contient une commande du client SQLite (par exemple '
            '.mode ou .headers). Le moteur local accepte le SQL, pas les '
            'commandes du terminal ou du client ; lance-la dans sqlite3.',
        filenameHint: 'commandes-sqlite.txt',
      );
    }
    return _local(language, 'requete.sql');
  }

  static ExampleEnvironment _external({
    required String description,
    required String filenameHint,
  }) => ExampleEnvironment._(
    description: description,
    allowsLocalExecution: false,
    executionLanguage: null,
    filenameHint: filenameHint,
  );

  ExampleEnvironment _withSource(String exactSource) => ExampleEnvironment._(
    description: description,
    allowsLocalExecution: allowsLocalExecution,
    executionLanguage: executionLanguage,
    filenameHint: filenameHint,
    source: exactSource,
  );
}

String _normalizeCourseId(String value) =>
    value.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

bool _isShellLanguage(String language) => const {
  'bash',
  'shell',
  'sh',
  'zsh',
  'powershell',
  'pwsh',
  'cmd',
  'batch',
  'terminal',
}.contains(language);

String _shellFilename(String language) => switch (language) {
  'powershell' || 'pwsh' => 'commandes.ps1',
  'cmd' || 'batch' => 'commandes.bat',
  _ => 'commandes.sh',
};

String? _shellLanguageIn(String source) {
  final match =
      RegExp(
        r'''^\s*(?:\$\s*)?(pip(?:3)?\s+install\b|python(?:3(?:\.\d+)?)?\s+(?:--version|-V|-m\b|[^\s;]+\.py\b)|node(?:\s+--version|\s+-v\b|\s+[^\s;]+\.m?js\b)|npm\s+(?:install|run|init|test|--version)\b|npx\s+|sqlite3\s+\S|php\s+-S\b|(?:git|docker|kubectl|cargo|go)\s+\S)''',
        multiLine: true,
        caseSensitive: false,
      ).firstMatch(
        source
            .split('\n')
            .map((line) => line.trim())
            .firstWhere(
              (line) => line.isNotEmpty && !line.startsWith('#'),
              orElse: () => '',
            ),
      );
  if (match == null) return null;
  final command = match.group(1)!.toLowerCase();
  if (command.startsWith('powershell') || command.startsWith('pwsh')) {
    return 'powershell';
  }
  return 'bash';
}

bool _looksLikeDjangoProjectCode(String source) => RegExp(
  r'''\b(?:models\.Model|HttpResponse|JsonResponse|render\s*\(|urlpatterns|settings\.|apps\.get_model\s*\()''',
).hasMatch(_maskPythonCommentsAndStrings(source));

String _djangoFilename(String source) =>
    RegExp(r'\b(?:urlpatterns|path\s*\()').hasMatch(source)
    ? 'urls.py'
    : RegExp(r'\bmodels\.Model\b').hasMatch(source)
    ? 'models.py'
    : 'views.py';

String _filenameForLanguage(String language) => switch (language) {
  'php' => 'index.php',
  'java' => 'Main.java',
  'csharp' || 'c#' => 'Program.cs',
  'go' => 'main.go',
  'ruby' => 'main.rb',
  'kotlin' => 'Main.kt',
  'lua' || 'luau' => 'main.lua',
  'swift' || 'swiftui' => 'main.swift',
  'dart' || 'flutter' => 'main.dart',
  'r' => 'script.R',
  'sql' || 'sqlite' || 'sqlite3' || 'postgresql' => 'requete.sql',
  _ => 'exemple.txt',
};

bool _hasSqliteClientCommand(String source) => RegExp(
  r'^\s*\.(?:backup|databases|dump|exit|fullschema|headers|import|mode|open|output|print|quit|read|restore|schema|separator|tables)\b',
  multiLine: true,
).hasMatch(source);

const _pythonStandardLibrary = <String>{
  '__future__',
  'abc',
  'argparse',
  'array',
  'ast',
  'asyncio',
  'atexit',
  'base64',
  'binascii',
  'bisect',
  'builtins',
  'calendar',
  'cmath',
  'collections',
  'colorsys',
  'concurrent',
  'configparser',
  'contextlib',
  'copy',
  'csv',
  'dataclasses',
  'datetime',
  'decimal',
  'difflib',
  'enum',
  'errno',
  'faulthandler',
  'fnmatch',
  'fractions',
  'functools',
  'gc',
  'getopt',
  'glob',
  'gzip',
  'hashlib',
  'heapq',
  'hmac',
  'html',
  'http',
  'importlib',
  'inspect',
  'io',
  'itertools',
  'json',
  'logging',
  'math',
  'mimetypes',
  'operator',
  'os',
  'pathlib',
  'pickle',
  'platform',
  'pprint',
  'queue',
  'random',
  're',
  'secrets',
  'shlex',
  'shutil',
  'signal',
  'statistics',
  'string',
  'struct',
  'sys',
  'textwrap',
  'threading',
  'time',
  'timeit',
  'traceback',
  'types',
  'typing',
  'unicodedata',
  'unittest',
  'urllib',
  'uuid',
  'warnings',
  'weakref',
  'xml',
  'zipfile',
  'zlib',
  'sqlite3',
};

Map<String, String> _pythonImportBindings(String code) {
  final bindings = <String, String>{};
  final fromPattern = RegExp(
    r'(?:^|[\n;])\s*from\s+(\.*[A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*|\.+)\s+import\s+(\([^)]*\)|[^\n;]+)',
    multiLine: true,
  );
  final importPattern = RegExp(
    r'(?:^|[\n;])\s*import\s+([^\n;]+)',
    multiLine: true,
  );
  final namePattern = RegExp(
    r'^\s*([A-Za-z_]\w*(?:\.[A-Za-z_]\w*)*|\*)(?:\s+as\s+([A-Za-z_]\w*))?',
  );
  for (final from in fromPattern.allMatches(code)) {
    final module = from.group(1)!;
    for (final part
        in from.group(2)!.replaceAll(RegExp(r'[()]'), '').split(',')) {
      final name = namePattern.firstMatch(part);
      if (name == null) continue;
      bindings[name.group(2) ?? name.group(1)!] = '$module.${name.group(1)}';
    }
  }
  for (final imported in importPattern.allMatches(code)) {
    for (final part in imported.group(1)!.split(',')) {
      final name = namePattern.firstMatch(part);
      if (name == null) continue;
      final module = name.group(1)!;
      bindings[name.group(2) ?? module.split('.').first] = module;
    }
  }
  return bindings;
}

bool _hasPythonHostCall(String code, Map<String, String> bindings) {
  const osOperations =
      r'(?:fork|forkpty|spawn\w*|posix_spawnp?|exec\w*|system|popen)';
  const asyncioOperations = r'create_subprocess_(?:exec|shell)';
  for (final entry in bindings.entries) {
    final name = RegExp.escape(entry.key);
    final module = entry.value;
    if ((module == 'os' &&
            RegExp('\\b$name\\.$osOperations\\s*\\(').hasMatch(code)) ||
        (RegExp('^os\\.$osOperations\$').hasMatch(module) &&
            RegExp('\\b$name\\s*\\(').hasMatch(code)) ||
        (module == 'asyncio' &&
            RegExp('\\b$name\\.$asyncioOperations\\s*\\(').hasMatch(code)) ||
        (RegExp('^asyncio\\.$asyncioOperations\$').hasMatch(module) &&
            RegExp('\\b$name\\s*\\(').hasMatch(code))) {
      return true;
    }
  }
  return false;
}

String _maskPythonCommentsAndStrings(String source) {
  final output = StringBuffer();
  var index = 0;
  while (index < source.length) {
    final character = source[index];
    if (character == '#') {
      while (index < source.length && source[index] != '\n') {
        output.write(' ');
        index++;
      }
    } else if (character == '\'' || character == '"') {
      final triple = source.startsWith(character * 3, index);
      final delimiter = triple ? character * 3 : character;
      output.write(' ' * delimiter.length);
      index += delimiter.length;
      while (index < source.length) {
        if (source[index] == '\\' && index + 1 < source.length) {
          output.write(source[index] == '\n' ? '\n' : ' ');
          index++;
          output.write(source[index] == '\n' ? '\n' : ' ');
          index++;
        } else if (source.startsWith(delimiter, index)) {
          output.write(' ' * delimiter.length);
          index += delimiter.length;
          break;
        } else {
          output.write(source[index] == '\n' ? '\n' : ' ');
          index++;
        }
      }
    } else {
      output.write(character);
      index++;
    }
  }
  return output.toString();
}

const _nodeOnlyGlobals = <String>{
  '__dirname',
  '__filename',
  'Buffer',
  'exports',
  'module',
  'process',
  'setImmediate',
};

const _browserOnlyGlobals = <String>{
  'window',
  'document',
  'alert',
  'prompt',
  'confirm',
  'localStorage',
  'sessionStorage',
  'HTMLElement',
  'Element',
  'customElements',
  'requestAnimationFrame',
  'cancelAnimationFrame',
  'DOMParser',
  'MutationObserver',
};

enum _TokenKind { identifier, string, punctuation }

class _Token {
  const _Token(this.kind, this.value);
  final _TokenKind kind;
  final String value;
}

List<_Token> _javascriptTokens(String source) {
  final tokens = <_Token>[];
  var index = 0;
  while (index < source.length) {
    final character = source[index];
    if (character.trim().isEmpty) {
      index++;
    } else if (source.startsWith('//', index)) {
      while (index < source.length && source[index] != '\n') {
        index++;
      }
    } else if (source.startsWith('/*', index)) {
      index += 2;
      while (index < source.length && !source.startsWith('*/', index)) {
        index++;
      }
      index += 2;
      if (index > source.length) index = source.length;
    } else if (character == '\'' || character == '"' || character == '`') {
      final delimiter = character;
      index++;
      final value = StringBuffer();
      while (index < source.length && source[index] != delimiter) {
        if (source[index] == '\\' && index + 1 < source.length) {
          value.write(source[index + 1]);
          index += 2;
        } else {
          value.write(source[index]);
          index++;
        }
      }
      if (index < source.length) index++;
      tokens.add(_Token(_TokenKind.string, value.toString()));
    } else if (_isIdentifierStart(character)) {
      final start = index++;
      while (index < source.length && _isIdentifierPart(source[index])) {
        index++;
      }
      tokens.add(_Token(_TokenKind.identifier, source.substring(start, index)));
    } else {
      tokens.add(_Token(_TokenKind.punctuation, character));
      index++;
    }
  }
  return tokens;
}

bool _isIdentifierStart(String character) =>
    RegExp(r'[A-Za-z_$]').hasMatch(character);

bool _isIdentifierPart(String character) =>
    RegExp(r'[A-Za-z0-9_$]').hasMatch(character);

List<String> _javascriptImports(List<_Token> tokens) {
  final modules = <String>[];
  for (var index = 0; index < tokens.length; index++) {
    final token = tokens[index];
    if (token.kind != _TokenKind.identifier) continue;
    if (token.value == 'require' &&
        index + 2 < tokens.length &&
        tokens[index + 1].value == '(' &&
        tokens[index + 2].kind == _TokenKind.string) {
      modules.add(tokens[index + 2].value);
      continue;
    }
    if (token.value != 'import' && token.value != 'export') continue;
    if (index + 1 < tokens.length &&
        token.value == 'import' &&
        tokens[index + 1].value == '(' &&
        index + 2 < tokens.length &&
        tokens[index + 2].kind == _TokenKind.string) {
      modules.add(tokens[index + 2].value);
      continue;
    }
    if (index + 1 < tokens.length &&
        token.value == 'import' &&
        tokens[index + 1].kind == _TokenKind.string) {
      modules.add(tokens[index + 1].value);
      continue;
    }
    for (var next = index + 1; next < tokens.length; next++) {
      if (tokens[next].value == ';' ||
          (tokens[next].kind == _TokenKind.identifier &&
              (tokens[next].value == 'import' ||
                  tokens[next].value == 'export'))) {
        break;
      }
      if (tokens[next].value == 'from' &&
          next + 1 < tokens.length &&
          tokens[next + 1].kind == _TokenKind.string) {
        modules.add(tokens[next + 1].value);
        break;
      }
    }
  }
  return modules;
}

bool _hasJavaScriptModuleSyntax(List<_Token> tokens) {
  for (var index = 0; index < tokens.length - 1; index++) {
    final token = tokens[index];
    if (token.kind != _TokenKind.identifier ||
        (token.value != 'import' && token.value != 'export')) {
      continue;
    }
    // Property names such as object.export or {export: 42} are ordinary JS.
    if ((index > 0 && tokens[index - 1].value == '.') ||
        tokens[index + 1].value == ':' ||
        (token.value == 'export' && tokens[index + 1].value == '(')) {
      continue;
    }
    return true;
  }
  return false;
}

// A bare <T> is also valid TypeScript generics/type assertion syntax. Require
// a fragment, a closing tag or a self-closing tag before treating it as JSX.
bool _containsJsx(String source) => RegExp(
  r'<>|</[A-Za-z][\w.-]*\s*>|<[A-Za-z][\w.-]*(?:\s[^<>]*)?\s*/>',
).hasMatch(_maskJavaScriptStringsAndComments(source));

String _maskJavaScriptStringsAndComments(String source) {
  final output = StringBuffer();
  var index = 0;
  while (index < source.length) {
    final character = source[index];
    if (source.startsWith('//', index)) {
      while (index < source.length && source[index] != '\n') {
        output.write(' ');
        index++;
      }
    } else if (source.startsWith('/*', index)) {
      index += 2;
      while (index < source.length && !source.startsWith('*/', index)) {
        output.write(source[index] == '\n' ? '\n' : ' ');
        index++;
      }
      index = index + 2 > source.length ? source.length : index + 2;
    } else if (character == '\'' || character == '"' || character == '`') {
      final delimiter = character;
      output.write(' ');
      index++;
      while (index < source.length && source[index] != delimiter) {
        output.write(source[index] == '\n' ? '\n' : ' ');
        if (source[index] == '\\' && index + 1 < source.length) {
          index++;
          output.write(source[index] == '\n' ? '\n' : ' ');
        }
        index++;
      }
      if (index < source.length) {
        output.write(' ');
        index++;
      }
    } else {
      output.write(character);
      index++;
    }
  }
  return output.toString();
}
