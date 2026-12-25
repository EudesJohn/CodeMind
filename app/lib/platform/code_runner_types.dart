enum CodeRunnerPhase { loading, running }

enum CodeRunStatus {
  success,
  error,
  timeout,
  cancelled,
  outputLimit,
  unsupported,
}

/// An advertised engine is a real interpreter/compiler, never a structural check.
class CodeRunnerCapability {
  const CodeRunnerCapability({
    required this.supported,
    required this.language,
    required this.description,
  });

  final bool supported;
  final String language;
  final String description;
}

class CodeRunResult {
  const CodeRunResult({
    required this.status,
    this.stdout = '',
    this.stderr = '',
    this.error = '',
  });

  final CodeRunStatus status;
  final String stdout;
  final String stderr;
  final String error;

  factory CodeRunResult.fromMap(Map<Object?, Object?> value) {
    String text(String key) {
      final raw = value[key];
      if (raw is! String) return '';
      return raw.length <= 32768 ? raw : raw.substring(0, 32768);
    }

    return CodeRunResult(
      status: switch (value['status']) {
        'success' => CodeRunStatus.success,
        'timeout' => CodeRunStatus.timeout,
        'cancelled' => CodeRunStatus.cancelled,
        'outputLimit' => CodeRunStatus.outputLimit,
        'unsupported' => CodeRunStatus.unsupported,
        _ => CodeRunStatus.error,
      },
      stdout: text('stdout'),
      stderr: text('stderr'),
      error: text('error'),
    );
  }
}

abstract class CodeRunner {
  CodeRunnerCapability supports(String language);

  /// Each run starts a fresh, disposable environment. No state is persisted.
  /// [timeout] bounds program execution; engine startup has a separate 45s limit.
  Future<CodeRunResult> run(
    String source,
    String language, {
    Duration timeout = const Duration(seconds: 5),
    void Function(CodeRunnerPhase phase)? onPhase,
  });

  void cancel();
  void dispose();
}

String normalizeCodeRunnerLanguage(String language) =>
    switch (language.trim().toLowerCase()) {
      'py' || 'python3' => 'python',
      'js' => 'javascript',
      'ts' => 'typescript',
      'sqlite3' => 'sqlite',
      final value => value,
    };

CodeRunnerCapability codeRunnerCapability(
  String language, {
  bool available = true,
}) {
  final normalized = normalizeCodeRunnerLanguage(language);
  final description = switch (normalized) {
    'python' =>
      'Python 3.12 (CPython / Pyodide), modules standard embarqués et SQLite. '
          'Console uniquement, sans saisie input(), installation de paquets ni accès réseau.',
    'javascript' =>
      'JavaScript du navigateur, console et minuteries. '
          'Sans DOM, Node.js, modules externes, stockage ni accès réseau.',
    'typescript' =>
      'TypeScript 6.0 : transpilation puis exécution JavaScript. '
          'Sans vérification complète des types, DOM, Node.js, npm ni accès réseau.',
    'sqlite' =>
      'SQLite réel, base en mémoire recréée à chaque exécution. '
          'Résultats limités à 200 lignes par requête ; aucun fichier de l’app accessible.',
    _ => null,
  };
  return CodeRunnerCapability(
    supported: available && description != null,
    language: normalized,
    description: description == null
        ? 'Ce langage n’a pas de moteur embarqué. '
              '${codeRunnerEnvironmentInstructions(normalized)}'
        : !available
        ? 'L’exécution locale est disponible sur le Web et Android. '
              'Utilise la version Web ou copie ton code dans un environnement '
              '$language installé sur ton ordinateur.'
        : description,
  );
}

