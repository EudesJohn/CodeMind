part of '../catalog.dart';

// Captured author lessons; provenance: integration/web-languages-1/capture.json.
// Proposed full lessons for java; integration order is specified for each object.
final _javaCompletionLessons = <Lesson>[
  // Après java-pro-5-1, avant java-pro-6-1 ; chapitre Génériques et collections
  // Prerequisites: java-pro-4-1, java-pro-5-1
  Lesson.quiz(
    "java-deep-generic-wildcards",
    "Écrire une fonction générique et choisir ses bornes",
    "Une classe ou méthode générique nomme un type variable T au lieu de fixer tous ses objets à Object. Le paramètre de type d’une méthode se place avant son résultat : <T> T premier(...). Il relie ici le type des éléments reçus au type rendu, ce qu’un Object ferait perdre. List<Integer> n’est pas une List<Number> : si cette affectation était permise, un appelant pourrait y ajouter un Double. List<? extends Number> permet de lire des Number depuis plusieurs types de listes, sans autoriser l’ajout d’un nombre arbitraire. List<? super Integer> accepte l’écriture d’Integer, mais la lecture reste seulement Object. Ce sont des bornes de type au point d’usage. L’effacement conserve les vérifications de compilation mais ne rend pas List<String> reconnaissable par instanceof à l’exécution. Préfère les types paramétrés aux types bruts, qui déplacent des erreurs vers des casts tardifs.",
    "import java.util.ArrayList;\nimport java.util.List;\npublic class Atelier {\n  static <T> T premier(List<T> valeurs) {\n    if (valeurs.isEmpty()) throw new IllegalArgumentException(\"Liste vide\");\n    return valeurs.get(0);\n  }\n  static double somme(List<? extends Number> valeurs) {\n    double total = 0;\n    for (Number n : valeurs) total += n.doubleValue();\n    return total;\n  }\n  static void ajouterUn(List<? super Integer> sortie) { sortie.add(1); }\n  public static void main(String[] args) {\n    String nom = premier(List.of(\"Ada\", \"Lin\"));\n    System.out.println(nom);\n    System.out.println(somme(List.of(2, 3)));\n    List<Number> sortie = new ArrayList<>();\n    ajouterUn(sortie);\n    System.out.println(sortie);\n  }\n}",
    "Pourquoi somme reçoit-elle List<? extends Number> ?",
    [
      "Pour lire des nombres issus de plusieurs paramétrages sans ajouter de valeur arbitraire",
      "Pour autoriser toutes les écritures de Number",
      "Pour rendre les éléments immuables",
    ],
    0,
    "La borne étend les sources acceptées et restreint les écritures sûres. Elle ne rend ni la liste ni ses objets profondément immuables.",
    chapter: "Approfondissements du langage",
    codeLanguage: "Java",
    documentTopics: [
      "https://docs.oracle.com/javase/specs/jls/se21/html/jls-4.html#jls-4.4",
      "https://docs.oracle.com/javase/specs/jls/se21/html/jls-4.html#jls-4.5.1",
      "https://docs.oracle.com/javase/specs/jls/se21/html/jls-4.html#jls-4.6",
    ],
    objectives: ["Écrire une fonction générique et choisir ses bornes"],
    task:
        "Exécute le programme complet dans Atelier.java. Essaie somme avec List.of(1.5, 2.5), puis la liste vide. Appelle premier sur une liste vide dans un try/catch. Ajoute temporairement valeurs.add(1) dans somme : relève le refus de compilation, puis retire-le. Explique pourquoi Object n’exprime pas la relation entre l’entrée et le résultat de premier.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Une classe ou méthode générique nomme un type variable T au lieu de fixer tous ses objets à Object. Le paramètre de type d’une méthode se place avant son résultat : <T> T premier(...). Il relie ici le type des éléments reçus au type rendu, ce qu’un Object ferait perdre. List<Integer> n’est pas une List<Number> : si cette affectation était permise, un appelant pourrait y ajouter un Double. List<? extends Number> permet de lire des Number depuis plusieurs types de listes, sans autoriser l’ajout d’un nombre arbitraire. List<? super Integer> accepte l’écriture d’Integer, mais la lecture reste seulement Object. Ce sont des bornes de type au point d’usage. L’effacement conserve les vérifications de compilation mais ne rend pas List<String> reconnaissable par instanceof à l’exécution. Préfère les types paramétrés aux types bruts, qui déplacent des erreurs vers des casts tardifs.",
      ),
      LessonSection('Résultat à vérifier', "Ada\n5.0\n[1]\n"),
      LessonSection(
        'Exercice autonome',
        "Exécute le programme complet dans Atelier.java. Essaie somme avec List.of(1.5, 2.5), puis la liste vide. Appelle premier sur une liste vide dans un try/catch. Ajoute temporairement valeurs.add(1) dans somme : relève le refus de compilation, puis retire-le. Explique pourquoi Object n’exprime pas la relation entre l’entrée et le résultat de premier.",
      ),
    ],
    independentPractice:
        "Exécute le programme complet dans Atelier.java. Essaie somme avec List.of(1.5, 2.5), puis la liste vide. Appelle premier sur une liste vide dans un try/catch. Ajoute temporairement valeurs.add(1) dans somme : relève le refus de compilation, puis retire-le. Explique pourquoi Object n’exprime pas la relation entre l’entrée et le résultat de premier.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
  // Après java-pro-5-1 ; reprend les records de java-pro-3-1 après explication de List
  // Prerequisites: java-pro-3-1, java-pro-5-1
  Lesson.quiz(
    "java-deep-record-defensive-copy",
    "Préserver un record qui contient une collection",
    "Le champ de composant d’un record est final : sa référence ne se remplace pas après construction. Cela n’interdit pas de modifier l’objet référencé. Une ArrayList passée à un record et conservée telle quelle reste modifiable par son ancien propriétaire. Le constructeur compact peut remplacer son paramètre par List.copyOf : la liste résultante refuse les modifications et ne reflète plus les ajouts faits au conteneur d’origine. C’est une copie du conteneur, pas une copie récursive de ses éléments. Nos éléments String sont immuables, ce qui suffit pour ce contrat. List.copyOf refuse aussi null et les éléments null ; cette politique doit être voulue, et non découverte après l’intégration.",
    "import java.util.ArrayList;\nimport java.util.List;\npublic class Atelier {\n  record Sac(List<String> objets) {\n    Sac { objets = List.copyOf(objets); }\n  }\n  public static void main(String[] args) {\n    var source = new ArrayList<>(List.of(\"cle\"));\n    var sac = new Sac(source);\n    source.add(\"carte\");\n    System.out.println(sac.objets());\n    try { sac.objets().add(\"lampe\"); }\n    catch (UnsupportedOperationException e) { System.out.println(\"Modification refusee\"); }\n  }\n}",
    "Que protège List.copyOf dans ce record ?",
    [
      "Toutes les données imbriquées récursivement",
      "Le conteneur contre les modifications et ajouts par l’ancienne liste",
      "Le disque contre une panne",
    ],
    1,
    "Le contrat porte sur la liste et l’absence de partage de ses changements structurels. Le type des éléments détermine les mutations qui restent possibles.",
    chapter: "Approfondissements du langage",
    codeLanguage: "Java",
    documentTopics: [
      "https://docs.oracle.com/javase/specs/jls/se21/html/jls-8.html#jls-8.10.3",
      "https://docs.oracle.com/javase/specs/jls/se21/html/jls-8.html#jls-8.10.4.2",
    ],
    objectives: ["Préserver un record qui contient une collection"],
    task:
        "Retire la copie défensive pour observer le partage, puis rétablis-la. Teste une liste vide et un argument null, en conservant leur issue réelle. Remplace ensuite les String par un petit objet mutable : montre pourquoi la copie du conteneur ne protège pas ses champs.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Le champ de composant d’un record est final : sa référence ne se remplace pas après construction. Cela n’interdit pas de modifier l’objet référencé. Une ArrayList passée à un record et conservée telle quelle reste modifiable par son ancien propriétaire. Le constructeur compact peut remplacer son paramètre par List.copyOf : la liste résultante refuse les modifications et ne reflète plus les ajouts faits au conteneur d’origine. C’est une copie du conteneur, pas une copie récursive de ses éléments. Nos éléments String sont immuables, ce qui suffit pour ce contrat. List.copyOf refuse aussi null et les éléments null ; cette politique doit être voulue, et non découverte après l’intégration.",
      ),
      LessonSection('Résultat à vérifier', "[cle]\nModification refusee\n"),
      LessonSection(
        'Exercice autonome',
        "Retire la copie défensive pour observer le partage, puis rétablis-la. Teste une liste vide et un argument null, en conservant leur issue réelle. Remplace ensuite les String par un petit objet mutable : montre pourquoi la copie du conteneur ne protège pas ses champs.",
      ),
    ],
    independentPractice:
        "Retire la copie défensive pour observer le partage, puis rétablis-la. Teste une liste vide et un argument null, en conservant leur issue réelle. Remplace ensuite les String par un petit objet mutable : montre pourquoi la copie du conteneur ne protège pas ses champs.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
];
// Proposed full lessons for csharp; integration order is specified for each object.
final _csharpCompletionLessons = <Lesson>[
  // Après csharp-pro-5-1, avant csharp-pro-6-1 pour expliquer les lambdas utilisées par LINQ
  // Prerequisites: csharp-zero-functions, csharp-zero-classes, csharp-pro-5-1
  Lesson.quiz(
    "csharp-deep-delegates-events",
    "Transmettre une fonction et gérer un abonnement",
    "Un délégué est une valeur qui désigne une méthode compatible. Func<int, int> décrit une fonction recevant un int et rendant un int. x => x * 2 est une lambda qui fournit son corps. Une closure peut lire une variable de sa portée : modifier cette variable peut donc changer un appel ultérieur. Un événement donne à l’éditeur le droit de déclencher une notification ; les abonnés utilisent += et -= pour s’abonner et se retirer. EventHandler suit la convention émetteur et arguments d’événement. Les gestionnaires de ce modèle sont synchrones. Conserve le même délégué pour le désabonnement : écrire une nouvelle lambda visuellement identique ne désigne pas nécessairement le même abonnement. Un éditeur durable peut garder un abonné vivant par cette référence.",
    "#nullable enable\nusing System;\nFunc<int, int> doubler = n => n * 2;\nConsole.WriteLine(doubler(3));\nvar stock = new Stock();\nEventHandler observer = (_, _) => Console.WriteLine(\"Changement\");\nstock.Change += observer;\nstock.Notifier();\nstock.Change -= observer;\nstock.Notifier();\nsealed class Stock {\n  public event EventHandler? Change;\n  public void Notifier() => Change?.Invoke(this, EventArgs.Empty);\n}",
    "Pourquoi conserver observer pour -= ?",
    [
      "Pour désigner précisément le délégué abonné",
      "Pour rendre la notification asynchrone",
      "Pour forcer le ramasse-miettes",
    ],
    0,
    "L’identité de l’abonnement doit être retrouvée. La gestion de sa durée de vie est un contrat distinct du calcul transmis par le délégué.",
    chapter: "Approfondissements du langage",
    codeLanguage: "C#",
    documentTopics: [
      "csharp-manual-d61af92a0c887659fadd",
      "csharp-manual-ca464359a811502f4181",
    ],
    objectives: ["Transmettre une fonction et gérer un abonnement"],
    task:
        "Ajoute un second abonné, compte les appels puis retire seulement le premier. Utilise une variable facteur capturée par une lambda et compare les résultats avant et après réaffectation. Vérifie qu’un code extérieur ne peut pas appeler directement Invoke sur l’événement de Stock.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Un délégué est une valeur qui désigne une méthode compatible. Func<int, int> décrit une fonction recevant un int et rendant un int. x => x * 2 est une lambda qui fournit son corps. Une closure peut lire une variable de sa portée : modifier cette variable peut donc changer un appel ultérieur. Un événement donne à l’éditeur le droit de déclencher une notification ; les abonnés utilisent += et -= pour s’abonner et se retirer. EventHandler suit la convention émetteur et arguments d’événement. Les gestionnaires de ce modèle sont synchrones. Conserve le même délégué pour le désabonnement : écrire une nouvelle lambda visuellement identique ne désigne pas nécessairement le même abonnement. Un éditeur durable peut garder un abonné vivant par cette référence.",
      ),
      LessonSection('Résultat à vérifier', "6\nChangement\n"),
      LessonSection(
        'Exercice autonome',
        "Ajoute un second abonné, compte les appels puis retire seulement le premier. Utilise une variable facteur capturée par une lambda et compare les résultats avant et après réaffectation. Vérifie qu’un code extérieur ne peut pas appeler directement Invoke sur l’événement de Stock.",
      ),
    ],
    independentPractice:
        "Ajoute un second abonné, compte les appels puis retire seulement le premier. Utilise une variable facteur capturée par une lambda et compare les résultats avant et après réaffectation. Vérifie qu’un code extérieur ne peut pas appeler directement Invoke sur l’événement de Stock.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
  // Après csharp-deep-delegates-events et csharp-pro-5-1
  // Prerequisites: csharp-deep-delegates-events, csharp-pro-5-1
  Lesson.quiz(
    "csharp-deep-variance",
    "Choisir les conversions sûres d’un type générique",
    "Les chevrons d’un type générique relient les éléments et les opérations autorisées. Un délégué producteur peut déclarer out T : il ne consomme pas T et sa valeur peut être lue comme un type plus général. Un consommateur déclare in T et permet la conversion inverse. La variance concerne les interfaces et délégués autorisés, et les conversions de références ; elle ne rend pas List<string> substituable à List<object>. Une telle substitution autoriserait l’ajout d’un autre objet dans une liste de chaînes. Les mots in et out sur un paramètre ordinaire par référence ont un autre rôle que les annotations de type générique vues ici.",
    "using System;\nProducteur<string> texte = () => \"Ada\";\nProducteur<object> objet = texte;\nConsole.WriteLine(objet());\nAction<object> afficher = o => Console.WriteLine(o);\nAction<string> afficherTexte = afficher;\nafficherTexte(\"Lin\");\npublic delegate T Producteur<out T>();",
    "Pourquoi Producteur<string> peut-il devenir Producteur<object> ?",
    [
      "Tous les génériques sont covariants",
      "out T indique une production qui reste sûre comme object",
      "Le compilateur copie chaque chaîne",
    ],
    1,
    "La conversion n’autorise aucun ajout d’objet dans la source. Une classe générique mutable demande d’autres contraintes et reste généralement invariante.",
    chapter: "Approfondissements du langage",
    codeLanguage: "C#",
    documentTopics: [
      "csharp-manual-1f7ec40414bd314bf3e6",
      "csharp-manual-0a3789780629992eaee1",
    ],
    objectives: ["Choisir les conversions sûres d’un type générique"],
    task:
        "Retire out de Producteur puis relève le refus d’affectation. Rétablis-le. Tente séparément l’affectation d’une List<string> à List<object> et explique le risque d’écriture interdit. Ne résous pas le diagnostic en passant par un cast non prouvé.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Les chevrons d’un type générique relient les éléments et les opérations autorisées. Un délégué producteur peut déclarer out T : il ne consomme pas T et sa valeur peut être lue comme un type plus général. Un consommateur déclare in T et permet la conversion inverse. La variance concerne les interfaces et délégués autorisés, et les conversions de références ; elle ne rend pas List<string> substituable à List<object>. Une telle substitution autoriserait l’ajout d’un autre objet dans une liste de chaînes. Les mots in et out sur un paramètre ordinaire par référence ont un autre rôle que les annotations de type générique vues ici.",
      ),
      LessonSection('Résultat à vérifier', "Ada\nLin\n"),
      LessonSection(
        'Exercice autonome',
        "Retire out de Producteur puis relève le refus d’affectation. Rétablis-le. Tente séparément l’affectation d’une List<string> à List<object> et explique le risque d’écriture interdit. Ne résous pas le diagnostic en passant par un cast non prouvé.",
      ),
    ],
    independentPractice:
        "Retire out de Producteur puis relève le refus d’affectation. Rétablis-le. Tente séparément l’affectation d’une List<string> à List<object> et explique le risque d’écriture interdit. Ne résous pas le diagnostic en passant par un cast non prouvé.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
];
// Proposed full lessons for go; integration order is specified for each object.
final _goCompletionLessons = <Lesson>[
  // Après go-pro-4-1 ; avant les approfondissements de bibliothèque
  // Prerequisites: go-zero-functions, go-pro-3-1, go-pro-4-1
  Lesson.quiz(
    "go-deep-generic-constraint",
    "Paramétrer une fonction avec une contrainte de type",
    "Une fonction générique déclare ses paramètres de type entre crochets après son nom. La contrainte indique les opérations que son corps peut demander. ~int autorise les types dont le type sous-jacent est int ; le symbole | réunit des termes dans l’ensemble des types. Le corps doit être correct pour tous les types admis, et non seulement pour le premier appel essayé. La contrainte any, alias de interface{}, ne suffit pas pour additionner des valeurs arbitraires. Une interface utilisée comme contrainte avec une union ne devient pas pour autant un contenant ordinaire de valeurs. Notre exemple demande Go 1.18 au minimum, et reste dans le contrat 1.22 du cours. Cette abstraction ne résout pas les dépassements numériques : la capacité du type choisi reste à vérifier.",
    "package main\nimport \"fmt\"\ntype Entier interface { ~int | ~int64 }\ntype Centimes int64\nfunc somme[T Entier](valeurs []T) T {\n    var total T\n    for _, n := range valeurs { total += n }\n    return total\n}\nfunc main() {\n    fmt.Println(somme([]int{2, 3}))\n    fmt.Println(somme([]Centimes{120, 80}))\n    fmt.Println(somme([]int{}))\n}",
    "Quel rôle joue ~int64 dans Entier ?",
    [
      "Il autorise les types définis dont le type sous-jacent est int64",
      "Il convertit tous les nombres en int64",
      "Il garantit une addition sans dépassement",
    ],
    0,
    "Le terme décrit un ensemble de types. Il n’effectue aucune conversion et ne remplace pas un contrat de capacité.",
    chapter: "Approfondissements du langage",
    codeLanguage: "Go",
    documentTopics: [
      "go-tutorials-b828b4a2a0738c68eafe",
      "go-tutorials-f934c034f4cb570a4c9f",
      "https://go.dev/ref/spec#Type_parameter_declarations",
    ],
    objectives: ["Paramétrer une fonction avec une contrainte de type"],
    task:
        "Tente somme avec []string puis constate le refus de contrainte avant de rétablir un programme compilable. Retire ~ devant int64 : observe si Centimes est encore accepté et explique pourquoi. Ajoute un test tabulaire pour la liste vide et des valeurs signées, puis traite explicitement le dépassement si le domaine l’exige.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Une fonction générique déclare ses paramètres de type entre crochets après son nom. La contrainte indique les opérations que son corps peut demander. ~int autorise les types dont le type sous-jacent est int ; le symbole | réunit des termes dans l’ensemble des types. Le corps doit être correct pour tous les types admis, et non seulement pour le premier appel essayé. La contrainte any, alias de interface{}, ne suffit pas pour additionner des valeurs arbitraires. Une interface utilisée comme contrainte avec une union ne devient pas pour autant un contenant ordinaire de valeurs. Notre exemple demande Go 1.18 au minimum, et reste dans le contrat 1.22 du cours. Cette abstraction ne résout pas les dépassements numériques : la capacité du type choisi reste à vérifier.",
      ),
      LessonSection('Résultat à vérifier', "5\n200\n0\n"),
      LessonSection(
        'Exercice autonome',
        "Tente somme avec []string puis constate le refus de contrainte avant de rétablir un programme compilable. Retire ~ devant int64 : observe si Centimes est encore accepté et explique pourquoi. Ajoute un test tabulaire pour la liste vide et des valeurs signées, puis traite explicitement le dépassement si le domaine l’exige.",
      ),
    ],
    independentPractice:
        "Tente somme avec []string puis constate le refus de contrainte avant de rétablir un programme compilable. Retire ~ devant int64 : observe si Centimes est encore accepté et explique pourquoi. Ajoute un test tabulaire pour la liste vide et des valeurs signées, puis traite explicitement le dépassement si le domaine l’exige.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
];
// Proposed full lessons for ruby; integration order is specified for each object.
final _rubyCompletionLessons = <Lesson>[
  // Après ruby-pro-3-1 et ruby-zero-methods
  // Prerequisites: ruby-zero-methods, ruby-pro-3-1
  Lesson.quiz(
    "ruby-deep-proc-lambda",
    "Conserver un bloc dans une Proc ou une lambda",
    "Un bloc est transmis avec un appel ; Proc en fait un objet que l’on peut conserver et appeler par call. La forme ->(n) { ... } crée une lambda. Une lambda vérifie son nombre d’arguments comme une méthode ; une Proc ordinaire peut recevoir des arguments manquants remplacés par nil ou ignorer des arguments en trop. return quitte seulement une lambda, mais peut quitter la méthode englobante dans une Proc non lambda. Cette différence compte quand on conserve des callbacks au-delà de leur portée de création. Les deux peuvent capturer une variable locale, qui reste une variable partagée par les closures qui la désignent, et non un texte figé de sa valeur initiale.",
    "souple = proc { |a, b| [a, b] }\nstrict = ->(a, b) { [a, b] }\np souple.call(1)\nbegin\n  strict.call(1)\nrescue ArgumentError\n  puts \"Arity refusee\"\nend\nfacteur = 2\ncalcul = ->(n) { n * facteur }\nputs calcul.call(3)\nfacteur = 4\nputs calcul.call(3)",
    "Quelle valeur facteur la closure utilise-t-elle au dernier appel ?",
    [
      "Toujours deux",
      "La valeur courante quatre de la variable capturée",
      "Une copie automatique inaccessible",
    ],
    1,
    "La closure accède à une variable de sa portée. La maîtrise des mutations partagées reste nécessaire, même si le corps est court.",
    chapter: "Approfondissements du langage",
    codeLanguage: "Ruby",
    documentTopics: ["ruby-manual-c2a18f9868060bf7a967"],
    objectives: ["Conserver un bloc dans une Proc ou une lambda"],
    task:
        "Ajoute un argument supplémentaire aux deux appels et compare leurs issues. Crée une fabrique de compteurs avec une variable capturée propre à chaque appel, puis prouve que deux compteurs restent indépendants. Écris dans une méthode un return de lambda puis celui d’une Proc, et relève quel code est encore atteint.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Un bloc est transmis avec un appel ; Proc en fait un objet que l’on peut conserver et appeler par call. La forme ->(n) { ... } crée une lambda. Une lambda vérifie son nombre d’arguments comme une méthode ; une Proc ordinaire peut recevoir des arguments manquants remplacés par nil ou ignorer des arguments en trop. return quitte seulement une lambda, mais peut quitter la méthode englobante dans une Proc non lambda. Cette différence compte quand on conserve des callbacks au-delà de leur portée de création. Les deux peuvent capturer une variable locale, qui reste une variable partagée par les closures qui la désignent, et non un texte figé de sa valeur initiale.",
      ),
      LessonSection('Résultat à vérifier', "[1, nil]\nArity refusee\n6\n12\n"),
      LessonSection(
        'Exercice autonome',
        "Ajoute un argument supplémentaire aux deux appels et compare leurs issues. Crée une fabrique de compteurs avec une variable capturée propre à chaque appel, puis prouve que deux compteurs restent indépendants. Écris dans une méthode un return de lambda puis celui d’une Proc, et relève quel code est encore atteint.",
      ),
    ],
    independentPractice:
        "Ajoute un argument supplémentaire aux deux appels et compare leurs issues. Crée une fabrique de compteurs avec une variable capturée propre à chaque appel, puis prouve que deux compteurs restent indépendants. Écris dans une méthode un return de lambda puis celui d’une Proc, et relève quel code est encore atteint.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
  // Après ruby-pro-9-1 ; approfondissement de concurrence avant livraison
  // Prerequisites: ruby-deep-proc-lambda, ruby-zero-handled-exceptions
  Lesson.quiz(
    "ruby-deep-thread-fiber",
    "Attendre un thread et reprendre une Fiber",
    "Thread.new commence une activité que l’interpréteur ordonnance. join attend sa fin ; value attend aussi et rend sa dernière valeur, ou propage son exception. Si le thread principal termine, les autres threads ne sont pas une garantie de travail terminé. Une Fiber suit un contrat coopératif : elle ne démarre qu’au premier resume et rend la main avec Fiber.yield. Une seconde reprise continue après ce yield. Une Fiber terminée ne peut pas être reprise. Ces mécanismes ne garantissent pas un gain de vitesse. Le comportement du parallélisme dépend de l’implémentation Ruby et de ses bibliothèques ; un état partagé demande une protection de l’invariant complet, même lorsque l’interpréteur possède un verrou global.",
    "travail = Thread.new { 6 * 2 }\nputs travail.value\nfibre = Fiber.new do\n  Fiber.yield \"en cours\"\n  \"termine\"\nend\nputs fibre.resume\nputs fibre.resume\nbegin\n  fibre.resume\nrescue FiberError\n  puts \"Reprise refusee\"\nend",
    "Quand le corps de Fiber.new commence-t-il ?",
    [
      "À sa création, dans un thread supplémentaire obligatoire",
      "Seulement au second appel",
      "À la première reprise par resume",
    ],
    2,
    "La Fiber est coopérative. La création prépare son corps ; resume et yield déterminent ses transferts de contrôle.",
    chapter: "Approfondissements du langage",
    codeLanguage: "Ruby",
    documentTopics: [
      "ruby-manual-5f9db6d3462360411f66",
      "ruby-manual-c085b2a643173d7c3ff1",
      "ruby-manual-eb4cfdfa0433a9529a23",
    ],
    objectives: ["Attendre un thread et reprendre une Fiber"],
    task:
        "Fais lever ArgumentError dans le thread et traite-la à value, en conservant le diagnostic. Remplace son calcul par une tâche produisant un résultat sans état partagé. Ajoute une annulation coopérative à un traitement par étapes ; ne tue pas le thread au milieu d’une écriture pour simuler une transaction.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Thread.new commence une activité que l’interpréteur ordonnance. join attend sa fin ; value attend aussi et rend sa dernière valeur, ou propage son exception. Si le thread principal termine, les autres threads ne sont pas une garantie de travail terminé. Une Fiber suit un contrat coopératif : elle ne démarre qu’au premier resume et rend la main avec Fiber.yield. Une seconde reprise continue après ce yield. Une Fiber terminée ne peut pas être reprise. Ces mécanismes ne garantissent pas un gain de vitesse. Le comportement du parallélisme dépend de l’implémentation Ruby et de ses bibliothèques ; un état partagé demande une protection de l’invariant complet, même lorsque l’interpréteur possède un verrou global.",
      ),
      LessonSection(
        'Résultat à vérifier',
        "12\nen cours\ntermine\nReprise refusee\n",
      ),
      LessonSection(
        'Exercice autonome',
        "Fais lever ArgumentError dans le thread et traite-la à value, en conservant le diagnostic. Remplace son calcul par une tâche produisant un résultat sans état partagé. Ajoute une annulation coopérative à un traitement par étapes ; ne tue pas le thread au milieu d’une écriture pour simuler une transaction.",
      ),
    ],
    independentPractice:
        "Fais lever ArgumentError dans le thread et traite-la à value, en conservant le diagnostic. Remplace son calcul par une tâche produisant un résultat sans état partagé. Ajoute une annulation coopérative à un traitement par étapes ; ne tue pas le thread au milieu d’une écriture pour simuler une transaction.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
];
// Proposed full lessons for kotlin; integration order is specified for each object.
final _kotlinCompletionLessons = <Lesson>[
  // Après kotlin-pro-6-1 ; approfondit T avant Flow<T>
  // Prerequisites: kotlin-pro-4-1, kotlin-pro-5-1, kotlin-pro-6-1
  Lesson.quiz(
    "kotlin-deep-variance-projections",
    "Déclarer un producteur et projeter une entrée générique",
    "Un paramètre de type décrit la relation entre les données et les appels d’un contenant. Source<out T> produit des T : une Source<String> peut être lue comme Source<Any> sans autoriser l’insertion d’un autre type. in T indique au contraire un consommateur. Un Array<T> lit et écrit des T ; il est invariant pour empêcher de placer du texte dans un tableau d’entiers. Array<out Number> est une projection qui autorise les lectures Number mais restreint les écritures arbitraires. Une star-projection indique un argument inconnu et n’autorise pas de cast universel. Sur JVM, les arguments génériques sont généralement effacés : vérifier une List<*> ne vérifie pas que chaque élément est un String.",
    "interface Source<out T> { fun lire(): T }\nclass Texte : Source<String> { override fun lire() = \"Ada\" }\nfun somme(valeurs: Array<out Number>): Double {\n    var total = 0.0\n    for (n in valeurs) total += n.toDouble()\n    return total\n}\nfun main() {\n    val source: Source<Any> = Texte()\n    println(source.lire())\n    println(somme(arrayOf(2, 3)))\n    val inconnue: List<*> = listOf(\"Lin\", 7)\n    println(inconnue.size)\n}",
    "Pourquoi une projection out restreint-elle l’écriture ?",
    [
      "Le type concret reçu peut être plus précis que Number",
      "Les tableaux sont toujours immuables",
      "Le mot out crée une copie profonde",
    ],
    0,
    "Un Array<Int> ne peut recevoir un Double. Le type projeté permet la lecture commune tout en protégeant le type concret de ses éléments.",
    chapter: "Approfondissements du langage",
    codeLanguage: "Kotlin",
    documentTopics: [
      "kotlin-manual-632d201a605fff0de828",
      "kotlin-manual-9220e267ed934fb1ba92",
      "kotlin-manual-a6250182d7bb1307f841",
      "kotlin-manual-7a833afa1655d4cc9dfc",
    ],
    objectives: ["Déclarer un producteur et projeter une entrée générique"],
    task:
        "Retire out de Source puis relève le refus de l’affectation. Rétablis-le. Tente d’écrire 1.5 dans valeurs et explique le refus de la projection. Essaie une collection vide et vérifie la somme zéro. N’utilise pas un cast de List<*> vers List<String> comme preuve de ses éléments.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Un paramètre de type décrit la relation entre les données et les appels d’un contenant. Source<out T> produit des T : une Source<String> peut être lue comme Source<Any> sans autoriser l’insertion d’un autre type. in T indique au contraire un consommateur. Un Array<T> lit et écrit des T ; il est invariant pour empêcher de placer du texte dans un tableau d’entiers. Array<out Number> est une projection qui autorise les lectures Number mais restreint les écritures arbitraires. Une star-projection indique un argument inconnu et n’autorise pas de cast universel. Sur JVM, les arguments génériques sont généralement effacés : vérifier une List<*> ne vérifie pas que chaque élément est un String.",
      ),
      LessonSection('Résultat à vérifier', "Ada\n5.0\n2\n"),
      LessonSection(
        'Exercice autonome',
        "Retire out de Source puis relève le refus de l’affectation. Rétablis-le. Tente d’écrire 1.5 dans valeurs et explique le refus de la projection. Essaie une collection vide et vérifie la somme zéro. N’utilise pas un cast de List<*> vers List<String> comme preuve de ses éléments.",
      ),
    ],
    independentPractice:
        "Retire out de Source puis relève le refus de l’affectation. Rétablis-le. Tente d’écrire 1.5 dans valeurs et explique le refus de la projection. Essaie une collection vide et vérifie la somme zéro. N’utilise pas un cast de List<*> vers List<String> comme preuve de ses éléments.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
  // Après kotlin-pro-3-1 et kotlin-pro-4-1
  // Prerequisites: kotlin-zero-lambdas-filter, kotlin-pro-4-1
  Lesson.quiz(
    "kotlin-deep-scope-functions",
    "Choisir le résultat d’une fonction de portée",
    "Les fonctions de portée exécutent une lambda autour d’un objet. Elles changent la manière de désigner cet objet et la valeur retournée. let utilise it et retourne le résultat de la lambda ; apply utilise this et retourne l’objet lui-même ; also utilise it et retourne aussi l’objet. Ce ne sont pas des opérations de copie ni d’isolation des effets. Choisis-les pour exprimer une intention simple et évite les imbrications où l’on ne sait plus quel this ou it est lu. Un appel sûr ?.let traite seulement une absence, sans transformer un contenu invalide en contenu valide.",
    "data class Profil(var nom: String, var points: Int)\nfun main() {\n    val profil = Profil(\"Ada\", 3).apply { points += 2 }\n    val taille = profil.let { it.nom.length }\n    val meme = profil.also { println(it.points) }\n    println(taille)\n    println(meme === profil)\n}",
    "Quelle valeur apply retourne-t-il ?",
    [
      "Le résultat de sa dernière addition",
      "L’objet receveur lui-même",
      "Une copie automatique du receveur",
    ],
    1,
    "apply facilite une configuration de l’objet existant. Il ne copie pas son état et ne rend pas l’objet immuable.",
    chapter: "Approfondissements du langage",
    codeLanguage: "Kotlin",
    documentTopics: ["kotlin-manual-13d7c00f6f0a2f001557"],
    objectives: ["Choisir le résultat d’une fonction de portée"],
    task:
        "Écris les trois opérations sans fonction de portée, puis compare les valeurs et effets. Remplace let par also et explique pourquoi le type de taille change. Ajoute une référence Profil? absente avec ?.let et observe si le bloc est appelé.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Les fonctions de portée exécutent une lambda autour d’un objet. Elles changent la manière de désigner cet objet et la valeur retournée. let utilise it et retourne le résultat de la lambda ; apply utilise this et retourne l’objet lui-même ; also utilise it et retourne aussi l’objet. Ce ne sont pas des opérations de copie ni d’isolation des effets. Choisis-les pour exprimer une intention simple et évite les imbrications où l’on ne sait plus quel this ou it est lu. Un appel sûr ?.let traite seulement une absence, sans transformer un contenu invalide en contenu valide.",
      ),
      LessonSection('Résultat à vérifier', "5\n3\ntrue\n"),
      LessonSection(
        'Exercice autonome',
        "Écris les trois opérations sans fonction de portée, puis compare les valeurs et effets. Remplace let par also et explique pourquoi le type de taille change. Ajoute une référence Profil? absente avec ?.let et observe si le bloc est appelé.",
      ),
    ],
    independentPractice:
        "Écris les trois opérations sans fonction de portée, puis compare les valeurs et effets. Remplace let par also et explique pourquoi le type de taille change. Ajoute une référence Profil? absente avec ?.let et observe si le bloc est appelé.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
];
// Proposed full lessons for lua; integration order is specified for each object.
final _luaCompletionLessons = <Lesson>[
  // Après lua-pro-8-1 et lua-pro-9-1, dans les approfondissements Lua 5.4
  // Prerequisites: lua-pro-5-1, lua-pro-8-1, lua-pro-9-1
  Lesson.quiz(
    "lua-deep-close-lifetime",
    "Fermer une ressource de portée et une coroutine abandonnée",
    "Lua 5.4 permet une variable locale <close>. Sa valeur doit être fausse ou posséder __close ; cette métaméthode est appelée lorsque la variable sort de portée, y compris après une erreur. Plusieurs variables se ferment dans l’ordre inverse. Le second argument de __close reçoit l’erreur en cours, ou nil en sortie normale. Le ramasse-miettes ne promet pas cette fermeture au moment métier voulu. Une coroutine suspendue n’a pas quitté ses portées ; l’abandonner peut donc garder ses ressources ouvertes. coroutine.close permet de fermer explicitement ses variables de portée et renvoie une réussite ou un objet d’erreur. Ce contrat est spécifique à Lua 5.4 ; il ne s’importe pas tel quel dans Luau ou Lua 5.1.",
    "local function ressource(nom)\n  return setmetatable({}, {\n    __close = function(_, erreur)\n      print(nom, erreur == nil and \"normal\" or \"erreur\")\n    end\n  })\nend\ndo\n  local a <close> = ressource(\"a\")\n  local b <close> = ressource(\"b\")\nend\nlocal co = coroutine.create(function()\n  local c <close> = ressource(\"c\")\n  coroutine.yield()\nend)\nassert(coroutine.resume(co))\nassert(coroutine.close(co))",
    "Une coroutine suspendue a-t-elle automatiquement quitté ses variables <close> ?",
    [
      "Oui, yield ferme toutes les ressources",
      "Non, ses portées sont encore actives",
      "Seulement si son nom est local",
    ],
    1,
    "yield suspend le trajet sans sortir des portées. Le propriétaire doit reprendre ou fermer la coroutine selon le contrat d’abandon.",
    chapter: "Approfondissements du langage",
    codeLanguage: "Lua",
    documentTopics: [
      "lua-manual-7cc9f401dfbee292fb6d-26",
      "lua-manual-7cc9f401dfbee292fb6d-12",
      "lua-manual-7cc9f401dfbee292fb6d-7",
    ],
    objectives: ["Fermer une ressource de portée et une coroutine abandonnée"],
    task:
        "Provoque une erreur dans le bloc do avec pcall extérieur et compare le second argument de fermeture. Retire coroutine.close puis décris la ressource encore en portée suspendue, sans prendre une collecte forcée pour une politique de durée de vie. Rétablis la fermeture et vérifie son résultat.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Lua 5.4 permet une variable locale <close>. Sa valeur doit être fausse ou posséder __close ; cette métaméthode est appelée lorsque la variable sort de portée, y compris après une erreur. Plusieurs variables se ferment dans l’ordre inverse. Le second argument de __close reçoit l’erreur en cours, ou nil en sortie normale. Le ramasse-miettes ne promet pas cette fermeture au moment métier voulu. Une coroutine suspendue n’a pas quitté ses portées ; l’abandonner peut donc garder ses ressources ouvertes. coroutine.close permet de fermer explicitement ses variables de portée et renvoie une réussite ou un objet d’erreur. Ce contrat est spécifique à Lua 5.4 ; il ne s’importe pas tel quel dans Luau ou Lua 5.1.",
      ),
      LessonSection(
        'Résultat à vérifier',
        "b normal, puis a normal, puis c normal (séparateurs de print dépendants de l’hôte)",
      ),
      LessonSection(
        'Exercice autonome',
        "Provoque une erreur dans le bloc do avec pcall extérieur et compare le second argument de fermeture. Retire coroutine.close puis décris la ressource encore en portée suspendue, sans prendre une collecte forcée pour une politique de durée de vie. Rétablis la fermeture et vérifie son résultat.",
      ),
    ],
    independentPractice:
        "Provoque une erreur dans le bloc do avec pcall extérieur et compare le second argument de fermeture. Retire coroutine.close puis décris la ressource encore en portée suspendue, sans prendre une collecte forcée pour une politique de durée de vie. Rétablis la fermeture et vérifie son résultat.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
  // Après lua-pro-6-1 et lua-pro-8-1, avant le projet de moteur de règles
  // Prerequisites: lua-pro-2-1, lua-pro-3-1, lua-pro-6-1, lua-pro-8-1
  Lesson.quiz(
    "lua-deep-data-without-eval",
    "Valider un format de données sans exécuter son contenu",
    "Un fichier de données ne doit pas devenir du code simplement parce que Lua peut charger des chunks. load et dofile compilent ou exécutent des instructions ; ils ne constituent pas un parseur de données non fiables. Définissons plutôt une grammaire courte : un identifiant ASCII, le signe = et une quantité de 0 à 999, sans espace ni signe. Le motif ancré vérifie toute la ligne et capture ses deux parties. tonumber transforme ensuite les chiffres ; les bornes et doublons restent des règles métier. La grammaire volontairement limitée doit être annoncée : ce n’est ni du JSON ni une syntaxe de programme Lua. Pour un format externe, choisir une bibliothèque versionnée et étudier ses limites au lieu de réinventer ses garanties.",
    "local function ligne(texte)\n  if type(texte) ~= \"string\" or #texte > 40 then return nil, \"taille\" end\n  local id, chiffres = texte:match(\"^([A-Za-z][A-Za-z0-9_]*)=(%d+)\$\")\n  if not id then return nil, \"format\" end\n  if #chiffres > 3 then return nil, \"capacite\" end\n  return {id = id, quantite = tonumber(chiffres)}\nend\nfor _, texte in ipairs({\"clavier=3\", \"souris=0\", \"os.execute()\"}) do\n  local valeur, erreur = ligne(texte)\n  if valeur then print(valeur.id, valeur.quantite) else print(\"Refus\", erreur) end\nend",
    "Pourquoi ne pas utiliser load pour cet import ?",
    [
      "Parce que load exécuterait une grammaire de programme au lieu du format de données défini",
      "Parce que load convertit forcément tout en zéro",
      "Parce que toutes les chaînes sont déjà fiables",
    ],
    0,
    "La frontière doit accepter la grammaire annoncée et ses bornes. Exécuter un chunk ouvre un autre ensemble d’effets et ne valide pas ces données.",
    chapter: "Approfondissements du langage",
    codeLanguage: "Lua",
    documentTopics: [
      "lua-manual-7cc9f401dfbee292fb6d-4",
      "lua-manual-7cc9f401dfbee292fb6d-324",
    ],
    objectives: ["Valider un format de données sans exécuter son contenu"],
    task:
        "Teste ligne vide, quantité 999 puis 1000, identifiant accentué et suffixe après une quantité. Écris un import qui valide toutes les lignes dans une nouvelle table, refuse un identifiant en double et ne remplace l’état courant qu’après réussite complète. Aucun appel à load ne doit apparaître dans ce parseur.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "Un fichier de données ne doit pas devenir du code simplement parce que Lua peut charger des chunks. load et dofile compilent ou exécutent des instructions ; ils ne constituent pas un parseur de données non fiables. Définissons plutôt une grammaire courte : un identifiant ASCII, le signe = et une quantité de 0 à 999, sans espace ni signe. Le motif ancré vérifie toute la ligne et capture ses deux parties. tonumber transforme ensuite les chiffres ; les bornes et doublons restent des règles métier. La grammaire volontairement limitée doit être annoncée : ce n’est ni du JSON ni une syntaxe de programme Lua. Pour un format externe, choisir une bibliothèque versionnée et étudier ses limites au lieu de réinventer ses garanties.",
      ),
      LessonSection(
        'Résultat à vérifier',
        "clavier 3 ; souris 0 ; Refus format",
      ),
      LessonSection(
        'Exercice autonome',
        "Teste ligne vide, quantité 999 puis 1000, identifiant accentué et suffixe après une quantité. Écris un import qui valide toutes les lignes dans une nouvelle table, refuse un identifiant en double et ne remplace l’état courant qu’après réussite complète. Aucun appel à load ne doit apparaître dans ce parseur.",
      ),
    ],
    independentPractice:
        "Teste ligne vide, quantité 999 puis 1000, identifiant accentué et suffixe après une quantité. Écris un import qui valide toutes les lignes dans une nouvelle table, refuse un identifiant en double et ne remplace l’état courant qu’après réussite complète. Aucun appel à load ne doit apparaître dans ce parseur.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
];
// Proposed full lessons for cobol; integration order is specified for each object.
final _cobolCompletionLessons = <Lesson>[
  // Après cobol-pro-2-1 et cobol-pro-4-1 ; avant import de fichiers
  // Prerequisites: cobol-zero-group-record, cobol-pro-2-1, cobol-pro-4-1
  Lesson.quiz(
    "cobol-deep-redefines-validation",
    "Valider une vue numérique avant de l’utiliser",
    "REDEFINES donne un autre découpage de la même zone de stockage ; ce n’est pas une conversion. Les deux vues doivent respecter leurs tailles et niveaux. Une zone reçue comme PIC X peut contenir des lettres là où une vue PIC 9 attend des chiffres. Le test de classe IS NUMERIC contrôle ici les chiffres DISPLAY avant le calcul. Il ne valide pas une date ni une règle métier de capacité. N’écris pas VALUE sur la vue redéfinissante. Pour une disposition partagée entre programmes, un copybook conserve les déclarations communes et doit être versionné avec le protocole d’appel ; COPY agit à la compilation, sans lire un fichier métier à l’exécution.",
    "identification division.\nprogram-id. atelier.\ndata division.\nworking-storage section.\n01 brut pic x(3) value \"125\".\n01 nombre redefines brut pic 9(3).\n01 resultat pic 9(4).\nprocedure division.\n    perform verifier\n    move \"A25\" to brut\n    perform verifier\n    stop run.\nverifier.\n    if nombre is numeric\n        compute resultat = nombre + 1\n        display resultat\n    else\n        display \"Chiffres attendus\"\n    end-if.",
    "Que fait REDEFINES au contenu A25 ?",
    [
      "Il transforme automatiquement A en zéro",
      "Il fournit une autre vue sans convertir les octets",
      "Il empêche la lecture du fichier source",
    ],
    1,
    "La même zone peut être interprétée autrement, sans que ses caractères deviennent valides pour cette interprétation. Le test précède toute opération numérique.",
    chapter: "Approfondissements du langage",
    codeLanguage: "COBOL",
    documentTopics: [
      "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#REDEFINES",
      "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#PICTURE",
      "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#COPY",
    ],
    objectives: ["Valider une vue numérique avant de l’utiliser"],
    task:
        "Teste 000, 999, trois espaces et un signe non prévu. Conserve la zone brute avec chaque rejet au lieu d’inventer un zéro. Déplace les deux déclarations de vue dans un copybook et explique la commande de compilation qui le retrouve ; garde les deux interfaces versionnées ensemble.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "REDEFINES donne un autre découpage de la même zone de stockage ; ce n’est pas une conversion. Les deux vues doivent respecter leurs tailles et niveaux. Une zone reçue comme PIC X peut contenir des lettres là où une vue PIC 9 attend des chiffres. Le test de classe IS NUMERIC contrôle ici les chiffres DISPLAY avant le calcul. Il ne valide pas une date ni une règle métier de capacité. N’écris pas VALUE sur la vue redéfinissante. Pour une disposition partagée entre programmes, un copybook conserve les déclarations communes et doit être versionné avec le protocole d’appel ; COPY agit à la compilation, sans lire un fichier métier à l’exécution.",
      ),
      LessonSection('Résultat à vérifier', "0126\nChiffres attendus\n"),
      LessonSection(
        'Exercice autonome',
        "Teste 000, 999, trois espaces et un signe non prévu. Conserve la zone brute avec chaque rejet au lieu d’inventer un zéro. Déplace les deux déclarations de vue dans un copybook et explique la commande de compilation qui le retrouve ; garde les deux interfaces versionnées ensemble.",
      ),
    ],
    independentPractice:
        "Teste 000, 999, trois espaces et un signe non prévu. Conserve la zone brute avec chaque rejet au lieu d’inventer un zéro. Déplace les deux déclarations de vue dans un copybook et explique la commande de compilation qui le retrouve ; garde les deux interfaces versionnées ensemble.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
  // Après cobol-pro-6-1 et cobol-pro-8-1
  // Prerequisites: cobol-pro-6-1, cobol-pro-8-1
  Lesson.quiz(
    "cobol-deep-search-all-contract",
    "Chercher dans une table triée à clés uniques",
    "SEARCH ALL réalise une recherche binaire dans une table dont le contrat d’ordre est déclaré. OCCURS indique ASCENDING KEY et INDEXED BY crée l’index de recherche. Déclarer la clé ne trie pas les données : SORT prépare ici l’ordre réel. Les clés doivent être uniques pour le contrat de ce guide ; des doublons demandent une autre politique de recherche et de parcours. AT END traite l’absence sans utiliser une occurrence présumée. La recherche doit porter sur les lignes réellement valides : un tableau de capacité supérieure exige une limite active ou une organisation qui évite de rechercher des entrées non chargées.",
    "identification division.\nprogram-id. atelier.\ndata division.\nworking-storage section.\n01 catalogue.\n   05 article occurs 3 times\n       ascending key code-article indexed by position-article.\n      10 code-article pic 9(3).\n      10 quantite pic 9(3).\n01 recherche pic 9(3) value 20.\nprocedure division.\n    move 30 to code-article(1)\n    move 20 to code-article(2)\n    move 10 to code-article(3)\n    move 3 to quantite(1)\n    move 2 to quantite(2)\n    move 1 to quantite(3)\n    sort article on ascending key code-article\n    perform chercher\n    move 99 to recherche\n    perform chercher\n    stop run.\nchercher.\n    search all article\n        at end display \"Absent\"\n        when code-article(position-article) = recherche\n            display quantite(position-article)\n    end-search.",
    "ASCENDING KEY trie-t-il automatiquement les valeurs chargées ?",
    [
      "Non, l’ordre réel doit être établi et conservé",
      "Oui, à chaque MOVE",
      "Seulement si la recherche réussit",
    ],
    0,
    "La déclaration annonce un contrat ; SORT est l’opération qui réordonne ici les occurrences. Une recherche binaire sur des données non triées peut produire un résultat faux sans diagnostic.",
    chapter: "Approfondissements du langage",
    codeLanguage: "COBOL",
    documentTopics: [
      "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#SEARCH-ALL",
      "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Table-SORT",
      "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#OCCURS",
    ],
    objectives: ["Chercher dans une table triée à clés uniques"],
    task:
        "Cherche les première et dernière clés, puis une clé juste avant et après le domaine. Introduis un doublon et explique pourquoi aucune réussite de compilation ne valide cette table pour SEARCH ALL. Rétablis les clés uniques et compare à une recherche séquentielle explicitement bornée.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "SEARCH ALL réalise une recherche binaire dans une table dont le contrat d’ordre est déclaré. OCCURS indique ASCENDING KEY et INDEXED BY crée l’index de recherche. Déclarer la clé ne trie pas les données : SORT prépare ici l’ordre réel. Les clés doivent être uniques pour le contrat de ce guide ; des doublons demandent une autre politique de recherche et de parcours. AT END traite l’absence sans utiliser une occurrence présumée. La recherche doit porter sur les lignes réellement valides : un tableau de capacité supérieure exige une limite active ou une organisation qui évite de rechercher des entrées non chargées.",
      ),
      LessonSection('Résultat à vérifier', "002\nAbsent\n"),
      LessonSection(
        'Exercice autonome',
        "Cherche les première et dernière clés, puis une clé juste avant et après le domaine. Introduis un doublon et explique pourquoi aucune réussite de compilation ne valide cette table pour SEARCH ALL. Rétablis les clés uniques et compare à une recherche séquentielle explicitement bornée.",
      ),
    ],
    independentPractice:
        "Cherche les première et dernière clés, puis une clé juste avant et après le domaine. Introduis un doublon et explique pourquoi aucune réussite de compilation ne valide cette table pour SEARCH ALL. Rétablis les clés uniques et compare à une recherche séquentielle explicitement bornée.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
  // Après cobol-pro-2-1 et cobol-pro-4-1 ; préparation des rapports
  // Prerequisites: cobol-pro-2-1, cobol-pro-4-1
  Lesson.quiz(
    "cobol-deep-string-overflow",
    "Assembler un texte en contrôlant sa capacité",
    "STRING copie les caractères de plusieurs sources vers une destination. DELIMITED BY SIZE conserve leur taille totale, y compris les espaces de remplissage d’un champ fixe. WITH POINTER indique la prochaine position, à partir de un, et l’opération fait progresser ce pointeur. La destination n’est pas automatiquement effacée ; initialise-la avant l’assemblage. ON OVERFLOW traite un manque de place, mais ne restaure pas les caractères déjà écrits. Pour publier seulement un message complet, assemble dans une zone de travail puis n’utilise le résultat que dans NOT ON OVERFLOW. UNSTRING suit l’autre sens et demande ses propres contrôles de nombre de champs, longueurs et conversions.",
    "identification division.\nprogram-id. atelier.\ndata division.\nworking-storage section.\n01 message-texte pic x(8) value spaces.\n01 position-texte binary-long value 1.\nprocedure division.\n    string \"Lot\" \" \" \"A\" delimited by size\n        into message-texte with pointer position-texte\n        on overflow display \"Texte refuse\"\n        not on overflow display function trim(message-texte trailing)\n    end-string\n    move spaces to message-texte\n    move 1 to position-texte\n    string \"Message trop long\" delimited by size\n        into message-texte with pointer position-texte\n        on overflow display \"Texte refuse\"\n        not on overflow display message-texte\n    end-string\n    stop run.",
    "Que garantit ON OVERFLOW sur le contenu déjà copié ?",
    [
      "Un retour automatique au contenu précédent",
      "Aucune restauration automatique de ce contenu",
      "Un agrandissement de PIC X",
    ],
    1,
    "Le chemin de refus signale la capacité insuffisante. La publication d’un résultat complet exige encore de ne pas utiliser cette zone partielle comme une réussite.",
    chapter: "Approfondissements du langage",
    codeLanguage: "COBOL",
    documentTopics: [
      "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#STRING",
      "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#UNSTRING",
    ],
    objectives: ["Assembler un texte en contrôlant sa capacité"],
    task:
        "Teste une destination exactement pleine, un caractère de trop et un pointeur initial hors limites. Observe la zone partiellement écrite dans un diagnostic séparé, puis explique pourquoi elle ne doit pas être livrée comme un message complet. Ajoute un cas à sources avec espaces de remplissage.",
    sections: [
      LessonSection(
        'Contrat et démarche',
        "STRING copie les caractères de plusieurs sources vers une destination. DELIMITED BY SIZE conserve leur taille totale, y compris les espaces de remplissage d’un champ fixe. WITH POINTER indique la prochaine position, à partir de un, et l’opération fait progresser ce pointeur. La destination n’est pas automatiquement effacée ; initialise-la avant l’assemblage. ON OVERFLOW traite un manque de place, mais ne restaure pas les caractères déjà écrits. Pour publier seulement un message complet, assemble dans une zone de travail puis n’utilise le résultat que dans NOT ON OVERFLOW. UNSTRING suit l’autre sens et demande ses propres contrôles de nombre de champs, longueurs et conversions.",
      ),
      LessonSection('Résultat à vérifier', "Lot A\nTexte refuse\n"),
      LessonSection(
        'Exercice autonome',
        "Teste une destination exactement pleine, un caractère de trop et un pointeur initial hors limites. Observe la zone partiellement écrite dans un diagnostic séparé, puis explique pourquoi elle ne doit pas être livrée comme un message complet. Ajoute un cas à sources avec espaces de remplissage.",
      ),
    ],
    independentPractice:
        "Teste une destination exactement pleine, un caractère de trop et un pointeur initial hors limites. Observe la zone partiellement écrite dans un diagnostic séparé, puis explique pourquoi elle ne doit pas être livrée comme un message complet. Ajoute un cas à sources avec espaces de remplissage.",
    requiresPractice: true,
    estimatedMinutes: 45,
  ),
];

final _languageCompletionLessons = <String, List<Lesson>>{
  'java': _javaCompletionLessons,
  'csharp': _csharpCompletionLessons,
  'go': _goCompletionLessons,
  'ruby': _rubyCompletionLessons,
  'kotlin': _kotlinCompletionLessons,
  'lua': _luaCompletionLessons,
  'cobol': _cobolCompletionLessons,
};
