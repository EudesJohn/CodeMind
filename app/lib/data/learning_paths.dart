import 'catalog.dart';

class LearningPath {
  const LearningPath(this.id, this.name, this.description, this.courseIds);
  final String id, name, description;
  final List<String> courseIds;
  List<Course> get courses => [for (final id in courseIds) coursesById[id]!];
  List<Lesson> get learningLessons => [
    for (final course in courses) ...course.learningLessons,
  ];
  List<Lesson> get lessons => learningLessons;
}

// Every catalogue course belongs to at least one domain sequence. Completion
// records activities; independent production and review establish competence.
const learningPaths = <LearningPath>[
  LearningPath(
    'devops',
    'DevOps',
    'Comprendre les outils de livraison et d’exploitation.',
    ['terminal', 'git', 'python', 'docker', 'kubernetes', 'cybersecurity'],
  ),
  LearningPath(
    'backend',
    'Développeur Backend',
    'Relier logique, services HTTP, données et déploiement.',
    [
      'python',
      'git',
      'sqlite',
      'postgresql',
      'nodejs',
      'django',
      'docker',
      'cybersecurity',
    ],
  ),
  LearningPath(
    'software',
    'Ingénieur logiciel',
    'Construire des bases de programmation dans plusieurs paradigmes.',
    ['python', 'git', 'java', 'csharp', 'go', 'cpp', 'rust', 'sqlite'],
  ),
  LearningPath(
    'analyst',
    'Analyste de données',
    'Préparer, interroger et présenter des données.',
    ['excel', 'sqlite', 'postgresql', 'python', 'r', 'power-bi'],
  ),
  LearningPath(
    'frontend',
    'Développeur front end',
    'Passer des pages structurées aux interfaces réactives.',
    [
      'html',
      'css',
      'javascript',
      'typescript',
      'git',
      'react',
      'nextjs',
      'tailwindcss',
    ],
  ),
  LearningPath(
    'networks',
    'Réseaux informatiques',
    'Aborder les commandes, l’accès aux services et leur protection.',
    ['terminal', 'python', 'docker', 'kubernetes', 'cybersecurity'],
  ),
  LearningPath(
    'algorithms',
    'Structures et algorithmes',
    'Démarrer par les collections, les fonctions et la gestion mémoire.',
    ['python', 'javascript', 'java', 'c', 'cpp', 'rust'],
  ),
  LearningPath(
    'fullstack',
    'Développeur Full Stack',
    'Assembler les fondamentaux du navigateur, du serveur et des outils.',
    [
      'html',
      'css',
      'javascript',
      'typescript',
      'react',
      'nextjs',
      'nodejs',
      'sqlite',
      'postgresql',
      'terminal',
      'git',
      'docker',
    ],
  ),
  LearningPath(
    'roblox-dev',
    'Développeur de jeux Roblox',
    'Découvrir les scripts, les objets du monde et l’autorité serveur.',
    ['lua', 'luau', 'roblox', 'git'],
  ),
  LearningPath(
    'unity-dev',
    'Développeur Unity',
    'Passer du langage C# aux composants et à la boucle de jeu.',
    ['csharp', 'unity', 'physics', 'git'],
  ),
  LearningPath(
    'data-scientist',
    'Data Scientist',
    'Relier analyse, évaluation de modèles et données distribuées.',
    [
      'python',
      'r',
      'sqlite',
      'postgresql',
      'machine-learning',
      'pyspark',
      'ai-engineering',
      'git',
    ],
  ),
  LearningPath(
    'mobile-dev',
    'Développeur mobile Flutter',
    'Construire une application mobile, son stockage et ses tests sur appareil.',
    ['dart', 'flutter', 'sqlite', 'git'],
  ),
  LearningPath(
    'apple-dev',
    'Développeur Apple',
    'Relier Swift, concurrence, interfaces accessibles et livraison sur Apple.',
    ['swift', 'swiftui', 'sqlite', 'git'],
  ),
  LearningPath(
    'android-dev',
    'Développeur Kotlin et Java',
    'Modéliser données, traitements concurrents et bibliothèques sur la JVM.',
    ['kotlin', 'java', 'sqlite', 'git'],
  ),
  LearningPath(
    'game-2d',
    'Développeur de jeux 2D',
    'Construire une boucle jouable, des scènes, une sauvegarde et un export.',
    ['physics', 'gdscript', 'godot', 'python', 'pygame', 'git'],
  ),
  LearningPath(
    'systems-dev',
    'Programmation système',
    'Maîtriser contrats mémoire, ressources, concurrence et diagnostic bas niveau.',
    ['c', 'cpp', 'rust', 'assembly', 'terminal', 'git'],
  ),
  LearningPath(
    'embedded-dev',
    'Électronique et automatisation industrielle',
    'Relier simulation physique, microcontrôleurs, logique matérielle et automates.',
    ['physics', 'c', 'cpp', 'arduino', 'verilog', 'plc', 'git'],
  ),
  LearningPath(
    'blockchain-dev',
    'Développeur de contrats Solidity',
    'Modéliser états, autorisations et invariants sur une chaîne de laboratoire.',
    ['javascript', 'typescript', 'solidity', 'cybersecurity', 'git'],
  ),
  LearningPath(
    'security',
    'Sécurité des applications',
    'Diagnostiquer puis corriger des défauts de laboratoire avec preuves de correction.',
    ['terminal', 'python', 'git', 'docker', 'cybersecurity'],
  ),
  LearningPath(
    'scientific',
    'Calcul et sciences appliquées',
    'Relier modèles, unités, incertitudes, simulation et analyse reproductible.',
    ['physics', 'chemistry', 'python', 'r', 'excel'],
  ),
  LearningPath(
    'automation',
    'Automatisation et scripts',
    'Écrire des outils robustes avec erreurs, reprise et traitements reproductibles.',
    ['powershell', 'terminal', 'python', 'git', 'docker'],
  ),
  LearningPath(
    'enterprise',
    'Applications de gestion',
    'Construire des contrats métier, traitements de lots, données et services.',
    ['java', 'csharp', 'aspnet-core', 'cobol', 'postgresql', 'git'],
  ),
  LearningPath(
    'web-frameworks',
    'Écosystèmes web',
    'Comparer les architectures de composants et les services web.',
    [
      'html',
      'css',
      'javascript',
      'typescript',
      'angular',
      'vue',
      'php',
      'ruby',
      'python',
      'django',
    ],
  ),
  LearningPath(
    'ai-systems',
    'Applications et évaluation IA',
    'Relier prompts, modèles, données, sources et évaluations reproductibles.',
    [
      'python',
      'ai-prompts',
      'r',
      'machine-learning',
      'pyspark',
      'ai-engineering',
      'git',
    ],
  ),
];

final pathsById = {for (final path in learningPaths) path.id: path};