String codeRunnerEnvironmentInstructions(
  String language,
) => switch (normalizeCodeRunnerLanguage(language)) {
  'php' =>
    'Installe PHP, enregistre un programme complet dans main.php puis lance '
        '« php main.php » dans un terminal. Les exemples avec une page web '
        'demandent un serveur PHP local.',
  'java' =>
    'Installe un JDK. Pour une classe publique Main, enregistre Main.java, '
        'lance « javac Main.java » puis « java Main ». Un extrait de méthode '
        'doit être replacé dans une classe complète.',
  'c' =>
    'Utilise un compilateur C (GCC ou Clang). Place ton extrait dans un '
        'programme complet avec main(), compile-le puis lance le binaire.',
  'c++' || 'cpp' =>
    'Utilise un compilateur C++ (G++, Clang++ ou MSVC). Place ton extrait '
        'dans un programme complet avec main(), compile-le puis lance le binaire.',
  'c#' || 'csharp' =>
    'Installe le SDK .NET, crée un projet avec « dotnet new console », '
        'adapte Program.cs puis lance « dotnet run ». ASP.NET Core demande '
        'un projet web et son serveur local.',
  'go' =>
    'Installe Go. Enregistre un programme complet avec package main et '
        'func main dans main.go, puis lance « go run main.go ».',
  'ruby' => 'Installe Ruby, enregistre main.rb puis lance « ruby main.rb ».',
  'rust' =>
    'Installe Rust et Cargo, crée un projet avec « cargo new mon_essai », '
        'adapte src/main.rs puis lance « cargo run » dans ce projet.',
  'kotlin' =>
    'Utilise le compilateur Kotlin/JVM avec un JDK, ou un projet Kotlin '
        'dans IntelliJ IDEA / Android Studio. Les exemples Android demandent '
        'le SDK et un appareil ou un émulateur.',
  'swift' =>
    'Utilise la chaîne Swift pour un programme console ; SwiftUI demande '
        'Xcode sur macOS et une cible Apple compatible.',
  'dart' =>
    'Installe le SDK Dart pour « dart run main.dart ». Les exemples Flutter '
        'demandent le SDK Flutter et un projet lancé avec « flutter run ».',
  'lua' => 'Installe Lua, enregistre main.lua puis lance « lua main.lua ».',
  'luau' =>
    'Utilise la CLI Luau pour un script autonome. Les API Roblox demandent '
        'un projet dans Roblox Studio.',
  'r' => 'Installe R, enregistre main.R puis lance « Rscript main.R ».',
  'react' || 'angular' || 'vue' || 'vue.js' =>
    'Utilise un projet du framework avec Node.js, ses dépendances et un '
        'serveur de développement. Ce code demande un navigateur avec DOM ; '
        'la console JavaScript locale ne fournit pas ce contexte.',
  'node' || 'nodejs' || 'node.js' =>
    'Installe Node.js, enregistre main.js puis lance « node main.js ». '
        'Installe les dépendances npm indiquées par le projet.',
  'postgresql' =>
    'Utilise un serveur PostgreSQL et un client comme psql. Crée une base '
        'd’essai puis exécute tes requêtes dans cette base ; les fonctions '
        'spécifiques à PostgreSQL ne sont pas celles de SQLite.',
  'mysql' =>
    'Utilise un serveur MySQL ou MariaDB et son client SQL, connecté à une '
        'base d’essai. La console SQLite ne remplace pas ce serveur.',
  'sql' =>
    'Choisis un moteur correspondant au cours. Les ateliers SQLite ont '
        'une console locale ; PostgreSQL et MySQL demandent leur propre '
        'serveur et un client SQL.',
  'html' || 'css' =>
    'Utilise l’aperçu HTML/CSS de l’atelier sur le Web ou Android, ou '
        'enregistre une page HTML et ouvre-la dans un navigateur.',
  'powershell' =>
    'Utilise PowerShell sur ton ordinateur. Lis les commandes et remplace '
        'les chemins d’exemple avant de lancer un script .ps1.',
  'terminal' || 'bash' =>
    'Utilise le terminal et les outils indiqués dans le cours (Bash/WSL, '
        'Git, Docker ou kubectl). Lis chaque commande et adapte ses chemins '
        'avant de la lancer sur ta machine.',
  _ =>
    'Copie ton code dans l’environnement indiqué par le cours. Les '
        'extraits peuvent demander un projet complet ou des bibliothèques '
        'qui ne sont pas installées dans cette console.',
};

CodeRunResult? validateCodeRun(String source, CodeRunnerCapability capability) {
  if (!capability.supported) {
    return CodeRunResult(
      status: CodeRunStatus.unsupported,
      error: capability.description,
    );
  }
  if (source.trim().isEmpty) {
    return const CodeRunResult(
      status: CodeRunStatus.error,
      error: 'Écris du code avant de lancer l’exécution.',
    );
  }
  if (source.length > 131072) {
    return const CodeRunResult(
      status: CodeRunStatus.error,
      error: 'Programme trop volumineux : limite de 131 072 caractères.',
    );
  }
  return null;
}

int codeRunnerTimeoutMilliseconds(Duration timeout) =>
    timeout.inMilliseconds.clamp(100, 30000);
