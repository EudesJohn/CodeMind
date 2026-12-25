part of '../catalog.dart';

const _languagePrograms = <String, ProfessionalProgram>{
  'java': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Java SE 21, sans fonctionnalité preview. Les exemples Java complets se sauvegardent dans Atelier.java : '
        'javac -encoding UTF-8 --release 21 Atelier.java puis java Atelier, seulement après compilation réussie. '
        'Les commandes de terminal ne vont pas dans le source. Le module de tests utilise séparément '
        'JUnit Jupiter 5.11.4 et son lanceur console 1.11.4, expliqués dans les premiers pas. '
        'Le projet fixe ensuite son outil de construction et son moteur de base avec leurs versions et guides.',
    reference: 'https://dev.java/learn/',
    project: 'Gestionnaire de prêts de matériel',
    requirements: [
      'Modéliser objets, identités, disponibilités et transitions sans état incohérent.',
      'Valider les entrées, persister les données et gérer les conflits concurrents.',
      'Tester règles, erreurs, ressources et persistance.',
      'Fournir build reproductible, documentation des contrats et mesures de performance.',
    ],
    modules: [
      ProfessionalModule(
        'Types et contrôle de flux',
        'Après les variables, conditions et tableaux des premiers pas, distinguons calcul et représentation. int est signé sur 32 bits ; / entre entiers tronque vers zéro et % donne le reste. Une conversion vers int ne vérifie pas une règle de stock. Un calcul entier ordinaire peut déborder sans exception ; Math.addExact et Math.multiplyExact signalent ce dépassement. && et || évaluent leur second opérande seulement si nécessaire. Le programme complet affiche 3 groupes et true pour le reste de sept objets répartis par deux.',
        'public class Atelier {\n  public static void main(String[] args) {\n    int disponibles = 7;\n    int groupes = disponibles / 2;\n    boolean reste = disponibles % 2 != 0;\n    System.out.println(groupes);\n    System.out.println(reste);\n  }\n}',
        'Écris une répartition par lots qui refuse stock négatif et taille de lot nulle avant division. Vérifie 7/2, 0/2 et les deux refus. Compare Math.addExact(Integer.MAX_VALUE, 1) à une addition ordinaire ; conserve sorties et cause du dépassement.',
        'Une conversion numérique peut perdre une fraction ou dépasser le domaine représentable.',
        documentTopics: [
          'java-learn-1bf5097bd840e40d98b0',
          "https://docs.oracle.com/javase/specs/jls/se21/html/jls-15.html#jls-15.17.2",
          "https://docs.oracle.com/javase/specs/jls/se21/html/jls-15.html#jls-15.17.3",
          "https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Math.html#addExact(int,int)",
        ],
        sections: [
          LessonSection(
            "Combien de boîtes faut-il ouvrir ?",
            "Remplace le corps de main par cet essai. Pour 11 objets par lots de 4, la division compte 2 boîtes pleines. Le reste vaut 3, car 2 × 4 + 3 = 11. Il faut donc ouvrir une troisième boîte. Si le test placé avant ? est vrai, on ajoute 1 boîte. Sinon on ajoute 0. Essaie ensuite 8 puis 0 objets. Les restes valent 0 et les nombres de boîtes sont 2 puis 0. Avec un stock de −1 ou une taille de 0, la garde quitte main avant le premier calcul. En particulier, le programme évite la division entière par zéro.",
            code:
                "int disponibles = 11;\nint taille = 4;\nif (disponibles < 0 || taille <= 0) {\n  System.out.println(\"Refus\");\n  return;\n}\nint pleines = disponibles / taille;\nint reste = disponibles % taille;\nint boites = pleines + (reste != 0 ? 1 : 0);\nSystem.out.println(boites);",
          ),
          LessonSection(
            "Détecter un dépassement avant d’enregistrer le stock",
            "À partir de 2 147 483 646, ajouter 1 atteint exactement le maximum de int. Un second ajout devrait donner 2 147 483 648. Avec + sur deux int, seuls les 32 bits de poids faible restent et la valeur devient −2 147 483 648. Avec addExact, l’exception interrompt le calcul à droite du signe =. La variable garde donc la dernière quantité valide. Compare les deux lignes affichées par cet essai indépendant dans main.",
            code:
                "int stock = Integer.MAX_VALUE - 1;\nstock = Math.addExact(stock, 1);\nSystem.out.println(stock + 1);\ntry { stock = Math.addExact(stock, 1); }\ncatch (ArithmeticException e) { System.out.println(stock); }",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que valent groupes et reste pour disponibles = 7 ?',
            ['3 et true', '3.5 et false', '4 et true'],
            0,
            'Les deux opérandes de / sont int : 7 / 2 vaut 3 et 7 % 2 vaut 1, donc le reste est non nul.',
          ),
          QuizQuestion(
            "Un calculateur utilise stock / taille + 1 pour compter les caisses à expédier. Il en annonce 4 pour 12 pièces par caisses de 4. Quelle correction marche aussi pour 13 pièces ?",
            [
              "Ajouter 1 seulement si stock / taille vaut 0",
              "Ajouter 1 seulement si stock % taille est différent de 0",
              "Remplacer la division par stock % taille + 1",
            ],
            1,
            "Les deux divisions donnent 3 caisses pleines. Avec 12 pièces il reste 0 pièce, avec 13 il en reste 1. Seul le second envoi nécessite une quatrième caisse.",
          ),
        ],
      ),
      ProfessionalModule(
        'Méthodes et contrats',
        'Les paramètres sont passés par valeur, y compris la valeur d’une référence. Une méthode distingue résultat, effet et exception ; des préconditions explicites rendent ses usages prévisibles.',
        'public class Atelier {\n  static int restant(int stock, int demande) {\n    if (stock < 0 || demande < 0 || demande > stock)\n      throw new IllegalArgumentException("Stock ou demande invalide");\n    return stock - demande;\n  }\n  public static void main(String[] args) {\n    System.out.println(restant(7, 2));\n    System.out.println(restant(2, 2));\n    try { restant(2, 3); }\n    catch (IllegalArgumentException e) { System.out.println("Refus"); }\n  }\n}',
        'Écris des méthodes de prêt et retour avec cas normaux, frontières et refus documentés.',
        'Réaffecter un paramètre de référence ne réaffecte pas la variable de l’appelant.',
        documentTopics: [
          'https://docs.oracle.com/javase/specs/jls/se21/html/jls-8.html#jls-8.4.1',
        ],
        sections: [
          LessonSection(
            "Suivre le résultat de restant jusqu’à l’appelant",
            "Remplace le corps de main par ces appels et conserve la méthode restant. Au premier appel, le paramètre stock reçoit une copie de 6. Le calcul renvoie 4, mais cette ligne abandonne le résultat. Le premier affichage donne encore 6. La ligne suivante affecte enfin 4 à disponibles. La demande de 5 déclenche alors la garde avant le return. Comme aucun résultat ne revient, l’affectation interrompue laisse disponibles à 4. Le dernier appel peut encore prêter ces 4 unités et renvoie 0.",
            code:
                "int disponibles = 6;\nrestant(disponibles, 2);\nSystem.out.println(disponibles);\ndisponibles = restant(disponibles, 2);\ntry { disponibles = restant(disponibles, 5); }\ncatch (IllegalArgumentException e) { System.out.println(disponibles); }\nSystem.out.println(restant(disponibles, 4));",
          ),
          LessonSection(
            "Que copie un paramètre de tableau ?",
            "Ajoute cette méthode dans Atelier, en dehors de main. Dans main, crée int[] bac = {6}, puis appelle ajuster(bac) et affiche bac[0]. Au départ les deux noms permettent de lire la même case. L’écriture dans la case fait passer son contenu de 6 à 5. La dernière ligne dirige seulement le paramètre vers un autre tableau. Après l’appel, bac[0] vaut donc 5. Avec une case à 0, restant refuse le retrait avant toute écriture.",
            code:
                "static void ajuster(int[] cases) {\n  cases[0] = restant(cases[0], 1);\n  cases = new int[] {99};\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel appel est refusé par restant ?',
            ['restant(2, 2)', 'restant(-1, 0)', 'restant(0, 0)'],
            1,
            'Le stock lui-même doit être positif ou nul. Une demande nulle ne rend pas valide un stock négatif.',
          ),
          QuizQuestion(
            "Une méthode reçoit le tableau prix qui contient 8. Elle exécute d’abord prix = new int[] {4}, puis prix[0] = 3. Pourquoi l’appelant lit-il encore 8 ?",
            [
              "Java duplique toutes les cases lors de chaque appel",
              "La méthode annule ses écritures en quittant le bloc",
              "La réaffectation a dirigé le paramètre vers un autre tableau avant l’écriture",
            ],
            2,
            "L’appel a copié la référence. L’écriture de 3 vise déjà la nouvelle case. Si elle avait eu lieu avant la réaffectation, l’appelant aurait lu 3 dans sa case initiale.",
          ),
        ],
      ),
      ProfessionalModule(
        'Objets, égalité et immutabilité',
        'Une classe définit des instances et private limite les accès directs, comme dans les premiers pas. == sur des références teste l’identité ; equals exprime une égalité de valeur lorsque le type la définit. Un record génère constructeur, accesseurs, equals, hashCode et toString depuis ses composants. Son constructeur compact ci-dessous valide la valeur avant l’affectation implicite. String est immuable ; un composant List mutable exigerait une copie défensive. Deux valeurs égales doivent avoir le même hashCode, sans que la réciproque soit imposée.',
        'public class Atelier {\n  record MaterielId(String valeur) {\n    MaterielId {\n      if (valeur == null || valeur.isBlank())\n        throw new IllegalArgumentException("Identifiant vide");\n    }\n  }\n  public static void main(String[] args) {\n    var a = new MaterielId("clavier");\n    var b = new MaterielId("clavier");\n    System.out.println(a.equals(b));\n    System.out.println(a == b);\n    System.out.println(a.hashCode() == b.hashCode());\n  }\n}',
        'Modélise identifiants et périodes avec invariants puis compare égalité et identité.',
        'Modifier un champ utilisé par hashCode après insertion dans une HashMap rend les recherches incohérentes.',
        documentTopics: [
          'https://docs.oracle.com/javase/specs/jls/se21/html/jls-8.html#jls-8.10.3',
          'https://docs.oracle.com/javase/specs/jls/se21/html/jls-8.html#jls-8.10.4.2',
          "https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/String.html#strip()",
        ],
        sections: [
          LessonSection(
            "Décider si les espaces font partie de l’identifiant",
            "Le constructeur de MaterielId refuse un texte composé uniquement d’espaces, mais accepte « A7 » et «  A7  » comme deux valeurs différentes. Si les espaces extérieurs proviennent de la saisie, ajoute ce second record dans Atelier. La première garde protège l’appel à strip. Cette méthode retire les espaces aux extrémités et renvoie un texte que l’on réaffecte au paramètre. Java range cette dernière valeur dans le champ à la fin du constructeur. Compare les deux nouvelles clés avec equals. Elles ont maintenant 2 caractères et sont égales. « B » reste admis avec 1 caractère. Deux espaces donnent 0 caractère et provoquent le refus.",
            code:
                "record Cle(String valeur) {\n  Cle {\n    if (valeur == null) throw new IllegalArgumentException(\"Absent\");\n    valeur = valeur.strip();\n    if (valeur.isEmpty()) throw new IllegalArgumentException(\"Vide\");\n  }\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Deux MaterielId distincts contenant clavier sont-ils égaux ?',
            [
              'Seulement avec ==',
              'Non, car new crée une identité',
              'Oui avec equals, et leurs hashCode sont égaux',
            ],
            2,
            'Le record génère une égalité par composants. Deux créations restent deux références distinctes, même si leur valeur est égale.',
          ),
          QuizQuestion(
            "Dans un autre record, le constructeur appelle code.strip() puis compare les clés « X » et « X  » avec equals. Elles restent différentes. Quelle ligne manque pour mémoriser le texte nettoyé ?",
            [
              "code = code.strip();",
              "code.equals(code.strip());",
              "code.hashCode();",
            ],
            0,
            "String est immuable. L’appel isolé abandonne le texte renvoyé. Réaffecter le paramètre permet au constructeur compact d’enregistrer « X » dans les deux cas.",
          ),
        ],
      ),
      ProfessionalModule(
        'Interfaces et polymorphisme',
        'Une interface nomme les appels disponibles ; implements fournit leur réalisation. La variable peut avoir le type interface et désigner différentes classes. La composition conserve une dépendance dans un champ reçu au constructeur : l’appelant choisit l’implémentation. final interdit ici de remplacer cette référence, sans promettre que tout dépôt sera immuable. Le service ne connaît ni fichier ni base. La version en mémoire est un double simple ; elle ne prouve aucune garantie de transaction du futur dépôt réel. Les sorties attendues sont 3 et 0.',
        'public class Atelier {\n  interface Depot { int lire(String id); }\n  static final class Memoire implements Depot {\n    public int lire(String id) { return "clavier".equals(id) ? 3 : 0; }\n  }\n  static final class Service {\n    private final Depot depot;\n    Service(Depot depot) { this.depot = depot; }\n    int disponible(String id) { return depot.lire(id); }\n  }\n  public static void main(String[] args) {\n    var service = new Service(new Memoire());\n    System.out.println(service.disponible("clavier"));\n    System.out.println(service.disponible("souris"));\n  }\n}',
        'Remplace le dépôt réel par un double de test et explique ce que chaque implémentation garantit.',
        'Hériter seulement pour réutiliser du code peut exposer des opérations incompatibles avec les invariants.',
        documentTopics: [
          'https://docs.oracle.com/javase/specs/jls/se21/html/jls-9.html',
          "https://docs.oracle.com/javase/specs/jls/se21/html/jls-15.html#jls-15.12.4.4",
        ],
        sections: [
          LessonSection(
            "Un dépôt de test qui détecte la mauvaise clé",
            "Ajoute cette classe dans Atelier à côté de Memoire. Dans main, construis new Service(new DepotEssai()) et suis l’appel disponible(\"caméra\"). Le service transmet le nom à lire. L’objet reçu au constructeur décide quelle méthode lire s’exécute. Attends 4 pour la caméra et 0 pour le câble connu mais épuisé. La clé « souris » provoque ici un refus explicite. Le dépôt Memoire initial renverrait 0 pour ces trois clés. Choisir deux quantités différentes et une clé inconnue permet de repérer un service qui transmettrait toujours le même nom.",
            code:
                "static final class DepotEssai implements Depot {\n  public int lire(String id) {\n    if (\"caméra\".equals(id)) return 4;\n    if (\"câble\".equals(id)) return 0;\n    throw new IllegalArgumentException(\"Clé inconnue\");\n  }\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi le service reçoit-il un Depot au constructeur ?',
            [
              'Pour choisir une implémentation sans changer ses appels',
              'Pour empêcher tout appel de lire',
              'Pour rendre automatiquement toute écriture transactionnelle',
            ],
            0,
            'L’interface expose lire. La composition permet de remplacer la dépendance ; ses garanties de stockage doivent encore être définies et testées.',
          ),
          QuizQuestion(
            "Un service transmet par erreur toujours « A » à lire. Le dépôt de test répond 5 pour toutes les clés et le test de « B » réussit. Quel essai révèle le défaut ?",
            [
              "Demander 5 fois « B » au même dépôt constant",
              "Prévoir A = 5 et B = 2, puis vérifier que disponible(\"B\") vaut 2",
              "Vérifier uniquement que le service accepte un Depot",
            ],
            1,
            "Le code fautif obtiendra 5 alors que la demande de B exige 2. Deux réponses différentes rendent l’erreur de transmission observable.",
          ),
        ],
      ),
      ProfessionalModule(
        'Génériques et collections',
        'Les chevrons décrivent les types autorisés : Map<String, Integer> associe du texte à des entiers objets. L’autoboxing adapte ici int et Integer. List conserve l’ordre des éléments, Set leur unicité et Map l’unicité des clés. HashMap recherche par hachage et ne garantit pas l’ordre de parcours. getOrDefault ne distingue pas une absence d’une quantité zéro ; containsKey permet cette distinction. merge reçoit une clé, une première valeur et une règle de combinaison. (ancien, ajout) -> ancien + ajout est une lambda : ses paramètres sont fournis par merge. Les sorties sont 2, 0, false.',
        'import java.util.HashMap;\nimport java.util.Map;\npublic class Atelier {\n  public static void main(String[] args) {\n    Map<String, Integer> stocks = new HashMap<>();\n    stocks.merge("clavier", 2, (ancien, ajout) -> ancien + ajout);\n    System.out.println(stocks.get("clavier"));\n    System.out.println(stocks.getOrDefault("souris", 0));\n    System.out.println(stocks.containsKey("souris"));\n  }\n}',
        'Agrège les prêts par matériel puis compare liste, ensemble et map sur les mêmes recherches.',
        'L’ordre d’une HashMap ne doit pas être utilisé comme contrat de présentation.',
        documentTopics: [
          'https://docs.oracle.com/javase/specs/jls/se21/html/jls-4.html#jls-4.5.1',
          "https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/Map.html#merge(K,V,java.util.function.BiFunction)",
        ],
        sections: [
          LessonSection(
            "Compter les prêts sans compter deux fois la clé",
            "Ajoute cette boucle dans main en gardant les imports de l’exemple. Chaque nombre représente un nouveau prêt de claviers. Le premier 2 crée la clé directement. Lors du 3, merge appelle la règle avec ancien = 2 et ajout = 3, puis remplace 2 par 5. Pour cet atelier, 0 ne constitue aucun prêt et −1 serait un retour à traiter ailleurs. La garde écarte ces deux lignes avant merge, même si la clé est absente. Le bilan contient donc 1 clé, 2 prêts acceptés et 5 unités. Avec seulement 0 et −1, la map reste vide.",
            code:
                "Map<String, Integer> prets = new HashMap<>();\nfor (int n : new int[] {2, 3, 0, -1}) {\n  if (n <= 0) {\n    System.out.println(\"Refus\");\n    continue;\n  }\n  prets.merge(\"clavier\", n, (ancien, ajout) -> Math.addExact(ancien, ajout));\n}\nSystem.out.println(prets.size());\nSystem.out.println(prets.get(\"clavier\"));",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que prouve stocks.getOrDefault("souris", 0) == 0 ?',
            [
              'La clé est nécessairement présente',
              'La valeur lue ou le repli vaut zéro ; vérifier encore la présence',
              'La map est triée par nom',
            ],
            1,
            'Une quantité zéro et une clé absente donnent ici la même valeur. containsKey conserve l’information de présence.',
          ),
          QuizQuestion(
            "Un import vérifie le signe de l’ajout uniquement dans la lambda de merge. Pourquoi la toute première ligne « écran, −2 » entre-t-elle dans une map vide ?",
            [
              "HashMap change automatiquement le signe de l’ajout",
              "Le type Integer réserve les nombres négatifs aux clés absentes",
              "En l’absence de valeur, merge insère directement l’ajout sans appeler la lambda",
            ],
            2,
            "La combinaison a lieu quand une valeur non nulle existe déjà. Valider la quantité avant merge protège aussi la première insertion.",
          ),
        ],
      ),
      ProfessionalModule(
        'Exceptions et ressources',
        'Une exception quitte le chemin normal ; catch traite un type et throws annonce une propagation. try-with-resources déclare une ressource AutoCloseable et appelle close à la sortie, même si le corps échoue. Plusieurs ressources se ferment dans l’ordre inverse. Si corps et fermeture échouent, la seconde erreur peut être attachée comme exception supprimée. readLine renvoie null en fin de fichier, distinct d’une ligne vide. Le fichier d’essai est créé dans un dossier temporaire ; finally supprime ce fichier après fermeture. IOException reste propagée au lanceur.',
        'import java.nio.charset.StandardCharsets;\nimport java.nio.file.Files;\npublic class Atelier {\n  public static void main(String[] args) throws java.io.IOException {\n    var chemin = Files.createTempFile("atelier-", ".txt");\n    try {\n      Files.writeString(chemin, "Carte", StandardCharsets.UTF_8);\n      try (var lecteur = Files.newBufferedReader(chemin, StandardCharsets.UTF_8)) {\n        System.out.println(lecteur.readLine());\n        System.out.println(lecteur.readLine() == null);\n      }\n    } finally { Files.deleteIfExists(chemin); }\n  }\n}',
        'Importe un fichier UTF-8 avec erreurs de format, absence et fermeture vérifiée.',
        'Capturer Exception puis renvoyer une valeur vide confond un échec avec un résultat valide.',
        documentTopics: [
          'java-learn-e5f3d77f1edffc6f5bc2',
          'java-learn-d4a43868b2e9e319b57c',
          "https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/io/BufferedReader.html#readLine()",
          "https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Integer.html#parseInt(java.lang.String)",
          "https://docs.oracle.com/javase/specs/jls/se21/html/jls-14.html#jls-14.20.3",
        ],
        sections: [
          LessonSection(
            "Donner le numéro de la ligne qui bloque l’import",
            "Dans le fichier temporaire de l’exemple, remplace « Carte » par la chaîne Java \"3\\n0\\nX\" et les deux affichages du bloc de lecture par cette boucle. À chaque ligne lue, on augmente le numéro avant de convertir. La ligne 1 ajoute 3 unités, la ligne 2 ajoute 0 et laisse le total à 3. À la ligne 3, parseInt lève NumberFormatException. Le message conserve le numéro et la cause, le lecteur se ferme et le total provisoire ne s’affiche pas. Remplace X par 2 pour obtenir 5, puis par −1 pour déclencher le refus de quantité. Un fichier vide donne 0. Un fichier absent provoque une erreur d’ouverture avant la boucle.",
            code:
                "int numero = 0;\nint total = 0;\nString ligne;\nwhile ((ligne = lecteur.readLine()) != null) {\n  numero++;\n  int n;\n  try { n = Integer.parseInt(ligne); }\n  catch (NumberFormatException e) {\n    throw new IllegalArgumentException(\"Format ligne \" + numero, e);\n  }\n  if (n < 0) throw new IllegalArgumentException(\"Quantité ligne \" + numero);\n  total = Math.addExact(total, n);\n}\nSystem.out.println(total);",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que renvoie readLine à la fin du fichier après Carte ?',
            [
              'Une chaîne vide obligatoire',
              'Le texte Carte une seconde fois',
              'null',
            ],
            2,
            'null indique qu’aucune nouvelle ligne n’a été lue. Une vraie ligne vide renverrait une chaîne présente de longueur zéro.',
          ),
          QuizQuestion(
            "Le fichier contient 4, une ligne vide, puis 6. L’import s’arrête sans erreur et annonce 4. Quelle modification permet de signaler la ligne 2 selon ce contrat ?",
            [
              "Terminer seulement sur null et soumettre la chaîne vide à la conversion",
              "Ignorer les chaînes vides pour obtenir 10",
              "Traiter toute erreur de lecture comme une fin normale",
            ],
            0,
            "Une ligne vide est une chaîne de longueur 0. Elle compte dans la numérotation et ne représente aucun entier. La confondre avec la fin du fichier valide un total incomplet.",
          ),
        ],
      ),
      ProfessionalModule(
        'Lambdas et flux',
        'Une interface fonctionnelle possède une seule méthode abstraite ; une lambda fournit son comportement. Profil::actif est une référence de méthode équivalente ici à profil -> profil.actif(). stream crée un parcours ; filter conserve les éléments dont le prédicat est vrai, map transforme chacun, sorted trie et toList déclenche le calcul et recueille un résultat non modifiable. Les opérations intermédiaires sont paresseuses. Aucun callback ne modifie la source. Le résultat attendu est [Ada, Lin] ; un stream déjà consommé ne peut pas être relancé.',
        'import java.util.List;\npublic class Atelier {\n  record Profil(String nom, boolean actif) {}\n  public static void main(String[] args) {\n    var profils = List.of(new Profil("Lin", true),\n        new Profil("Sam", false), new Profil("Ada", true));\n    List<String> actifs = profils.stream()\n        .filter(Profil::actif).map(Profil::nom).sorted().toList();\n    System.out.println(actifs);\n  }\n}',
        'Écris filtre, regroupement et tri puis compare lisibilité et coût à une boucle.',
        'Un stream est consommable une fois et ne doit pas servir de collection réutilisable.',
        documentTopics: [
          'java-learn-91c174768ea7a7ae149b',
          'https://docs.oracle.com/javase/specs/jls/se21/html/jls-9.html#jls-9.8',
          "https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/stream/Stream.html#limit(long)",
          "https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/stream/Collectors.html#groupingBy(java.util.function.Function,java.util.stream.Collector)",
        ],
        sections: [
          LessonSection(
            "Choisir le premier nom après le tri",
            "Dans main, reprends profils dans son ordre initial. Sur 3 profils, filter garde Lin et Ada. Ensuite map extrait 2 noms et sorted place Ada devant Lin. Avec une seule place, limit(1) garde donc Ada. Déplace limit juste avant sorted et tu obtiendras Lin, car le tri ne reçoit plus qu’un nom. Avec 0 place, attends une liste vide. Une limite de −1 déclenche IllegalArgumentException. Repars de profils.stream() à chaque essai.",
            code:
                "int places = 1;\nvar retenus = profils.stream()\n    .filter(Profil::actif)\n    .map(Profil::nom)\n    .sorted()\n    .limit(places)\n    .toList();\nSystem.out.println(retenus);",
          ),
          LessonSection(
            "Passer d’une liste à un compte par statut",
            "Ajoute import java.util.stream.Collectors; avec les imports, puis ces lignes dans main. groupingBy utilise le booléen de chaque profil comme clé, et counting compte les profils de chaque groupe. Attends 2 pour true et 1 pour false. Si Sam devient actif, le groupe false disparaît. Le repli 0L garde alors un résultat de type long. Lire les deux clés dans l’ordre voulu évite de dépendre de l’ordre de la map.",
            code:
                "var parStatut = profils.stream().collect(\n    Collectors.groupingBy(Profil::actif, Collectors.counting()));\nSystem.out.println(parStatut.getOrDefault(true, 0L));\nSystem.out.println(parStatut.getOrDefault(false, 0L));",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quelle opération déclenche le parcours dans cet exemple ?',
            ['toList()', 'filter seule', 'La déclaration du record'],
            0,
            'filter et map préparent les transformations. toList est l’opération terminale qui produit les résultats de ce parcours.',
          ),
          QuizQuestion(
            "Dans l’ordre d’arrivée, Zoé est inactive, puis Yan et Ada sont actifs. Le programme fait limit(2) puis filter et ne retient que Yan. Comment obtenir les deux premiers actifs dans leur ordre d’arrivée ?",
            [
              "Trier les deux premiers noms avant de les filtrer",
              "Filtrer les actifs avant de prendre les deux premiers",
              "Prendre une seule entrée avant de filtrer",
            ],
            1,
            "La limite initiale consomme une place avec Zoé. Après filtrage, Yan puis Ada sont les deux premiers éléments disponibles pour limit.",
          ),
        ],
      ),
      ProfessionalModule(
        'Concurrence et état partagé',
        "Un exécuteur reçoit les tâches et chaque Future donne accès à l’issue d’une tâche. Dans Stock, les méthodes synchronized prennent le verrou de la même instance. Chaque retrait peut donc contrôler puis diminuer la quantité avant qu’un autre retrait n’entre. volatile seul laisserait ces deux opérations séparées. Deux demandes de 2 sur un stock de 3 donnent un succès, un refus et un solde de 1. Depuis Java 19, ExecutorService propose close(). En Java 21, à la sortie normale du bloc try, la fermeture demande l’arrêt de l’exécuteur et attend sa terminaison.",
        'import java.util.concurrent.Executors;\npublic class Atelier {\n  static final class Stock {\n    private int n = 3;\n    synchronized boolean retirer(int demande) {\n      if (demande < 0) throw new IllegalArgumentException();\n      if (demande > n) return false;\n      n -= demande;\n      return true;\n    }\n    synchronized int lire() { return n; }\n  }\n  public static void main(String[] args) throws Exception {\n    var stock = new Stock();\n    try (var pool = Executors.newFixedThreadPool(2)) {\n      var a = pool.submit(() -> stock.retirer(2));\n      var b = pool.submit(() -> stock.retirer(2));\n      int succes = (a.get() ? 1 : 0) + (b.get() ? 1 : 0);\n      System.out.println(succes);\n    }\n    System.out.println(stock.lire());\n  }\n}',
        'Simule des réservations simultanées puis protège l’invariant de stock et l’arrêt des tâches.',
        'Une lecture suivie d’une écriture n’est pas atomique simplement parce que chaque variable est visible.',
        documentTopics: [
          'https://docs.oracle.com/javase/specs/jls/se21/html/jls-17.html#jls-17.1',
          'https://docs.oracle.com/javase/specs/jls/se21/html/jls-17.html#jls-17.4.5',
          'https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/concurrent/ExecutorService.html',
          "https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/concurrent/Future.html#get()",
        ],
        sections: [
          LessonSection(
            "Un solde plausible peut cacher deux promesses",
            "Sur papier, imagine que chacun lit 3, calcule 3 − 2 et écrit 1 sans verrou commun. Le solde paraît plausible, pourtant les deux clients ont reçu un accord pour 4 unités. Vérifie donc aussi la somme des quantités acceptées. Pour essayer une autre paire sur le même Stock, remplace les deux soumissions et le comptage dans le bloc try. Avec 2 et 1, les deux demandes passent dans les deux ordres et le solde atteint exactement 0. Avec 2 et 2, une seule passe et il reste 1. Une demande de 4 échoue même si elle arrive en premier. Dans chaque cas, sorties + solde doit valoir 3.",
            code:
                "int x = 2, y = 1;\nvar a = pool.submit(() -> stock.retirer(x));\nvar b = pool.submit(() -> stock.retirer(y));\nboolean okA = a.get(), okB = b.get();\nint sorties = (okA ? x : 0) + (okB ? y : 0);\nint solde = stock.lire();\nSystem.out.println(sorties + solde);\nSystem.out.println(okA + \" / \" + okB);",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi un seul retrait de deux unités réussit-il sur un stock de trois ?',
            [
              'Future trie les demandes',
              'Le test et la diminution utilisent le même verrou',
              'int interdit les valeurs négatives automatiquement',
            ],
            1,
            'Le verrou garde ensemble vérification et mutation. Le second appel voit l’état mis à jour et refuse sans soustraire.',
          ),
          QuizQuestion(
            "Une tâche appelle retirer(−1). Le journal ne contient aucun résultat false et get() lève ExecutionException. Où retrouver la raison du refus ?",
            [
              "Dans le nombre de threads du pool",
              "Dans le prochain appel à lire(), qui doit renvoyer −1",
              "Dans la cause de l’exception de get(), car la tâche a levé IllegalArgumentException",
            ],
            2,
            "La garde des quantités négatives lève une exception avant la soustraction. Future.get() la rapporte dans une ExecutionException dont getCause() donne la cause. Une quantité positive trop grande, elle, aurait produit false.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et persistance',
        'Les tests de règle et les tests JDBC observent des contrats différents. Un moteur local explicitement versionné, un schéma connu et une panne entre deux écritures permettent de vérifier commit, rollback et réouverture ; une migration de schéma demande son propre protocole.',
        'import org.junit.jupiter.api.Test;\nimport static org.junit.jupiter.api.Assertions.*;\nclass StockTest {\n  static int restant(int stock, int demande) {\n    if (stock < 0 || demande < 0 || demande > stock)\n      throw new IllegalArgumentException();\n    return stock - demande;\n  }\n  @Test void courant() { assertEquals(5, restant(7, 2)); }\n  @Test void limite() { assertEquals(0, restant(2, 2)); }\n  @Test void refus() {\n    assertThrows(IllegalArgumentException.class, () -> restant(2, 3));\n    assertThrows(IllegalArgumentException.class, () -> restant(-1, 0));\n  }\n}',
        'Conserve StockTest.java exactement comme l’exemple et attends ses trois tests réussis. Crée ensuite les fichiers DepotJdbc.java, DepotJdbcTest.java et JdbcProbe.java ci-dessous dans un laboratoire distinct, avec H2 2.5.252 et JUnit Console 1.11.4. Compile en --release 21 puis attends onze tests au total, dont huit JDBC. Prédis stock et nombre de mouvements après retrait réussi, refus et échec de la seconde écriture ; vérifie-les après fermeture et réouverture. Exécute JdbcProbe creer puis rouvrir dans deux JVM. Dans une copie, remplace uniquement le rollback du helper annuler par commit : le test d’échec doit échouer. Restaure puis omets le backfill de migration pour observer deux échecs. Restaure et relance ; conserve versions, hashes, compteurs et rapports.',
        'Un test de calcul ne valide aucune base. Dans H2, ALTER TABLE peut confirmer une transaction ouverte ; le rollback du retrait ne rend pas automatiquement toute migration DDL atomique.',
        documentTopics: [
          'https://docs.junit.org/5.11.4/user-guide/#writing-tests-assertions',
          'https://docs.oracle.com/en/java/javase/21/docs/api/java.sql/java/sql/Connection.html',
          'https://docs.oracle.com/en/java/javase/21/docs/api/java.sql/java/sql/DriverManager.html',
          'https://docs.oracle.com/en/java/javase/21/docs/api/java.sql/java/sql/PreparedStatement.html',
          'https://h2database.com/html/cheatSheet.html',
          'https://h2database.com/html/commands.html#alter_table_add',
        ],
        sections: [
          LessonSection(
            'Préalables et dépendances du laboratoire',
            'Le premier exemple reste un test unitaire de restant : @Test déclare une méthode de test, assertEquals compare attendu puis obtenu, et assertThrows exécute la lambda pour vérifier une exception. Les tests suivants appellent réellement DepotJdbc, sans double de base. Il faut un JDK, le JAR junit-platform-console-standalone-1.11.4.jar (Jupiter 5.11.4) et le JAR officiel com.h2database:h2:2.5.252. H2 contient le pilote et le moteur entièrement Java ; aucun pilote natif, installation Maven ou serveur n’est requis. Conserve ces versions et leurs SHA : H2 90b11dc413da82070ef15fc943282c1408e6ffd34fa68998335fea8603b5ff20 ; JUnit b016ef6b1c3454d6d7c2c88ce081dabf289699686af6622d6e4e2e1b54b4a2fc. H2 est sous MPL-2.0 ou EPL-1.0 ; JUnit sous EPL-2.0. Les programmes du laboratoire sont sous MIT. Les JAR doivent être présents au classpath d’exécution, pas seulement à la compilation.',
          ),
          LessonSection(
            'Connexion, schéma et données de départ',
            'JDBC est l’API java.sql ; elle ne fournit pas de moteur. DriverManager.getConnection choisit le pilote disponible pour l’URL jdbc:h2:file: et renvoie une Connection, session vers le fichier local. Le service JDBC enregistré dans le JAR charge org.h2.Driver ; un Class.forName manuel n’est pas nécessaire ici. Le chemin absolu vise une base neuve dans un dossier temporaire d’essai ; le compte sa et le mot de passe vide sont réservés à ce laboratoire embarqué. Le fichier H2 porte le suffixe .mv.db. creerV1 crée trois tables : stock possède id comme clé primaire et n entier non nul avec contrainte n>=0 ; mouvement possède un identifiant unique et la quantité positive du retrait ; schema_version possède la ligne id=1, v=1. La ligne clavier commence à trois unités. CREATE TABLE décrit la structure ; INSERT ajoute les données. Ce bootstrap est prévu pour une base neuve, sans écraser une base existante ni prétendre être une migration générale.',
          ),
          LessonSection(
            'PreparedStatement et résultats SQL',
            'Un Statement convient ici aux textes de schéma fixes. PreparedStatement sépare le texte SQL des valeurs : chaque ? reçoit une valeur par setInt ou setString, avec indices commençant à un. Les noms de table et colonnes restent fixes ; on ne les passe pas comme valeurs. Un identifiant contenant une apostrophe reste une donnée, pas une clause SQL. executeUpdate renvoie le nombre de lignes affectées ; le retrait ne continue que si le débit a modifié exactement une ligne. Le WHERE id=? AND n>=? lie contrôle du stock et diminution dans la même instruction. executeQuery renvoie un ResultSet : next avance sur une ligne avant getInt/getString ; aucune ligne est une absence distincte de zéro. Les try-with-resources ferment résultat, statement puis connexion, même en cas d’exception.',
          ),
          LessonSection(
            'Transaction : deux écritures et un échec réel',
            'Une nouvelle connexion est normalement en auto-commit : chaque instruction valide sa propre transaction. retirer passe setAutoCommit(false) avant UPDATE et INSERT, puis commit seulement après les deux réussites. L’INSERT de mouvement réutilisant une clé primaire échoue réellement dans H2 avec SQLState 23505. Le catch annule alors le débit déjà effectué par rollback et relance la cause ; une erreur de rollback est ajoutée comme exception supprimée. Le refus de débit annule explicitement avant de renvoyer false. La quantité négative est une entrée invalide ; zéro est un no-op réussi sans journal. La fermeture ne remplace pas le commit ou rollback explicite et changer autoCommit à true pendant une transaction pourrait la confirmer.',
          ),
          LessonSection(
            'DepotJdbc.java : classe réellement testée',
            'Sauvegarde ce fichier séparément de StockTest.java. La logique SQL et les ressources sont regroupées dans ce dépôt ; les tests utilisent la même classe de production.',
            code: r'''// SPDX-License-Identifier: MIT
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class DepotJdbc {
  private final String url;

  public DepotJdbc(Path base) {
    // Fichier H2 embarque ; aucun serveur, socket ou service distant.
    url = "jdbc:h2:file:" + base.toAbsolutePath().normalize().toString().replace('\\', '/');
  }

  Connection ouvrir() throws SQLException {
    // JDBC trouve org.h2.Driver dans le JAR present au classpath.
    return DriverManager.getConnection(url, "sa", ""); // identite locale de labo
  }

  public void creerV1() throws SQLException {
    try (var c = ouvrir(); var s = c.createStatement()) {
      // DDL hors transaction metier : H2 peut committer ces commandes.
      s.executeUpdate("CREATE TABLE schema_version (id INT PRIMARY KEY CHECK(id=1), v INT NOT NULL)");
      s.executeUpdate("CREATE TABLE stock (id VARCHAR(40) PRIMARY KEY, n INT NOT NULL CHECK(n>=0))");
      s.executeUpdate("CREATE TABLE mouvement (id INT PRIMARY KEY, article VARCHAR(40) NOT NULL, quantite INT NOT NULL CHECK(quantite>0))");
      c.setAutoCommit(false);
      try (var version = c.prepareStatement("INSERT INTO schema_version VALUES(1, 1)");
           var article = c.prepareStatement("INSERT INTO stock(id,n) VALUES(?,?)")) {
        version.executeUpdate();
        article.setString(1, "clavier");
        article.setInt(2, 3);
        article.executeUpdate();
        c.commit();
      } catch (SQLException e) { annuler(c, e); throw e; }
    }
  }

  public boolean retirer(String id, int quantite, int mouvement) throws SQLException {
    if (id == null || id.isBlank() || quantite < 0) throw new IllegalArgumentException();
    if (quantite == 0) return true; // no-op defini, aucun journal
    try (var c = ouvrir()) {
      c.setAutoCommit(false);
      try (var debit = c.prepareStatement("UPDATE stock SET n=n-? WHERE id=? AND n>=?");
           var trace = c.prepareStatement("INSERT INTO mouvement(id,article,quantite) VALUES(?,?,?)")) {
        debit.setInt(1, quantite);
        debit.setString(2, id);
        debit.setInt(3, quantite);
        if (debit.executeUpdate() != 1) { c.rollback(); return false; }
        trace.setInt(1, mouvement);
        trace.setString(2, id);
        trace.setInt(3, quantite);
        trace.executeUpdate(); // deuxieme ecriture : doublon => SQLException
        c.commit();
        return true;
      } catch (SQLException e) { annuler(c, e); throw e; }
    }
  }

  private static void annuler(Connection c, SQLException cause) {
    try { c.rollback(); }
    catch (SQLException rollback) { cause.addSuppressed(rollback); }
  }

  public int lire(String id) throws SQLException {
    try (var c = ouvrir(); var q = c.prepareStatement("SELECT n FROM stock WHERE id=?")) {
      q.setString(1, id);
      try (var r = q.executeQuery()) {
        if (!r.next()) throw new IllegalArgumentException("Article absent");
        return r.getInt(1);
      }
    }
  }

  public int version() throws SQLException {
    try (var c = ouvrir(); var s = c.createStatement();
         var r = s.executeQuery("SELECT v FROM schema_version WHERE id=1")) {
      if (!r.next()) throw new SQLException("Version absente");
      return r.getInt(1);
    }
  }

  public int nombreMouvements() throws SQLException {
    try (var c = ouvrir(); var s = c.createStatement(); var r = s.executeQuery("SELECT COUNT(*) FROM mouvement")) {
      r.next(); return r.getInt(1);
    }
  }

  public void migrerV2() throws SQLException {
    int v = version();
    if (v == 2) return;
    if (v != 1) throw new SQLException("Version inconnue : " + v);
    try (var c = ouvrir(); var s = c.createStatement()) {
      // Cette DDL est committante. Rejouable apres interruption AVANT le backfill.
      s.executeUpdate("ALTER TABLE stock ADD COLUMN IF NOT EXISTS libelle VARCHAR(80)");
      c.setAutoCommit(false);
      try (var contenu = c.prepareStatement("UPDATE stock SET libelle=id || ? WHERE libelle IS NULL");
           var version = c.prepareStatement("UPDATE schema_version SET v=2 WHERE id=1 AND v=1")) {
        contenu.setString(1, " (migre)");
        contenu.executeUpdate();
        if (version.executeUpdate() != 1) throw new SQLException("Version concurrente");
        c.commit();
      } catch (SQLException e) { annuler(c, e); throw e; }
    }
  }

  public String libelle(String id) throws SQLException {
    try (var c = ouvrir(); var q = c.prepareStatement("SELECT libelle FROM stock WHERE id=?")) {
      q.setString(1, id);
      try (var r = q.executeQuery()) {
        if (!r.next()) throw new IllegalArgumentException("Article absent");
        return r.getString(1);
      }
    }
  }
}
''',
          ),
          LessonSection(
            'Migration V1 vers V2 : protocole et frontière',
            'V2 ajoute libelle sans changer id, n ou le journal. migrerV2 accepte uniquement version 1 ou 2. En version 1, ALTER TABLE ADD COLUMN IF NOT EXISTS ajoute la colonne ; cette DDL H2 confirme une éventuelle transaction ouverte et reste hors de la transaction métier. Ensuite une transaction DML remplit seulement les libellés nuls par id + " (migre)" et marque version 2 ensemble. Si une interruption survient après la seule DDL, la colonne est présente mais v reste 1 : un rejeu reprend le remplissage. Une version 2 est ici un no-op ; une version inconnue est refusée. Le test construit expressément l’état intermédiaire et vérifie la reprise. Cette petite migration suppose un seul migrateur et un schéma contrôlé ; elle ne valide pas un système concurrent, une corruption arbitraire, des changements de type ou la reprise après toute coupure.',
          ),
          LessonSection(
            'DepotJdbcTest.java : assertions et isolation',
            '@TempDir crée un dossier propre par test. Chaque méthode neuf crée une base fichier V1 distincte. Le test d’échec confirme d’abord un journal id=7, puis provoque son doublon après un nouveau débit. Il vérifie que stock=2 et un seul journal survivent à la réouverture, puis qu’une nouvelle tentative id=8 fonctionne. Les frontières comprennent zéro, retrait exact, insuffisance, négatif et article absent. Les autres tests contrôlent paramétrage SQL, conservation après migration, reprise après DDL seule, version inconnue et commit implicite H2. Un test DDL qui retrouve deux unités après rollback démontre une limite documentée, pas une annulation globale réussie.',
            code: r'''// SPDX-License-Identifier: MIT
import java.nio.file.Path;
import java.sql.SQLException;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import static org.junit.jupiter.api.Assertions.*;

class DepotJdbcTest {
  @TempDir Path dossier;

  private DepotJdbc neuf() throws Exception {
    var depot = new DepotJdbc(dossier.resolve("inventaire"));
    depot.creerV1();
    return depot;
  }

  @Test void commitPuisReouverture() throws Exception {
    var d = neuf();
    try (var c = d.ouvrir()) {
      assertEquals("2.5.252", c.getMetaData().getDriverVersion().split(" ")[0]);
      assertTrue(c.getAutoCommit());
    }
    assertTrue(d.retirer("clavier", 2, 1));
    var rouvert = new DepotJdbc(dossier.resolve("inventaire"));
    assertEquals(1, rouvert.lire("clavier"));
    assertEquals(1, rouvert.nombreMouvements());
  }

  @Test void echecDeuxiemeEcritureAnnuleDebit() throws Exception {
    var d = neuf();
    assertTrue(d.retirer("clavier", 1, 7)); // journal id=7 et stock=2 confirmes
    SQLException e = assertThrows(SQLException.class, () -> d.retirer("clavier", 1, 7));
    assertEquals("23505", e.getSQLState()); // violation de cle unique sur la 2e ecriture
    var rouvert = new DepotJdbc(dossier.resolve("inventaire"));
    assertEquals(2, rouvert.lire("clavier"));
    assertEquals(1, rouvert.nombreMouvements());
    assertTrue(rouvert.retirer("clavier", 1, 8)); // nouvelle tentative valide
    assertEquals(1, rouvert.lire("clavier"));
    assertEquals(2, rouvert.nombreMouvements());
  }

  @Test void frontieresEtRefusNeMutentPas() throws Exception {
    var d = neuf();
    assertTrue(d.retirer("clavier", 0, 1));
    assertFalse(d.retirer("clavier", 4, 2));
    assertFalse(d.retirer("absent", 1, 3));
    assertThrows(IllegalArgumentException.class, () -> d.retirer("clavier", -1, 4));
    assertThrows(IllegalArgumentException.class, () -> d.retirer(" ", 1, 5));
    assertThrows(IllegalArgumentException.class, () -> d.lire("absent"));
    assertEquals(3, d.lire("clavier"));
    assertEquals(0, d.nombreMouvements());
    assertTrue(d.retirer("clavier", 3, 6));
    assertEquals(0, d.lire("clavier"));
    assertFalse(d.retirer("clavier", 1, 7));
    assertEquals(1, d.nombreMouvements());
  }

  @Test void parametreNeDevientPasDuSql() throws Exception {
    var d = neuf();
    assertFalse(d.retirer("clavier' OR '1'='1", 1, 1));
    assertEquals(3, d.lire("clavier"));
    assertEquals(0, d.nombreMouvements());
  }

  @Test void migrationPreserveEtPeutSeRejouer() throws Exception {
    var d = neuf();
    assertTrue(d.retirer("clavier", 1, 1));
    assertEquals(1, d.version());
    d.migrerV2();
    var rouvert = new DepotJdbc(dossier.resolve("inventaire"));
    assertEquals(2, rouvert.version());
    assertEquals("clavier (migre)", rouvert.libelle("clavier"));
    assertEquals(2, rouvert.lire("clavier"));
    assertEquals(1, rouvert.nombreMouvements());
    rouvert.migrerV2();
    assertEquals("clavier (migre)", rouvert.libelle("clavier"));
  }

  @Test void migrationReprendApresDdlSeule() throws Exception {
    var d = neuf();
    try (var c = d.ouvrir(); var s = c.createStatement()) {
      s.executeUpdate("ALTER TABLE stock ADD COLUMN libelle VARCHAR(80)");
    }
    assertEquals(1, d.version());
    assertNull(d.libelle("clavier"));
    d.migrerV2();
    assertEquals(2, d.version());
    assertEquals("clavier (migre)", d.libelle("clavier"));
    assertEquals(3, d.lire("clavier"));
  }

  @Test void migrationRefuseVersionInconnue() throws Exception {
    var d = neuf();
    try (var c = d.ouvrir(); var s = c.createStatement()) {
      s.executeUpdate("UPDATE schema_version SET v=99 WHERE id=1");
    }
    assertThrows(SQLException.class, d::migrerV2);
    assertEquals(99, d.version());
    assertEquals(3, d.lire("clavier"));
  }

  @Test void ddlH2NePrometPasRollbackGlobal() throws Exception {
    var d = neuf();
    try (var c = d.ouvrir(); var s = c.createStatement()) {
      c.setAutoCommit(false);
      s.executeUpdate("UPDATE stock SET n=2 WHERE id='clavier'");
      s.executeUpdate("ALTER TABLE stock ADD COLUMN demonstration INT");
      c.rollback();
    }
    assertEquals(2, d.lire("clavier")); // la DDL a confirme la DML precedente
  }
}
''',
          ),
          LessonSection(
            'Compiler, découvrir et exécuter dans un dossier neuf',
            'Les commandes ci-dessous sont pour PowerShell sous Windows, depuis le dossier contenant les quatre sources. Place les deux JAR dans lib et crée un dossier classes neuf. Sur Unix, le séparateur de classpath est : au lieu de ;. Vérifie d’abord java -version et javac -version. Le JDK 25.0.3 du poste de preuve compile avec --release 21 : classes Java 21, mais exécution réelle sur JVM 25.0.3, sans preuve d’exécution sur une JVM 21 exacte. execute --fail-if-no-tests évite le faux succès d’une suite vide ; attends onze tests découverts et onze réussites, zéro ignoré. Trois proviennent de StockTest inchangé, huit du dépôt.',
            code:
                r'''javac -encoding UTF-8 --release 21 -cp "lib/junit-platform-console-standalone-1.11.4.jar;lib/h2-2.5.252.jar" -d classes StockTest.java DepotJdbc.java DepotJdbcTest.java JdbcProbe.java
java -jar lib/junit-platform-console-standalone-1.11.4.jar execute --class-path "classes;lib/h2-2.5.252.jar" --scan-class-path --fail-if-no-tests --disable-ansi-colors --reports-dir reports''',
          ),
          LessonSection(
            'JdbcProbe.java : réouverture dans une autre JVM',
            'Avec un chemin de base neuf comme ./probe/inventaire, lance java -cp "classes;lib/h2-2.5.252.jar" JdbcProbe creer ./probe/inventaire ; après sa fin, lance la même commande avec rouvrir. Chaque commande crée une JVM distincte. Les deux doivent afficher stock=2, version=2 et journal=1. Le code vérifie aussi le libellé ; une incohérence lève AssertionError même sans option -ea. Les relectures du test unitaire ouvrent déjà de nouvelles connexions ; ce probe ajoute une fermeture du processus entier. Cela ne simule ni panne d’alimentation ni persistance physique de chaque secteur.',
            code: r'''// SPDX-License-Identifier: MIT
import java.nio.file.Path;

public class JdbcProbe {
  public static void main(String[] args) throws Exception {
    var d = new DepotJdbc(Path.of(args[1]));
    if (args[0].equals("creer")) {
      d.creerV1();
      if (!d.retirer("clavier", 1, 1)) throw new AssertionError("retrait");
      d.migrerV2();
    } else if (!args[0].equals("rouvrir")) throw new IllegalArgumentException("mode");
    if (d.lire("clavier") != 2 || d.version() != 2 || d.nombreMouvements() != 1 ||
        !d.libelle("clavier").equals("clavier (migre)")) throw new AssertionError("persistance");
    System.out.println("JDBC_PROCESS_PASS mode=" + args[0] + " stock=2 version=2 journal=1 libelle=clavier_(migre)");
  }
}
''',
          ),
          LessonSection(
            'Mutation, limites et sources datées',
            'Dans une copie distincte, remplacer seulement c.rollback() par c.commit() dans annuler confirme à tort le débit avant l’erreur du journal : echecDeuxiemeEcritureAnnuleDebit doit échouer. Omettre contenu.executeUpdate() doit faire échouer les deux tests de libellé. Restaurer exactement les sources et repartir sur de nouvelles bases avant le contrôle final. Ces mutations évaluent la capacité des tests à détecter deux défauts nommés ; elles ne mesurent pas toute la couverture. La panne injectée est une violation de clé, pas une simulation de disque plein ou d’arrêt brutal. H2 ne garantit pas le comportement d’un autre moteur. Sources officielles consultées le 11 décembre 2026 : API Java SE 21 DriverManager, Connection, PreparedStatement ; guide JUnit 5.11.4 ; H2 cheatSheet et Commands, rubrique ALTER TABLE ADD. Le manuel H2 en ligne correspondait à 2.5.252 ; conserver la version du moteur et des sources avec les rapports.',
          ),
          LessonSection(
            "Reconstituer le journal à partir des demandes",
            "Sur papier, prends pour d le dépôt que neuf() prépare dans DepotJdbcTest. Après chaque appel, note le résultat, d.lire(\"clavier\") et d.nombreMouvements(). Depuis 3 unités, le retrait de 2 renvoie true, laisse 1 unité et crée 1 mouvement. La demande de 0 renvoie aussi true, mais quitte la méthode avant l’ouverture de la connexion. Il reste 1 unité et 1 mouvement. La tentative de 2 affecte 0 ligne, donc renvoie false sans inscrire le numéro 13. Le dernier retrait peut utiliser ce numéro pour prendre la dernière unité. Après réouverture, attends un stock de 0 et 2 mouvements pour 3 unités retirées.",
            code:
                "d.retirer(\"clavier\", 2, 11);\nd.retirer(\"clavier\", 0, 12);\nd.retirer(\"clavier\", 2, 13);\nd.retirer(\"clavier\", 1, 13);",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que prouve assertThrows dans refus ?',
            [
              'Que le compilateur a rejeté le fichier',
              'Que la base a annulé sa transaction',
              'Que l’appel exécuté a levé le type d’exception demandé',
            ],
            2,
            'JUnit surveille l’appel différé par la lambda. Ce test ne touche aucune base et ne certifie donc pas sa persistance.',
          ),
          QuizQuestion(
            'La première écriture débite le stock, la seconde échoue sur un doublon. Que faut-il vérifier après rollback et réouverture ?',
            [
              'Le débit reste validé puisque UPDATE a réussi',
              'Le stock précédent et le journal précédent sont conservés',
              'Le schéma a forcément été supprimé',
            ],
            1,
            'Les deux écritures métier partagent la même transaction désactivant auto-commit. Le test vérifie les données après une nouvelle connexion ; cette garantie ne transforme pas ALTER TABLE en DDL annulable.',
          ),
          QuizQuestion(
            "Une tentative de retirer 6 unités n’a touché aucune ligne. Un collègue en déduit que la référence est inconnue. Quelle vérification permet de trancher sur la base d’essai sans autre utilisateur ?",
            [
              "Appeler lire avec la même clé et distinguer une quantité inférieure à 6 de l’exception pour article absent",
              "Compter les mouvements de tous les articles",
              "Vérifier uniquement que la transaction a été annulée",
            ],
            0,
            "Le WHERE exige à la fois la bonne clé et une quantité suffisante. Avec un stock de 5 comme avec une clé absente, le compteur vaut 0. Dans ce dépôt, lire permet de distinguer ces cas sur une base stable.",
          ),
        ],
      ),
      ProfessionalModule(
        'Build, profilage et livraison',
        'Le build fixe compilateur, dépendances et tests. Le profilage de la JVM examine CPU, allocations et pauses ; une optimisation se justifie par une mesure représentative.',
        "java -version\n./mvnw verify",
        'Livre l’outil de prêts dans un environnement propre avec restauration et rapport de performance.',
        'Une exécution réussie dans l’IDE ne prouve pas que le projet est reproductible sur une autre machine.',
        documentTopics: [
          'java-learn-5dc3efe6676ae1f2b05a',
          "https://maven.apache.org/guides/introduction/introduction-to-the-lifecycle.html",
          "https://maven.apache.org/tools/wrapper/",
          "https://docs.oracle.com/en/java/javase/21/docs/specs/man/java.html#advanced-runtime-options-for-java",
          "https://docs.oracle.com/en/java/javase/21/docs/specs/man/jfr.html#synopsis",
        ],
        sections: [
          LessonSection(
            'Procédure de livraison',
            'Les lignes montrées sont des commandes de terminal. Le wrapper Maven appartient au projet à livrer ; il n’existe pas dans un dossier contenant seulement Atelier.java. Conserver version du JDK, manifeste des dépendances, code et rapport des tests, commande de lancement et données d’essai. Mesurer une charge nommée avec durée, volume et allocations ; un temps de démarrage ne suffit pas à identifier une lenteur dans le service.',
          ),
          LessonSection(
            "Du projet à une livraison que l’on peut rejouer",
            "Pars d’une copie propre du projet qui contient pom.xml, le script mvnw et sa configuration. Sous PowerShell, utilise .\\mvnw.cmd verify pour la seconde ligne. Maven parcourt les phases jusqu’à verify avec les contrôles configurés dans le projet. Si tu attends 3 tests, relève leur nom et leur résultat dans le rapport du lancement. Avec 0 test exécuté, cherche ce qui empêche la découverte. Avec 1 échec, suspends la livraison. Après 3 réussites, lance le paquet avec sa configuration d’essai, puis restaure une copie des données initiales et rejoue un retrait de 2 sur 3. Attends à nouveau 1 unité restante.",
            code: "java -version\n.\\mvnw.cmd verify",
          ),
          LessonSection(
            "Comparer deux durées pour le même travail",
            "Supposons que prets.jar soit le JAR exécutable livré et que sa configuration lance le même lot de 1 000 demandes puis quitte. Dans un dossier d’essai neuf, ces commandes enregistrent l’activité de la JVM avec Java Flight Recorder puis résument les événements. Mesure séparément la durée du lot après la même préparation, en comptant aussi les refus. Pour 1 000 demandes en 4 s puis en 5 s, les débits sont 250 et 200 demandes par seconde. Répète les essais sur les mêmes données. Avec 0 demande, tu observes surtout le lancement. Si un essai s’arrête à 600, écarte la comparaison des lots et cherche l’erreur. Le résumé des événements aide à choisir quoi examiner ensuite, par exemple les allocations.",
            code:
                "java -XX:StartFlightRecording=filename=prets.jfr,dumponexit=true -jar prets.jar\njfr summary prets.jfr",
          ),
        ],
        questions: [
          QuizQuestion(
            'Le JDK est installé, mais mvnw manque. Quel constat conserver ?',
            [
              'Le wrapper et son projet doivent être fournis avant cette commande',
              'Java doit deviner le fichier manquant',
              'Un résultat IDE remplace le rapport verify',
            ],
            0,
            'Le wrapper est un fichier du projet. Le JDK ne le crée pas ; la reproductibilité demande les entrées et commandes effectivement livrées.',
          ),
          QuizQuestion(
            "La version A traite 900 demandes en 3 s. La version B quitte après 400 demandes en 2 s à cause d’une erreur de lecture. Quelle conclusion inscrire au rapport ?",
            [
              "B traite les 900 demandes une seconde plus vite",
              "B a échoué en cours de lot. Corriger la lecture puis rejouer les 900 demandes avant de comparer",
              "B a atteint 450 demandes par seconde puisque le fichier contenait 900 lignes",
            ],
            1,
            "A termine à 300 demandes par seconde. B n’en a traité que 400 sur les 900 prévues. Ses 2 secondes couvrent un lot incomplet et ne permettent pas de conclure à une amélioration.",
          ),
        ],
      ),
    ],
  ),
  'csharp': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Utilise C# 12 sans préversion. Le projet final Inventory cible .NET 10 LTS et demande le SDK 10.0.405. '
        'L’ancienne archive Inventaire.csproj cible net8.0, hors support depuis le 10 novembre 2026. Garde les deux projets dans des dossiers distincts. '
        'Dans le projet console des premiers pas, remplace Program.cs par un seul exemple complet et lance dotnet run. '
        'Pour les exercices console, active ImplicitUsings. Dans Inventory, les imports sont explicites. Ce projet fixe LangVersion à 12.0, le SDK dans global.json et active Nullable et '
        'TreatWarningsAsErrors. Un runtime seul ne contient pas le compilateur : dotnet --list-sdks doit montrer le SDK. '
        'Les tests et adaptateurs de persistance déclarent séparément leurs bibliothèques et versions.',
    reference: 'https://learn.microsoft.com/dotnet/csharp/',
    project: 'Gestionnaire d’inventaire C#',
    requirements: [
      'Modéliser identifiants, mouvements et invariants de stock.',
      'Gérer null, erreurs, ressources, fichiers et conversions.',
      'Traiter concurrence, annulation et persistance avec tests.',
      'Livrer build, documentation et mesures de coût.',
    ],
    modules: [
      ProfessionalModule(
        'Types, valeurs et références',
        'var infère un type statique. Les types valeur et référence ont des comportements de copie différents ; les conversions et débordements doivent être choisis selon le contrat.',
        'using System;\nint stock = 7;\nint lot = stock / 2;\nint total = checked(stock + 3);\nConsole.WriteLine(lot);\nConsole.WriteLine(total);\ntry {\n  int maximum = int.MaxValue;\n  Console.WriteLine(checked(maximum + 1));\n} catch (OverflowException) { Console.WriteLine("Depassement"); }',
        'Construis les règles numériques de stock et teste limites et conversions.',
        'var ne signifie pas que la variable accepte ensuite une valeur de n’importe quel type.',
        documentTopics: [
          'csharp-manual-8929bce731e492732216',
          "csharp-manual-0204e55f2c096f952d74",
          "csharp-manual-b33aabf45f9d23431e30",
        ],
        sections: [
          LessonSection(
            "Suivre une quantité et la case qui la contient",
            "L’exemple laisse stock à 7 pendant qu’il calcule 3 lots complets et un total de 10. Ajoute cet essai à la fin de Program.cs. La variable copie contient son propre entier. Quand tu en retires 2, elle passe à 5 et stock reste à 7. Ensuite, bac et alias désignent le même tableau. Modifier sa première case par alias rend le 5 visible par bac aussi. Avec un retrait de 7, le solde atteint exactement 0. Avec 8, le résultat −1 tient dans un int et checked le laisse passer. Pour un stock, refuse donc une demande supérieure au disponible avant d’écrire dans la case.",
            code:
                "var copie = stock;\ncopie -= 2;\nvar bac = new[] { stock };\nvar alias = bac;\nalias[0] = checked(alias[0] - 2);\nConsole.WriteLine(\$\"{stock} / {copie} / {bac[0]}\");",
          ),
          LessonSection(
            "Tester une conversion à la frontière d’un octet",
            "Une étiquette ne peut mémoriser qu’un byte, soit une valeur de 0 à 255. Dans cette boucle, checked s’applique à la conversion de la variable n. Les quantités 12, 0 et 255 sont représentables. Les valeurs 256 et −1 lèvent OverflowException et seules leurs lignes sont refusées. Si une boîte accepte au plus 20 pièces, ajoute aussi ce contrôle avant la conversion, car 21 tient dans un byte.",
            code:
                "foreach (int n in new[] { 12, 0, 255, 256, -1 }) {\n    try { Console.WriteLine(checked((byte)n)); }\n    catch (OverflowException) { Console.WriteLine(\"Refus\"); }\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que fait checked lors du dépassement de int.MaxValue ?',
            [
              'Il produit toujours int.MinValue',
              'Il lève OverflowException',
              'Il convertit automatiquement en long',
            ],
            1,
            'checked impose le contrôle du calcul entier. Le catch traite ce dépassement ; var ne modifierait pas cette règle.',
          ),
          QuizQuestion(
            "Un retrait de 5 sur 3 passe par checked(disponible - demande) et l’application enregistre −2. Pourquoi le bloc catch ne s’exécute-t-il pas ?",
            [
              "checked transforme tout résultat négatif en zéro",
              "var convertit la différence en texte",
              "−2 est représentable en int. Il faut contrôler la disponibilité avant de soustraire",
            ],
            2,
            "Le calcul respecte les limites numériques de int. Pour appliquer la règle de stock, vérifie que la demande est comprise entre 0 et 3 avant de modifier le solde.",
          ),
        ],
      ),
      ProfessionalModule(
        'Méthodes et contrôle de flux',
        'Une méthode déclare entrées et résultat. Les gardes précoces réduisent les branches imbriquées ; les erreurs de domaine doivent rester distinguables d’une valeur correcte.',
        'using System;\nstatic int Retirer(int stock, int quantite) {\n  if (stock < 0) throw new ArgumentOutOfRangeException(nameof(stock));\n  if (quantite < 0 || quantite > stock)\n    throw new ArgumentOutOfRangeException(nameof(quantite));\n  return stock - quantite;\n}\nConsole.WriteLine(Retirer(7, 2));\nConsole.WriteLine(Retirer(2, 2));\ntry { Retirer(2, 3); }\ncatch (ArgumentOutOfRangeException) { Console.WriteLine("Refus"); }',
        'Écris calculs et validation sans mélanger saisie, affichage et logique.',
        'Retourner zéro pour toute erreur masque la différence entre stock épuisé et demande invalide.',
        documentTopics: [
          'csharp-manual-4bd3b49306a82e053fdb',
          "csharp-manual-20e0045ebe9d260b3632",
          "https://learn.microsoft.com/en-us/dotnet/api/system.argumentexception.paramname?view=net-8.0",
        ],
        sections: [
          LessonSection(
            "Identifier la garde qui interrompt le calcul",
            "Conserve Retirer et remplace les appels par cette boucle. Pour chaque demande, repars d’un stock de 4. La première garde vérifie le stock, la seconde vérifie la quantité. Pour 1, les deux laissent passer et return donne 3. Les demandes 0 et 4 renvoient respectivement 4 et 0. Pour 5 et −1, throw quitte la méthode avant la soustraction. Le catch lit le nom de l’argument transmis par nameof, donc « quantite ». Essaie ensuite Retirer(-1, 5). Les deux entrées sont invalides, mais seule la première garde est atteinte et désigne « stock ».",
            code:
                "foreach (int demande in new[] { 1, 0, 4, 5, -1 }) {\n    try {\n        int solde = Retirer(4, demande);\n        Console.WriteLine(solde);\n    } catch (ArgumentOutOfRangeException e) {\n        Console.WriteLine(e.ParamName);\n    }\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi Retirer(2, 2) renvoie-t-il zéro ?',
            [
              'Une exception est cachée',
              'Le stock initial est invalide',
              'La demande valide épuise exactement le stock',
            ],
            2,
            'La garde accepte une demande égale au stock. Zéro est un résultat métier valide, distinct d’une exception pour demande hors limites.',
          ),
          QuizQuestion(
            "Après une modification, Retirer(5, 6) déclenche bien une exception mais le formulaire souligne le stock de 5. Les deux gardes utilisent nameof(stock). Quelle ligne faut-il corriger ?",
            [
              "Dans la garde de la demande, passer nameof(quantite) à l’exception",
              "Déplacer la soustraction avant les deux gardes",
              "Remplacer le retour de la méthode par la valeur 0 en cas de refus",
            ],
            0,
            "La valeur 5 est un stock autorisé. La quantité 6 dépasse ce stock. Le formulaire s’appuie sur ParamName, qui doit désigner le paramètre vérifié par la garde.",
          ),
        ],
      ),
      ProfessionalModule(
        'Nullabilité et motifs',
        'Les références nullables rendent une absence visible dans le contrat statique. Les motifs réduisent les cas possibles ; une assertion de non-nullité ne vérifie rien à l’exécution.',
        '#nullable enable\nusing System;\nstatic string NomOuDefaut(string? nom) =>\n    nom is { Length: > 0 } ? nom : "Inconnu";\nConsole.WriteLine(NomOuDefaut(null));\nConsole.WriteLine(NomOuDefaut(""));\nConsole.WriteLine(NomOuDefaut("Ada"));',
        'Supprime les assertions inutiles et modélise recherche absente et erreur de dépôt séparément.',
        'Utiliser le point d’exclamation pour faire taire chaque avertissement réintroduit des erreurs de null.',
        documentTopics: [
          'csharp-manual-b5bc98890a6c00f6c07c',
          "https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/operators/patterns#property-pattern",
          "https://learn.microsoft.com/en-us/dotnet/api/system.string.isnullorwhitespace?view=net-8.0",
        ],
        sections: [
          LessonSection(
            "Quand un nom de longueur 2 est-il inutilisable ?",
            "Passe deux espaces à NomOuDefaut. Le motif Length: > 0 réussit puisque la chaîne mesure 2 caractères. L’affichage semble vide. Pour une recherche, adopte une règle plus précise. Une réponse null indique ici une fiche absente. Une chaîne vide ou faite uniquement d’espaces signale une fiche à corriger. « A » suffit pour une fiche valide et « Ada » a 3 caractères. Si le dépôt lève une exception, laisse la couche appelante traiter cette panne séparément. Ajoute cette fonction dans Program.cs et compare les quatre sorties.",
            code:
                "static string EtatNom(string? nom) {\n    if (nom is null) return \"Absent\";\n    if (string.IsNullOrWhiteSpace(nom)) return \"Nom refusé\";\n    return \$\"{nom} ({nom.Length})\";\n}\nforeach (string? nom in new string?[] { null, \"  \", \"A\", \"Ada\" })\n    Console.WriteLine(EtatNom(nom));",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que fait nom! pour une référence qui vaut null ?',
            [
              'Il supprime un avertissement sans contrôle d’exécution',
              'Il construit une chaîne vide',
              'Il lance un test automatique de présence',
            ],
            0,
            'L’opérateur agit sur l’analyse statique. Le motif avec Length et le test de null définissent, eux, les chemins d’exécution.',
          ),
          QuizQuestion(
            "Une recherche de fiche absente affiche « Nom refusé ». Le développeur a placé IsNullOrWhiteSpace avant le test nom is null. Comment rétablir les deux diagnostics ?",
            [
              "Lire nom!.Length avant tout test",
              "Traiter null en premier, puis vérifier les caractères d’un nom présent",
              "Remplacer immédiatement null par une chaîne vide",
            ],
            1,
            "IsNullOrWhiteSpace renvoie true pour null, pour le texte vide et pour les espaces seuls. Si cette garde retourne la première, le cas absent ne peut plus atteindre son propre message.",
          ),
        ],
      ),
      ProfessionalModule(
        'Objets, records et interfaces',
        "Une classe regroupe les données et le comportement d’une instance. Le record ArticleId génère une égalité qui tient compte de sa propriété Valeur. IStock expose la méthode Lire et Memoire l’implémente après le deux-points. Dans l’exemple initial, la variable depot a le type IStock et désigne une instance de Memoire. Son appel direct à Lire affiche 3. Dans Program.cs, les instructions de premier niveau précèdent les déclarations de types.",
        'using System;\nIStock depot = new Memoire();\nConsole.WriteLine(depot.Lire(new ArticleId("clavier")));\npublic record ArticleId(string Valeur);\npublic interface IStock { int Lire(ArticleId id); }\npublic sealed class Memoire : IStock {\n  public int Lire(ArticleId id) => id.Valeur == "clavier" ? 3 : 0;\n}',
        'Modélise article, identifiant et mouvement puis injecte un dépôt dans le service.',
        'Un record contenant une collection mutable n’est pas automatiquement profondément immuable.',
        documentTopics: [
          'csharp-manual-c9de73edfb4228205cea',
          'csharp-manual-12920ee67b70d445e9dd',
          'csharp-manual-c310f340c0c4ae7f4ec5',
          "https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/builtin-types/record",
        ],
        sections: [
          LessonSection(
            "Confier la décision au service de prêt",
            "Ajoute cette classe après Memoire. Le constructeur reçoit un objet capable de lire le stock. Le service lui demande une quantité disponible et compare les deux nombres. Cette vérification répond à une question de disponibilité sans modifier le dépôt. Pour clavier, avec 3 unités, les demandes de 2 et de 3 passent, celle de 4 échoue. Pour souris, le dépôt renvoie 0 et la demande de 1 échoue. Le service exige une demande strictement positive, donc 0 échoue aussi.",
            code:
                "public sealed class ServicePret {\n    private readonly IStock depot;\n    public ServicePret(IStock depot) { this.depot = depot; }\n    public bool Possible(ArticleId id, int n) {\n        if (n <= 0) return false;\n        return depot.Lire(id) >= n;\n    }\n}",
          ),
          LessonSection(
            "Comparer les appels avec deux identifiants",
            "Insère ces lignes après la création de depot et avant la déclaration de ArticleId. L’expression with construit un deuxième identifiant. Le premier garde la valeur « clavier » et le second contient « souris ». Le même service doit donc obtenir deux réponses différentes pour une demande de 1. Si les quantités diminuent pendant cette série de vérifications, cherche une écriture inattendue dans le dépôt.",
            code:
                "var service = new ServicePret(depot);\nvar clavier = new ArticleId(\"clavier\");\nvar souris = clavier with { Valeur = \"souris\" };\nforeach (int n in new[] { 1, 2, 3, 4, 0 })\n    Console.WriteLine(service.Possible(clavier, n));\nConsole.WriteLine(service.Possible(souris, 1));",
          ),
        ],
        questions: [
          QuizQuestion(
            'Deux records contenant deux List distinctes de même contenu sont-ils automatiquement égaux ?',
            [
              'Toujours, car record copie récursivement',
              'Pas forcément : l’égalité de List est une égalité de référence',
              'Jamais, même si leurs listes sont la même instance',
            ],
            1,
            'Le record utilise l’égalité de chaque membre. Une collection mutable ordinaire n’acquiert pas une égalité par éléments uniquement parce qu’elle est placée dans un record.',
          ),
          QuizQuestion(
            "Un dépôt d’essai rend 6 pour un article. Le service accepte 5, refuse 6 et refuse 7 alors que la règle permet de prendre la dernière unité. Quelle comparaison faut-il vérifier pour les demandes positives ?",
            [
              "Accepter seulement le stock exact avec depot.Lire(id) == n",
              "Accepter un stock inférieur à la demande avec depot.Lire(id) < n",
              "Accepter un stock suffisant, égalité comprise, avec depot.Lire(id) >= n",
            ],
            2,
            "Le comportement observé correspond à un test strict >. Avec >=, une disponibilité de 6 accepte aussi 6. Le cas 7 reste refusé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Génériques et collections',
        'Les collections typées définissent éléments et opérations. Dictionary répond aux recherches par clé ; HashSet à l’unicité. Les comparateurs décident certaines règles d’égalité.',
        'using System;\nusing System.Collections.Generic;\nvar stock = new Dictionary<string, int>(StringComparer.OrdinalIgnoreCase);\nstock["Clavier"] = 4;\nbool existe = stock.TryGetValue("clavier", out var quantite);\nConsole.WriteLine(existe);\nConsole.WriteLine(quantite);\nConsole.WriteLine(stock.TryGetValue("souris", out _));',
        'Compare structures pour inventaire, index et historique puis justifie leurs coûts.',
        'Choisir une comparaison culturelle pour un identifiant technique peut produire des équivalences inattendues.',
        documentTopics: [
          'csharp-manual-127830691d1a259117c9',
          "https://learn.microsoft.com/en-us/dotnet/api/system.collections.generic.dictionary-2.tryadd?view=net-8.0",
          "https://learn.microsoft.com/en-us/dotnet/api/system.stringcomparer.ordinalignorecase?view=net-8.0",
        ],
        sections: [
          LessonSection(
            "Refuser un doublon sans écraser la quantité",
            "Ajoute ces lignes après l’exemple. La clé « Clavier » vaut déjà 4. Le comparateur OrdinalIgnoreCase considère « CLAVIER » comme la même clé. TryAdd renvoie donc false et préserve 4. Pour « Souris », la première insertion de 0 réussit. Le dictionnaire a maintenant 2 clés. La recherche en minuscules donne true avec 0 unité. Compare avec la clé absente « écran » qui donne false avec la même valeur de sortie 0. Pour conserver chaque tentative, même refusée, note aussi son résultat dans une liste chronologique.",
            code:
                "Console.WriteLine(stock.TryAdd(\"CLAVIER\", 9));\nConsole.WriteLine(stock[\"clavier\"]);\nConsole.WriteLine(stock.TryAdd(\"Souris\", 0));\nConsole.WriteLine(stock.Count);\nforeach (var cle in new[] { \"souris\", \"écran\" }) {\n    bool trouve = stock.TryGetValue(cle, out int n);\n    Console.WriteLine(\$\"{trouve} / {n}\");\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que renvoie TryGetValue pour souris absente ?',
            [
              'true et quatre',
              'Une nouvelle clé automatiquement',
              'false, avec une valeur de sortie par défaut',
            ],
            2,
            'Le booléen dit si la clé a été trouvée. Le comparateur ignore la casse, mais ne rend pas tous les noms équivalents.',
          ),
          QuizQuestion(
            "L’import de « LotA » à 3 puis « lota » à 7 finit avec une seule entrée à 7. Le dictionnaire ignore la casse et le programme utilise stock[cle] = n. Comment garder le premier lot et signaler le doublon ?",
            [
              "Changer le comparateur pour conserver deux clés distinctes",
              "Appeler TryAdd avec le même comparateur et signaler le résultat false",
              "Relire la valeur après chaque affectation et accepter le dernier nombre",
            ],
            1,
            "L’indexeur remplace la valeur d’une clé existante. TryAdd renvoie false quand le comparateur reconnaît la clé et conserve alors la quantité 3.",
          ),
        ],
      ),
      ProfessionalModule(
        'LINQ et évaluation',
        'Une lambda comme a => a.Actif reçoit un article et fournit un booléen. IEnumerable<T> décrit une séquence énumérable. Les opérateurs Where, OrderBy et Select préparent ici filtre, tri et projection ; ToList réalise le parcours et conserve ses résultats. Une nouvelle énumération d’une requête différée peut observer une source modifiée. La liste obtenue est un instantané de ses éléments, sans copie profonde de leurs objets. Les requêtes IQueryable d’un fournisseur distant ont un autre contrat de traduction. Ici, le résultat attendu est Ada, Lin.',
        'using System;\nusing System.Linq;\nvar articles = new[] { new Article("Lin", true),\n  new Article("Sam", false), new Article("Ada", true) };\nvar noms = articles.Where(a => a.Actif)\n  .OrderBy(a => a.Nom, StringComparer.Ordinal).Select(a => a.Nom).ToList();\nConsole.WriteLine(string.Join(", ", noms));\npublic record Article(string Nom, bool Actif);',
        'Construis filtres et regroupements puis observe quand la source est réellement parcourue.',
        'Énumérer plusieurs fois une requête peut répéter un calcul ou une lecture distante.',
        documentTopics: [
          'csharp-manual-875310ef278252d648d3',
          "https://learn.microsoft.com/en-us/dotnet/api/system.linq.enumerable.where?view=net-8.0",
          "https://learn.microsoft.com/en-us/dotnet/api/system.linq.enumerable.tolist?view=net-8.0",
        ],
        sections: [
          LessonSection(
            "Comparer deux lectures du même tableau",
            "Insère ces lignes dans Program.cs avant la déclaration du record Article. Au premier ToList, 2 des 3 articles sont actifs. On obtient Ada puis Lin. La case 1 du tableau contient Sam, car les indices commencent à 0. Remplace cette case par un article actif. Le second parcours du même filtre doit fournir 3 noms. La première liste garde ses 2 textes. Essaie ensuite un tableau où tout le monde est inactif. Les lignes écartées par Where ne produisent aucun nom et la première liste est vide. Si le rapport exige au moins 1 nom, vérifie son Count avant de l’envoyer.",
            code:
                "var requete = articles.Where(a => a.Actif)\n    .OrderBy(a => a.Nom, StringComparer.Ordinal)\n    .Select(a => a.Nom);\nvar avant = requete.ToList();\narticles[1] = new Article(\"Sam\", true);\nvar apres = requete.ToList();\nConsole.WriteLine(string.Join(\", \", avant));\nConsole.WriteLine(string.Join(\", \", apres));\nif (avant.Count == 0) Console.WriteLine(\"Envoi refusé\");",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quelle opération matérialise ici les noms ?',
            ['ToList()', 'Where seule', 'La création du délégué'],
            0,
            'ToList énumère la requête et rassemble ses résultats. Une nouvelle énumération d’une requête non matérialisée pourrait relire la source.',
          ),
          QuizQuestion(
            "L’écran affiche 2 noms. Une modification intervient et l’export relance la requête, qui renvoie 3 noms. Comment garantir que le fichier contient exactement les textes affichés ?",
            [
              "Trier de nouveau la source juste avant l’export",
              "Remplacer la requête par deux appels à Where effectués à des moments différents",
              "Produire une seule liste de textes et utiliser cette même liste pour l’écran et le fichier sans la modifier",
            ],
            2,
            "La première énumération fixe le contenu de la liste de chaînes. Une nouvelle énumération de la requête sur le tableau modifié peut inclure le troisième nom, même avec le même tri.",
          ),
        ],
      ),
      ProfessionalModule(
        'Exceptions, fichiers et ressources',
        'using gère les ressources libérables. Les fichiers demandent encodage, traitement des erreurs et politique d’écriture cohérente ; une capture doit rester ciblée.',
        '#nullable enable\nusing System;\nusing System.IO;\nusing System.Text;\nstring chemin = Path.GetTempFileName();\ntry {\n  File.WriteAllText(chemin, "Carte", Encoding.UTF8);\n  using (var lecteur = new StreamReader(chemin, Encoding.UTF8)) {\n    Console.WriteLine(lecteur.ReadLine());\n    Console.WriteLine(lecteur.ReadLine() is null);\n  }\n} finally { File.Delete(chemin); }',
        'Implémente import et export avec fichier absent, contenu cassé et sauvegarde préservée.',
        'Écraser le fichier final avant d’avoir produit un résultat valide peut perdre la version précédente.',
        documentTopics: [
          'https://learn.microsoft.com/en-us/dotnet/api/system.io.file.readalltext?view=net-8.0',
          "csharp-manual-854a272989a2c2802d66",
          "https://learn.microsoft.com/en-us/dotnet/api/system.io.file.writealltext?view=net-8.0",
          "https://learn.microsoft.com/en-us/dotnet/api/system.int32.tryparse?view=net-8.0",
        ],
        sections: [
          LessonSection(
            "Protéger la dernière valeur pendant la validation",
            "Remplace seulement le contenu du try extérieur de l’exemple. Utilise son fichier temporaire comme copie d’essai. Il contient d’abord 8. L’entrée « 3 » passe les contrôles et remplace 8. La valeur « 0 » passe aussi. Avec « x », TryParse échoue. Avec « -2 », la conversion réussit mais la règle de stock échoue. Dans les deux cas, la dernière valeur lue reste 0 car on saute l’écriture. Vérifie la suite 3, 0, 0, 0. Une fois le fichier supprimé par finally, une nouvelle lecture de ce chemin dans le même dossier doit signaler FileNotFoundException.",
            code:
                "File.WriteAllText(chemin, \"8\", Encoding.UTF8);\nforeach (var texte in new[] { \"3\", \"0\", \"x\", \"-2\" }) {\n    if (int.TryParse(texte, out int n) && n >= 0) {\n        File.WriteAllText(chemin, n.ToString(), Encoding.UTF8);\n    } else {\n        Console.WriteLine(\"Refus\");\n    }\n    Console.WriteLine(File.ReadAllText(chemin, Encoding.UTF8));\n}",
          ),
          LessonSection(
            "Rejouer un échec avant le remplacement",
            "WriteAllText tronque un fichier déjà présent. Pour essayer une sauvegarde, prépare deux chemins temporaires distincts dans le même dossier. Le premier contient 8 et le second reçoit le candidat 3. Relis le second et vérifie sa valeur avant tout remplacement. Simule ensuite un échec en lui donnant « x ». Refuse ce candidat et contrôle que le premier contient toujours 8. Si tu veux pouvoir revenir à 8 après une publication réussie, conserve aussi une copie vérifiée de l’ancienne version. Cet essai couvre le refus avant remplacement. Une panne pendant l’écriture exige son propre essai de restauration.",
            code:
                "// Dans le try initial, pour un essai indépendant\nFile.WriteAllText(chemin, \"8\", Encoding.UTF8);\nstring candidat = Path.GetTempFileName();\ntry {\n    File.WriteAllText(candidat, \"x\", Encoding.UTF8);\n    string lu = File.ReadAllText(candidat, Encoding.UTF8);\n    if (!int.TryParse(lu, out int n) || n < 0)\n        Console.WriteLine(\"Candidat refusé\");\n    Console.WriteLine(File.ReadAllText(chemin, Encoding.UTF8));\n} finally { File.Delete(candidat); }",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que garantit using pour le lecteur ?',
            [
              'La restauration de l’ancien contenu',
              'L’appel à Dispose à la sortie du bloc',
              'L’absence de toute IOException',
            ],
            1,
            'La durée de vie de la ressource est délimitée. La politique de sauvegarde et les erreurs du système demandent des règles séparées.',
          ),
          QuizQuestion(
            "Le fichier contenait 12. Après un import invalide, le programme affiche « Refus » mais le fichier est vide. Il appelait WriteAllText(chemin, \"\") avant de convertir le texte. Que corriger en premier ?",
            [
              "Retirer l’écriture initiale et valider les données avant de toucher au fichier à conserver",
              "Fermer plus tôt le lecteur du fichier vidé",
              "Lire une seconde fois le fichier vide pour retrouver 12",
            ],
            0,
            "Écrire une chaîne vide a déjà remplacé les 2 caractères du fichier. Un refus ultérieur ne les restaure pas. Préparer et valider le candidat à part préserve le contenu antérieur sur ce chemin d’erreur.",
          ),
        ],
      ),
      ProfessionalModule(
        'Asynchronisme et annulation',
        'Task représente une opération ; await compose son résultat sans convertir un calcul CPU en opération parallèle. CancellationToken exprime une demande d’arrêt coopérative.',
        'using System;\nusing System.Threading;\nusing System.Threading.Tasks;\nstatic async Task<int> Charger(int n, CancellationToken token) {\n  await Task.Delay(10, token);\n  token.ThrowIfCancellationRequested();\n  return n;\n}\nConsole.WriteLine(await Charger(3, CancellationToken.None));\nusing var arret = new CancellationTokenSource();\narret.Cancel();\ntry { await Charger(0, arret.Token); }\ncatch (OperationCanceledException) { Console.WriteLine("Annule"); }',
        'Ajoute délai, annulation et fermeture des ressources à un traitement long.',
        'Bloquer sur Result dans un flux asynchrone peut dégrader le service et provoquer des blocages selon le contexte.',
        documentTopics: [
          'csharp-manual-d3720e9bc1846e6260ab',
          'csharp-manual-860e6ef572ce9bc1d7f0',
          "https://learn.microsoft.com/en-us/dotnet/api/system.threading.tasks.task.delay?view=net-8.0",
          "https://learn.microsoft.com/en-us/dotnet/api/system.threading.cancellationtoken.throwifcancellationrequested?view=net-8.0",
        ],
        sections: [
          LessonSection(
            "Annuler la seconde lecture sans perdre la première",
            "Garde la méthode Charger et remplace les appels de l’exemple. La première attente reçoit 3 après le délai demandé de 10 ms. On affecte donc 3 à dernier. Cancel demande ensuite l’arrêt avant le second appel. Task.Delay reçoit le jeton déjà annulé et await propage l’annulation. Le programme saute l’affectation, le catch affiche « Annulé » et dernier vaut toujours 3. Retire uniquement la ligne source.Cancel() pour un autre essai. La deuxième lecture réussit avec 0 et remplace bien la première. La sortie du bloc using libère la source du jeton.",
            code:
                "using (var source = new CancellationTokenSource()) {\n    int dernier = await Charger(3, source.Token);\n    source.Cancel();\n    try { dernier = await Charger(0, source.Token); }\n    catch (OperationCanceledException) { Console.WriteLine(\"Annulé\"); }\n    Console.WriteLine(dernier);\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que fait await sur une tâche en échec ?',
            [
              'Il renvoie forcément null',
              'Il transforme l’échec en réussite',
              'Il propage l’exception au point d’attente',
            ],
            2,
            'La tâche contient son issue. await restitue le résultat réussi ou fait suivre l’exception ; une absence métier est une autre valeur possible du contrat.',
          ),
          QuizQuestion(
            "L’utilisateur annule une attente de 5 secondes. Le code fait await Task.Delay(5000) puis token.ThrowIfCancellationRequested(). Pourquoi l’arrêt n’est-il observé qu’à la fin du délai ?",
            [
              "Le jeton ne peut être vérifié qu’avant un await",
              "Le délai n’a pas reçu le jeton. Utiliser Task.Delay(5000, token) pour pouvoir interrompre l’attente",
              "La durée doit être exprimée en minutes pour accepter une annulation",
            ],
            1,
            "Le contrôle placé après await ne s’exécute qu’une fois l’attente terminée. La surcharge qui reçoit le jeton permet à la demande d’arrêt d’atteindre le délai en cours.",
          ),
        ],
      ),
      ProfessionalModule(
        'Concurrence et tests',
        'Un verrou commun protège une séquence métier entière. La sortie de deux tâches illustre l’invariant ; des assertions dans un vrai projet MSTest rendent les refus, frontières et états finaux vérifiables.',
        r'''using System;
using System.Threading.Tasks;
var stock = new Stock();
var a = Task.Run(() => stock.Retirer(2));
var b = Task.Run(() => stock.Retirer(2));
bool[] resultats = await Task.WhenAll(a, b);
Console.WriteLine((resultats[0] ? 1 : 0) + (resultats[1] ? 1 : 0));
Console.WriteLine(stock.Lire());
sealed class Stock {
  private readonly object verrou = new();
  private int n = 3;
  public bool Retirer(int quantite) {
    lock (verrou) {
      if (quantite < 0) throw new ArgumentOutOfRangeException(nameof(quantite));
      if (n < quantite) return false;
      n -= quantite;
      return true;
    }
  }
  public int Lire() { lock (verrou) { return n; } }
}''',
        'Prédis un succès et un stock final de un dans l’exemple. Explique ensuite quel objet verrou est partagé et pourquoi vérifier puis diminuer doit rester dans le même lock. Dans le projet Inventory et Inventory.Tests décrit ici et au module suivant, exécute les sept tests MSTest : cas courant, retrait exact, zéro, insuffisance, négatif, stock initial invalide et deux retraits concurrents. Vérifie la liste des sept tests, leur reçu TRX et les compteurs, pas seulement un code de sortie. Dans une copie, remplace n -= quantite par n += quantite, relance les mêmes tests et relève les trois échecs attendus. Restaure la classe et repars d’un build propre. N’attribue pas de résultat d’exécution à un environnement qui refuse le chargement des assemblies.',
        'Une collection thread-safe ne rend pas automatiquement atomique une séquence de plusieurs opérations métier.',
        documentTopics: [
          'csharp-manual-0b99d87e59d6e40dece1',
          'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/statements/lock',
          'https://learn.microsoft.com/en-us/dotnet/core/testing/unit-testing-csharp-with-mstest',
          "https://learn.microsoft.com/en-us/dotnet/api/system.threading.tasks.task.whenall?view=net-10.0",
        ],
        sections: [
          LessonSection(
            'Préalables : instance commune et section critique',
            'new Stock() crée une instance ; les deux lambdas capturent la référence stock vers cette même instance. private readonly object verrou = new() crée un objet dédié par Stock et empêche de remplacer sa référence. Tous les accès concurrents à n doivent coordonner sur cette même référence : lock(new object()) dans chaque appel donnerait deux verrous sans coordination. Avec C# 12, lock(object) utilise Monitor et un try/finally implicite ; seul le thread détenant ce verrou entre dans le bloc à cet instant et le verrou est libéré même si le corps lève une exception. La section critique comprend le test n < quantite et la diminution n -= quantite ; les séparer permettrait à deux retraits de valider le même ancien stock. Lire prend aussi le même verrou pour observer l’état protégé.',
          ),
          LessonSection(
            'Tâches et limites du verrou',
            'Task.Run soumet le calcul au pool ; il ne crée pas une transaction de stockage. Task.WhenAll attend les deux résultats et await propage une exception éventuelle. Le résultat booléen dit si le retrait a été accepté ; la valeur finale se vérifie après la fin des deux tâches. Le verrou n’ordonne pas les demandes et ne promet pas l’équité ; aucun des deux noms a ou b n’est forcément gagnant. Un verrou n’agit que dans le processus et sur les accès qui l’utilisent : il ne coordonne pas une base ou deux processus. Ne pas utiliser this, une chaîne internée ou un objet exposé comme verrou. Pas de await dans le corps lock ; choisir un mécanisme adapté avant une opération réellement asynchrone.',
          ),
          LessonSection(
            'Stock.cs : logique de production du projet de tests',
            'Crée src/Inventory/Stock.cs avec cette classe. Le constructeur valide le stock initial. Retirer définit zéro comme un no-op accepté, une demande négative comme une exception et une demande trop grande comme false sans mutation. Cette classe est référencée par les tests ; aucune copie locale de Retirer n’est cachée dans le test.',
            code: r'''// SPDX-License-Identifier: MIT
using System;

namespace Inventory;

public sealed class Stock
{
    private readonly object verrou = new();
    private int n;

    public Stock(int initial = 3)
    {
        if (initial < 0) throw new ArgumentOutOfRangeException(nameof(initial));
        n = initial;
    }

    public bool Retirer(int quantite)
    {
        lock (verrou)
        {
            if (quantite < 0) throw new ArgumentOutOfRangeException(nameof(quantite));
            if (n < quantite) return false;
            n -= quantite;
            return true;
        }
    }

    public int Lire()
    {
        lock (verrou) { return n; }
    }
}
''',
          ),
          LessonSection(
            'MSTest : test déclaré, assertion et projet',
            'Dans tests/Inventory.Tests/StockTests.cs, [TestClass] déclare une classe de tests et [TestMethod] une méthode découverte par l’adaptateur. Assert.AreEqual reçoit attendu puis obtenu ; IsTrue/IsFalse vérifient le booléen, et ThrowsException exécute la lambda pour contrôler le type d’erreur. Une méthode async Task peut être attendue par MSTest ; async void ferait perdre ce contrat. Le projet référence Inventory.csproj avec ProjectReference et les paquets officiels MSTest.TestFramework 3.6.4, MSTest.TestAdapter 3.6.4 et Microsoft.NET.Test.Sdk 17.12.0. Le framework fournit les assertions ; l’adaptateur découvre les méthodes ; le SDK de tests relie le projet à VSTest. Le module 10 fournit tous les fichiers de projet et les commandes, dans un laboratoire net10.0 séparé.',
          ),
          LessonSection(
            'StockTests.cs : sept tests et conflit partagé',
            'Chaque test crée son propre Stock. Le test concurrent conserve une instance pour ses deux participants. CountdownEvent attend que les deux aient atteint le départ ; ManualResetEventSlim libère leurs demandes ensemble. Ces objets de test organisent le départ, sans entrer dans le lock de Stock. Les attentes sont bornées et le départ est ouvert même si la préparation a expiré. Le test attend les deux tâches avant de compter un succès et de lire un. Cela expose un accès partagé réel sans imposer quel thread gagne ; une exécution ne parcourt pas tous les entrelacements possibles et ne prouve pas l’absence de toute course.',
            code: r'''// SPDX-License-Identifier: MIT
using System;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;
using Inventory;
using Microsoft.VisualStudio.TestTools.UnitTesting;

namespace Inventory.Tests;

[TestClass]
public sealed class StockTests
{
    [TestMethod]
    public void Courant()
    {
        var stock = new Stock(7);
        Assert.IsTrue(stock.Retirer(2));
        Assert.AreEqual(5, stock.Lire());
    }

    [TestMethod]
    public void LimiteExacte()
    {
        var stock = new Stock(2);
        Assert.IsTrue(stock.Retirer(2));
        Assert.AreEqual(0, stock.Lire());
        Assert.IsFalse(stock.Retirer(1));
    }

    [TestMethod]
    public void ZeroEstUnNoOp()
    {
        var stock = new Stock(0);
        Assert.IsTrue(stock.Retirer(0));
        Assert.AreEqual(0, stock.Lire());
    }

    [TestMethod]
    public void RefusInsuffisantNeMutePas()
    {
        var stock = new Stock(2);
        Assert.IsFalse(stock.Retirer(3));
        Assert.AreEqual(2, stock.Lire());
    }

    [TestMethod]
    public void RefusNegatifNeMutePas()
    {
        var stock = new Stock(2);
        Assert.ThrowsException<ArgumentOutOfRangeException>(() => stock.Retirer(-1));
        Assert.AreEqual(2, stock.Lire());
    }

    [TestMethod]
    public void InitialNegatifEstRefuse()
    {
        Assert.ThrowsException<ArgumentOutOfRangeException>(() => new Stock(-1));
    }

    [TestMethod]
    public async Task DeuxRetraitsPartagentLeMemeStock()
    {
        var stock = new Stock(3);
        using var prets = new CountdownEvent(2);
        using var depart = new ManualResetEventSlim(false);
        bool Demander()
        {
            prets.Signal();
            if (!depart.Wait(TimeSpan.FromSeconds(5))) throw new TimeoutException("depart");
            return stock.Retirer(2);
        }
        var a = Task.Factory.StartNew(Demander, CancellationToken.None,
            TaskCreationOptions.LongRunning, TaskScheduler.Default);
        var b = Task.Factory.StartNew(Demander, CancellationToken.None,
            TaskCreationOptions.LongRunning, TaskScheduler.Default);
        bool disponibles = prets.Wait(TimeSpan.FromSeconds(5));
        depart.Set(); // ouvrir meme si l'attente a echoue, ne pas abandonner les taches
        bool[] resultats = await Task.WhenAll(a, b).WaitAsync(TimeSpan.FromSeconds(10));
        Assert.IsTrue(disponibles, "deux participants doivent atteindre le depart");
        Assert.AreEqual(1, resultats.Count(ok => ok));
        Assert.AreEqual(1, stock.Lire());
    }
}
''',
          ),
          LessonSection(
            'Mutant de retrait et interprétation des résultats',
            'Le mutant demandé change uniquement la diminution en addition dans une copie de Stock.cs. Courant doit lire neuf au lieu de cinq, LimiteExacte quatre au lieu de zéro, et le test concurrent deux succès au lieu d’un : ces trois tests doivent échouer. Les quatre autres gardes restent exercées. Ce mutant est déterministe ; retirer seulement un lock peut parfois passer par hasard selon l’ordonnancement. Un compteur de sept tests découverts est indispensable : une classe compilée sans [TestMethod] ne constitue pas une suite exécutée. Garde stdout, stderr, code et rapport TRX ; un refus du runtime n’est ni une assertion réussie ni un mutant détecté. Sources Microsoft lock et guide MSTest consultées le 11 décembre 2026 ; les nouveaux programmes du laboratoire sont sous MIT.',
          ),
          LessonSection(
            "Vérifier deux issues possibles avec des quantités différentes",
            "Sur papier, reprends la classe Stock du projet Inventory. Pour 4 unités et deux demandes de 3 et 2, une seule réussit. Si la première prend 3, il reste 1 et la demande de 2 échoue. Si la seconde prend 2, il reste 2 et la demande de 3 échoue. WhenAll range les résultats dans l’ordre des tâches fournies, même si la seconde finit avant la première. Associe chaque booléen à sa quantité. La somme retirée et le solde doivent toujours reconstituer les 4 unités. Recommence avec 5 au départ. Les deux réussites donnent alors exactement 0. Pour une simulation en console séparée, utilise cet extrait avec une référence à Inventory.",
            code:
                "using System;\nusing System.Threading.Tasks;\nusing Inventory;\nvar stock = new Stock(4);\nvar a = Task.Run(() => stock.Retirer(3));\nvar b = Task.Run(() => stock.Retirer(2));\nbool[] ok = await Task.WhenAll(a, b);\nint sorties = (ok[0] ? 3 : 0) + (ok[1] ? 2 : 0);\nConsole.WriteLine(\$\"{ok[0]} / {ok[1]} / {stock.Lire()}\");\nConsole.WriteLine(sorties + stock.Lire());",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel état attend-on après les deux retraits concurrents ?',
            [
              'Un succès et un stock de un',
              'Deux succès et un stock de moins un',
              'Deux refus car les tâches sont concurrentes',
            ],
            0,
            'Le même verrou protège le test et la mutation. Un retrait de deux réussit, l’autre observe seulement une unité et refuse.',
          ),
          QuizQuestion(
            'Pourquoi les deux appels doivent-ils utiliser exactement le même objet verrou ?',
            [
              'Monitor coordonne les threads par l’identité de cet objet',
              'readonly rend n immuable',
              'Chaque nouveau object() verrouille tous les objets du processus',
            ],
            0,
            'L’exclusion concerne le même objet de synchronisation. Deux objets distincts créent deux protections indépendantes et ne gardent pas ensemble le contrôle et la mutation du stock.',
          ),
          QuizQuestion(
            "Sur 6 unités, A demande 5 et B demande 3. Un test impose un solde final de 1. Il échoue quand B réussit et qu’il reste 3. Quelle assertion convient aux deux ordres ?",
            [
              "Vérifier que la tâche créée en premier réussit toujours",
              "Vérifier un seul succès et un solde de 6 moins la quantité de la demande acceptée",
              "Vérifier uniquement que le solde est positif",
            ],
            1,
            "Les deux demandes totalisent 8, donc une seule passe. Un succès de A laisse 1, un succès de B laisse 3. Relier les réponses au solde permet aussi de déceler une mauvaise soustraction.",
          ),
        ],
      ),
      ProfessionalModule(
        'Architecture et livraison .NET',
        'Une livraison .NET relie un projet métier, un projet de tests découvrable, des dépendances verrouillées et une cible encore supportée. Restaurer, compiler, tester, publier et lancer produisent des preuves différentes.',
        r'''dotnet restore tests/Inventory.Tests/Inventory.Tests.csproj --locked-mode --configfile NuGet.Config
dotnet test tests/Inventory.Tests/Inventory.Tests.csproj -c Release --no-restore --settings tests.runsettings --logger "trx;LogFileName=tests.trx" --results-directory results
dotnet restore src/Inventory.Demo/Inventory.Demo.csproj --locked-mode --configfile NuGet.Config
dotnet publish src/Inventory.Demo/Inventory.Demo.csproj -c Release --no-restore --self-contained false -o publish''',
        'Reconstitue l’arborescence du laboratoire avec Stock.cs et StockTests.cs du module 9, les projets et les fichiers de configuration ci-dessous. Utilise le SDK exact prévu par global.json dans un dossier de travail neuf et un cache NuGet isolé. Restaure en mode verrouillé, compile, liste les sept tests, exécute-les avec TRX et contrôle total=7, passed=7, failed=0. Vérifie qu’un filtre absent échoue avec TreatNoTestsAsError. Publie le projet console en Release puis lance son assembly uniquement dans un environnement autorisé. Relève séparément les statuts restauration, compilation, découverte, tests, mutant et lancement ; explique le runtime requis par cette publication dépendante du framework. Le mutant de retrait du module 9 doit être testé dans une copie puis la source originale restaurée.',
        'Les résultats de performance d’un petit exemple ne prédisent pas ceux d’une charge représentative.',
        documentTopics: [
          'csharp-manual-c9de73edfb4228205cea',
          'https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-test-vstest',
          'https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-publish',
          'https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core',
        ],
        sections: [
          LessonSection(
            'Choisir une cible supportée et un SDK explicite',
            'Ce laboratoire distinct cible .NET 10 LTS, encore supporté au 11 décembre 2026, avec le SDK 10.0.405 et le runtime 10.0.16 utilisés dans la preuve de compilation. La politique Microsoft consultée à cette date indique fin de support de .NET 8 le 10 novembre 2026 et de .NET 10 le 14 novembre 2028. Le socle syntaxique reste C# 12 et aucun preview n’est activé ; un code C# 12 peut cibler net10.0. Changer TargetFramework de net8.0 à net10.0 ne teste pas à lui seul un ancien projet ou ses adaptateurs. global.json choisit le SDK, TargetFramework l’API cible et LangVersion la syntaxe. Utilise un chemin absolu vers un SDK déjà installé et autorisé ; un runtime seul ne remplace pas le SDK.',
          ),
          LessonSection(
            'Arborescence complète et séparation des rôles',
            'Inventory est une bibliothèque métier sans I/O. Inventory.Demo est la console qui référence cette bibliothèque. Inventory.Tests référence la même bibliothèque et porte les sept méthodes MSTest du module 9. Les instructions de premier niveau sont seulement dans Program.cs de la console, pas dans la bibliothèque ou le fichier de tests. Une solution .sln est facultative ici puisque chaque commande donne le .csproj exact. Conserve les packages.lock.json générés et vérifiés avec le projet. Aucun fichier de test ne doit rester dans le dossier src/Inventory, sinon le SDK tenterait de le compiler comme code métier.',
            code: r'''csharp/
  global.json
  Directory.Build.props
  NuGet.Config
  tests.runsettings
  src/Inventory/{Inventory.csproj,Stock.cs,packages.lock.json}
  src/Inventory.Demo/{Inventory.Demo.csproj,Program.cs,packages.lock.json}
  tests/Inventory.Tests/{Inventory.Tests.csproj,StockTests.cs,packages.lock.json}''',
          ),
          LessonSection(
            'global.json : SDK et moteur de tests',
            'rollForward disable rend l’absence du SDK exact visible. Le moteur VSTest est choisi explicitement, car les options de dotnet test diffèrent de Microsoft.Testing.Platform. Ce choix n’installe aucun SDK et ne contourne aucune politique d’exécution.',
            code: r'''{
  "sdk": { "version": "10.0.405", "rollForward": "disable", "allowPrerelease": false },
  "test": { "runner": "VSTest" }
}
''',
          ),
          LessonSection(
            'Directory.Build.props : cible et contrôles communs',
            'Ce fichier est recherché dans les dossiers parents de chaque projet. Nullable active les annotations et diagnostics ; TreatWarningsAsErrors rend les avertissements bloquants. RestorePackagesWithLockFile produit un verrou de dépendances par projet. Deterministic aide à reproduire le build avec les mêmes entrées ; il ne supprime pas les effets des versions d’outils ou du système.',
            code: r'''<Project>
  <PropertyGroup>
    <TargetFramework>net10.0</TargetFramework>
    <LangVersion>12.0</LangVersion>
    <Nullable>enable</Nullable>
    <ImplicitUsings>disable</ImplicitUsings>
    <TreatWarningsAsErrors>true</TreatWarningsAsErrors>
    <Deterministic>true</Deterministic>
    <RestorePackagesWithLockFile>true</RestorePackagesWithLockFile>
  </PropertyGroup>
</Project>
''',
          ),
          LessonSection(
            'Inventory.csproj : la bibliothèque',
            'Le SDK Microsoft.NET.Sdk inclut les fichiers .cs de son dossier. Les propriétés communes viennent du fichier parent ; aucune dépendance de tests dans cette bibliothèque.',
            code: r'''<Project Sdk="Microsoft.NET.Sdk" />
''',
          ),
          LessonSection(
            'Inventory.Tests.csproj : les tests sont un vrai projet',
            'IsTestProject identifie le projet de tests. ProjectReference compile et référence la bibliothèque de production. Les trois PackageReference pincent les versions du framework, de l’adaptateur et du SDK de tests, tous officiels Microsoft sous MIT. Les dépendances transitives sont conservées dans packages.lock.json ; ne confonds pas un numéro direct fixé avec la totalité d’un graphe verrouillé.',
            code: r'''<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <IsPackable>false</IsPackable>
    <IsTestProject>true</IsTestProject>
  </PropertyGroup>
  <ItemGroup>
    <PackageReference Include="Microsoft.NET.Test.Sdk" Version="17.12.0" />
    <PackageReference Include="MSTest.TestAdapter" Version="3.6.4" />
    <PackageReference Include="MSTest.TestFramework" Version="3.6.4" />
    <ProjectReference Include="../../src/Inventory/Inventory.csproj" />
  </ItemGroup>
</Project>
''',
          ),
          LessonSection(
            'Inventory.Demo.csproj et son entrée',
            'OutputType Exe demande une application console ; elle réutilise la même bibliothèque. Le fichier suivant se sauvegarde dans src/Inventory.Demo/Inventory.Demo.csproj.',
            code: r'''<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup><OutputType>Exe</OutputType></PropertyGroup>
  <ItemGroup><ProjectReference Include="../Inventory/Inventory.csproj" /></ItemGroup>
</Project>
''',
          ),
          LessonSection(
            'Program.cs : observer la console',
            'Sauvegarde ce fichier dans src/Inventory.Demo/Program.cs. Un lancement réussi doit afficher 1 puis 1. Une sortie console sert d’observation ; les sept assertions automatiques restent dans Inventory.Tests.',
            code: r'''// SPDX-License-Identifier: MIT
using System;
using System.Threading.Tasks;
using Inventory;

var stock = new Stock();
bool[] resultats = await Task.WhenAll(
    Task.Run(() => stock.Retirer(2)),
    Task.Run(() => stock.Retirer(2)));
Console.WriteLine((resultats[0] ? 1 : 0) + (resultats[1] ? 1 : 0));
Console.WriteLine(stock.Lire());
''',
          ),
          LessonSection(
            'NuGet.Config et restauration verrouillée',
            'Ce fichier limite la source du laboratoire au dépôt officiel NuGet. La restauration initiale télécharge uniquement les paquets dans le cache isolé et produit les verrous ; ces verrous sont ensuite livrés. Une reconstruction utilise --locked-mode pour refuser un graphe différent. Ne retire pas les diagnostics ou les contrôles de hash pour forcer une restauration. La préparation réseau reste distincte de l’exécution des tests.',
            code: r'''<?xml version="1.0" encoding="utf-8"?>
<configuration>
  <packageSources>
    <clear />
    <add key="nuget.org" value="https://api.nuget.org/v3/index.json" />
  </packageSources>
</configuration>
''',
          ),
          LessonSection(
            'tests.runsettings : refuser une suite vide',
            'dotnet test peut retourner un succès lorsque son filtre ne trouve rien. TreatNoTestsAsError rend ce cas bloquant dans VSTest. Après restauration et compilation, --list-tests doit nommer les sept méthodes. Le vrai lancement écrit un TRX dont les compteurs doivent être total=7, executed=7, passed=7, failed=0 ; la liste seule n’exécute aucune assertion. Un lancement filtré avec FullyQualifiedName=Absent.Never doit échouer, au lieu d’être ajouté aux réussites.',
            code: r'''<RunSettings>
  <RunConfiguration>
    <TreatNoTestsAsError>true</TreatNoTestsAsError>
  </RunConfiguration>
</RunSettings>
''',
          ),
          LessonSection(
            'Reconstruction propre et commandes',
            'Depuis un dossier de travail neuf contenant cette arborescence et les verrous, utilise les commandes du début. Sous PowerShell, si dotnet n’est pas au PATH, écris & suivi de son chemin absolu puis des mêmes arguments. Le script verify.ps1 du laboratoire reçoit -Dotnet et -Work, refuse un dossier déjà présent, copie seulement sources/configurations/verrous et isole DOTNET_CLI_HOME et NUGET_PACKAGES dans ce dossier. Il contrôle les compteurs et s’arrête à toute erreur. Il ne modifie pas le PATH global. Une première préparation des verrous utilise dotnet restore sans --locked-mode, puis leur conservation et une nouvelle restauration verrouillée valident la reconstruction. Les mutations doivent être effectuées dans une autre copie.',
          ),
          LessonSection(
            'Publish, exécution et limites des preuves',
            'dotnet publish avec --self-contained false produit des assemblies, .deps.json et .runtimeconfig.json qui demandent un runtime .NET compatible sur la machine cible. Publier ne lance ni la console ni les tests. Dans un environnement autorisé, dotnet publish/Inventory.Demo.dll lance l’assembly et doit afficher 1 puis 1. Les résultats de compilation, de découverte, des tests, du mutant et de ce lancement doivent être relevés séparément. Si Windows refuse le chargement d’un assembly, garde ce refus et zéro test exécuté tant qu’aucun TRX ne prouve le contraire ; ne renomme pas et ne déplace pas le binaire pour contourner le contrôle. Les tests de Stock ne prouvent aucune persistance, annulation d’import ou performance ; ajouter ces exigences impose leurs propres implémentations et tests. Sources officielles support .NET, dotnet test VSTest, dotnet publish et guide MSTest consultées le 11 décembre 2026.',
          ),
          LessonSection(
            "Décider à partir du rapport de cette livraison",
            "La première commande liste les méthodes après restauration. Compare les 7 noms attendus au fichier results/tests.trx produit par la commande d’exécution du cours. Chaque méthode peut contenir plusieurs assertions. Avec 6 réussites sur 6 tests exécutés, retrouve le nom manquant et vérifie le filtre. Avec 0 test ou 1 échec, refuse la livraison. Conserve le rapport du filtre volontairement vide à part. Après 7 réussites et une publication complète, utilise la seconde commande. La console doit afficher 1 pour le nombre de retraits acceptés, puis 1 pour le stock restant.",
            code:
                "dotnet test tests/Inventory.Tests/Inventory.Tests.csproj -c Release --no-restore --list-tests\ndotnet publish/Inventory.Demo.dll",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que faut-il conserver avec une mesure de performance ?',
            [
              'Uniquement le nom de l’IDE',
              'Version, charge, commande et résultats observés',
              'Le nombre de lignes du projet seulement',
            ],
            1,
            'La mesure doit pouvoir être reproduite et reliée à une charge. Le profilage aide ensuite à attribuer le coût à une cause.',
          ),
          QuizQuestion(
            'Le build réussit mais la découverte de tests est refusée par le runtime. Quel résultat consigner ?',
            [
              'Sept tests réussis puisque le DLL existe',
              'Compilation réussie ; découverte et exécution des tests non validées',
              'Un benchmark prouve que les tests seraient rapides',
            ],
            1,
            'Compiler, découvrir et exécuter sont des étapes distinctes. Il faut des résultats de tests réels et leurs compteurs avant d’affirmer le comportement ; publish ne remplace aucune de ces étapes.',
          ),
          QuizQuestion(
            "Les 7 tests passent sur la machine de construction. La publication avec --self-contained false est copiée en entier, mais le poste cible réclame Microsoft.NETCore.App 10. Que vérifier d’abord sur ce poste ?",
            [
              "La présence d’un runtime .NET compatible avec la version et l’architecture de la console publiée",
              "Le nombre d’assertions que contient la méthode Courant",
              "La présence des sources des 7 tests dans le dossier de publication",
            ],
            0,
            "Cette publication dépend du runtime disponible sur le poste cible. Les 7 tests décrivent la machine qui les a exécutés. Il reste à vérifier le runtime de destination puis le lancement de la console, qui doit afficher 1 puis 1.",
          ),
        ],
      ),
    ],
  ),
  'go': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Go 1.22 ou plus récent, version exacte consignée, sans téléchargement automatique de toolchain. '
        'Chaque exemple Go complet remplace main.go dans un module d’essai distinct : go mod init example.com/atelier, '
        'go fmt . puis go run . ; les fichiers *_test.go se lancent avec go test. '
        'Le détecteur de courses demande une plateforme et un compilateur C compatibles, à vérifier séparément. '
        'Les essais HTTP restent locaux et les fichiers temporaires isolés.',
    reference: 'https://go.dev/doc/',
    project: 'Service de suivi de tâches Go',
    requirements: [
      'Définir contrats, types, erreurs et interfaces simples.',
      'Traiter HTTP, fichiers et annulation avec ressources bornées.',
      'Éviter courses de données et fuites de goroutines.',
      'Livrer tests, détection de courses, mesures et binaire reproductible.',
    ],
    modules: [
      ProfessionalModule(
        'Valeurs et contrôle de flux',
        'Les types sont statiques ; la déclaration courte reste locale aux fonctions. Les valeurs zéro rendent certaines initialisations utiles mais ne remplacent pas les invariants métier.',
        'package main\nimport "fmt"\nfunc main() {\n    quantite := 3\n    prix := 1200\n    total := quantite * prix\n    fmt.Println(total)\n}',
        'Écris les règles d’une tâche avec valeurs zéro, bornes et conversions explicites.',
        'Une déclaration courte dans un bloc peut masquer une variable extérieure au lieu de la modifier.',
        documentTopics: [
          'go-tutorials-b828b4a2a0738c68eafe',
          'go-tutorials-79b4d654b42be9e7b489',
          "https://go.dev/ref/spec#Short_variable_declarations",
        ],
        sections: [
          LessonSection(
            "Suivre le total d’un bloc à l’autre",
            "Remplace le corps de main par cette boucle. À chaque tour, var total int repart de zéro. On accepte de 0 à 10 unités à 1 200 centimes chacune. Pour 3, l’affectation dans le if donne 3 600. À la limite basse, 0 donne 0 et reste accepté. Pour 11, continue passe au tour suivant avant le calcul et seul le refus s’affiche. Essaie ensuite de remplacer = par := dans le if. Le premier affichage de total te permet de voir quelle variable a reçu le produit.",
            code:
                "prix := 1200\nfor _, quantite := range []int{3, 0, 11} {\n    var total int\n    if quantite >= 0 && quantite <= 10 {\n        total = quantite * prix\n        fmt.Println(\"calcul\", total)\n    } else {\n        fmt.Println(\"refus\", quantite)\n        continue\n    }\n    fmt.Println(\"facture\", total)\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quelle valeur total reçoit-il dans main ?',
            ['1203', '1200', '3600'],
            2,
            'quantite et prix sont entiers et * multiplie leurs valeurs. La variable locale est utilisée par Println, comme Go l’exige.',
          ),
          QuizQuestion(
            "Avec total := quantite * prix dans le if, tu lis « calcul 3600 » puis « facture 0 ». Pourquoi les deux affichages diffèrent-ils ?",
            [
              "Println remet l’entier à zéro après l’affichage.",
              "Le if déclare un autre total et celui de la boucle garde sa valeur initiale.",
              "Le passage au tour suivant a lieu entre les deux affichages.",
            ],
            1,
            "La déclaration courte crée ici un nom local au bloc du if. À la sortie du bloc, on retrouve le total déclaré par var. Avec =, les deux lignes lisent la même variable.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions et erreurs',
        'Une fonction peut renvoyer résultat et erreur. L’appelant doit vérifier err avant de consommer le résultat ; enrichir une erreur doit conserver sa cause utile.',
        'package main\nimport ("errors"; "fmt")\nvar ErrQuantite = errors.New("quantite invalide")\nfunc retirer(stock, n int) (int, error) {\n    if stock < 0 || n < 0 || n > stock {\n        return 0, fmt.Errorf("retrait %d : %w", n, ErrQuantite)\n    }\n    return stock-n, nil\n}\nfunc main() {\n    valeur, err := retirer(7, 2)\n    fmt.Println(valeur, err == nil)\n    _, err = retirer(2, 3)\n    fmt.Println(errors.Is(err, ErrQuantite))\n}',
        'Conçois des erreurs distinguables et teste leurs causes plutôt que leur texte complet.',
        'Ignorer err transforme parfois un échec en valeur zéro qui ressemble à un résultat légitime.',
        documentTopics: [
          'https://pkg.go.dev/fmt#Errorf',
          'https://pkg.go.dev/errors#Is',
        ],
        sections: [
          LessonSection(
            "Garder le dernier stock confirmé",
            "Garde retirer et remplace le corps de main. Suis le stock sur une feuille, en barrant l’ancienne valeur seulement quand err vaut nil. Le retrait de 2 laisse 5 unités. La demande de 6 échoue et la ligne « refus true 5 » confirme la cause et le stock conservé. Le dernier retrait prend exactement les 5 unités restantes. Ce zéro est un résultat valide. C’est la position de stock = reste après la vérification qui protège la valeur précédente.",
            code:
                "stock := 7\nfor _, demande := range []int{2, 6, 5} {\n    reste, err := retirer(stock, demande)\n    if err != nil {\n        fmt.Println(\"refus\", errors.Is(err, ErrQuantite), stock)\n        continue\n    }\n    stock = reste\n    fmt.Println(\"stock\", stock)\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi utiliser %w dans fmt.Errorf ?',
            [
              'Pour préserver la cause reconnue par errors.Is',
              'Pour convertir automatiquement en nil',
              'Pour imposer le même texte dans tous les systèmes',
            ],
            0,
            'Le contexte ajoute un message ; %w conserve une erreur enveloppée. errors.Is peut ainsi reconnaître ErrQuantite indépendamment du texte.',
          ),
          QuizQuestion(
            "Il reste 4 unités. Un collègue écrit stock, err = retirer(stock, 5) puis affiche le refus. Pourquoi une nouvelle demande de 1 échoue-t-elle aussi ?",
            [
              "L’erreur du premier appel reste attachée à tous les appels suivants.",
              "retirer a modifié son argument stock par adresse.",
              "L’affectation a déjà remplacé les 4 unités par le zéro renvoyé avec l’erreur.",
            ],
            2,
            "Les deux résultats sont affectés avant le test de err. Conserve le premier dans une variable temporaire. Si le retrait échoue, le prochain appel doit encore partir de 4.",
          ),
        ],
      ),
      ProfessionalModule(
        'Slices, maps et alias',
        'Une slice est une vue avec longueur et capacité sur un tableau sous-jacent. append peut partager ou remplacer ce tableau. Une map doit être initialisée avant écriture.',
        'package main\nimport "fmt"\nfunc main() {\n    source := []int{1, 2, 3}\n    copie := append([]int(nil), source...)\n    copie[0] = 9\n    fmt.Println(source, copie)\n    index := make(map[string]int)\n    index["clavier"] = 0\n    n, present := index["souris"]\n    fmt.Println(n, present)\n}',
        'Démontre partage et copie puis construis un index de tâches par identifiant.',
        'Deux slices distinctes peuvent modifier les mêmes éléments du tableau sous-jacent.',
        documentTopics: [
          'go-tutorials-d439db92ba129fb83890',
          'go-tutorials-c5055a2b3b3e84259195',
          "https://go.dev/ref/spec#Index_expressions",
        ],
        sections: [
          LessonSection(
            "Indexer des tâches sans écraser la première position",
            "Dans main, remplace l’exemple par cet index. range donne la position i et l’identifiant id. La première tâche « a » occupe la position 0, une position aussi valable que 1 pour « b ». Au retour de « a », la deuxième valeur de la recherche signale le doublon. continue évite de remplacer 0 par 2. Les deux recherches finales affichent « 0 true » et « 1 true ». Essaie ensuite avec une liste vide. Les deux recherches donnent alors « 0 false ».",
            code:
                "ids := []string{\"a\", \"b\", \"a\"}\nindex := make(map[string]int)\nfor i, id := range ids {\n    if _, existe := index[id]; existe {\n        fmt.Println(\"doublon\", id, i)\n        continue\n    }\n    index[id] = i\n}\nfor _, id := range []string{\"a\", \"b\"} {\n    position, trouve := index[id]\n    fmt.Println(position, trouve)\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi source garde-t-elle son premier élément à un ?',
            [
              'Toute affectation de slice copie les éléments',
              'append vers la slice nil a créé un autre stockage pour ces entiers',
              'Les slices Go sont immuables',
            ],
            1,
            'L’exemple copie les éléments dans une nouvelle slice. Les objets mutables imbriqués demanderaient encore leur propre stratégie de copie.',
          ),
          QuizQuestion(
            "Un index contient a en position 0 et b en position 1. Après ids[0], ids[1] = ids[1], ids[0], que faut-il faire avant d’utiliser ces positions ?",
            [
              "Mettre à jour les deux positions dans la map ou reconstruire l’index.",
              "Recopier la slice déjà permutée pour actualiser automatiquement la map.",
              "Vérifier seulement que la longueur de la slice vaut encore 2.",
            ],
            0,
            "Les entiers mémorisés dans la map gardent leur valeur après la permutation. Sans mise à jour, ids[index[\"a\"]] renvoie « b ». La longueur seule ne révèle pas ce décalage.",
          ),
        ],
      ),
      ProfessionalModule(
        'Structs, méthodes et interfaces',
        'Une struct regroupe des champs. Une méthode ajoute un receveur : (s *Stock) reçoit un pointeur permettant de modifier la valeur existante. &stock prend son adresse. Le jeu de méthodes de *Stock inclut les méthodes sur Stock et sur *Stock ; une valeur Stock ne satisfait pas une interface qui exige une méthode définie seulement sur *Stock. L’interface est satisfaite implicitement. Une interface contient un type concret et une valeur : un pointeur nul typé placé dedans peut la rendre différente de nil. Les sorties sont 5 puis false.',
        'package main\nimport "fmt"\ntype Lecteur interface { Lire() int }\ntype Stock struct { n int }\nfunc (s *Stock) Lire() int { return s.n }\nfunc (s *Stock) Ajouter(n int) { s.n += n }\nfunc main() {\n    stock := Stock{n: 3}\n    stock.Ajouter(2)\n    var depot Lecteur = &stock\n    fmt.Println(depot.Lire())\n    var absent *Stock\n    depot = absent\n    fmt.Println(depot == nil)\n}',
        'Injecte dépôt et horloge sans exposer des détails de stockage dans le domaine.',
        'Une interface contenant un pointeur nul typé peut être différente de nil.',
        documentTopics: [
          'go-tutorials-f934c034f4cb570a4c9f',
          'go-tutorials-282798bf877dcf2139d2',
          "https://go.dev/ref/spec#Method_sets",
        ],
        sections: [
          LessonSection(
            "Vérifier le pointeur avant de fournir un lecteur",
            "Conserve Stock, Lecteur et leurs méthodes. Remplace la fonction main entière par ces deux fonctions. ouvrir reçoit encore un pointeur concret, donc le test s == nil repère une source absente. Avec 3 unités, Lire donne 3. Après le retrait de 3, le même lecteur voit le stock à zéro, car il pointe toujours vers le même objet. Enfin, ouvrir(nil) renvoie une interface vide de toute valeur. Le test évite d’appeler Lire sur une source absente et affiche « dépôt absent ».",
            code:
                "func ouvrir(s *Stock) Lecteur {\n    if s == nil {\n        return nil\n    }\n    return s\n}\n\nfunc main() {\n    stock := Stock{n: 3}\n    depot := ouvrir(&stock)\n    fmt.Println(depot.Lire())\n    stock.Ajouter(-3)\n    fmt.Println(depot.Lire())\n    if ouvrir(nil) == nil {\n        fmt.Println(\"dépôt absent\")\n    }\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi depot == nil vaut-il false après depot = absent ?',
            [
              'Le pointeur nul a été remplacé par un objet',
              'L’interface est toujours non nulle par définition',
              'L’interface contient encore le type concret *Stock',
            ],
            2,
            'Une interface n’est nil que sans type concret ni valeur. Ne pas appeler une méthode qui déréférencerait ce pointeur sans contrôle.',
          ),
          QuizQuestion(
            "Go refuse depot.Ajouter(2), alors que ouvrir(&stock) lui a fourni un *Stock. Quelle modification respecte le rôle de Lecteur ?",
            [
              "Passer &depot à la place de depot pour accéder à toutes les méthodes.",
              "Appeler stock.Ajouter(2) sur l’objet concret, puis lire avec depot.Lire().",
              "Déclarer une deuxième variable de type Lecteur et lui confier l’ajout.",
            ],
            1,
            "Le type déclaré de depot expose uniquement Lire. La variable stock permet l’appel d’Ajouter et le pointeur détenu par depot donne accès au nouvel état en lecture.",
          ),
        ],
      ),
      ProfessionalModule(
        'Ressources et sérialisation',
        'defer planifie le nettoyage à la fin de la fonction courante, dans l’ordre inverse des déclarations. Il ne ferme pas chaque fichier à la fin d’un tour de boucle. JSON transforme un texte en valeurs, sans valider à lui seul les règles métier. Decoder.DisallowUnknownFields refuse ici les champs inconnus ; un second Decode doit rencontrer io.EOF pour refuser deux documents concaténés. La structure déclare le champ exporté Quantite et son nom JSON avec un tag. L’exemple compare réussite, zéro valide et refus métier ; dans un import fichier, vérifier aussi la taille, Close et l’échec d’écriture. DisallowUnknownFields ne rend pas les noms de champs sensibles à la casse et ne refuse pas les clés répétées. Le petit exemple ci-dessous ne constitue donc pas un validateur de noms JSON exacts. Dans le projet complet distribué, les noms JSON décodés exacts et les doublons sont contrôlés séparément avant toute mutation ; les octets UTF-8 mal formés sont refusés à cette frontière. encoding/json remplace cependant les échappements UTF-16 isolés par U+FFFD. Le projet conserve explicitement cette politique de remplacement pour les valeurs de texte ; un domaine exigeant leur refus demanderait un contrôle lexical distinct.',
        'package main\nimport ("encoding/json"; "fmt"; "io"; "strings")\ntype Entree struct { Quantite int }\nfunc lire(texte string) (Entree, error) {\n    var e Entree\n    var brut struct { Quantite *int `json:"quantite"` }\n    d := json.NewDecoder(strings.NewReader(texte))\n    d.DisallowUnknownFields()\n    if err := d.Decode(&brut); err != nil { return e, err }\n    var suite any\n    if err := d.Decode(&suite); err != io.EOF { return e, fmt.Errorf("fin JSON attendue") }\n    if brut.Quantite == nil { return e, fmt.Errorf("quantite requise") }\n    if *brut.Quantite < 0 { return e, fmt.Errorf("quantite negative") }\n    e.Quantite = *brut.Quantite\n    return e, nil\n}\nfunc main() {\n    for _, texte := range []string{`{"quantite":3}`, `{"quantite":0}`, `{"quantite":-1}`, `{}`, `{"quantite":null}`} {\n        e, err := lire(texte)\n        fmt.Println(e.Quantite, err == nil)\n    }\n}',
        'Importe des tâches avec taille bornée, validation et écriture cohérente.',
        'Placer de nombreux defer dans une longue boucle conserve les ressources jusqu’au retour de la fonction.',
        documentTopics: [
          'go-tutorials-12e58b4d61380d28c924',
          'https://pkg.go.dev/encoding/json@go1.22.12#Unmarshal',
          'https://pkg.go.dev/encoding/json@go1.22.12#Decoder.DisallowUnknownFields',
          "https://pkg.go.dev/io@go1.22.12#LimitReader",
        ],
        sections: [
          LessonSection(
            'Présence avant valeur',
            'Une valeur zéro ne prouve pas qu’un champ JSON a été fourni. La structure de lecture utilise *int : nil désigne ici un champ absent ou null, tous deux refusés par ce contrat. Après le test, *brut.Quantite lit l’entier présent. La structure métier Entree conserve ensuite un int validé. Les sorties attendues sont 3 true, 0 true puis trois lignes 0 false pour le négatif, le champ absent et null. Aucun de ces refus n’est transformé en quantité valide.',
          ),
          LessonSection(
            'Distinguer le petit lecteur du contrat du dépôt',
            'Le tag quantite indique le nom de sortie et le nom préféré en lecture ; encoding/json accepte encore QUANTITE. Deux occurrences de quantite peuvent remplacer la valeur entière déjà lue. Vérifier la fin io.EOF ne détecte ni ces doublons ni ces variantes de casse. Dans go-depot-fix, strictJSON parcourt les noms décodés avant le Decode typé : quantite et son écriture échappée équivalente constituent le même nom. exactNames exige ensuite les tags exacts, y compris dans les structs imbriquées utilisées par ce projet. Ce contrôle est conçu pour ces types, pas pour tous les décodeurs personnalisés. Les régressions TestExactJSONPropertyNames, TestAliasRefusedBeforePublication et TestEscapedSurrogatePolicy se trouvent dans exact_names_test.go. Leurs assertions constituent des attentes ; conserver le reçu réel avant de les annoncer exécutées.',
          ),
          LessonSection(
            "Limiter un import avant de décoder le JSON",
            "Garde lire et les imports du programme. Remplace la fonction main entière par ce bloc. Le lecteur accepte ici 15 octets au maximum. La première chaîne en occupe 14 et donne « 7 true ». La deuxième atteint exactement 15 et donne « 42 true ». La troisième ajoute une espace finale. Bien que le JSON reste valide, le seizième octet déclenche le refus avant lire. La dernière entrée tient dans la limite, mais lire refuse le nombre négatif. Dans les deux échecs, ignore la quantité affichée avec false.",
            code:
                "func importer(r io.Reader) (Entree, error) {\n    const maximum = 15\n    brut, err := io.ReadAll(io.LimitReader(r, maximum+1))\n    if err != nil {\n        return Entree{}, err\n    }\n    if len(brut) > maximum {\n        return Entree{}, fmt.Errorf(\"import trop long\")\n    }\n    return lire(string(brut))\n}\n\nfunc main() {\n    for _, texte := range []string{`{\"quantite\":7}`, `{\"quantite\":42}`, `{\"quantite\":42} `, `{\"quantite\":-1}`} {\n        e, err := importer(strings.NewReader(texte))\n        fmt.Println(e.Quantite, err == nil)\n    }\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi tenter un second Decode après la première valeur JSON ?',
            [
              'Pour exiger la fin et refuser un second document',
              'Pour modifier la première quantité',
              'Pour ignorer tous les champs inconnus',
            ],
            0,
            'Le contrat demande un document unique. Le premier Decode peut réussir en laissant d’autres octets à lire ; la validation métier vient ensuite.',
          ),
          QuizQuestion(
            "Un import de 15 octets contient {\"quantite\":-1}. Quelle étape explique son refus ?",
            [
              "La limite de taille rejette aussi les entrées qui font exactement 15 octets.",
              "Le décodeur JSON ne sait pas placer un entier négatif dans un int.",
              "Le décodage réussit, puis la vérification de la quantité dans lire détecte le signe.",
            ],
            2,
            "La borne accepte 15 octets et int admet les nombres négatifs. Le test *brut.Quantite < 0 applique le choix du projet de refuser une quantité négative.",
          ),
        ],
      ),
      ProfessionalModule(
        'Goroutines et synchronisation',
        'Une goroutine exécute un travail concurrent ; ses ressources et sa fin doivent être définies. Mutex et canaux résolvent des besoins distincts de coordination.',
        'package main\nimport ("fmt"; "sync")\nfunc main() {\n    var mu sync.Mutex\n    var wg sync.WaitGroup\n    compteur := 0\n    for i := 0; i < 2; i++ {\n        wg.Add(1)\n        go func() {\n            defer wg.Done()\n            mu.Lock()\n            compteur++\n            mu.Unlock()\n        }()\n    }\n    wg.Wait()\n    fmt.Println(compteur)\n}',
        'Provoque une course, détecte-la puis protège l’invariant avec une stratégie expliquée.',
        'Le fait qu’une lecture soit rapide ne la rend pas sûre face à une écriture concurrente.',
        documentTopics: [
          'go-tutorials-29170ad45333af7b5464',
          "https://pkg.go.dev/sync@go1.22.12#Mutex",
          "https://pkg.go.dev/sync@go1.22.12#WaitGroup.Add",
        ],
        sections: [
          LessonSection(
            "Réserver la dernière place sous le même verrou",
            "Remplace le corps de main. Deux goroutines demandent chacune une place. Lis la partie comprise entre Lock et la fin de la fonction. Le verrou reste pris pendant le test et la réservation. Le defer libère aussi le verrou lors du return pour manque de place. Avec 2 places au départ, tu obtiens 2 réservations et 0 place libre. Avec 1, une seule demande réussit, peu importe laquelle. Avec 0, les deux demandes sont refusées et les deux Done permettent de finir. Le nombre de places ne doit jamais devenir négatif.",
            code:
                "places, reservations := 1, 0\nvar mu sync.Mutex\nvar wg sync.WaitGroup\nfor i := 0; i < 2; i++ {\n    wg.Add(1)\n    go func() {\n        defer wg.Done()\n        mu.Lock()\n        defer mu.Unlock()\n        if places == 0 {\n            return\n        }\n        places--\n        reservations++\n    }()\n}\nwg.Wait()\nfmt.Println(reservations, places)",
          ),
        ],
        questions: [
          QuizQuestion(
            'À quoi sert wg.Wait dans ce programme ?',
            [
              'À trier les accès au mutex',
              'À attendre les deux Done avant la lecture finale',
              'À supprimer les goroutines sans les laisser finir',
            ],
            1,
            'Le mutex protège le compteur. Le WaitGroup attend la fin du travail annoncé ; il ne remplace pas le verrou des accès partagés.',
          ),
          QuizQuestion(
            "Le test de disponibilité et la décrémentation utilisent désormais deux prises successives du même verrou. Une seule place peut être réservée deux fois. Comment l’expliquer ?",
            [
              "Les deux goroutines peuvent lire 1 avant que l’une d’elles ne retire la place.",
              "Le mutex autorise toujours deux goroutines à entrer ensemble dans la partie protégée.",
              "Done ajoute une place au stock après chaque réservation.",
            ],
            0,
            "Dès la première libération du verrou, la décision peut devenir périmée. Garde le verrou du test jusqu’à la mise à jour des deux compteurs pour qu’une seconde demande voie l’état à jour.",
          ),
        ],
      ),
      ProfessionalModule(
        'Canaux et annulation',
        'Un canal transporte des valeurs et peut bloquer l’envoi ou la réception. Le propriétaire des envois ferme le canal quand il n’enverra plus rien. Une réception à deux valeurs distingue un élément de la fin : ok vaut false après épuisement d’un canal fermé. context.WithCancel crée un signal coopératif ; defer cancel libère ses ressources. select attend une communication possible ; si plusieurs branches sont prêtes, leur priorité n’est pas garantie. Ce programme montre séparément réception, fermeture et annulation, sans dépendre d’un ordre aléatoire.',
        'package main\nimport ("context"; "fmt")\nfunc attendre(ctx context.Context, resultats <-chan int) (int, error) {\n    select {\n    case n, ok := <-resultats:\n        if !ok { return 0, fmt.Errorf("canal ferme") }\n        return n, nil\n    case <-ctx.Done(): return 0, ctx.Err()\n    }\n}\nfunc main() {\n    ch := make(chan int, 1)\n    ch <- 7\n    close(ch)\n    n, err := attendre(context.Background(), ch)\n    fmt.Println(n, err == nil)\n    _, err = attendre(context.Background(), ch)\n    fmt.Println(err != nil)\n    ctx, cancel := context.WithCancel(context.Background())\n    defer cancel()\n    cancel()\n    _, err = attendre(ctx, nil)\n    fmt.Println(err == context.Canceled)\n}',
        'Construis un pipeline borné qui s’arrête lorsqu’un consommateur abandonne.',
        'Une goroutine bloquée sur un envoi sans consommateur peut survivre indéfiniment.',
        documentTopics: [
          'go-tutorials-1b22d4dc894b3d983ca5',
          "https://go.dev/ref/spec#Select_statements",
          "https://pkg.go.dev/context@go1.22.12#WithCancel",
        ],
        sections: [
          LessonSection(
            "Donner une sortie au producteur quand le canal est plein",
            "Le programme initial attend un résultat. Place maintenant le select du côté qui envoie. Conserve les imports et remplace la fonction main entière par ces deux fonctions. Le premier envoi réussit et occupe l’unique place. Sans lecteur, plus rien ne peut y entrer. Après cancel, le second appel revient avec context.Canceled. Lis enfin le 7 déjà envoyé. Les lignes attendues sont true, 1, true et 7. Ici, la capacité de 1 rend l’essai reproductible sans attendre un délai arbitraire.",
            code:
                "func envoyer(ctx context.Context, sortie chan<- int, n int) error {\n    select {\n    case sortie <- n:\n        return nil\n    case <-ctx.Done():\n        return ctx.Err()\n    }\n}\n\nfunc main() {\n    ctx, cancel := context.WithCancel(context.Background())\n    defer cancel()\n    ch := make(chan int, 1)\n    fmt.Println(envoyer(ctx, ch, 7) == nil)\n    fmt.Println(len(ch))\n    cancel()\n    fmt.Println(envoyer(ctx, ch, 8) == context.Canceled)\n    fmt.Println(<-ch)\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que signifie ok == false sur une réception de canal fermé ?',
            [
              'Un zéro métier a été envoyé',
              'Le canal a été rouvert',
              'Le canal est fermé et ses valeurs ont été épuisées',
            ],
            2,
            'Une réception à deux valeurs distingue fin et élément zéro. Fermer n’efface pas les éléments déjà tamponnés.',
          ),
          QuizQuestion(
            "Tu passes la capacité du canal à 2 et conserves le premier 7 en attente. Pourquoi le second appel peut-il réussir malgré cancel() ?",
            [
              "L’annulation est prise en compte seulement après close(ch).",
              "Une place est libre et le signal d’annulation est prêt, donc select peut retenir l’envoi.",
              "Le premier case du select a toujours priorité.",
            ],
            1,
            "Avec deux places, le canal peut encore recevoir 8. Quand plusieurs opérations sont possibles, select en choisit une sans priorité liée à l’ordre du code. Remplir le canal rend l’envoi impossible pendant ce test.",
          ),
        ],
      ),
      ProfessionalModule(
        'HTTP et délais',
        'Les serveurs et clients HTTP demandent limites et délais explicites. Le contexte de requête propage l’annulation ; le corps des réponses doit être fermé.',
        'package main\nimport ("context"; "fmt"; "io"; "net/http"; "net/http/httptest"; "time")\nfunc main() {\n    serveur := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {\n        fmt.Fprint(w, "pret")\n    }))\n    defer serveur.Close()\n    ctx, cancel := context.WithTimeout(context.Background(), time.Second)\n    defer cancel()\n    req, err := http.NewRequestWithContext(ctx, http.MethodGet, serveur.URL, nil)\n    if err != nil { panic(err) }\n    client := &http.Client{Timeout: time.Second}\n    resp, err := client.Do(req)\n    if err != nil { panic(err) }\n    defer resp.Body.Close()\n    if resp.StatusCode != http.StatusOK { panic("statut HTTP refuse") }\n    contenu, err := io.ReadAll(io.LimitReader(resp.Body, 5))\n    if err != nil { panic(err) }\n    if len(contenu) > 4 { panic("reponse trop grande") }\n    fmt.Println(string(contenu))\n}',
        'Implémente une API avec validation, délais et dépendance distante lente.',
        'Le client HTTP par défaut sans stratégie de délai peut retenir des ressources bien trop longtemps.',
        documentTopics: [
          'https://pkg.go.dev/net/http#Client',
          'https://pkg.go.dev/net/http/httptest#NewServer',
          "https://pkg.go.dev/io@go1.22.12#ReadAll",
        ],
        sections: [
          LessonSection(
            'Lire le contrat HTTP',
            'HTTP échange une requête avec une méthode et une adresse, puis une réponse avec statut, en-têtes et corps. Ici GET lit le serveur de test créé sur la boucle locale ; aucune API distante ni compte n’est nécessaire. Le client vérifie le statut avant le corps, borne la lecture à une unité au-delà du maximum accepté et ferme Body. Un statut 500 peut être une réponse HTTP reçue correctement tout en étant refusée par le métier.',
          ),
          LessonSection(
            "Repérer le contrôle qui interrompt la requête locale",
            "Dans le serveur de test, remplace fmt.Fprint(w, \"pret\") par ce switch. Dans NewRequestWithContext, écris serveur.URL + \"/ok\" à la place de serveur.URL. Tu dois lire ok. Change ensuite le chemin à chaque essai. Avec « /limite », les quatre octets de pret passent encore. Pour « /panne », le serveur répond 503. Le client atteint le contrôle du statut et déclenche « statut HTTP refuse » avant la lecture. Essaie aussi « /accent ». Le mot prêt occupe cinq octets en UTF-8 et déclenche « reponse trop grande ».",
            code:
                "switch r.URL.Path {\ncase \"/ok\":\n    fmt.Fprint(w, \"ok\")\ncase \"/limite\":\n    fmt.Fprint(w, \"pret\")\ncase \"/accent\":\n    fmt.Fprint(w, \"prêt\")\ndefault:\n    w.WriteHeader(http.StatusServiceUnavailable)\n    fmt.Fprint(w, \"non\")\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi lire au plus cinq octets pour un corps limité à quatre ?',
            [
              'Pour promettre que toute réponse contient cinq octets',
              'Pour reconnaître un dépassement après le quatrième octet',
              'Pour supprimer le besoin de fermer Body',
            ],
            1,
            'Lire seulement quatre octets ne distinguerait pas un corps de quatre d’un corps plus long. La cinquième unité révèle le dépassement.',
          ),
          QuizQuestion(
            "Dans une variante, Do rend une réponse 200 puis le serveur tarde à finir le corps. Le délai du client expire pendant ReadAll. Que faut-il vérifier avant d’afficher les octets déjà reçus ?",
            [
              "Seulement que StatusCode vaut 200.",
              "Seulement que le nombre d’octets déjà reçus est inférieur à quatre.",
              "L’erreur de lecture, car elle peut accompagner un contenu partiel.",
            ],
            2,
            "Le délai de Client couvre aussi la lecture du corps. ReadAll peut rendre les premiers octets avec une erreur. Dans ce cas, écarte le contenu incomplet et laisse le defer fermer Body.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests, fuzzing et benchmarks',
        'Les tests tabulaires explorent contrats et frontières. Le fuzzing cherche des entrées imprévues ; les benchmarks doivent mesurer un travail représentatif et éviter les effets parasites.',
        'go test ./...\ngo test -race ./...\ngo test -bench=. -benchmem ./...',
        'Teste parseur et service puis compare une optimisation sur des données variées.',
        'Un benchmark unique sur une entrée minuscule peut masquer un coût qui grandit mal.',
        documentTopics: [
          'go-tutorials-a72e8372c2a3bdc4eb78',
          'https://go.dev/doc/tutorial/fuzz#fuzz_test',
          'https://pkg.go.dev/testing@go1.22.12#hdr-Fuzzing',
          'https://pkg.go.dev/testing@go1.22.12#hdr-Benchmarks',
          'https://pkg.go.dev/cmd/go@go1.22.12#hdr-Testing_flags',
          "https://pkg.go.dev/strconv@go1.22.12#Atoi",
        ],
        sections: [
          LessonSection(
            'Ouvrir le programme complet et écrire une cible',
            'Dans le projet téléchargeable cours-20261209-languages.zip, ouvrir evidence/course-finish-20261209/acceleration/languages/projects/go-depot-fix. Le module go.mod déclare Go 1.22 ; relever la version corrective réelle avec go version et garder GOTOOLCHAIN=local. Les fichiers depot.go, service.go et cmd/taches/main.go forment le programme ; depot_test.go, encoding_test.go et exact_names_test.go forment la suite. L’extrait ci-dessous est déjà présent à la fin de depot_test.go, package taches, qui importe testing. Ne pas le coller une seconde fois. FuzzDecode reçoit *testing.F ; f.Add enregistre deux graines []byte, un document refusé et un état valide avec son empreinte construit par uncheckedState dans encoding_test.go. La fonction passée à f.Fuzz reçoit *testing.T et le même type []byte. Elle exige qu’un état accepté par decode puisse être encodé sans erreur. Elle n’exige pas que des octets arbitraires soient acceptés. Cette propriété partielle ne prouve ni l’égalité des états après aller-retour, ni l’absence de publications invalides.',
            code:
                'func FuzzDecode(f *testing.F){\n	f.Add([]byte(`{}`));f.Add(uncheckedState(State{1,1,[]Task{{"a","Titre"}},[]Decision{{"cle-a",Task{"a","Titre"}}}}))\n	f.Fuzz(func(t *testing.T,raw []byte){state,err:=decode(raw);if err==nil{if _,err:=encode(state);err!=nil{t.Fatal(err)}}})\n}',
          ),
          LessonSection(
            'Comprendre et conserver le corpus',
            'go test exécute les graines sans générer de mutations. -fuzz sélectionne une seule cible dans un paquet ; -fuzztime=3s borne la recherche active et -parallel=1 limite les workers. L’instrumentation et la compilation peuvent durer davantage que ces trois secondes. Un échec produit un fichier sous testdata/fuzz/FuzzDecode/ (ou dans le cache si ce chemin est inaccessible), avec le format go test fuzz v1 puis les arguments typés. Conserver ce fichier comme régression et relancer go test -run=FuzzDecode/<nom_exact_du_fichier>. Les entrées qui augmentent la couverture peuvent aussi être conservées dans le cache ; elles ne sont pas toutes des défauts. Ajouter ensuite des graines justifiées : vide, JSON tronqué, limite d’octets et texte Unicode. La recherche guidée par couverture demande une architecture prise en charge, notamment AMD64 ou ARM64 ; un blocage de l’exécutable reste une limite d’environnement, pas un PASS.',
          ),
          LessonSection(
            'Lire et écrire un benchmark',
            'BenchmarkEncode, déjà présent dans depot_test.go, reçoit *testing.B et mesure encode sur un état d’une tâche ; b.ReportAllocs demande les allocations, et la boucle appelle encode exactement b.N fois. Le style b.N reste compatible Go 1.22 ; b.Loop, apparu plus tard, n’est pas un prérequis ici. Ce benchmark inclut la validation, la génération JSON et l’empreinte, sans IO du dépôt ni requête HTTP. Avec ce style, une préparation coûteuse doit être terminée avant b.ResetTimer. Lire ns/op, B/op et allocs/op avec la version, GOOS, GOARCH, le CPU et le jeu de données. Le relevé borné de 100 itérations aide à vérifier l’outillage ; pour comparer une optimisation, préparer des sous-benchmarks de 1, 32 et 128 tâches valides, reprendre une durée suffisante, répéter les mesures et vérifier d’abord que le contrat est préservé. Un seul résultat ne démontre pas un gain général.',
            code:
                'func BenchmarkEncode(b *testing.B){\n	state:=State{1,1,[]Task{{"a","Titre"}},[]Decision{{"cle-a",Task{"a","Titre"}}}}\n	b.ReportAllocs();for i:=0;i<b.N;i++{if _,err:=encode(state);err!=nil{b.Fatal(err)}}\n}',
          ),
          LessonSection(
            'Exécuter dans une copie isolée et lire les limites',
            'Ouvrir un terminal PowerShell consacré à l’atelier, dans une copie du dossier complet, puis exécuter les lignes dans l’ordre. Les caches sont locaux et les téléchargements de modules et de toolchain désactivés. Archiver les commandes, sorties, codes de retour et empreintes des fichiers réellement exécutés. Les commandes courtes de l’exemple principal restent des rappels ; cette procédure fournit les préalables. -race reste un essai distinct qui exige une plateforme et un compilateur C compatibles ; un refus cgo n’est pas une validation des courses. Trois secondes sans contre-exemple restent une observation bornée.',
            code:
                '# PowerShell, dans une copie de go-depot-fix avec Go deja disponible.\n\$ErrorActionPreference = \'Stop\'\n\$env:GOTOOLCHAIN = \'local\'\n\$env:GOPROXY = \'off\'\n\$env:GOSUMDB = \'off\'\n\$env:GOWORK = \'off\'\nNew-Item -ItemType Directory -Force .atelier-cache, .atelier-tmp | Out-Null\n\$env:GOCACHE = (Join-Path \$PWD \'.atelier-cache\')\n\$env:GOTMPDIR = (Join-Path \$PWD \'.atelier-tmp\')\ngo version\nif (\$LASTEXITCODE -ne 0) { throw \'Go indisponible\' }\ngo env GOOS GOARCH CGO_ENABLED\nif (\$LASTEXITCODE -ne 0) { throw \'Environnement Go indisponible\' }\ngo test -v -count=1 -timeout=60s ./...\nif (\$LASTEXITCODE -ne 0) { throw \'Tests refuses\' }\ngo test \'-run=^FuzzDecode\$\' -count=1 .\nif (\$LASTEXITCODE -ne 0) { throw \'Corpus refuse\' }\ngo test \'-run=^\$\' \'-fuzz=^FuzzDecode\$\' -fuzztime=3s -parallel=1 -timeout=60s .\nif (\$LASTEXITCODE -ne 0) { throw \'Fuzzing refuse\' }\ngo test \'-run=^\$\' \'-bench=^BenchmarkEncode\$\' -benchmem -benchtime=100x -count=3 .\nif (\$LASTEXITCODE -ne 0) { throw \'Benchmark refuse\' }\n# Seulement avec plateforme et compilateur C compatibles deja disponibles :\n# go test -race -count=1 -timeout=60s ./...',
          ),
          LessonSection(
            "Détecter une conversion qui annonce un faux succès",
            "Dans un module d’essai distinct, enregistre ce fichier sous nombre_test.go et lance go test -v . Chaque ligne indique le texte, l’entier attendu et si la conversion doit réussir. « 12 » donne 12. À la limite, « 0 » est un vrai zéro. Pour « x », Atoi renvoie zéro avec une erreur. Le test compare donc aussi le succès de la conversion. Pour voir le diagnostic, remplace false par true sur cette dernière ligne, relance le test, puis rétablis l’attendu. Garde ces trois cas fixes si tu mesures ensuite une autre façon de convertir.",
            code:
                "package main\n\nimport (\n    \"strconv\"\n    \"testing\"\n)\n\nfunc TestNombre(t *testing.T) {\n    cas := []struct {\n        texte string\n        valeur int\n        succes bool\n    }{\n        {\"12\", 12, true},\n        {\"0\", 0, true},\n        {\"x\", 0, false},\n    }\n    for _, c := range cas {\n        n, err := strconv.Atoi(c.texte)\n        ok := err == nil\n        if n != c.valeur || ok != c.succes {\n            t.Errorf(\"%q donne (%d, %t), attendu (%d, %t)\", c.texte, n, ok, c.valeur, c.succes)\n        }\n    }\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Un benchmark réussi prouve-t-il le contrat pour toutes les entrées ?',
            [
              'Oui, s’il a beaucoup d’itérations',
              'Oui, si benchmem ne trouve pas d’allocation',
              'Non, les propriétés et frontières demandent leurs tests',
            ],
            2,
            'Le benchmark mesure un travail défini. Le fuzzing et les tests tabulaires poursuivent d’autres objectifs, avec leurs propres attentes.',
          ),
          QuizQuestion(
            "Un parseur plus rapide transforme tout texte invalide en (0, nil). Si le test utilise && à la place de || entre les deux écarts, pourquoi « x » passe-t-il à tort ?",
            [
              "Le nombre 0 est conforme et seul le succès diffère. Avec &&, il faudrait deux écarts pour signaler le défaut.",
              "Le test s’arrête automatiquement après la première ligne valide.",
              "Atoi ignore toujours les lettres placées après un nombre.",
            ],
            0,
            "Pour « x », on attend (0, false) et on observe (0, true). Le premier écart vaut false, le second true. Le test doit signaler tout écart, ce que fait ||.",
          ),
        ],
      ),
      ProfessionalModule(
        'Modules et exploitation Go',
        'Le module fixe le graphe de dépendances ; fmt, vet et tests soutiennent la qualité. L’arrêt du service attend le travail borné puis ferme ses dépendances.',
        'go fmt ./...\ngo vet ./...\ngo test ./...\ngo build ./cmd/taches',
        'Livre le binaire avec configuration, santé, arrêt propre et guide de diagnostic.',
        'Quitter immédiatement sur un signal peut interrompre un traitement en cours sans bilan.',
        documentTopics: [
          'go-tutorials-79b4d654b42be9e7b489',
          "https://pkg.go.dev/os@go1.22.12#LookupEnv",
        ],
        sections: [
          LessonSection(
            "Valider la configuration avant de démarrer le service",
            "Essaie ce main.go dans un module séparé. Avant de lancer des tâches, le binaire choisit le nombre de traitements simultanés. LookupEnv indique si la variable existe. Quand elle manque, on garde 3. Une valeur fournie doit représenter un entier entre 1 et 8. En PowerShell, lance go run . avec \$env:TACHES_MAX = '4', puis '8', puis '9'. Les deux premiers essais affichent 4 et 8. Le troisième écrit un diagnostic et le programme quitte avec le code 2. Pour observer ce code directement, compile avec go build -o essai.exe . et consulte \$LASTEXITCODE juste après .\\essai.exe.",
            code:
                "package main\n\nimport (\n    \"fmt\"\n    \"os\"\n    \"strconv\"\n)\n\nfunc main() {\n    limite := 3\n    if texte, present := os.LookupEnv(\"TACHES_MAX\"); present {\n        n, err := strconv.Atoi(texte)\n        if err != nil || n < 1 || n > 8 {\n            fmt.Fprintln(os.Stderr, \"TACHES_MAX doit valoir de 1 à 8\")\n            os.Exit(2)\n        }\n        limite = n\n    }\n    fmt.Println(limite)\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel propriétaire doit attendre les tâches avant la fermeture de leurs dépendances ?',
            [
              'Le composant qui gère leur durée de vie',
              'La dernière goroutine créée par hasard',
              'Le formateur go fmt',
            ],
            0,
            'L’arrêt se conçoit : refuser le nouveau travail, annuler ou terminer le travail borné, attendre, puis fermer les dépendances.',
          ),
          QuizQuestion(
            "Le service démarre avec 3 traitements quand TACHES_MAX manque. Un lanceur transmet la variable avec une valeur vide et le démarrage échoue. Quel chemin explique cet écart ?",
            [
              "Une chaîne vide est convertie en 3 par Atoi.",
              "LookupEnv signale la présence de la variable et Atoi refuse sa valeur vide.",
              "go build a conservé la valeur de la variable au moment de compiler.",
            ],
            1,
            "Le booléen de LookupEnv vaut true pour une variable présente, même vide. Cette configuration mène à la vérification du texte. Pour retrouver le réglage par défaut, le lanceur doit omettre la variable.",
          ),
        ],
      ),
    ],
  ),
  'ruby': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Ruby 3.4, version corrective relevée avec ruby -v. Les exemples complets se sauvegardent dans atelier.rb '
        'et se lancent avec ruby atelier.rb depuis un dossier d’essai. Les blocs marqués avec plusieurs fichiers '
        'doivent être séparés selon leurs commentaires. JSON et tmpdir sont chargés explicitement. '
        'Le test Minitest utilise la gem 5.25.4, déjà introduite dans les premiers pas ; '
        'le projet déclare ses gems et verrouille leurs versions avec Bundler.',
    reference: 'https://www.ruby-lang.org/fr/documentation/',
    project: 'Outil de gestion de dépenses Ruby',
    requirements: [
      'Modéliser dépenses, catégories et règles de validation.',
      'Traiter fichiers, JSON et erreurs sans perte silencieuse.',
      'Tester transformations, objets et frontières de dépendances.',
      'Livrer gem ou outil CLI avec dépendances verrouillées et documentation.',
    ],
    modules: [
      ProfessionalModule(
        'Objets et expressions',
        'Les valeurs Ruby sont des objets ; une expression produit une valeur. nil et false sont faux dans une condition, tandis que zéro et une chaîne vide restent vrais.',
        'montant = 1200\nvalide = montant.positive?\nlibelle = nil || "Sans categorie"\np valide\nputs libelle\np(0 ? "present" : "absent")',
        'Écris validations et décisions en distinguant absence, zéro et texte vide.',
        'Transposer les règles de vérité d’un autre langage conduit à de mauvaises conditions.',
        documentTopics: [
          'ruby-manual-a482ba5dd465451c34e2',
          "https://docs.ruby-lang.org/en/3.4/String.html#method-i-strip",
        ],
        sections: [
          LessonSection(
            "Choisir quand proposer une catégorie par défaut",
            "Dans l’exemple, || choisit un libellé de secours. Essaie ici une règle plus précise. Seule l’absence signalée par nil autorise « Sans catégorie ». Pour un texte, strip retire les espaces aux extrémités. Tu obtiens « Bus » avec la première entrée. Une seule lettre suffit, comme le montre « A ». Une chaîne faite d’espaces devient vide et provoque un refus. La dernière entrée, false, échoue au test du type. Le rescue placé dans la boucle permet de poursuivre après chaque refus.",
            code:
                "def categorie(valeur)\n  return \"Sans catégorie\" if valeur.nil?\n  raise ArgumentError unless valeur.is_a?(String)\n  nom = valeur.strip\n  raise ArgumentError if nom.empty?\n  nom\nend\n\n[\" Bus \", \"A\", nil, \"   \", false].each do |valeur|\n  begin\n    puts categorie(valeur)\n  rescue ArgumentError\n    puts \"Refus\"\n  end\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quelle branche choisit le test Ruby 0 ?',
            ['Le chemin faux', 'Le chemin vrai', 'Une exception obligatoire'],
            1,
            'Seuls nil et false sont faux dans un test Ruby. Le nombre zéro reste une valeur vraie, donc comparer explicitement la quantité voulue.',
          ),
          QuizQuestion(
            "Une importation transforme false en « Sans catégorie » avec valeur || \"Sans catégorie\". Quelle garde réserve ce remplacement à nil ?",
            [
              "return \"Sans catégorie\" if valeur.nil?",
              "return \"Sans catégorie\" unless valeur",
              "return \"Sans catégorie\" if valeur == false",
            ],
            0,
            "nil? reconnaît uniquement nil. Avec unless valeur, false prendrait lui aussi la branche de secours et échapperait à la vérification du type.",
          ),
        ],
      ),
      ProfessionalModule(
        'Méthodes et paramètres',
        'Une méthode possède un contrat et retourne la dernière expression si return n’est pas explicite. Les paramètres nommés rendent certaines règles plus lisibles.',
        'def total(prix:, quantite:)\n  unless prix.is_a?(Integer) && quantite.is_a?(Integer) && prix >= 0 && quantite >= 0\n    raise ArgumentError, "Entiers positifs ou nuls attendus"\n  end\n  prix * quantite\nend\nputs total(prix: 1200, quantite: 2)\nputs total(prix: 1200, quantite: 0)\nbegin\n  total(prix: 1200, quantite: "2")\nrescue ArgumentError\n  puts "Refus"\nend',
        'Conçois un module de prix avec paramètres explicites et erreurs de domaine.',
        'Un nom de paramètre clair ne garantit pas que son type ou son domaine est valide.',
        documentTopics: [
          'ruby-manual-a482ba5dd465451c34e2',
          'ruby-manual-8015457d6474c96a906e',
          "https://docs.ruby-lang.org/en/3.4/syntax/methods_rdoc.html#label-Keyword+Arguments",
          "https://docs.ruby-lang.org/en/3.4/IO.html#method-i-puts",
        ],
        sections: [
          LessonSection(
            "Comparer un argument omis à une quantité explicite",
            "Garde la définition de total et remplace les appels qui la suivent. La méthode ticket fixe une quantité de 1 quand l’appel omet ce mot-clé. Elle transmet les deux valeurs à total et renvoie le produit. Pour un prix de 350 centimes, la première ligne affiche 350. La quantité explicite 0 donne bien 0. Avec nil, Ruby reçoit un argument et conserve cette valeur. C’est alors la vérification dans total qui déclenche ArgumentError et fait afficher « Quantité refusée ».",
            code:
                "def ticket(prix:, quantite: 1)\n  total(prix: prix, quantite: quantite)\nend\n\nputs ticket(prix: 350)\nputs ticket(quantite: 0, prix: 350)\nbegin\n  ticket(prix: 350, quantite: nil)\nrescue ArgumentError\n  puts \"Quantité refusée\"\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi total refuse-t-il quantite: "2" ?',
            [
              'Les arguments nommés interdisent tous les textes',
              'Ruby convertit le texte en zéro puis refuse',
              'Le contrat vérifie Integer sans conversion permissive',
            ],
            2,
            'Le nom clarifie l’appel mais ne valide pas le type. La garde exige ici un entier positif ou nul avant le calcul.',
          ),
          QuizQuestion(
            "Tu ajoutes puts \"calcul terminé\" juste après l’appel à total dans ticket. Que reçoit maintenant somme = ticket(prix: 350) ?",
            [
              "350, puisque le produit a déjà été calculé.",
              "La chaîne « calcul terminé » envoyée à l’écran.",
              "nil, qui est la valeur renvoyée par puts.",
            ],
            2,
            "Sans return explicite, la dernière expression évaluée donne le résultat de la méthode. Mémorise le produit, affiche le message puis laisse la variable du produit en dernière ligne.",
          ),
        ],
      ),
      ProfessionalModule(
        'Collections et blocs',
        'Enumerable fournit des transformations aux types qui exposent each. map construit un résultat par élément, select conserve ceux dont le bloc est vrai et reduce combine un accumulateur avec chaque élément. Le paramètre entre barres reçoit l’élément courant ; une variable capturée peut encore être modifiée par le bloc. La forme &:positive? est un raccourci utilisant un symbole converti en Proc ; commençons avec un bloc explicite. Le programme affiche [200, 300], 500 et la source [200, 300, 0] inchangée.',
        'montants = [200, 300, 0]\npositifs = montants.select { |montant| montant.positive? }\ntotal = positifs.reduce(0) { |somme, montant| somme + montant }\np positifs\nputs total\np montants',
        'Agrège des dépenses par catégorie sans modifier l’entrée.',
        'Une méthode terminée par point d’exclamation signale un danger possible mais toutes les mutations ne suivent pas cette convention.',
        documentTopics: [
          'ruby-manual-e2d14bff7e8d247f8aa4',
          "https://docs.ruby-lang.org/en/3.4/Enumerable.html#method-i-each_with_object",
        ],
        sections: [
          LessonSection(
            "Construire un total par catégorie au fil du bloc",
            "Dans ce programme, chaque ligne donne une catégorie et un montant en centimes. each_with_object passe au bloc la ligne et le même Hash de résultats à chaque tour. Pour « bus », fetch part de 0, puis retrouve 120 et ajoute 80. Tu lis 200 pour le bus et 350 pour le repas. Avec une liste vide, le bloc ne tourne pas et tu récupères {}. Le dernier essai refuse le texte « 80 » avant l’addition. Seul le Hash des résultats reçoit des écritures.",
            code:
                "def par_categorie(lignes)\n  lignes.each_with_object({}) do |ligne, totaux|\n    nom, montant = ligne\n    raise ArgumentError unless montant.is_a?(Integer) && montant > 0\n    totaux[nom] = totaux.fetch(nom, 0) + montant\n  end\nend\n\np par_categorie([[\"bus\", 120], [\"repas\", 350], [\"bus\", 80]])\np par_categorie([])\nbegin\n  par_categorie([[\"bus\", \"80\"]])\nrescue ArgumentError\n  puts \"Montant refusé\"\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que contient montants après select et reduce ?',
            ['[200, 300, 0]', '[200, 300]', '500'],
            0,
            'select construit une autre collection et reduce produit une somme. Aucun des blocs ne modifie ici les éléments de la source.',
          ),
          QuizQuestion(
            "Tu réécris le calcul avec lignes.reduce({}) do |totaux, ligne|. Après la première ligne, totaux vaut 120 au lieu du Hash. Quelle ligne manque à la fin du bloc, juste après l’affectation ?",
            ["montant", "totaux", "totaux[nom]"],
            1,
            "reduce transmet le résultat du bloc au tour suivant. L’affectation renvoie le montant affecté. En terminant par totaux, tu transmets le Hash contenant toutes les catégories déjà rencontrées.",
          ),
        ],
      ),
      ProfessionalModule(
        'Hash et texte',
        'Les clés symbole et chaîne sont distinctes. Le texte dépend d’un encodage ; normalisation et comparaison doivent suivre le besoin plutôt que des conversions implicites.',
        'profil = { nom: "Ada", points: 7, ville: nil }\nputs profil.fetch(:points)\np profil.fetch(:ville, "inconnue")\nputs profil.fetch(:pays, "inconnu")\np profil.key?("points")',
        'Normalise un import et traite séparément clé absente et valeur nil.',
        'Transformer toutes les clés sans contrat peut fusionner ou perdre des informations.',
        documentTopics: [
          'ruby-manual-b8bb454b03f3a27730c7',
          "https://docs.ruby-lang.org/en/3.4/Hash.html#method-i-transform_keys",
        ],
        sections: [
          LessonSection(
            "Repérer une collision entre deux écritures de la même clé",
            "Essaie ce lecteur sur les quatre profils. On accepte soit le symbole :ville, soit la chaîne « ville ». key? cherche les deux avant toute transformation. La première lecture rend « Lyon ». La deuxième rend nil, car la clé existe avec cette valeur. Le profil vide rend :absente. Le dernier contient deux écritures concurrentes et déclenche « Ville ambiguë ». Tu peux ainsi demander une correction à la source avant de choisir un nom commun pour les clés.",
            code:
                "def lire_ville(profil)\n  if profil.key?(:ville) && profil.key?(\"ville\")\n    raise ArgumentError, \"Ville ambiguë\"\n  end\n  return profil[:ville] if profil.key?(:ville)\n  profil.fetch(\"ville\", :absente)\nend\n\np lire_ville({\"ville\" => \"Lyon\"})\np lire_ville({ville: nil})\np lire_ville({})\nbegin\n  lire_ville({ville: \"Lyon\", \"ville\" => \"Nice\"})\nrescue ArgumentError => erreur\n  puts erreur.message\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que produit fetch(:ville, "inconnue") si :ville contient nil ?',
            ['inconnue', 'nil', 'Une KeyError'],
            1,
            'Le défaut de fetch sert à une clé absente. Une clé présente associée à nil conserve cette valeur.',
          ),
          QuizQuestion(
            "Pourquoi lire_ville ne peut-elle plus signaler la collision si on lui donne d’abord profil.transform_keys { |cle| cle.to_s } ?",
            [
              "Les deux clés produisent la chaîne « ville » et l’une des valeurs remplace l’autre.",
              "to_s remplace systématiquement les valeurs des villes par nil.",
              "transform_keys supprime les entrées dont la valeur est une chaîne.",
            ],
            0,
            "Un Hash ne garde qu’une valeur par clé. Après conversion, la dernière écriture sous « ville » gagne. Vérifie la présence des deux formes tant que le profil d’origine permet de les distinguer.",
          ),
        ],
      ),
      ProfessionalModule(
        'Classes et invariants',
        'Les objets regroupent état et comportement. L’initialisation doit établir les invariants ; exposer des collections internes mutables peut permettre de les violer.',
        'class Depense\n  attr_reader :centimes\n  def initialize(centimes)\n    raise ArgumentError unless centimes.is_a?(Integer) && centimes > 0\n    @centimes = centimes\n  end\nend\nputs Depense.new(200).centimes\nbegin\n  Depense.new(0)\nrescue ArgumentError\n  puts "Refus"\nend',
        'Modélise dépense et catégorie avec invariants et méthodes d’intention.',
        'Un attr_accessor général peut autoriser des changements incompatibles avec la validation initiale.',
        documentTopics: [
          'ruby-manual-3865441eb6c765fae732',
          "https://docs.ruby-lang.org/en/3.4/Object.html#method-i-freeze",
        ],
        sections: [
          LessonSection(
            "Protéger le nom d’une catégorie après sa création",
            "À côté de Depense, crée une catégorie dont le nom doit rester non vide. Le programme vérifie le texte, en fait une copie avec dup et la rend non modifiable avec freeze. Quand la variable source est vidée, la catégorie garde le nom « Train ». Un nom d’une lettre, « A », suffit. Le constructeur refuse la chaîne vide. Enfin, l’appel à clear sur le nom lu dans l’objet lève FrozenError. Les deux refus interviennent à des moments différents de la vie de la catégorie.",
            code:
                "class Categorie\n  attr_reader :nom\n\n  def initialize(nom)\n    raise ArgumentError unless nom.is_a?(String) && !nom.empty?\n    @nom = nom.dup.freeze\n  end\nend\n\nsource = String.new(\"Train\")\ncategorie = Categorie.new(source)\nsource.clear\nputs categorie.nom\nputs Categorie.new(\"A\").nom\nbegin\n  Categorie.new(\"\")\nrescue ArgumentError\n  puts \"Nom vide\"\nend\nbegin\n  categorie.nom.clear\nrescue FrozenError\n  puts \"Nom protégé\"\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi initialiser @centimes après la validation ?',
            [
              'Pour retarder tous les calculs du programme',
              'Pour éviter de créer une classe',
              'Pour que toute instance construite respecte le contrat',
            ],
            2,
            'Le constructeur établit l’invariant avant de rendre l’objet utilisable. Une erreur de construction n’est pas une dépense de zéro.',
          ),
          QuizQuestion(
            "Avec @nom = nom.dup et attr_reader :nom, categorie.nom.clear réussit encore. Quelle opération a contourné la protection attendue ?",
            [
              "clear a appelé automatiquement une méthode nom=.",
              "dup a créé une copie de la catégorie entière.",
              "Le lecteur a rendu la chaîne interne et clear a modifié cette chaîne sur place.",
            ],
            2,
            "attr_reader autorise la lecture de l’objet contenu dans @nom. La copie isole le texte de départ. En gelant cette copie, tu empêches aussi une modification par une personne qui lit le nom.",
          ),
        ],
      ),
      ProfessionalModule(
        'Modules et composition',
        'Un module regroupe un espace de noms ou un comportement partagé. La composition de dépendances rend les effets remplaçables ; l’ordre de recherche des méthodes reste à comprendre.',
        'module Rapport\n  def self.total(centimes)\n    centimes.sum\n  end\nend\nputs Rapport.total([200, 400])\nputs Rapport.total([])',
        'Sépare calcul, présentation et dépôt avec dépendances injectées.',
        'Un mixin qui dépend implicitement de nombreuses variables d’instance crée un couplage caché.',
        documentTopics: [
          'ruby-manual-e2d14bff7e8d247f8aa4',
          'ruby-manual-3865441eb6c765fae732',
          "https://docs.ruby-lang.org/en/3.4/Proc.html#method-i-call",
        ],
        sections: [
          LessonSection(
            "Remplacer la source des dépenses sans toucher au calcul",
            "Conserve le module Rapport et remplace les deux puts de l’exemple. Chaque expression commençant par -> prépare une petite fonction, appelée ici source. Quand bilan exécute source.call, elle fournit les montants à Rapport.total. La première donne 450 centimes. Avec une source vide, le total vaut 0. La troisième simule un échec de lecture. L’appel à total n’a alors pas lieu et le message « Lecture impossible » signale qu’on ne dispose pas de bilan.",
            code:
                "def bilan(source)\n  montants = source.call\n  Rapport.total(montants)\nend\n\njour = -> { [150, 300] }\nrepos = -> { [] }\npanne = -> { raise IOError, \"Lecture impossible\" }\nputs bilan(jour)\nputs bilan(repos)\nbegin\n  puts bilan(panne)\nrescue IOError => erreur\n  puts erreur.message\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel appel utilise le namespace du module ?',
            [
              'Rapport.total([200, 400])',
              'new Rapport.total',
              'Rapport[total] sans méthode',
            ],
            0,
            'def self.total définit une méthode de l’objet module. Aucun include ni instance de Rapport n’est nécessaire pour cet appel.',
          ),
          QuizQuestion(
            "Après une modification, toute erreur de lecture est capturée dans la source, qui renvoie alors []. Quel problème apparaît sur le bilan du jour ?",
            [
              "Le calcul additionne deux fois les dépenses précédentes.",
              "Une panne donne le même total qu’une journée sans dépense.",
              "Rapport.total ne peut plus recevoir le tableau vide.",
            ],
            1,
            "La somme d’un tableau vide vaut 0. En laissant remonter IOError jusqu’au code qui présente le bilan, on peut annoncer l’indisponibilité des données et réserver le zéro à un total réellement calculé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Exceptions et fichiers',
        'Un bloc File.open ferme la ressource à sa sortie. Les captures ciblées doivent préserver la cause et ne pas transformer un fichier corrompu en résultat vide.',
        'require "tmpdir"\nDir.mktmpdir("atelier-") do |dossier|\n  chemin = File.join(dossier, "notes.txt")\n  File.write(chemin, "Carte\\n", encoding: "UTF-8")\n  File.open(chemin, "r:UTF-8") do |f|\n    f.each_line { |ligne| print ligne }\n  end\n  begin\n    File.read(File.join(dossier, "absent.txt"))\n  rescue Errno::ENOENT\n    puts "Absent"\n  end\nend',
        'Importe et exporte des dépenses en préservant le fichier précédent si la nouvelle écriture échoue.',
        'Capturer toutes les exceptions puis continuer peut laisser un résultat partiellement appliqué sans signalement.',
        documentTopics: [
          'ruby-manual-8015457d6474c96a906e',
          "https://docs.ruby-lang.org/en/3.4/IO.html#method-i-each_line",
          "https://docs.ruby-lang.org/en/3.4/Kernel.html#method-i-Integer",
        ],
        sections: [
          LessonSection(
            "Localiser la ligne fautive avant d’annoncer un total",
            "Essaie ce programme dans un fichier séparé. File.open confie le fichier au bloc et each_line lit un montant par ligne. with_index(1) commence la numérotation à 1. Le premier fichier contient 120 puis 80, soit 200 centimes. Le fichier vide ne fournit aucune ligne et donne 0. Dans le troisième essai, le texte « oups » ne se convertit pas en entier. L’exception fait sortir du bloc, le fichier se ferme et seul « Ligne 2 invalide » s’affiche pour cet essai. Les 120 premiers centimes ne deviennent pas un total incomplet.",
            code:
                "require \"tmpdir\"\n\ndef total_fichier(chemin)\n  somme = 0\n  File.open(chemin, \"r:UTF-8\") do |fichier|\n    fichier.each_line.with_index(1) do |ligne, numero|\n      n = Integer(ligne, 10, exception: false)\n      raise ArgumentError, \"Ligne #{numero} invalide\" unless n && n > 0\n      somme += n\n    end\n  end\n  somme\nend\n\nDir.mktmpdir do |dossier|\n  chemin = File.join(dossier, \"depenses.txt\")\n  [\"120\\n80\\n\", \"\", \"120\\noups\\n\"].each do |texte|\n    File.write(chemin, texte, encoding: \"UTF-8\")\n    begin\n      puts total_fichier(chemin)\n    rescue ArgumentError => erreur\n      puts erreur.message\n    end\n  end\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Un bloc File.open annule-t-il une écriture déjà faite quand une exception sort ?',
            [
              'Oui, toujours',
              'Non, il ferme l’accès sans restaurer l’ancien fichier',
              'Seulement si le nom finit par .txt',
            ],
            1,
            'La fermeture et la transaction sont deux garanties distinctes. Une sauvegarde fiable demande une politique de publication et de récupération.',
          ),
          QuizQuestion(
            "Le fichier contient uniquement un retour à la ligne. Pourquoi total_fichier annonce-t-il « Ligne 1 invalide » alors qu’un fichier de zéro octet donne 0 ?",
            [
              "each_line fournit une ligne sans montant, et Integer ne peut y lire aucun chiffre.",
              "File.open considère le retour à la ligne comme un chemin manquant.",
              "with_index(1) ajoute un montant fictif au début du fichier.",
            ],
            0,
            "Un fichier vide n’entraîne aucun tour de boucle. Un retour à la ligne seul fournit une chaîne à convertir. La conversion renvoie nil avec exception: false, puis la garde signale le numéro de la ligne.",
          ),
        ],
      ),
      ProfessionalModule(
        'JSON et frontières',
        'Parser JSON produit des structures Ruby, pas des objets métier validés. Les champs, unités et domaines doivent être vérifiés avant la construction du domaine. Une catégorie de dépense reçue par le dépôt complet doit être une String étiquetée UTF-8, valide pour cet encodage et limitée à 80 octets UTF-8 avant publication. valid_encoding? vérifie l’encodage actuel de la chaîne : une chaîne Latin-1 peut être valide sans être UTF-8, puis dépasser la borne après conversion. Un importateur qui connaît l’origine peut convertir explicitement avec encode(Encoding::UTF_8), puis vérifier la taille obtenue et toutes les autres règles. Le dépôt refuse les autres étiquettes au lieu de les convertir silencieusement.',
        'require "json"\ndef importer(texte)\n  donnees = JSON.parse(texte)\n  raise ArgumentError, "Liste attendue" unless donnees.is_a?(Array)\n  donnees.map do |ligne|\n    unless ligne.is_a?(Hash) && ligne.keys.sort == ["centimes"] &&\n        ligne["centimes"].is_a?(Integer) && ligne["centimes"] > 0\n      raise ArgumentError, "Depense invalide"\n    end\n    ligne["centimes"]\n  end\nend\np importer(\'[\u007b"centimes":200\u007d]\')\np importer("[]")\nbegin\n  importer(\'[\u007b"centimes":"200"\u007d]\')\nrescue ArgumentError\n  puts "Refus"\nend',
        'Produis un rapport d’import avec lignes acceptées et erreurs sans inventer de valeurs.',
        'Une conversion permissive peut transformer une entrée invalide en zéro et masquer le défaut.',
        documentTopics: [
          'ruby-manual-490ecd4300e5c22468b7',
          'https://docs.ruby-lang.org/en/3.4/String.html#method-i-valid_encoding-3F',
          'https://docs.ruby-lang.org/en/3.4/String.html#method-i-encode',
          'https://docs.ruby-lang.org/en/3.4/String.html#method-i-bytesize',
          "https://docs.ruby-lang.org/en/3.4/JSON/ParserError.html",
        ],
        sections: [
          LessonSection(
            'Étiquette, validité et taille après conversion',
            'Enregistrer ce programme distinct dans encodage.rb et lancer ruby encodage.rb avec Ruby 3.4. Les résultats attendus sont [true, false, 80], [true, true, 160], puis false. force_encoding modifie seulement l’étiquette, sans convertir les octets ; encode effectue une conversion depuis l’encodage source connu. Quarante é occupent 80 octets en UTF-8, quatre-vingts en occupent 160 : la borne porte sur bytesize après conversion, et non sur length ou la taille initiale. L’exemple JSON principal ne traite que centimes et conserve ses sorties [200], [] et Refus. Pour le dépôt complet, test_utf8_encoding_boundary_refuses_latin1_without_publication dans test_depenses.rb vérifie le refus Latin-1, les empreintes des révisions inchangées, la réouverture, 40 é acceptés et les octets C3 28 refusés sous étiquette UTF-8. Un parseur JSON ou une génération JSON réussie ne remplace pas ces gardes avant publication.',
            code:
                'latin1 = ("\\xE9".b * 80).force_encoding("ISO-8859-1")\np [latin1.valid_encoding?, latin1.encoding == Encoding::UTF_8, latin1.bytesize]\nutf8 = latin1.encode(Encoding::UTF_8)\np [utf8.valid_encoding?, utf8.encoding == Encoding::UTF_8, utf8.bytesize]\ninvalide = "\\xC3\\x28".b.force_encoding(Encoding::UTF_8)\np invalide.valid_encoding?',
          ),
          LessonSection(
            "Séparer un document illisible d’une dépense refusée",
            "Garde require et la méthode importer. Remplace les appels par ces quatre essais indépendants. Un montant de 250 donne [250] et le minimum accepté, 1 centime, donne [1]. Dans le troisième document, la deuxième dépense vaut 0. JSON.parse réussit, puis importer lève ArgumentError. La liste entière est refusée, même si la première dépense était valide. Dans le dernier document, il manque la fin du tableau. JSON::ParserError survient avant toute vérification des montants. Utilise le numéro du document pour retrouver l’entrée à corriger.",
            code:
                "documents = [\n  '[{\"centimes\":250}]',\n  '[{\"centimes\":1}]',\n  '[{\"centimes\":80},{\"centimes\":0}]',\n  '[{\"centimes\":80}'\n]\ndocuments.each_with_index do |texte, i|\n  begin\n    p importer(texte)\n  rescue JSON::ParserError\n    puts \"Document #{i + 1} illisible\"\n  rescue ArgumentError\n    puts \"Document #{i + 1} refusé\"\n  end\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi JSON.parse ne suffit-il pas à créer une dépense ?',
            [
              'JSON ignore toutes les erreurs syntaxiques',
              'JSON ne contient jamais de nombres',
              'Le parseur ne connaît pas les unités et invariants métier',
            ],
            2,
            'Le code vérifie ensuite forme, clés exactes, type Integer et montant positif. Aucun effet n’est appliqué avant que toute la liste soit validée.',
          ),
          QuizQuestion(
            "Le document [{\"centimes\":2.0}] est bien formé. Quel résultat produit ce lecteur avec les options par défaut de JSON.parse ?",
            [
              "[2], car toute partie décimale nulle disparaît au décodage.",
              "Un refus par ArgumentError, car 2.0 donne un Float et le lecteur exige un Integer.",
              "Une erreur JSON::ParserError, car le point est interdit dans un nombre JSON.",
            ],
            1,
            "Le texte 2.0 représente un nombre décimal valide en JSON. Ruby le lit ici comme un Float. Pour fournir deux centimes entiers à ce lecteur, il faut écrire 2.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et coûts',
        'Les tests isolent règles et dépendances. Les mesures doivent tenir compte des allocations et du volume ; une chaîne de transformations peut créer plusieurs collections.',
        'gem "minitest", "5.25.4"\nrequire "minitest/autorun"\ndef total(centimes)\n  unless centimes.all? { |n| n.is_a?(Integer) && n >= 0 }\n    raise ArgumentError\n  end\n  centimes.sum\nend\nclass TestTotal < Minitest::Test\n  def test_courant\n    assert_equal 600, total([200, 400])\n  end\n  def test_vide\n    assert_equal 0, total([])\n  end\n  def test_refus\n    assert_raises(ArgumentError) { total([-1]) }\n  end\nend',
        'Teste erreurs, Unicode et grands fichiers puis mesure une transformation avant et après modification.',
        'Une optimisation qui change l’ordre ou les erreurs du contrat n’est pas une substitution correcte.',
        documentTopics: [
          'ruby-manual-8015457d6474c96a906e',
          "https://docs.ruby-lang.org/en/3.4/Array.html#method-i-sum",
          "https://github.com/minitest/minitest/blob/v5.25.4/lib/minitest/assertions.rb#L418",
        ],
        sections: [
          LessonSection(
            "Tester la dernière dépense avant de comparer les durées",
            "Ajoute cette méthode dans TestTotal, avant le end de la classe. Le tableau de 1 000 montants de 2 centimes donne 2 000. Remplace seulement le dernier par 0, valeur admise par ce calcul, et vérifie 1 998. Remplace-le ensuite par le texte « 2 ». Le refus doit encore se produire après 999 éléments valides. Relance le fichier avec Minitest. Si tu compares deux versions de total, prépare les tableaux avant le chronométrage et garde les assertions en dehors de la durée mesurée.",
            code:
                "def test_derniere_depense\n  montants = Array.new(1_000, 2)\n  assert_equal 2_000, total(montants)\n  montants[-1] = 0\n  assert_equal 1_998, total(montants)\n  montants[-1] = \"2\"\n  assert_raises(ArgumentError) { total(montants) }\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que doit faire total([-1]) pour satisfaire test_refus ?',
            [
              'Lever ArgumentError',
              'Renvoyer zéro',
              'Renvoyer moins un sans diagnostic',
            ],
            0,
            'Le test décrit une politique de refus. Il échouerait si une optimisation remplaçait le refus par une valeur silencieuse.',
          ),
          QuizQuestion(
            "Une version optimisée vérifie uniquement le premier montant et appelle ensuite sum. Quelle entrée révèle que le type d’erreur prévu a changé ?",
            [
              "[2, 3], car les deux entiers sont différents.",
              "[2, 0], car le zéro annule la somme.",
              "[2, \"3\"], car sum tente d’ajouter une chaîne à l’entier au lieu du refus prévu.",
            ],
            2,
            "Le premier 2 passe la vérification. L’addition de la chaîne provoque ensuite TypeError. Le test attend précisément ArgumentError pour un montant de type incorrect, même à la fin du tableau.",
          ),
        ],
      ),
      ProfessionalModule(
        'Gems, CLI et livraison',
        'Bundler fixe les dépendances et leurs versions résolues. Une CLI distingue sortie utile, diagnostics et code de sortie pour être utilisable dans des scripts.',
        'bundle lock --local\nbundle check\nBUNDLE_FROZEN=true bundle exec ruby test_depenses.rb',
        'Livre l’outil avec aide, codes de sortie, jeu de démonstration et installation propre.',
        'Dépendre de gems installées globalement sans manifeste rend le projet difficile à reproduire.',
        documentTopics: [
          'ruby-manual-366580c39d01e98672dc',
          'ruby-manual-cb8fa1537a8004908772',
          'https://bundler.io/v2.6/man/gemfile.5.html#GEMSPEC',
          'https://bundler.io/v2.6/man/bundle-lock.1.html',
          'https://bundler.io/v2.6/man/bundle-config.1.html',
          'https://guides.rubygems.org/specification-reference/#add_dependency',
          "https://docs.ruby-lang.org/en/3.4/String.html#method-i-to_i",
          "https://docs.ruby-lang.org/en/3.4/Kernel.html#method-i-exit",
        ],
        sections: [
          LessonSection(
            'Déclarer les dépendances avant les commandes',
            'Dans cours-20261209-languages.zip, ouvrir evidence/course-finish-20261209/acceleration/languages/projects/ruby-depot-fix et travailler sur une copie. Ce dossier contient lib/depenses_durables.rb, bin/depenses, test_depenses.rb, README.md et les trois manifestes ci-dessous. Une gem est un paquet de code Ruby avec un nom, une version et des dépendances. Le Gemfile décrit l’environnement du projet : source des gems, gem locale via gemspec, et Minitest 5.25.4 pour les tests. gemspec charge le fichier .gemspec du dossier ; il n’invente ni cette description ni la bibliothèque.',
            code:
                '# Gemfile\nsource "https://rubygems.org"\n\ngemspec\ngem "minitest", "5.25.4"',
          ),
          LessonSection(
            'Distinguer la gemspec du verrou',
            'La gemspec décrit la gem livrée : fichiers, exécutable, version Ruby admise et dépendances nécessaires à l’exécution. Ici json 2.9.1 et optparse 0.6.0 sont des dépendances runtime ; Minitest est une dépendance du projet de test dans le Gemfile. Les dépendances exactes sont un choix de cet atelier ; une bibliothèque publiée peut choisir des intervalles compatibles après vérification. Construire une gem ne l’installe pas. Les champs de licence et de distribution doivent être renseignés avec les droits réels avant publication ; cet atelier ne demande aucun envoi sur RubyGems.org.',
            code:
                '# depenses-durables.gemspec\nGem::Specification.new do |spec|\n  spec.name = "depenses-durables"\n  spec.version = "0.4.0"\n  spec.summary = "Projet pedagogique de depenses, CLI et reprise locale"\n  spec.authors = ["CodeLibre"]\n  spec.required_ruby_version = ">= 3.4", "< 3.5"\n  spec.files = ["lib/depenses_durables.rb", "bin/depenses", "README.md"]\n  spec.bindir = "bin"\n  spec.executables = ["depenses"]\n  spec.require_paths = ["lib"]\n  spec.add_runtime_dependency "json", "2.9.1"\n  spec.add_runtime_dependency "optparse", "0.6.0"\nend',
          ),
          LessonSection(
            'Lire le verrou fourni et la version de Bundler',
            'Gemfile.lock enregistre la résolution : la gem PATH locale, les versions des gems, la plateforme et BUNDLED WITH. Le verrou fourni vise x64-mingw-ucrt et Bundler 2.6.9, avec Ruby 3.4 (la préparation historique visait 3.4.13). Relever ruby -v, bundle _2.6.9_ --version et la plateforme réellement utilisée ; ces métadonnées ne prouvent pas que les tests ont été lancés. Garder Gemfile, gemspec et lock ensemble. Sur une autre plateforme, réviser explicitement le verrou dans une copie d’auteur, relire le diff puis le fournir ; un consommateur en mode frozen doit échouer si le verrou doit changer. Le lock n’inclut pas le code des gems et n’est pas une preuve universelle de compatibilité ou d’identité binaire.',
            code:
                '# Gemfile.lock fourni\nPATH\n  remote: .\n  specs:\n    depenses-durables (0.4.0)\n      json (= 2.9.1)\n      optparse (= 0.6.0)\n\nGEM\n  remote: https://rubygems.org/\n  specs:\n    json (2.9.1)\n    minitest (5.25.4)\n    optparse (0.6.0)\n\nPLATFORMS\n  x64-mingw-ucrt\n\nDEPENDENCIES\n  depenses-durables!\n  minitest (= 5.25.4)\n\nBUNDLED WITH\n   2.6.9',
          ),
          LessonSection(
            'Créer le verrou puis le consommer sans installation globale',
            'Les commandes de l’exemple principal décrivent deux phases différentes. À la création, bundle lock --local résout le Gemfile depuis les caches déjà disponibles et écrit le verrou sans installer les gems ; il ne fonctionne pas sans manifeste et peut échouer si une gem ou sa variante de plateforme manque. Une fois le verrou relu et livré, le consommateur utilise BUNDLE_FROZEN=true et ne le régénère pas. Dans la procédure PowerShell suivante, partir d’un Ruby 3.4 privé avec Bundler 2.6.9 déjà disponible et d’un cache vendor/cache préparé avec les .gem exacts, compatibles et vérifiés. Le ZIP de sources ne fournit pas ce cache : si ce préalable manque, consigner la limite et arrêter. GEM_HOME, GEM_PATH et BUNDLE_PATH visent la copie d’atelier ; bundle install --local peuple seulement vendor/bundle et n’accède pas au réseau. bundle check vérifie la présence des dépendances ; bundle exec active la résolution verrouillée avant les tests et la CLI. Ouvrir un terminal consacré à l’atelier pour que ces variables restent propres à cette session.',
            code:
                '# PowerShell, dans une copie de ruby-depot-fix, avec Ruby prive deja disponible.\n\$ErrorActionPreference = \'Stop\'\nNew-Item -ItemType Directory -Force .gems, .bundle-user, .bundle, vendor/bundle | Out-Null\n\$env:GEM_HOME = (Join-Path \$PWD \'.gems\')\n\$env:GEM_PATH = \$env:GEM_HOME\n\$env:BUNDLE_GEMFILE = (Join-Path \$PWD \'Gemfile\')\n\$env:BUNDLE_USER_HOME = (Join-Path \$PWD \'.bundle-user\')\n\$env:BUNDLE_APP_CONFIG = (Join-Path \$PWD \'.bundle\')\n\$env:BUNDLE_PATH = (Join-Path \$PWD \'vendor/bundle\')\n\$env:BUNDLE_DISABLE_SHARED_GEMS = \'true\'\n\$env:BUNDLE_DISABLE_VERSION_CHECK = \'true\'\n\$env:BUNDLE_PLUGINS = \'false\'\n\$env:BUNDLE_VERSION = \'2.6.9\'\n\$env:BUNDLE_FROZEN = \'true\'\nif (-not (Test-Path -LiteralPath Gemfile.lock)) { throw \'Verrou fourni requis\' }\n\$lockBefore = (Get-FileHash -Algorithm SHA256 Gemfile.lock).Hash\nruby -v\nif (\$LASTEXITCODE -ne 0) { throw \'Ruby indisponible\' }\nruby -S bundle _2.6.9_ --version\nif (\$LASTEXITCODE -ne 0) { throw \'Bundler 2.6.9 preinstalle requis\' }\n# Precondition : vendor/cache contient deja les .gem exacts, compatibles et verifies.\n# Cette installation reste dans vendor/bundle ; --local interdit la recherche reseau.\nruby -S bundle _2.6.9_ install --local\nif (\$LASTEXITCODE -ne 0) { throw \'Cache local incomplet ou plateforme incompatible\' }\nruby -S bundle _2.6.9_ check\nif (\$LASTEXITCODE -ne 0) { throw \'Dependances absentes\' }\nruby -S bundle _2.6.9_ exec ruby test_depenses.rb\nif (\$LASTEXITCODE -ne 0) { throw \'Tests refuses\' }\nruby -S bundle _2.6.9_ exec ruby bin/depenses --help\nif (\$LASTEXITCODE -ne 0) { throw \'Aide CLI refusee\' }\nif ((Get-FileHash -Algorithm SHA256 Gemfile.lock).Hash -ne \$lockBefore) { throw \'Verrou modifie\' }',
          ),
          LessonSection(
            "Vérifier les arguments et le code de sortie d’une petite commande",
            "Enregistre cette commande autonome dans montant.rb. ARGV contient les arguments tapés après le nom du script. Lance ruby montant.rb 250, puis ruby montant.rb 1. Tu dois lire 250 puis 1, le plus petit montant admis. Avec ruby montant.rb 12x, la conversion échoue. La commande écrit son mode d’emploi sur la sortie d’erreur et quitte avec le code 2. Lis \$LASTEXITCODE juste après chaque essai dans PowerShell. Avec --help seul, l’aide est demandée volontairement et la commande réussit avec le code 0.",
            code:
                "aide = \"Usage : ruby montant.rb CENTIMES\"\nif ARGV == [\"--help\"]\n  puts aide\n  exit 0\nend\n\nn = Integer(ARGV.first, 10, exception: false) if ARGV.size == 1\nunless n && n.positive?\n  warn aide\n  exit 2\nend\nputs n",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel canal doit contenir un diagnostic de CLI destiné à un script ?',
            [
              'Uniquement la sortie des données utiles',
              'stderr, accompagné d’un code d’échec pertinent',
              'Le fichier Gemfile à la place du message',
            ],
            1,
            'La CLI sépare stdout utile, stderr diagnostic et code de sortie. Le verrou de dépendances ne remplace pas ce contrat d’interface.',
          ),
          QuizQuestion(
            "La commande accepte par erreur 12x comme un montant de 12 après le remplacement de Integer par ARGV.first.to_i. Quelle est la cause ?",
            [
              "to_i peut s’arrêter au premier caractère non numérique après avoir lu 12.",
              "ARGV supprime par défaut les lettres placées après un chiffre.",
              "positive? transforme la chaîne 12x en entier.",
            ],
            0,
            "to_i accepte le début numérique de cette chaîne. Integer avec la base 10 et exception: false renvoie nil pour 12x, ce qui permet de refuser la saisie avant d’afficher un montant.",
          ),
        ],
      ),
    ],
  ),
  'kotlin': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Kotlin/JVM, JDK 21, version du compilateur consignée. Chaque exemple complet remplace Atelier.kt : '
        'kotlinc Atelier.kt -jvm-target 21 -include-runtime -d atelier.jar puis java -jar atelier.jar après réussite. '
        'Pour coroutines et Flow, kotlinx.coroutines est une bibliothèque extérieure : compiler avec -classpath '
        'vers son JAR puis lancer avec les deux JAR dans le classpath (séparateur ; sous Windows, : sous Unix), classe AtelierKt. '
        'Consigner sa version exacte ; les premiers pas présentent également la configuration du projet Gradle.',
    reference: 'https://kotlinlang.org/docs/home.html',
    project: 'Gestionnaire de catalogue Kotlin',
    requirements: [
      'Définir modèle, nullabilité et règles de domaine explicites.',
      'Transformer des collections sans mutation accidentelle.',
      'Gérer fichiers, erreurs et concurrence structurée.',
      'Livrer tests, build et documentation de l’environnement.',
    ],
    modules: [
      ProfessionalModule(
        'Valeurs et expressions Kotlin',
        'val interdit la réaffectation d’une référence mais pas forcément la mutation de l’objet. if et when sont des expressions utiles pour rendre les décisions explicites.',
        'fun main() {\n    val prix = 1200\n    val quantite = 2\n    val total = if (quantite > 0) prix * quantite else 0\n    println(total)\n}',
        'Écris calculs et classification avec bornes et branches justifiées.',
        'Une collection mutable reste modifiable même si sa référence est déclarée val.',
        documentTopics: [
          'kotlin-manual-0d2f352c748538ef381a',
          "kotlin-manual-022f4cffc8e33f6f0301",
          "kotlin-manual-fd2defde533d54d874f5",
        ],
        sections: [
          LessonSection(
            "Lire la première branche qui convient au panier",
            "Dans le premier exemple, 2 articles à 1 200 centimes coûtent 2 400 centimes. Avec −1 comme avec 0, la branche else donne 0. Le vendeur veut maintenant distinguer un panier vide d’une saisie refusée et limiter la commande à 10 unités. Remplace le corps de main par cette variante. Lis les conditions de haut en bas et arrête-toi à la première vraie. Pour 2, seule la dernière branche convient. Pour 0, on affiche « Vide ». Pour 10, le prix atteint 12 000 centimes. Pour 11 ou −1, le premier test interrompt le choix avant la multiplication. Chaque branche fournit un texte à message.",
            code:
                "val prix = 1200\nfor (quantite in listOf(2, 0, 10, 11, -1)) {\n    val message = when {\n        quantite < 0 || quantite > 10 -> \"Refus\"\n        quantite == 0 -> \"Vide\"\n        else -> \"\${prix * quantite} centimes\"\n    }\n    println(message)\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que protège val achats quand achats est une MutableList ?',
            [
              'L’immuabilité profonde de tous les éléments',
              'L’interdiction d’appeler add',
              'La liaison du nom à la même liste',
            ],
            2,
            'val interdit la réaffectation. L’interface MutableList conserve ses opérations de modification du contenu.',
          ),
          QuizQuestion(
            "Un tarif donne la gratuité à partir de 5 billets. Le when teste d’abord n > 0 pour facturer, puis n >= 5 pour offrir. Pourquoi 6 billets sont-ils facturés ?",
            [
              "Le premier test réussit déjà pour 6 et la branche de gratuité est ignorée",
              "Le test n >= 5 accepte seulement 5",
              "Le when additionne les prix produits par les deux branches",
            ],
            0,
            "Avec 6, les deux conditions sont vraies. Place la condition la plus précise avant n > 0. Vérifie ensuite 4 billets payants et 5 gratuits.",
          ),
        ],
      ),
      ProfessionalModule(
        'Nullabilité et conversions',
        'Un type nullable exige de traiter l’absence. L’appel sûr et Elvis expriment un repli ; une conversion peut échouer et doit garder cette information.',
        'fun main() {\n    val saisies: List<String?> = listOf(null, "dragon", "0", "12")\n    for (texte in saisies) {\n        if (texte == null) { println("Absent"); continue }\n        val quantite = texte.toIntOrNull()\n        if (quantite == null) println("Invalide") else println(quantite)\n    }\n}',
        'Modélise saisie absente, invalide et quantité zéro sans les confondre.',
        'Utiliser un défaut zéro pour une conversion ratée peut masquer une erreur de saisie.',
        documentTopics: [
          'kotlin-manual-08dfb13222c0e4f598e4',
          'kotlin-manual-58d65c40ed12986e9bfb',
          "https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.text/to-int-or-null.html",
        ],
        sections: [
          LessonSection(
            "Trois contrôles pour un champ de quantité",
            "Ajoute cette fonction avant main et appelle-la pour chaque saisie. D’abord, null signifie que le champ manque. Ensuite, toIntOrNull essaie de lire un Int. Si le résultat est null, le côté droit de ?: quitte la fonction. Le texte « 2x » et le nombre 2 147 483 648 écrit sans espaces échouent à cette étape, l’un à cause de la lettre, l’autre parce qu’il dépasse Int.MAX_VALUE. Enfin, pour un bac de capacité 12, on vérifie les bornes. « -1 » donne bien un entier, puis un refus. « 0 », « 7 » et « 12 » passent, « 13 » dépasse la capacité.",
            code:
                "fun verifier(texte: String?): String {\n    if (texte == null) return \"Absent\"\n    val n = texte.toIntOrNull() ?: return \"Entier invalide\"\n    if (n < 0 || n > 12) return \"Hors capacité\"\n    return \"Accepté : \$n\"\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quelles situations le programme distingue-t-il ?',
            [
              'Absence, conversion invalide et entier zéro',
              'Seulement vrai et faux',
              'Toutes les erreurs deviennent zéro',
            ],
            0,
            'La première garde traite null ; la conversion nullable traite le format. Zéro peut ensuite rester un entier valide sans masquer un échec.',
          ),
          QuizQuestion(
            "Un formulaire doit préserver la différence entre champ manquant, faute de frappe et zéro saisi. La ligne val n = texte?.toIntOrNull() ?: 0 enregistre 0 pour « 2O » avec la lettre O. Que corriger ?",
            [
              "Refuser tous les zéros après la conversion",
              "Remplacer 0 par 1 comme valeur de secours",
              "Traiter d’abord le texte absent, puis le résultat null de la conversion avant d’accepter un nombre",
            ],
            2,
            "Le repli 0 fait perdre l’origine de la valeur. En contrôlant chaque étape, « 2O » garde son diagnostic de format et « 0 » conserve sa valeur.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions et lambdas',
        'Les paramètres nommés et par défaut clarifient les appels. Une lambda peut capturer un état ; ses effets doivent rester visibles dans le contrat.',
        'fun total(prix: Int, quantite: Int = 1): Int {\n    require(prix >= 0 && quantite >= 0)\n    return Math.multiplyExact(prix, quantite)\n}\nfun main() {\n    println(total(prix = 1200, quantite = 2))\n    println(listOf(0, 1, 2).map { n -> total(4, n) })\n}',
        'Crée des fonctions de transformation et compare fonctions pures et callbacks avec effets.',
        'Une extension n’ajoute pas une méthode virtuelle au type receveur.',
        documentTopics: [
          'kotlin-manual-f96c3cd7e7fb746cc68f',
          'kotlin-manual-34f0ffe3d617cbc9b85e',
          "kotlin-manual-bbd3a71bee8b02eabafa",
          "kotlin-manual-b08ec85231d3409eb9da",
          "https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/require.html",
        ],
        sections: [
          LessonSection(
            "Suivre une lambda et son compteur",
            "Garde total et remplace le corps de main. total(prix = 4) utilise la quantité par défaut de 1 et renvoie 4. Dans map, chaque n remplace explicitement cette quantité. Pour 0, 1 et 2, les produits sont 0, 4 et 8. La dernière expression de la lambda fournit chaque valeur de la liste. La variable appels vient de l’extérieur et passe de 0 à 3 au premier parcours, puis de 3 à 6 au second. Sur une liste vide, elle ne change pas. Si tu remplaces 1 par −1, require interrompt le premier parcours au deuxième élément. Le compteur vaut alors 2 car il augmente avant l’appel qui échoue.",
            code:
                "println(total(prix = 4))\nvar appels = 0\nval calculer: (Int) -> Int = { n ->\n    appels++\n    total(prix = 4, quantite = n)\n}\nval quantites = listOf(0, 1, 2)\nprintln(quantites.map(calculer))\nprintln(quantites.map(calculer))\nprintln(appels)",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que fait Math.multiplyExact si le produit dépasse Int ?',
            [
              'Il agrandit automatiquement le type',
              'Il lève ArithmeticException',
              'Il remplace le résultat par null',
            ],
            1,
            'La garde de signe et le contrôle de capacité sont distincts. Une multiplication entière ordinaire peut déborder sans ce contrôle.',
          ),
          QuizQuestion(
            "Un indicateur doit compter uniquement les calculs réussis. Sur les quantités 2 puis −3, il indique 2 au moment du refus. Où déplacer l’incrément tout en gardant le prix comme résultat de la lambda ?",
            [
              "Après avoir enregistré le retour de total dans une variable, puis terminer la lambda par cette variable",
              "Avant total, en initialisant le compteur à 1",
              "Après tout le map, en ajoutant la taille de la liste d’entrée",
            ],
            0,
            "Le calcul pour 2 aboutit et autorise un incrément. Celui pour −3 lève une exception avant l’incrément. La dernière expression reste le prix attendu par map.",
          ),
        ],
      ),
      ProfessionalModule(
        'Classes, data classes et identité',
        'Une data class génère une égalité fondée sur ses propriétés de constructeur. copy est une copie superficielle ; les propriétés mutables imbriquées peuvent rester partagées.',
        'data class Article(val id: String, val stock: Int) {\n    init { require(id.isNotBlank() && stock >= 0) }\n}\nfun main() {\n    val article = Article("clavier", 1)\n    val nouveau = article.copy(stock = article.stock - 1)\n    println(article.stock)\n    println(nouveau.stock)\n    try { nouveau.copy(stock = -1) }\n    catch (e: IllegalArgumentException) { println("Refus") }\n}',
        'Modélise article et mouvement avec invariants et copies contrôlées.',
        'Copier une data class ne duplique pas automatiquement les collections ou objets qu’elle contient.',
        documentTopics: [
          'kotlin-manual-7d0899b6ea56b17683f7',
          'kotlin-manual-1a271a46a83244730d2a',
          "kotlin-manual-a01a6b4467a01552ff03",
          "https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.collections/to-mutable-list.html",
        ],
        sections: [
          LessonSection(
            "Repérer ce qui reste partagé après copy",
            "Dans main, après la création de article, ajoute cet essai. La fiche de départ a 1 note. La copie partagee reçoit la même liste. La copie separee reçoit une nouvelle liste remplie avec la note initiale. Avant l’ajout, les deux copies ont le même contenu. Après l’ajout de « prêt », les tailles attendues sont 2, 2 et 1. Les textes des notes sont immuables, une nouvelle liste suffit ici. Pour le stock, article.copy(stock = 0) crée bien une nouvelle valeur. Essaie ensuite −1 dans le bloc try de l’exemple. Le constructeur refuse la copie et l’article de départ garde son unité.",
            code:
                "data class Fiche(val objet: Article, val notes: MutableList<String>)\nval fiche = Fiche(article, mutableListOf(\"entrée\"))\nval partagee = fiche.copy()\nval separee = fiche.copy(notes = fiche.notes.toMutableList())\nprintln(fiche.notes === partagee.notes)\npartagee.notes.add(\"prêt\")\nprintln(listOf(fiche.notes.size, partagee.notes.size, separee.notes.size))",
          ),
        ],
        questions: [
          QuizQuestion(
            'copy(stock = -1) contourne-t-il init ?',
            [
              'Oui, copy écrit directement le champ',
              'Oui, car stock est val',
              'Non, la nouvelle construction vérifie encore init',
            ],
            2,
            'copy crée une autre instance via le constructeur. Le contrat stock >= 0 doit donc être respecté pour la copie aussi.',
          ),
          QuizQuestion(
            "Deux copies d’une fiche affichent chacune [entrée]. Quel test permet de prévoir si ajouter une note dans la première modifiera aussi la liste de la seconde ?",
            ["a.notes.size == b.notes.size", "a.notes === b.notes", "a == b"],
            1,
            "Avec les listes ordinaires de cet atelier, === indique si les deux propriétés désignent la même instance. Deux listes distinctes peuvent avoir la même taille et les mêmes éléments.",
          ),
        ],
      ),
      ProfessionalModule(
        'Collections et séquences',
        'List en lecture seule n’est pas une garantie d’immuabilité profonde. Les séquences évaluent paresseusement ; le choix dépend du volume et du nombre d’opérations.',
        'data class Article(val id: String, val stock: Int)\nfun main() {\n    val articles = listOf(Article("clavier", 1), Article("souris", 0))\n    val noms = articles.asSequence()\n        .filter { it.stock > 0 }.map { it.id }.toList()\n    println(noms)\n}',
        'Implémente filtrage et regroupement puis mesure liste et séquence sur des volumes variés.',
        'Une référence de lecture seule peut refléter des mutations faites via une autre référence.',
        documentTopics: [
          'kotlin-manual-0d2f352c748538ef381a',
          'kotlin-manual-8303a356bfa2809c006c',
          "kotlin-manual-6e2ced3d11b6143031f6",
          "https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.sequences/take.html",
          "https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.collections/each-count.html",
        ],
        sections: [
          LessonSection(
            "Compter les articles examinés avant de comparer les durées",
            "Conserve la classe Article et remplace le corps de main. Le filtre lit A, dont le stock est nul, puis B et C qui conviennent. La demande de 2 noms est satisfaite. D reste à lire et le compteur vaut 3. Retire asSequence() et recommence avec le compteur à 0. Le filtre de la liste parcourt les 4 articles avant que take limite le résultat à B et C. Avec la séquence, take(0) donne une liste vide sans appeler le filtre. Une limite de −1 provoque IllegalArgumentException. Cette trace mesure les visites. Pour comparer les durées, retire le compteur et garde les mêmes entrées et les mêmes résultats attendus.",
            code:
                "val articles = listOf(Article(\"A\", 0), Article(\"B\", 2),\n    Article(\"C\", 1), Article(\"D\", 4))\nvar visites = 0\nval noms = articles.asSequence()\n    .filter { visites++; it.stock > 0 }\n    .map { it.id }\n    .take(2).toList()\nprintln(noms)\nprintln(visites)",
          ),
          LessonSection(
            "Distinguer le nombre de références du nombre d’unités",
            "Avec les mêmes articles, classe chaque ligne selon la condition stock > 0. eachCount augmente le compteur du groupe de 1 par article. Tu dois trouver 3 références disponibles et 1 épuisée. Le stock des références disponibles totalise pourtant 2 + 1 + 4 = 7 unités. Si tous les stocks valent 0, la clé true manque et le repli affiche 0.",
            code:
                "val parEtat = articles.groupingBy { it.stock > 0 }.eachCount()\nprintln(parEtat[true] ?: 0)\nprintln(parEtat[false] ?: 0)",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quand la chaîne de séquence est-elle exécutée ?',
            [
              'Lors de toList()',
              'Au seul appel asSequence()',
              'Lors de la déclaration data class',
            ],
            0,
            'Les opérations de séquence sont paresseuses. L’opération terminale demande les éléments et les rassemble.',
          ),
          QuizQuestion(
            "Sur les stocks [0, 5, 3], le tableau de bord indique 2 unités en rayon après un regroupement par disponibilité avec eachCount(). Comment expliquer l’écart avec les 8 unités comptées à la main ?",
            [
              "Une séquence s’arrête toujours à la deuxième ligne",
              "Le stock nul annule automatiquement les autres stocks",
              "Le calcul compte les références disponibles. Il faut additionner leurs quantités pour obtenir les unités",
            ],
            2,
            "Chaque ligne ajoute 1 au groupe qui lui correspond. Le groupe true reçoit donc 2 lignes, dont les quantités valent 5 et 3. Leur somme donne bien 8.",
          ),
        ],
      ),
      ProfessionalModule(
        'Génériques et types fermés',
        'Un paramètre de type T permet de réutiliser un contenant pour plusieurs types, comme List<String>. Par défaut, un type générique est invariant. out T décrit un producteur et in T un consommateur ; la projection au point d’usage et l’effacement JVM seront approfondis séparément. sealed limite les sous-types directs au module et au paquet autorisés. when sur cette hiérarchie peut être exhaustif sans else ; un nouveau cas oblige alors à réexaminer le code. Ici les deux résultats produisent pret et Refus: stock.',
        'sealed interface Resultat\ndata class Succes(val id: String) : Resultat\ndata class Refus(val raison: String) : Resultat\nfun decrire(resultat: Resultat): String = when (resultat) {\n    is Succes -> resultat.id\n    is Refus -> "Refus: " + resultat.raison\n}\nfun main() {\n    println(decrire(Succes("pret")))\n    println(decrire(Refus("stock")))\n}',
        'Modélise les résultats de réservation et rends chaque cas explicite dans when.',
        'Un cast forcé remplace une preuve de type par une erreur possible à l’exécution.',
        documentTopics: [
          'kotlin-manual-3c836c535d20b1f38675',
          'kotlin-manual-632d201a605fff0de828',
        ],
        sections: [
          LessonSection(
            "Acheminer une réservation jusqu’au bon message",
            "Ajoute ces déclarations avant main en conservant Resultat, Succes, Refus et decrire. Fixe le stock à 3, puis appelle decrire(reserver(3, 2)). La demande passe les deux premiers tests et crée Succes avec l’identifiant P2. La quantité 3 passe aussi, car le test utilise >. Pour 4, attends « Refus: stock ». Pour 0, le premier test indique « Refus: quantité ». Cette fonction décide seulement si une demande isolée est recevable. Elle ne débite aucune unité.",
            code:
                "fun reserver(stock: Int, n: Int): Resultat = when {\n    n <= 0 -> Refus(\"quantité\")\n    n > stock -> Refus(\"stock\")\n    else -> Succes(\"P\$n\")\n}\n\nclass Recu<out T>(val contenu: T)",
          ),
          LessonSection(
            "Lire plusieurs types de reçus avec le même code",
            "Place ces lignes dans main. Recu<Succes> fournit toujours un Succes, donc aussi un Resultat. Le mot out autorise cette lecture plus générale. Le second reçu contient un refus. Les deux lectures aboutissent à decrire, qui inspecte le cas réel avant d’accéder à id ou à raison. Si tu pouvais écrire un Refus dans le premier reçu par le nom lecture, le code qui attend un Succes ne pourrait plus s’y fier.",
            code:
                "val confirme = Recu(Succes(\"P2\"))\nval lecture: Recu<Resultat> = confirme\nval autre = Recu(reserver(3, 4))\nprintln(decrire(lecture.contenu))\nprintln(decrire(autre.contenu))",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi when ne demande-t-il pas else ici ?',
            [
              'Toutes les interfaces l’interdisent',
              'Les cas Succes et Refus couvrent les sous-types sealed connus',
              'Le compilateur suppose que resultat est toujours Succes',
            ],
            1,
            'La hiérarchie fermée permet le contrôle d’exhaustivité. Ajouter un sous-type oblige à reconsidérer les branches.',
          ),
          QuizQuestion(
            "Après avoir remplacé val contenu par var contenu dans Recu<out T>, le compilateur signale une utilisation interdite de T. Pourquoi ce changement pose-t-il problème ?",
            [
              "La propriété autorise désormais une écriture qui reçoit un T, incompatible avec le rôle de producteur déclaré par out",
              "Un type générique ne peut contenir qu’un entier",
              "Un résultat sealed exige que toutes les propriétés soient privées",
            ],
            0,
            "Une propriété var publique ajoute une opération d’écriture. Garde val pour une lecture élargie ou retire out pour une boîte modifiable dont le type reste fixé.",
          ),
        ],
      ),
      ProfessionalModule(
        'Erreurs et ressources',
        'use ferme les ressources compatibles. Les exceptions et résultats métier demandent une politique cohérente ; une capture générale peut masquer des défauts de programmation.',
        'import java.nio.charset.StandardCharsets\nimport java.nio.file.Files\nfun main() {\n    val chemin = Files.createTempFile("atelier-", ".txt")\n    try {\n        Files.writeString(chemin, "Carte", StandardCharsets.UTF_8)\n        Files.newBufferedReader(chemin, StandardCharsets.UTF_8).use { lecteur ->\n            lecteur.lineSequence().forEach { ligne -> println(ligne) }\n        }\n    } finally { Files.deleteIfExists(chemin) }\n}',
        'Importe un catalogue avec erreurs de fichier, format et domaine clairement séparées.',
        'Consommer une séquence de lignes après la fermeture du lecteur utilise une ressource déjà fermée.',
        documentTopics: [
          'java-learn-e5f3d77f1edffc6f5bc2',
          "https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.io/use.html",
          "https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.io/line-sequence.html",
        ],
        sections: [
          LessonSection(
            "Refuser une ligne sans publier un demi-catalogue",
            "Dans le try de l’exemple, remplace le contenu « Carte » par \"2\\n0\\n5\" et remplace la lecture par ce bloc. La liste provisoire grandit de 0 à 3 éléments. L’indice commence à 0, donc on ajoute 1 pour parler de la ligne 1. Une quantité de 0 reste valable. Si la troisième ligne devient « cinq », on signale son format. Si elle devient « -5 », la conversion réussit et require refuse la quantité. Dans les deux cas, use ferme le lecteur et le println après le bloc n’affiche aucune liste partielle. Si le chemin manque, l’ouverture échoue avant la première conversion. Laisse remonter cette erreur de fichier.",
            code:
                "val catalogue = Files.newBufferedReader(chemin, StandardCharsets.UTF_8).use { lecteur ->\n    val valeurs = mutableListOf<Int>()\n    lecteur.lineSequence().forEachIndexed { i, ligne ->\n        val n = ligne.toIntOrNull()\n            ?: throw IllegalArgumentException(\"Format ligne \${i + 1}\")\n        require(n >= 0) { \"Quantité ligne \${i + 1}\" }\n        valeurs.add(n)\n    }\n    valeurs.toList()\n}\nprintln(catalogue)",
          ),
        ],
        questions: [
          QuizQuestion(
            'Où doit-on consommer lineSequence dans ce modèle ?',
            [
              'Après finally',
              'Après que use a rendu le lecteur',
              'À l’intérieur de use, pendant son ouverture',
            ],
            2,
            'La séquence est paresseuse et dépend du lecteur. use ferme celui-ci à sa sortie ; on recueille les données avant si elles doivent survivre.',
          ),
          QuizQuestion(
            "Le catalogue contient déjà [8]. Pendant l’import de 4, 2, puis X, les deux premières valeurs sont ajoutées directement au catalogue. Après le refus il contient [8, 4, 2]. Comment conserver [8] en cas d’échec ?",
            [
              "Fermer une seconde fois le lecteur pour annuler les ajouts",
              "Recueillir les lignes dans une liste locale et remplacer le catalogue seulement après le succès de use",
              "Vider le catalogue juste avant de lire la première ligne",
            ],
            1,
            "La fermeture du lecteur libère la ressource. Les écritures déjà faites dans une autre liste restent visibles. En différant le remplacement, une erreur à la troisième ligne laisse l’ancienne liste intacte.",
          ),
        ],
      ),
      ProfessionalModule(
        'Coroutines et annulation',
        'Une coroutine appartient à une portée qui coordonne sa durée de vie. L’annulation est coopérative ; le dispatcher choisit le contexte d’exécution selon la nature du travail.',
        'import kotlinx.coroutines.async\nimport kotlinx.coroutines.coroutineScope\nimport kotlinx.coroutines.delay\nimport kotlinx.coroutines.runBlocking\nsuspend fun charger(n: Int): Int { delay(10); return n }\nsuspend fun total(): Int = coroutineScope {\n    val a = async { charger(2) }\n    val b = async { charger(3) }\n    a.await() + b.await()\n}\nfun main() = runBlocking { println(total()) }',
        'Construis deux lectures indépendantes avec délai, annulation et traitement d’échec.',
        'Une portée globale détache le travail du propriétaire qui devrait pouvoir l’annuler.',
        documentTopics: [
          'kotlin-manual-d9459fe58529c4919bcb',
          'kotlin-manual-b2b8cbe3f566f98dae01',
          'kotlin-manual-a98827dae83a4102828b',
          "kotlin-manual-e3264509615016a6650c",
          "https://kotlinlang.org/api/kotlinx.coroutines/kotlinx-coroutines-core/kotlinx.coroutines/with-timeout-or-null.html",
        ],
        sections: [
          LessonSection(
            "Séparer le total zéro, le délai expiré et l’échec",
            "Conserve charger et les imports de l’exemple. Ajoute cette fonction avant main. Les deux async démarrent les lectures avant la première attente. Pour additionner(2, 3), les deux await fournissent 2 et 3 et le résultat vaut 5. Les deux délais de 10 ms peuvent se chevaucher. L’heure de fin dépend aussi de la planification des tâches. Avec 0 et 0, le total 0 est un succès. Avec 2 et −1, require échoue dans le second enfant. La portée annule l’autre enfant s’il travaille encore, puis transmet l’exception à l’appelant. Aucun total partiel ne revient.",
            code:
                "suspend fun additionner(x: Int, y: Int): Int = coroutineScope {\n    val a = async { require(x >= 0); charger(x) }\n    val b = async { require(y >= 0); charger(y) }\n    a.await() + b.await()\n}",
          ),
          LessonSection(
            "Essayer une limite sans dépendre de la vitesse de la machine",
            "Ajoute import kotlinx.coroutines.withTimeoutOrNull puis place ces appels dans le bloc runBlocking de main. Une limite de 0 ms empêche le démarrage du bloc et donne null. Le message « Délai expiré » garde cette issue distincte du total 0. Pour observer une annulation en cours de travail, utilise ensuite un délai positif et note si la lecture avait commencé. delay réagit à l’annulation lorsqu’il est en attente. Le catch ciblé laisse passer une éventuelle annulation demandée par le parent.",
            code:
                "println(additionner(2, 3))\nprintln(additionner(0, 0))\nval resultat = withTimeoutOrNull(0L) { additionner(2, 3) }\nprintln(resultat ?: \"Délai expiré\")\ntry { println(additionner(2, -1)) }\ncatch (e: IllegalArgumentException) { println(\"Quantité refusée\") }",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que garantit coroutineScope avant de terminer ?',
            [
              'L’attente de ses enfants, avec propagation de leur durée de vie',
              'Un nouveau thread pour chaque suspend',
              'L’impossibilité de toute exception',
            ],
            0,
            'La structure relie les enfants au scope. suspend permet de suspendre ; il ne choisit pas seul le parallélisme ni le traitement de toutes les erreurs.',
          ),
          QuizQuestion(
            "Deux lectures indépendantes attendent chacune 50 ms. Le journal montre que la deuxième démarre seulement après le résultat de la première. Le code exécute async { lireA() }.await() avant de créer la tâche B. Quel changement permet le chevauchement ?",
            [
              "Doubler le délai des deux lectures",
              "Déclarer lireA avec suspend et conserver la même attente immédiate",
              "Créer les deux tâches async dans la même portée, puis attendre leurs résultats",
            ],
            2,
            "Le premier await suspend la suite du code qui devait créer B. En lançant A et B avant les attentes, la portée peut progresser sur B pendant que A attend, sans garantir une durée exacte.",
          ),
        ],
      ),
      ProfessionalModule(
        'Flow et tests',
        'Flow décrit des valeurs produites dans le temps. Un flow froid recommence son corps pour chaque collecte ; map transforme, collect consomme et toList rassemble. Un opérateur intermédiaire seul ne démarre pas le producteur. StateFlow et SharedFlow partagent au contraire un flux vivant selon un propriétaire et une stratégie qu’il faut définir. Les tests avec kotlinx-coroutines-test contrôlent le temps virtuel ; ce petit exemple sans délai utilise seulement core. Les deux collectes doivent produire [2, 6] et le compteur doit valoir 2.',
        'import kotlinx.coroutines.flow.flow\nimport kotlinx.coroutines.flow.map\nimport kotlinx.coroutines.flow.toList\nimport kotlinx.coroutines.runBlocking\nfun main() = runBlocking {\n    var demarrages = 0\n    val source = flow {\n        demarrages++\n        emit(1)\n        emit(3)\n    }\n    val doubles = source.map { it * 2 }\n    println(doubles.toList())\n    println(doubles.toList())\n    println(demarrages)\n}',
        'Teste changement d’abonnement, erreur et annulation sans attendre réellement de longues durées.',
        'Partager un flux change sa durée de vie et peut garder une ressource active sans collecteur attendu.',
        documentTopics: [
          'kotlin-manual-a78549a7fd3eea3d1def',
          "https://kotlinlang.org/api/kotlinx.coroutines/kotlinx-coroutines-core/kotlinx.coroutines.flow/take.html",
          "https://kotlinlang.org/api/kotlinx.coroutines/kotlinx-coroutines-test/kotlinx.coroutines.test/run-test.html",
        ],
        sections: [
          LessonSection(
            "Vérifier ce qu’une collecte interrompue laisse de côté",
            "Ajoute import kotlinx.coroutines.flow.take puis place ces trois lignes à la fin de runBlocking. Le compteur de départ vaut déjà 2. La troisième collecte reçoit 1, le transforme en 2 et s’arrête dès cette valeur. La quatrième relance le producteur, reçoit aussi 3 et donne [2, 6]. Remplace take(1) par take(0) pour un essai séparé. Flow.take exige un nombre strictement positif et lève IllegalArgumentException avant cette collecte. Pour représenter zéro demande, on peut simplement éviter de lancer le collecteur.",
            code:
                "check(doubles.take(1).toList() == listOf(2))\ncheck(doubles.toList() == listOf(2, 6))\ncheck(demarrages == 4)",
          ),
          LessonSection(
            "Déceler une panne après la première valeur",
            "Essaie ce second scénario dans le même bloc. Le premier check réussit, car take(1) arrête le producteur à sa première émission. La collecte complète, elle, atteint la panne et quitte toList sans rendre de liste. Le second check vérifie l’erreur attendue. Pour tester aussi le temps, dans un fichier de test séparé avec kotlinx-coroutines-test de même version que core, place ce scénario dans runTest et ajoute kotlinx.coroutines.delay(1000) avant emit. Les deux attentes utilisent alors le temps virtuel du test tant qu’elles restent sur son ordonnanceur.",
            code:
                "val lecture = flow {\n    emit(7)\n    throw java.io.IOException(\"Ligne 2\")\n}\ncheck(lecture.take(1).toList() == listOf(7))\ntry {\n    lecture.toList()\n    error(\"Échec de lecture attendu\")\n} catch (e: java.io.IOException) {\n    check(e.message == \"Ligne 2\")\n}",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi demarrages vaut-il deux après deux toList ?',
            [
              'map double automatiquement les variables externes',
              'Chaque collecte recommence le corps du flow froid',
              'Les coroutines s’exécutent toujours deux fois',
            ],
            1,
            'Un flow froid produit pour chaque collecteur. Le partage demande un mécanisme et un propriétaire supplémentaires.',
          ),
          QuizQuestion(
            "Le test d’un flux de 3 mesures utilise take(2).toList() et trouve [4, 8]. En production, la lecture de la troisième mesure échoue. Que manque-t-il au test ?",
            [
              "Remplacer le flux froid par une variable globale pour garder la première mesure",
              "Relancer deux fois take(2) pour atteindre automatiquement la troisième mesure",
              "Collecter aussi le flux complet et vérifier l’erreur attendue après les deux premières mesures",
            ],
            2,
            "take(2) arrête cette collecte dès la deuxième mesure. Une nouvelle collecte du flux froid repart du début. Seul un parcours qui demande la suite peut exposer cette panne.",
          ),
        ],
      ),
      ProfessionalModule(
        'Build et interopérabilité JVM',
        'L’interop Java introduit des contrats de nullabilité parfois moins précis. Le build doit fixer outils et dépendances ; l’exécutable doit documenter son runtime.',
        './gradlew test\n./gradlew build',
        'Livre le catalogue avec adaptateur Java testé, configuration et guide de diagnostic.',
        'Les types plateforme provenant de Java peuvent accepter un null que le code Kotlin ne prévoyait pas.',
        documentTopics: [
          'kotlin-manual-be13caa515ac7d5a86c6',
          "kotlin-manual-e8192a0ac692adf84a9a",
          "https://kotlinlang.org/docs/compiler-reference.html#kotlin-jvm-compiler-options",
          "https://docs.oracle.com/en/java/javase/21/docs/specs/man/java.html#standard-options-for-java",
        ],
        sections: [
          LessonSection(
            "Préparer trois réponses Java pour le catalogue",
            "Dans un dossier d’exercice séparé du projet, enregistre cette classe dans Catalogue.java. La méthode statique se lance sur le nom de la classe. Le code 1 donne un nom avec des espaces autour, le code 2 donne deux espaces et le code 3 indique une absence par null. La signature Java ne précise aucune annotation de nullabilité. Écris les trois résultats attendus avant de passer à Kotlin.",
            code:
                "public final class Catalogue {\n    public static String nom(int code) {\n        if (code == 1) return \"  Carte  \";\n        if (code == 2) return \"  \";\n        return null;\n    }\n}",
          ),
          LessonSection(
            "Contrôler la réponse dans Atelier.kt",
            "L’adaptateur accepte d’abord la possibilité d’une absence grâce à String?. Pour 1, trim retire les espaces extérieurs et conserve 5 lettres. Pour 2, il reste 0 lettre. L’adaptateur refuse donc ce nom fourni mais vide. Pour 3, le retour anticipé évite tout appel de méthode sur null. Chaque check compare la réponse au contrat et arrête le programme si les deux diffèrent. Le message final exige que les 3 contrôles aient réussi.",
            code:
                "fun libelle(code: Int): String {\n    val brut: String? = Catalogue.nom(code)\n    if (brut == null) return \"Absent\"\n    val nom = brut.trim()\n    return if (nom.isEmpty()) \"Refus\" else nom\n}\nfun main() {\n    check(libelle(1) == \"Carte\")\n    check(libelle(2) == \"Refus\")\n    check(libelle(3) == \"Absent\")\n    println(\"3 contrôles réussis\")\n}",
          ),
          LessonSection(
            "Retrouver les deux classes au lancement",
            "Dans le terminal Windows ouvert sur ces deux fichiers, exécute chaque ligne après le succès de la précédente. javac produit Catalogue.class dans le dossier courant, désigné par le point. Le compilateur Kotlin y cherche la classe Java et produit atelier.jar avec le runtime Kotlin. Au lancement, la JVM doit retrouver à la fois le dossier et le JAR. Sous Linux ou macOS, utilise le chemin « .:atelier.jar ». Inscris les versions des outils et les trois commandes dans la fiche de livraison de cet essai.",
            code:
                "javac -encoding UTF-8 --release 21 Catalogue.java\nkotlinc Atelier.kt -jvm-target 21 -classpath . -include-runtime -d atelier.jar\njava -cp \".;atelier.jar\" AtelierKt",
          ),
        ],
        questions: [
          QuizQuestion(
            'Une API Java sans annotation renvoie parfois null. Que faire à la frontière Kotlin ?',
            [
              'Forcer !! à chaque appel',
              'Supposer que String suffit à empêcher null côté Java',
              'Contrôler et traduire l’absence selon un contrat explicite',
            ],
            2,
            'La nullabilité doit être traitée à l’entrée de l’adaptateur. Une annotation locale ne change pas les valeurs que le code Java peut produire.',
          ),
          QuizQuestion(
            "La compilation réussit. Sur un autre poste, seul atelier.jar a été copié. La JVM trouve AtelierKt puis signale NoClassDefFoundError pour Catalogue. Quelle correction vise cette cause ?",
            [
              "Livrer aussi Catalogue.class et inclure son dossier dans le chemin de classes au lancement",
              "Remplacer String? par String dans l’adaptateur",
              "Supprimer le contrôle du code 3 et laisser les deux autres appels",
            ],
            0,
            "Le compilateur a pu consulter la classe Java via son chemin de classes. L’option -include-runtime embarque le runtime Kotlin. La classe Java externe doit, elle aussi, être accessible à la JVM dès le premier appel.",
          ),
        ],
      ),
    ],
  ),
  'lua': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Lua 5.4 pour les exemples de base, interpréteur local et tests. '
        'Distingue Lua standard des API d’un moteur et de Luau.',
    reference: 'https://www.lua.org/manual/5.4/',
    project: 'Moteur de règles et inventaire Lua',
    requirements: [
      'Définir tables, règles et états sans dépendances globales cachées.',
      'Valider données, gérer absences et erreurs explicitement.',
      'Tester modules, sérialisation et cycles de mise à jour.',
      'Documenter version, API hôte et limites d’exécution.',
    ],
    modules: [
      ProfessionalModule(
        'Variables et portée',
        'local limite la portée d’un nom. nil et false sont faux ; zéro et chaîne vide sont vrais. Les globals accidentelles créent des dépendances entre scripts.',
        'local stock = 3\nlocal actif = stock > 0\nif actif then stock = stock - 1 end\nprint(stock)\nprint(0 and "present" or "absent")',
        'Écris des règles de stock locales et trace les branches pour zéro, nil et false.',
        'Oublier local peut modifier un état global utilisé ailleurs.',
        documentTopics: [
          'lua-manual-7cc9f401dfbee292fb6d-3',
          'lua-manual-7cc9f401dfbee292fb6d-4',
          'lua-manual-7cc9f401dfbee292fb6d-40',
        ],
        sections: [
          LessonSection(
            "Simuler une vente sans modifier la réserve",
            "Le magasin transmet un nombre entier positif ou nul, false si la vente est bloquée et nil si le stock manque. Suis le nom stock à deux endroits. Dans la fonction, il désigne le paramètre local. Avec 3 articles, la simulation en laisse 2, puis le dernier print confirme que la réserve vaut encore 3. Teste explicitement zéro pour annoncer la rupture, car zéro rendrait une condition if stock vraie. Les deux tests précédents distinguent une vente bloquée d’une donnée manquante avant toute soustraction.",
            code:
                "local stock = 3\nlocal function simuler(stock)\n  if stock == nil then return \"stock manquant\" end\n  if stock == false then return \"vente bloquée\" end\n  if stock == 0 then return \"rupture\" end\n  stock = stock - 1\n  return stock\nend\nprint(simuler(stock))\nprint(simuler(0))\nprint(simuler(false))\nprint(simuler(nil))\nprint(stock)",
          ),
        ],
        questions: [
          QuizQuestion(
            'Comment Lua interprète-t-il un nom libre comme stock sans déclaration locale ?',
            [
              'Comme un champ de l’environnement _ENV',
              'Comme une constante obligatoire',
              'Comme une nouvelle variable locale implicite',
            ],
            0,
            'Les noms libres sont résolus dans l’environnement visible. local rend la portée et le propriétaire de l’état explicites.',
          ),
          QuizQuestion(
            "Après local stock = 5, un collègue ajoute le bloc do local stock = stock - 1 print(stock) end, puis un autre print(stock). Quels nombres voit-il ?",
            ["4 puis 4", "4 puis 5", "5 puis 4"],
            1,
            "À droite du signe =, stock désigne encore la réserve de 5. La nouvelle variable locale vaut donc 4. Sa portée s’achève à la fin du bloc et la réserve est toujours à 5.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions et retours multiples',
        'Les fonctions sont des valeurs et peuvent produire plusieurs résultats. Le contexte de l’expression détermine combien de résultats sont conservés.',
        'local function diviser(a, b)\n  if b == 0 then return nil, "division impossible" end\n  return a / b, nil\nend\nlocal valeur, erreur = diviser(6, 2)\nprint(valeur, erreur == nil)\nvaleur, erreur = diviser(6, 0)\nprint(valeur == nil, erreur)\nlocal function deux() return 1, 2 end\nprint(deux())\nprint((deux()))',
        'Conçois un résultat avec erreur explicite et teste sa déstructuration dans différents appels.',
        'Un appel placé au milieu d’une liste d’expressions ne conserve pas toujours tous ses résultats.',
        documentTopics: ['lua-manual-7cc9f401dfbee292fb6d-39'],
        sections: [
          LessonSection(
            "Conserver le motif d’un retrait refusé",
            "Le bac contient quatre pièces. Pour chaque demande, écris sur deux colonnes les valeurs reçues dans reste et motif. Retirer une pièce laisse 3, en retirer quatre laisse 0. Dans ces deux cas, le motif vaut nil. La demande de cinq pièces renvoie nil en première position et un message en seconde. Dans l’affectation, laisse l’appel à droite du signe = sans expression après lui pour récupérer les deux résultats.",
            code:
                "local function retirer(disponible, demande)\n  if demande > disponible then\n    return nil, \"stock insuffisant\"\n  end\n  return disponible - demande, nil\nend\nfor _, n in ipairs({1, 4, 5}) do\n  local reste, motif = retirer(4, n)\n  if reste == nil then print(motif) else print(reste) end\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que change print((deux())) par rapport à print(deux()) ?',
            [
              'Il force toujours deux résultats',
              'Les parenthèses ajustent l’appel à un résultat',
              'Il empêche l’exécution de deux',
            ],
            1,
            'Un appel multirésultat en dernière position se déploie. Une expression parenthésée attend un seul résultat, ici un.',
          ),
          QuizQuestion(
            "En ajoutant un identifiant, on écrit local reste, motif, bac = retirer(4, 5), \"B7\". Pourquoi le message de refus a-t-il disparu ?",
            [
              "Lua supprime tous les résultats qui suivent un premier nil.",
              "B7 remplace uniquement la troisième valeur, celle du bac.",
              "L’appel avant la virgule fournit seulement nil. B7 va dans motif et bac reçoit nil.",
            ],
            2,
            "Pour transmettre tous ses résultats, l’appel doit être la dernière expression de la liste. Écris local bac, reste, motif = \"B7\", retirer(4, 5) pour conserver le motif.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tables et séquences',
        'Une table sert de dictionnaire et de séquence. Les séquences conventionnelles commencent à 1 ; les trous rendent la longueur et les parcours moins adaptés à un contrat de liste dense.',
        'local valeurs = {2, 4, 6}\nlocal total = 0\nfor _, n in ipairs(valeurs) do total = total + n end\nprint(#valeurs, total)\nlocal trouee = {[1] = "a", [3] = "c"}\nlocal visites = 0\nfor _ in ipairs(trouee) do visites = visites + 1 end\nprint(visites) -- Ne pas imposer une valeur a #trouee.',
        'Construis une séquence dense et un index par identifiant puis compare leurs parcours.',
        'ipairs s’arrête au premier indice absent et peut ignorer les valeurs placées après un trou.',
        documentTopics: [
          'lua-manual-7cc9f401dfbee292fb6d-34',
          "https://www.lua.org/manual/5.4/manual.html#pdf-ipairs",
          "https://www.lua.org/manual/5.4/manual.html#pdf-table.remove",
        ],
        sections: [
          LessonSection(
            "Pointer les références d’un rayon dans l’ordre",
            "La liste ordre fixe la succession des étiquettes. À chaque passage, utilise la référence pour consulter le dictionnaire stock. B a deux exemplaires et A en a zéro. Pour C, la clé manque et il faut signaler la fiche absente. Retire ensuite la deuxième étiquette avec table.remove. C remonte à la deuxième position et reste visible au second passage. Le retrait d’une étiquette ne modifie pas le dictionnaire.",
            code:
                "local ordre = {\"B\", \"A\", \"C\"}\nlocal stock = {B = 2, A = 0}\nlocal function pointer()\n  for i, id in ipairs(ordre) do\n    local n = stock[id]\n    if n == nil then print(i, id, \"fiche absente\")\n    else print(i, id, n) end\n  end\nend\npointer()\ntable.remove(ordre, 2)\npointer()",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel contrat vaut pour # sur une table trouée ?',
            [
              'Le nombre total de clés',
              'Le plus grand indice dans tous les cas',
              'Une frontière parmi celles de la table',
            ],
            2,
            'Une séquence dense possède une seule frontière. Avec des trous, # ne constitue pas un compte fiable de toutes les valeurs.',
          ),
          QuizQuestion(
            "On remplace table.remove(ordre, 2) par ordre[2] = nil. Le second pointage n’annonce plus C. Quelle vérification explique cette disparition ?",
            [
              "Lire ordre[3] directement. C y est encore, mais ipairs s’arrête à la position 2.",
              "Lire stock.A. Sa valeur zéro interrompt le parcours de la liste.",
              "Lire ordre[2]. Lua y a automatiquement déplacé C.",
            ],
            0,
            "Affecter nil supprime la clé 2 sans décaler les suivantes. La lecture directe de la clé 3 permet de distinguer un parcours interrompu d’une étiquette perdue.",
          ),
        ],
      ),
      ProfessionalModule(
        'Closures et état privé',
        'Une closure capture des variables de sa portée. Une fabrique peut isoler un état par instance et exposer seulement les opérations autorisées.',
        'local function compteur()\n  local n = 0\n  return function() n = n + 1; return n end\nend\nlocal a, b = compteur(), compteur()\nprint(a(), a(), b())',
        'Crée deux inventaires indépendants et démontre que leurs états ne se mélangent pas.',
        'Partager une table extérieure à la fabrique peut réintroduire un état commun involontaire.',
        documentTopics: ['lua-manual-7cc9f401dfbee292fb6d-40'],
        sections: [
          LessonSection(
            "Remplir deux casiers indépendants",
            "Dessine un casier pour chaque appel à creerCasier. La table objets naît dans la fabrique. La fonction renvoyée la retrouve ensuite à chaque dépôt. Dans le premier casier, la carte prend la place 1 et la clé occupe la dernière place, la 2. La lampe est refusée avant l’écriture. Dépose-la dans le second casier et vérifie qu’elle y prend la place 1. Si ce casier paraît déjà plein, vérifie où la table est créée.",
            code:
                "local function creerCasier(capacite)\n  local objets = {}\n  return function(nom)\n    if #objets >= capacite then return \"complet\" end\n    objets[#objets + 1] = nom\n    return #objets\n  end\nend\nlocal a = creerCasier(2)\nlocal b = creerCasier(2)\nprint(a(\"carte\"))\nprint(a(\"clé\"))\nprint(a(\"lampe\"))\nprint(b(\"lampe\"))",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que produit print(a(), a(), b()) pour les deux fabriques ?',
            ['1, 2 et 1', '1, 2 et 3', 'Trois fois un'],
            0,
            'Chaque appel de compteur crée son propre n capturé. Les deux appels de a partagent leur n ; b possède une autre variable.',
          ),
          QuizQuestion(
            "Après le dépôt de la carte dans a, on écrit local secours = a, puis secours(\"corde\"). Que donnera a(\"clé\") avec une capacité de deux places ?",
            [
              "1, car chaque nom a sa table",
              "2, car secours travaille sur une copie",
              "complet, car la corde a pris la seconde place",
            ],
            2,
            "Les deux noms désignent la même fonction et donc la même table capturée. Pour disposer de deux places supplémentaires, il faut rappeler creerCasier(2).",
          ),
        ],
      ),
      ProfessionalModule(
        'Métatables et protocoles',
        'Une métatable peut définir le comportement d’opérations et de recherches. __index permet une délégation mais ne remplace pas une validation des données.',
        'local prototype = { lire = function(self) return self.stock end }\nlocal objet = setmetatable({stock = 3}, {__index = prototype})\nprint(objet:lire()) -- Equivalent a objet.lire(objet).\nprint(rawget(objet, "lire") == nil)',
        'Construis un objet simple avec méthodes puis explique exactement la recherche d’un champ.',
        'Une chaîne de délégation cyclique peut provoquer des recherches sans fin ou des erreurs difficiles à lire.',
        documentTopics: [
          'lua-manual-7cc9f401dfbee292fb6d-6',
          "https://www.lua.org/manual/5.4/manual.html#pdf-rawget",
        ],
        sections: [
          LessonSection(
            "Retrouver le seuil réellement utilisé",
            "Une boutique hérite du seuil de commande 5. Suis d’abord la recherche de la méthode lire, puis celle de self.seuil. Les deux passent par le modèle tant que la boutique ne possède aucun de ces champs. Ici, la boutique utilise 0 pour désactiver les commandes. Avec false, la clé existe toujours et la méthode signale une valeur invalide. Affecte enfin nil pour supprimer le réglage local. Le seuil 5 redevient visible, même si rawget ne trouve rien dans la boutique.",
            code:
                "local modele = {seuil = 5}\nfunction modele:lire()\n  if type(self.seuil) ~= \"number\" then return \"seuil invalide\" end\n  return self.seuil\nend\nlocal boutique = setmetatable({}, {__index = modele})\nprint(boutique:lire())\nboutique.seuil = 0\nprint(boutique:lire())\nboutique.seuil = false\nprint(boutique:lire())\nboutique.seuil = nil\nprint(boutique:lire(), rawget(boutique, \"seuil\"))",
          ),
        ],
        questions: [
          QuizQuestion(
            'À quoi équivaut objet:lire() dans cet exemple ?',
            [
              'prototype.lire() sans argument',
              'objet.lire(objet)',
              'rawget(objet, "lire")()',
            ],
            1,
            'Le deux-points passe le receveur implicitement. La recherche lire passe par __index ; rawget observe l’absence directe dans objet.',
          ),
          QuizQuestion(
            "Deux boutiques utilisent le même modèle. La première fixe son seuil à 0 et la seconde garde le réglage du modèle. Le seuil du modèle passe de 5 à 8. Que lisent les boutiques ?",
            ["0 et 8", "8 et 8", "0 et 5"],
            0,
            "Le champ local de la première boutique garde la priorité. La seconde consulte le modèle au moment de la lecture et voit immédiatement la nouvelle valeur.",
          ),
        ],
      ),
      ProfessionalModule(
        'Texte et motifs',
        "Les motifs Lua ont leur propre syntaxe. Une chaîne est une suite d’octets. En UTF-8, un point de code peut occuper plusieurs octets. La longueur en octets et le nombre de points de code coïncident pour un texte entièrement ASCII.",
        'local texte = "  atelier  "\nlocal propre = texte:match("^%s*(.-)%s*\$")\nprint(propre)\nlocal accent = "é"\nprint(#accent, utf8.len(accent))\nprint(("abc"):match("^%d+\$") == nil)',
        'Écris un parseur de lignes simples avec cas vides, accents et format invalide.',
        'Découper une chaîne UTF-8 par octets peut couper un caractère au milieu de son encodage.',
        documentTopics: [
          'lua-manual-7cc9f401dfbee292fb6d-324',
          'lua-manual-7cc9f401dfbee292fb6d-331',
          "https://www.lua.org/manual/5.4/manual.html#pdf-string.match",
        ],
        sections: [
          LessonSection(
            "Lire une étiquette entière, jusqu’au dernier chiffre",
            "Pars d’une ligne en UTF-8 valide. Le premier groupe capture un nom non vide sans signe égal, accents compris. Après le signe égal, %d exige un chiffre et %d? en autorise un second. Les repères ^ et \$ imposent le début et la fin de la ligne. Vérifie que clé=12 et corde=0 donnent deux champs. Avec clé=7x ou une ligne vide, le motif échoue. Attends d’avoir les deux champs avant de convertir la quantité.",
            code:
                "local function lire(ligne)\n  local nom, chiffres = ligne:match(\"^([^=]+)=(%d%d?)\$\")\n  if nom == nil then return \"étiquette refusée\" end\n  return nom, tonumber(chiffres)\nend\nprint(lire(\"clé=12\"))\nprint(lire(\"corde=0\"))\nprint(lire(\"clé=7x\"))\nprint(lire(\"\"))",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que comptent #accent et utf8.len(accent) pour é en UTF-8 ?',
            [
              'Tous deux les graphèmes',
              'Un caractère et deux octets',
              'Deux octets et un point de code',
            ],
            2,
            'Les chaînes Lua contiennent des octets. utf8 fournit le décodage des points de code, sans classification linguistique ni segmentation universelle en graphèmes.',
          ),
          QuizQuestion(
            "Une étiquette vis=125 est acceptée avec la quantité 12. Quelle modification du motif explique ce résultat ?",
            [
              "Le premier groupe est devenu ([^=]*).",
              "Le repère final \$ a disparu.",
              "Le second chiffre est devenu obligatoire.",
            ],
            1,
            "Sans \$, match peut réussir dès que vis=12 satisfait le motif. Le dernier 5 reste en dehors de la correspondance. Avec \$, trois chiffres font échouer toute la lecture.",
          ),
        ],
      ),
      ProfessionalModule(
        'Modules et dépendances',
        'require cherche le nom dans package.loaded puis dans ses chargeurs ; un module qui retourne une table expose ses opérations. Enregistre les deux fichiers aux commentaires, puis lance uniquement lua atelier.lua depuis leur dossier. La table retournée peut être partagée par tous les appelants du processus. Le point dans M.total n’ajoute pas de paramètre self ; le deux-points le ferait. Le calcul attendu est 30. Lua standard n’inclut pas de parseur JSON ; le projet choisit un format de données validé ou une bibliothèque extérieure documentée.',
        '-- Fichier tarifs.lua\nlocal M = {}\nfunction M.total(prix, quantite) return prix * quantite end\nreturn M\n\n-- Fichier atelier.lua, a enregistrer separement\nlocal tarifs = require("tarifs")\nprint(tarifs.total(10, 3))',
        'Sépare règles, stockage et affichage avec des interfaces explicitement transmises.',
        'Un module mis en cache peut partager sa table mutable entre tous les appelants.',
        documentTopics: [
          'lua-manual-7cc9f401dfbee292fb6d-296',
          "https://www.lua.org/manual/5.4/manual.html#pdf-package.loaded",
        ],
        sections: [
          LessonSection(
            "Essayer un tarif de remplacement sans toucher au module",
            "Garde tarifs.lua et utilise ce code dans une copie d’atelier.lua, dans le même dossier. Le premier argument de devis indique quelle table fournit le calcul. Pour trois articles à 10, le module habituel donne 30. Vérifie aussi le panier vide à 0. La table d’essai simule ensuite une remise de 1 par article et donne 27. La dernière table ne propose aucun calcul. Le contrôle de type évite de tenter d’appeler une fonction absente.",
            code:
                "local tarifs = require(\"tarifs\")\nlocal function devis(regles, n)\n  if type(regles.total) ~= \"function\" then\n    return \"tarif indisponible\"\n  end\n  return regles.total(10, n)\nend\nlocal essai = {total = function(p, n) return (p - 1) * n end}\nprint(devis(tarifs, 3))\nprint(devis(tarifs, 0))\nprint(devis(essai, 3))\nprint(devis({}, 3))",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel fichier doit contenir return M ?',
            [
              'tarifs.lua, le module chargé',
              'Les deux fichiers concaténés',
              'Le terminal après la commande lua',
            ],
            0,
            'Le module retourne sa table au chargeur. atelier.lua obtient cette table via require puis appelle ses fonctions.',
          ),
          QuizQuestion(
            "Dans le même interpréteur, deux scripts chargent tarifs avec require(\"tarifs\"). Le premier remplace directement tarifs.total par la fonction d’essai. Pourquoi le second obtient-il aussi 27 ?",
            [
              "require a réécrit le fichier tarifs.lua avec la remise.",
              "Lua applique la remise à toute fonction appelée total.",
              "Les deux scripts consultent la même table mémorisée dans package.loaded.",
            ],
            2,
            "Le second chargement réutilise la table du module. En passant une table d’essai distincte à devis, on limite la remise au seul appel qui la demande.",
          ),
        ],
      ),
      ProfessionalModule(
        'Erreurs et ressources',
        'error signale un échec ; pcall capture un appel protégé. Les fichiers doivent être fermés et les erreurs distinguées des résultats métier.',
        'local function operation(quantite)\n  if quantite < 0 then error("Quantite negative") end\n  return quantite * 4\nend\nfor _, quantite in ipairs({3, 0, -1}) do\n  local ok, resultat = pcall(operation, quantite)\n  if ok then print(resultat) else print("Refus", type(resultat)) end\nend',
        'Implémente une lecture de configuration avec validation et fermeture même lors d’un échec.',
        'Une capture qui ignore la valeur d’erreur rend le diagnostic impossible.',
        documentTopics: [
          'lua-manual-7cc9f401dfbee292fb6d-5',
          'lua-manual-7cc9f401dfbee292fb6d-26',
          "https://www.lua.org/manual/5.4/manual.html#pdf-file:read",
          "https://www.lua.org/manual/5.4/manual.html#pdf-pcall",
        ],
        sections: [
          LessonSection(
            "Fermer le fichier même si le réglage est refusé",
            "Avec Lua 5.4, prépare seuil.txt dans le dossier de lancement. Sa première ligne doit contenir un chiffre. Essaie 6, puis 0, qui reste un réglage valide. Avec x, error interrompt la lecture et pcall reçoit le motif du refus. Un fichier vide déclenche un autre message. Repère <close> sur la variable locale. Dès que la fonction quitte sa portée, par return ou sur erreur, Lua ferme le fichier ouvert. Si l’ouverture échoue, assert transmet le diagnostic à pcall.",
            code:
                "local function lireSeuil(chemin)\n  local fichier <close> = assert(io.open(chemin, \"r\"))\n  local ligne, motif = fichier:read(\"l\")\n  if ligne == nil then error(motif or \"fichier vide\", 0) end\n  if not ligne:match(\"^%d\$\") then error(\"seuil invalide\", 0) end\n  return tonumber(ligne)\nend\nlocal ok, valeur = pcall(lireSeuil, \"seuil.txt\")\nif ok then print(\"Seuil\", valeur) else print(\"Refus\", valeur) end",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel résultat faut-il examiner en premier après pcall ?',
            [
              'Le prix supposé',
              'Le booléen de réussite',
              'Le nombre d’octets du message',
            ],
            1,
            'Le second résultat peut être une valeur réussie ou un objet d’erreur. Le booléen permet de choisir le bon contrat avant de l’utiliser.',
          ),
          QuizQuestion(
            "Pour un fichier vide, une variante fait return nil, \"vide\" au lieu de lever une erreur. Que reçoit local ok, valeur, motif = pcall(lireSeuil, chemin) ?",
            [
              "true, nil, \"vide\"",
              "false, \"vide\", nil",
              "false, nil, \"vide\"",
            ],
            0,
            "Un return termine normalement la fonction. pcall place true devant ses deux résultats. L’appelant doit alors vérifier aussi valeur pour repérer le refus.",
          ),
        ],
      ),
      ProfessionalModule(
        'Coroutines et hôte',
        'Une coroutine suspend et reprend un flux coopératif. Elle ne constitue pas à elle seule du parallélisme ni un ordonnanceur de temps réel.',
        'local co = coroutine.create(function()\n  coroutine.yield("en cours")\n  return "termine"\nend)\nprint(coroutine.status(co))\nprint(coroutine.resume(co))\nprint(coroutine.resume(co))\nprint(coroutine.status(co))\nlocal ok = coroutine.resume(co)\nprint(ok)',
        'Construis un traitement par étapes avec annulation définie et budget de travail par reprise.',
        'Une coroutine qui ne cède jamais bloque le thread hôte qui l’exécute.',
        documentTopics: [
          'lua-manual-7cc9f401dfbee292fb6d-12',
          "https://www.lua.org/manual/5.4/manual.html#pdf-coroutine.resume",
        ],
        sections: [
          LessonSection(
            "Décider de la suite entre deux articles",
            "Chaque essai crée une coroutine neuve. Le premier resume reçoit true et le message de la première étape. La coroutine attend alors une décision. Le second resume fournit à yield la valeur qui devient ordre. Avec suite, le traitement atteint B. Avec arrêt, il se termine juste avant B. L’ordre inconnu provoque une erreur et resume renvoie false avec son motif. Compare les trois états finaux pour voir pourquoi il faut garder le résultat de resume.",
            code:
                "local function traiter()\n  local ordre = coroutine.yield(\"A traité\")\n  if ordre == \"arrêt\" then return \"annulé\" end\n  if ordre ~= \"suite\" then error(\"ordre inconnu\", 0) end\n  return \"B traité\"\nend\nfor _, choix in ipairs({\"suite\", \"arrêt\", \"?\"}) do\n  local co = coroutine.create(traiter)\n  print(coroutine.resume(co))\n  print(coroutine.resume(co, choix))\n  print(coroutine.status(co))\nend",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que fait coroutine.create avant la première reprise ?',
            [
              'Il exécute toute la fonction en parallèle',
              'Il appelle déjà yield',
              'Il crée une coroutine suspendue sans exécuter son corps',
            ],
            2,
            'resume démarre ensuite le corps. yield rend la main de façon coopérative ; une coroutine n’est pas un thread système.',
          ),
          QuizQuestion(
            "L’hôte envoie \"suite\" dès le premier resume, puis reprend la coroutine sans argument. Pourquoi obtient-il \"ordre inconnu\" ?",
            [
              "yield transforme automatiquement le texte reçu en nombre.",
              "Le premier argument est destiné à traiter. Au second resume, yield ne reçoit aucune valeur et ordre vaut nil.",
              "Le premier resume a déjà exécuté les deux étapes.",
            ],
            1,
            "La fonction traiter ne déclare aucun paramètre. Il faut attendre la suspension sur yield pour transmettre la décision lors de la reprise suivante.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et intégration Lua',
        'Les tests doivent isoler globals, temps et API hôte. La performance dépend notamment des allocations, tables et frontières avec le programme qui embarque Lua.',
        'local function total(prix, quantite)\n  assert(math.type(prix) == "integer" and prix >= 0, "Prix invalide")\n  assert(math.type(quantite) == "integer" and quantite >= 0, "Quantite invalide")\n  assert(quantite == 0 or prix <= math.maxinteger // quantite, "Depassement")\n  return prix * quantite\nend\nassert(total(10, 3) == 30)\nassert(total(0, 4) == 0)\nassert(not pcall(total, 10, -1))\nassert(not pcall(total, math.maxinteger, 2))\nprint("4 cas verifies")',
        'Livre le moteur de règles avec tests, format des données et limites de l’environnement hôte.',
        'Un script Lua standard peut appeler une fonction absente de l’hôte ciblé même si sa syntaxe est valide.',
        documentTopics: [
          'lua-manual-7cc9f401dfbee292fb6d-3',
          'lua-manual-7cc9f401dfbee292fb6d-422',
          "https://www.lua.org/manual/5.4/manual.html#pdf-string.find",
        ],
        sections: [
          LessonSection(
            "Vérifier ce que reçoit la caisse",
            "Ajoute ce bloc à la suite de l’exemple, dans le même fichier que la fonction locale total. Une table remplace la caisse et garde chaque montant transmis. Deux articles à 15 donnent 30. Avec le prix entier maximal et une quantité nulle, la caisse doit recevoir un vrai zéro. À la quantité 2, le même prix dépasse la capacité. Contrôle le motif de l’erreur puis le nombre d’envois. Un troisième envoi révélerait qu’un montant a été publié malgré le refus.",
            code:
                "local journal = {}\nlocal function enregistrer(montant)\n  journal[#journal + 1] = montant\nend\nlocal function facturer(prix, n, publier)\n  local montant = total(prix, n)\n  publier(montant)\nend\nfacturer(15, 2, enregistrer)\nfacturer(math.maxinteger, 0, enregistrer)\nassert(journal[1] == 30 and journal[2] == 0)\nlocal ok, motif = pcall(facturer, math.maxinteger, 2, enregistrer)\nassert(not ok and motif:find(\"Depassement\", 1, true))\nassert(#journal == 2)\nprint(\"Deux montants transmis\")",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi tester prix <= math.maxinteger // quantite avant le produit ?',
            [
              'Pour refuser un dépassement entier sans le provoquer',
              'Pour rendre la division toujours flottante',
              'Pour convertir les chaînes numériques',
            ],
            0,
            'La garde sépare quantite == 0 pour éviter la division par zéro. Les entiers Lua ordinaires peuvent déborder par enroulement.',
          ),
          QuizQuestion(
            "Un test de dépassement vérifie uniquement que pcall renvoie false. Il passe même quand la fonction de publication manque. Comment distinguer les deux pannes ?",
            [
              "Vérifier seulement que le journal est vide après l’appel.",
              "Remplacer le prix maximal par zéro et attendre encore une erreur.",
              "Tester d’abord un envoi valide, puis contrôler le motif du refus et l’absence de nouvel envoi.",
            ],
            2,
            "Une fonction absente peut aussi produire une erreur sans rien écrire. L’envoi témoin vérifie la liaison avec la caisse et le motif précise quelle règle a rejeté le calcul.",
          ),
        ],
      ),
    ],
  ),
  'cobol': ProfessionalProgram(
    prerequisites: [],
    environment:
        'GnuCOBOL 3.2, format libre et fichiers d’essai isolés. Les exemples complets se sauvegardent dans atelier.cob : '
        'cobc -x -free -Wall -debug atelier.cob -o atelier, puis lancement du résultat après compilation réussie '
        '(./atelier sous Linux, .\\atelier.exe sous PowerShell). Les commentaires du source commencent par *>. '
        'Le manuel intégré décrit surtout les outils ; le guide du programmeur cité dans Documentation précise le langage. '
        'Les représentations mainframe, JCL, transactions externes et encodages doivent être éprouvés dans leur environnement identifié.',
    reference: 'https://gnucobol.sourceforge.io/doc/gnucobol.html',
    project: 'Traitement de factures en lots COBOL',
    requirements: [
      'Définir dispositions de fichiers, champs numériques et règles de calcul.',
      'Traiter statuts de fichier, rejets et totaux de contrôle.',
      'Tester tri, ruptures, arrondis et reprise sans doublons.',
      'Livrer programme compilable, jeux d’essai et procédure d’exploitation.',
    ],
    modules: [
      ProfessionalModule(
        'Divisions et structure',
        'Les divisions séparent identité, environnement, données et procédures. Le format libre ou fixe change la manière dont les lignes sont interprétées.',
        'identification division.\nprogram-id. facture.\ndata division.\nworking-storage section.\nprocedure division.\n    display "Factures"\n    stop run.',
        'Compile un programme minimal en documentant le format source et la commande.',
        'Un décalage de colonnes en format fixe peut modifier le sens ou ignorer une partie de la ligne.',
        documentTopics: [
          'gnucobol-manual-5c83be8249b1803f7a85',
          'gnucobol-manual-9131bf5b4b426ea3999c',
          "https://gnucobol.sourceforge.io/doc/gnucobol.html#Build-target",
        ],
        sections: [
          LessonSection(
            "Préparer l’en-tête d’un lot de factures",
            "Enregistre le programme dans atelier.cob et compile-le en format libre. Lis les en-têtes dans l’ordre. PROGRAM-ID nomme le programme, WORKING-STORAGE réserve quatre positions pour le numéro du lot et PROCEDURE DIVISION commence les actions. Les crochets rendent visibles les espaces. Avec F012, tu lis [F012]. Remplace la valeur par \"A\" pour voir les trois espaces à droite, puis par SPACES pour déclencher le refus d’un lot sans numéro. Recompile à chaque changement.",
            code:
                "identification division.\nprogram-id. entete.\ndata division.\nworking-storage section.\n01 numero-lot pic x(4) value \"F012\".\nprocedure division.\n    if numero-lot = spaces\n        display \"Lot sans numero\"\n    else\n        display \"[\" numero-lot \"]\"\n    end-if\n    stop run.",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel commentaire est valide dans nos sources en format libre ?',
            ['// commentaire', '*> commentaire', '# commentaire de terminal'],
            1,
            'Le marqueur COBOL de commentaire inline est *>. # appartient ici aux notes de terminal ; // n’est pas un commentaire COBOL.',
          ),
          QuizQuestion(
            "Sous Linux, la commande cobc -x -free atelier.cob -o controle réussit. Le PROGRAM-ID est entete. Quelle commande lance le fichier produit ?",
            ["./controle", "./entete", "./atelier.cob"],
            0,
            "L’option -x demande un exécutable et -o lui donne le nom controle. Le fichier source s’appelle atelier.cob et le programme COBOL se nomme entete.",
          ),
        ],
      ),
      ProfessionalModule(
        'PIC et représentation',
        'PIC décrit la catégorie et la capacité : 9(5)V99 conserve cinq chiffres entiers et deux décimales implicites. V n’occupe pas une position de texte. USAGE choisit la représentation : DISPLAY, COMP-3 décimal compacté ou BINARY ne sont pas des formats de fichier interchangeables. Un champ d’édition ZZ9.99 prépare ici une présentation avec des espaces au lieu des zéros de tête. MOVE vers cette image réalise l’édition ; il ne change pas l’unité du prix. Les représentations binaires et le signe doivent être documentés avant tout échange entre programmes.',
        'identification division.\nprogram-id. atelier.\ndata division.\nworking-storage section.\n01 prix pic 9(5)v99 value 12.50.\n01 quantite pic 9(3) value 2.\n01 total pic 9(8)v99 value 0.\n01 prix-edite pic zz9.99.\nprocedure division.\n    move prix to prix-edite\n    display "Prix=[" prix-edite "]"\n    compute total = prix * quantite\n        on size error display "Total refuse"\n        not on size error display "Total=" total\n    end-compute\n    stop run.',
        'Définis les champs d’une facture avec bornes, unités et exemples de représentation.',
        "Le prix peut avoir cinq chiffres avant la virgule, mais le masque ZZ9.99 n’en affiche que trois. Au-delà de 999,99, un MOVE vers ce masque risque de perdre les chiffres de gauche. Le ON SIZE ERROR du calcul suivant ne protège pas cet affichage.",
        documentTopics: [
          'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#PICTURE',
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Simple-MOVE",
        ],
        sections: [
          LessonSection(
            "Faire tenir un prix sur l’étiquette",
            "Repère les trois positions entières de ZZ9.99. Les deux Z remplacent les zéros de tête par des espaces et le 9 garde un chiffre visible. Pour 12,50, attends un espace avant le 1. À 999,99, les six positions de l’étiquette sont occupées, point compris. Le prix 1 000,00 tient encore dans prix. Le paragraphe imprimer le refuse avant le MOVE car il faudrait une position de plus sur l’étiquette.",
            code:
                "identification division.\nprogram-id. etiquette.\ndata division.\nworking-storage section.\n01 prix pic 9(5)v99.\n01 etiquette-prix pic zz9.99.\nprocedure division.\n    move 12.50 to prix\n    perform imprimer\n    move 999.99 to prix\n    perform imprimer\n    move 1000.00 to prix\n    perform imprimer\n    stop run.\nimprimer.\n    if prix > 999.99\n        display \"Etiquette trop courte\"\n    else\n        move prix to etiquette-prix\n        display \"[\" etiquette-prix \"]\"\n    end-if.",
          ),
        ],
        questions: [
          QuizQuestion(
            'Combien de caractères V ajoute-t-il au stockage DISPLAY de 9(5)V99 ?',
            [
              'Un point visible obligatoire',
              'Deux caractères',
              'Aucun, la position décimale est implicite',
            ],
            2,
            'V décrit l’échelle du nombre. Une image d’édition ou DISPLAY peut présenter une décimale, sans qu’un caractère V soit stocké dans le champ.',
          ),
          QuizQuestion(
            "Le nouveau tarif atteint 12 345,67. Quel masque permet d’afficher tous les prix de PIC 9(5)V99 avec un point et deux décimales, y compris 0.00 ?",
            ["ZZZ9.99", "ZZZZ9.99", "ZZ9.9999"],
            1,
            "Quatre Z et un 9 réservent cinq chiffres entiers. Le 9 impose le zéro des unités si le prix est nul. Les deux 9 après le point conservent les centimes. Adapte aussi la limite du contrôle à 99 999,99.",
          ),
        ],
      ),
      ProfessionalModule(
        'Calculs et arrondis',
        'COMPUTE exprime un calcul ; ROUNDED et ON SIZE ERROR rendent certains choix numériques explicites. Les règles monétaires doivent fixer quand et comment arrondir.',
        'identification division.\nprogram-id. atelier.\ndata division.\nworking-storage section.\n01 prix pic 9(3)v999 value 1.255.\n01 quantite pic 9(3) value 1.\n01 total pic 9(5)v99 value 0.\nprocedure division.\n    compute total rounded = prix * quantite\n        on size error display "Total hors capacite"\n        not on size error display "Total=" total\n    end-compute\n    stop run.',
        'Calcule sous-total, remise et taxe avec cas de frontière et total de contrôle.',
        'Arrondir chaque intermédiaire sans règle peut produire un total différent de l’arrondi final attendu.',
        documentTopics: [
          'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#COMPUTE',
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#ROUNDED",
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#ON-SIZE-ERROR-_002b-NOT-ON-SIZE-ERROR",
        ],
        sections: [
          LessonSection(
            "Repérer le centime qui fait déborder le total",
            "Le devis contient des millièmes d’euro et le ticket n’accepte que deux chiffres entiers et deux décimales. Souligne le troisième chiffre après le point. Avec ROUNDED, 12,344 donne 12,34 et 12,345 atteint le demi-centime qui fait passer à 12,35. Pour 99,995, prédis d’abord l’arrondi sur papier. Le résultat de 100,00 demande trois chiffres entiers. Le programme doit signaler le dépassement sans réafficher le total précédent.",
            code:
                "identification division.\nprogram-id. ticket.\ndata division.\nworking-storage section.\n01 devis pic 99v999.\n01 montant pic 99v99.\nprocedure division.\n    move 12.344 to devis\n    perform arrondir\n    move 12.345 to devis\n    perform arrondir\n    move 99.995 to devis\n    perform arrondir\n    stop run.\narrondir.\n    compute montant rounded = devis\n        on size error display \"Hors capacite\"\n        not on size error display montant\n    end-compute.",
          ),
        ],
        questions: [
          QuizQuestion(
            'Où doit-on publier le total quand ON SIZE ERROR est présent ?',
            [
              'Dans NOT ON SIZE ERROR',
              'Sans condition après END-COMPUTE',
              'Avant le calcul, en supposant sa réussite',
            ],
            0,
            'Le chemin de réussite distingue le nouveau résultat d’un champ qui pourrait conserver une ancienne valeur après un refus.',
          ),
          QuizQuestion(
            "Deux lignes valent chacune 0,025 €. Avec ROUNDED sans mode explicite, quel total obtient-on en arrondissant chaque ligne au centime, puis en arrondissant seulement la somme exacte ?",
            [
              "0,04 € puis 0,05 €",
              "0,05 € dans les deux cas",
              "0,06 € puis 0,05 €",
            ],
            2,
            "Chaque demi-centime positif est arrondi vers le haut. Deux lignes à 0,03 € donnent 0,06 €. En additionnant les millièmes avant l’arrondi, on trouve 0,050 €, soit 0,05 €. La règle de facturation doit fixer l’étape d’arrondi.",
          ),
        ],
      ),
      ProfessionalModule(
        'Conditions et valeurs métier',
        'Les conditions et niveaux 88 nomment des états métier. Un traitement doit couvrir les états connus et refuser les codes non prévus.',
        'identification division.\nprogram-id. atelier.\ndata division.\nworking-storage section.\n01 code-etat pic x value "V".\n   88 facture-valide value "V".\n   88 facture-rejetee value "R".\nprocedure division.\n    perform decrire-etat\n    move "X" to code-etat\n    perform decrire-etat\n    stop run.\ndecrire-etat.\n    evaluate true\n        when facture-valide display "Valide"\n        when facture-rejetee display "Rejetee"\n        when other display "Etat inconnu"\n    end-evaluate.',
        'Modélise validation et rejet de facture avec transitions explicites.',
        'Un code reçu d’un fichier peut ne correspondre à aucun niveau 88 déclaré.',
        documentTopics: [
          'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Condition-Names',
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#SET-Condition-Name",
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#EVALUATE",
        ],
        sections: [
          LessonSection(
            "Valider une facture une seule fois",
            "Lis les deux lignes 88 comme deux questions posées au même champ. La première fois, le code N autorise la validation. SET écrit V dans code-etat. Au deuxième appel, la facture est déjà validée et aucune nouvelle validation n’a lieu. Enfin, un espace simule un code manquant. Repère cet espace entre les crochets de la dernière ligne pour vérifier que le programme conserve le code reçu.",
            code:
                "identification division.\nprogram-id. validation.\ndata division.\nworking-storage section.\n01 code-etat pic x value \"N\".\n   88 nouvelle-facture value \"N\".\n   88 facture-valide value \"V\".\nprocedure division.\n    perform valider\n    perform valider\n    move space to code-etat\n    perform valider\n    stop run.\nvalider.\n    evaluate true\n        when nouvelle-facture\n            set facture-valide to true\n            display \"Validation : \" code-etat\n        when facture-valide display \"Deja validee\"\n        when other display \"Code refuse [\" code-etat \"]\"\n    end-evaluate.",
          ),
        ],
        questions: [
          QuizQuestion(
            'Le code X devient-il automatiquement facture-rejetee ?',
            [
              'Oui, tout état inconnu vaut R',
              'Non, il ne correspond à aucun des deux niveaux 88',
              'Oui, car le champ est PIC X',
            ],
            1,
            'Les niveaux 88 nomment des valeurs du champ. Ils ne ferment pas son domaine ; WHEN OTHER traite explicitement les autres codes.',
          ),
          QuizQuestion(
            "On ajoute 88 facture-connue value \"N\" \"V\". On place WHEN facture-connue DISPLAY \"Connue\" avant WHEN nouvelle-facture. Pourquoi une facture N reste-t-elle à N ?",
            [
              "La première condition vraie est retenue et le SET de la branche suivante est ignoré.",
              "Le dernier niveau 88 efface tous les précédents.",
              "Une condition avec deux valeurs exige deux caractères dans code-etat.",
            ],
            0,
            "Le code N vérifie les deux conditions. EVALUATE TRUE exécute la première branche qui convient. Place la validation du cas N avant le traitement plus général.",
          ),
        ],
      ),
      ProfessionalModule(
        'PERFORM et découpage',
        'PERFORM appelle une procédure ou répète un bloc. La condition d’arrêt et la progression doivent être visibles pour éviter les boucles sans fin.',
        'identification division.\nprogram-id. atelier.\ndata division.\nworking-storage section.\n01 indice binary-long.\n01 nombre pic 9(3) value 3.\n01 total pic 9(6) value 0.\nprocedure division.\n    perform varying indice from 1 by 1 until indice > nombre\n        add indice to total\n    end-perform\n    display "Total=" total\n    stop run.',
        'Décompose validation, calcul et édition sans mélanger leurs compteurs.',
        'Modifier une variable de contrôle dans une procédure éloignée rend la fin de boucle imprévisible.',
        documentTopics: [
          'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Inline-PERFORM',
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#VARYING",
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Procedural-PERFORM",
        ],
        sections: [
          LessonSection(
            "Continuer le lot après une ligne rejetée",
            "Sur trois factures, la deuxième porte un montant illisible. Le paragraphe controler simule ce défaut. Note séparément les rangs visités et le nombre de factures acceptées. Tu dois visiter 1, 2 et 3, signaler le rejet de 2 et compter deux acceptations. Si nombre vaut 1, seule la première facture est traitée. Essaie ensuite zéro pour vérifier que le compteur reste à zéro. Laisse VARYING faire avancer le rang, même après un rejet.",
            code:
                "identification division.\nprogram-id. pointage.\ndata division.\nworking-storage section.\n01 nombre pic 9 value 3.\n01 rang-ligne binary-long.\n01 acceptees pic 9 value 0.\nprocedure division.\n    perform varying rang-ligne from 1 by 1 until rang-ligne > nombre\n        perform controler\n    end-perform\n    display \"Acceptees=\" acceptees\n    stop run.\ncontroler.\n    if rang-ligne = 2\n        display \"Rejet de la ligne 2\"\n    else\n        add 1 to acceptees\n    end-if.",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que fait la boucle si nombre vaut zéro ?',
            [
              'Un passage avec indice zéro',
              'Un passage avec indice un',
              'Aucun passage car le test d’arrêt est déjà vrai',
            ],
            2,
            'Le test par défaut précède le corps : indice démarre à un et un > zéro termine immédiatement la répétition.',
          ),
          QuizQuestion(
            "Un collègue ajoute ADD 1 TO rang-ligne dans la branche du rejet. Pour trois factures, pourquoi le bilan tombe-t-il à une seule acceptation ?",
            [
              "Le rejet remet le compteur des acceptations à zéro.",
              "Au rejet, le rang passe à 3 dans le paragraphe puis à 4 avec VARYING. La troisième facture est sautée.",
              "Le retour du paragraphe relance la boucle au rang 1.",
            ],
            1,
            "Le pas BY 1 s’applique après le corps de la boucle. Retire l’incrément du paragraphe et vérifie que la facture suivant le rejet est de nouveau comptée.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tables et recherche',
        'OCCURS définit des répétitions ; index et sous-indices ont des usages distincts. Une recherche suppose des bornes et parfois un ordre préalable.',
        'identification division.\nprogram-id. atelier.\ndata division.\nworking-storage section.\n01 lignes.\n   05 montant pic 9(5)v99 occurs 100 times.\n01 nombre pic 9(3) value 2.\n01 indice binary-long.\n01 total pic 9(8)v99 value 0.\nprocedure division.\n    initialize lignes\n    move 1.25 to montant(1)\n    move 2.50 to montant(2)\n    if nombre > 100\n        display "Capacite depassee"\n        move 1 to return-code\n    else\n        perform varying indice from 1 by 1 until indice > nombre\n            add montant(indice) to total\n        end-perform\n        display total\n    end-if\n    stop run.',
        'Agrège des lignes avec capacité maximale, liste vide et dépassement contrôlé.',
        'Accéder au-delà du nombre de lignes chargé peut lire une zone sans donnée métier valide.',
        documentTopics: [
          'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#OCCURS',
          'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#SEARCH-ALL',
        ],
        sections: [
          LessonSection(
            "Protéger la dernière case avant l’écriture",
            "Réduis la table à deux lignes pour voir exactement quand elle se remplit. Le compteur commence à zéro. Le premier ajout place 125 centimes en position 1. Le second occupe la dernière case avec un montant nul, autorisé ici. La troisième demande, 300 centimes, doit être refusée avant de calculer un sous-indice hors limites. Contrôle la dernière ligne affichée. Elle doit toujours indiquer deux montants, 125 et 000.",
            code:
                "identification division.\nprogram-id. chargement.\ndata division.\nworking-storage section.\n01 panier.\n   05 centimes pic 9(3) occurs 2 times.\n01 nombre pic 9 value 0.\n01 a-charger pic 9(3).\nprocedure division.\n    move 125 to a-charger\n    perform ajouter\n    move 0 to a-charger\n    perform ajouter\n    move 300 to a-charger\n    perform ajouter\n    display nombre \" : \" centimes(1) \" et \" centimes(2)\n    stop run.\najouter.\n    if nombre >= 2\n        display \"Panier plein\"\n    else\n        add 1 to nombre\n        move a-charger to centimes(nombre)\n    end-if.",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi conserver nombre en plus de la capacité OCCURS 100 ?',
            [
              'Pour parcourir seulement les occurrences réellement chargées',
              'Pour modifier automatiquement la capacité physique',
              'Pour convertir les montants en texte',
            ],
            0,
            'La zone allouée et les lignes valides sont deux informations. Un accès dans la capacité peut encore viser une occurrence qui n’a aucune donnée métier.',
          ),
          QuizQuestion(
            "Un lot précédent occupait deux cases. On remet nombre à 0 puis on charge seulement 040. Le rapport affiche aussi un ancien 125. Où chercher le défaut ?",
            [
              "Dans la valeur 040, qui devrait occuper deux cases.",
              "Dans OCCURS, qui duplique le dernier montant reçu.",
              "Dans la boucle du rapport, qui lit encore deux cases au lieu de s’arrêter à nombre.",
            ],
            2,
            "La remise à zéro du compteur laisse les anciennes données en mémoire. Une seule case appartient au nouveau lot. Le rapport doit donc s’arrêter après la première, même si la seconde contient un nombre plausible.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fichiers séquentiels et statuts',
        "SELECT associe entree à notes-atelier.txt et FD décrit la zone de lecture. Pour cet essai, prépare une ligne contenant Carte. Chaque opération remplace les deux caractères de FILE STATUS. Après READ, le programme accepte une ligne complète au statut 00 et termine normalement au statut 10. Le statut 35 à l’ouverture indique un fichier non optionnel introuvable. En GnuCOBOL 3.2, avec PIC X(80), une ligne de 81 lettres ASCII peut être fractionnée (06) ou tronquée (04) selon COB_LS_SPLIT. Le lot refuse ces deux résultats. Contrôle aussi le statut de CLOSE.",
        'identification division.\nprogram-id. atelier.\nenvironment division.\ninput-output section.\nfile-control.\n    select not optional entree assign to "notes-atelier.txt"\n        organization line sequential file status etat.\ndata division.\nfile section.\nfd entree.\n01 ligne pic x(80).\nworking-storage section.\n01 etat pic xx.\n01 fin pic 9 value 0.\nprocedure division.\n    move 0 to return-code\n    open input entree\n    if etat = "00"\n        perform until fin = 1\n            read entree end-read\n            evaluate etat\n                when "00" display function trim(ligne trailing)\n                when "10" move 1 to fin\n                when other\n                    display "Lecture refusee, statut=" etat\n                    move 1 to fin return-code\n            end-evaluate\n        end-perform\n        close entree\n        if etat not = "00"\n            display "Fermeture refusee, statut=" etat\n            move 1 to return-code\n        end-if\n    else\n        display "Ouverture refusee, statut=" etat\n        move 1 to return-code\n    end-if\n    stop run.',
        'Lis un lot avec statuts, rapport des rejets et fermeture systématique.',
        'Traiter toute erreur de lecture comme une fin normale peut livrer un bilan incomplet.',
        documentTopics: [
          'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#SELECT',
          'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#READ',
          'gnucobol-manual-3b387764ec5c65a4210e',
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#CLOSE",
          "https://gnucobol.sourceforge.io/doc/gnucobol.html#File-I_002fO",
        ],
        sections: [
          LessonSection(
            "Garder la trace de la première lecture",
            "Ce contrôle lit uniquement la première ligne. Prépare notes-atelier.txt avec Carte et compare les deux codes affichés. READ et CLOSE donnent chacun 00. Vide ensuite complètement le fichier. La lecture donne 10 et la fermeture peut toujours réussir avec 00. Enfin, renomme le fichier pour provoquer 35 à l’ouverture. Le programme s’arrête avant READ et CLOSE. Repère le MOVE qui garde le résultat de lecture disponible après la fermeture.",
            code:
                "identification division.\nprogram-id. premiere-ligne.\nenvironment division.\ninput-output section.\nfile-control.\n    select not optional entree assign to \"notes-atelier.txt\"\n        organization line sequential file status etat.\ndata division.\nfile section.\nfd entree.\n01 ligne pic x(80).\nworking-storage section.\n01 etat pic xx.\n01 etat-lecture pic xx.\nprocedure division.\n    open input entree\n    if etat not = \"00\"\n        display \"OPEN=\" etat\n        stop run returning 1\n    end-if\n    read entree end-read\n    move etat to etat-lecture\n    evaluate etat-lecture\n        when \"00\" display function trim(ligne trailing)\n        when \"10\" display \"Fichier vide\"\n        when other move 1 to return-code\n    end-evaluate\n    close entree\n    display \"READ=\" etat-lecture \" CLOSE=\" etat\n    if etat not = \"00\" move 1 to return-code end-if\n    stop run.",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quel statut READ autorise l’affichage d’une nouvelle ligne ?',
            [
              '10, car la fin conserve le tampon',
              '00',
              'Tout statut après OPEN réussi',
            ],
            1,
            '00 annonce une lecture réussie. 10 termine normalement sans nouvelle ligne ; les autres statuts demandent un traitement spécifique.',
          ),
          QuizQuestion(
            "Un collègue déplace MOVE etat TO etat-lecture juste après CLOSE. Sur un fichier vide, le journal indique READ=00 CLOSE=00. Comment retrouver le véritable statut de lecture ?",
            [
              "Copier etat dès la fin de READ, avant toute autre opération sur entree.",
              "Déduire la fin du fichier de la présence d’espaces dans ligne.",
              "Relire entree juste après CLOSE pour rétablir le premier statut.",
            ],
            0,
            "CLOSE a remplacé le 10 de fin de fichier par son propre 00. Une ligne remplie d’espaces pourrait être une vraie ligne. Seule la copie immédiate conserve le résultat du READ.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tri et ruptures',
        'Le tri d’une table ordonne ses occurrences selon une clé ; il ne faut pas le confondre avec SORT sur un fichier SD et ses procédures d’entrée/sortie. Une rupture est un changement de clé entre deux lignes triées : elle déclenche l’édition du groupe précédent, puis sa remise à zéro. Le premier groupe doit être initialisé avant le parcours et le dernier édité après lui. Cette table fixe contient trois lignes ; un vrai lot utilise un compte chargé distinct de sa capacité et saute initialisation et édition finale quand ce compte est nul. Ici le rapport doit grouper A pour 5 puis B pour 4.',
        'identification division.\nprogram-id. atelier.\ndata division.\nworking-storage section.\n01 donnees.\n   05 ligne occurs 3 times.\n      10 client pic x.\n      10 montant pic 9(4).\n01 indice binary-long.\n01 precedent pic x.\n01 sous-total pic 9(6) value 0.\nprocedure division.\n    move "B" to client(1)\n    move 4 to montant(1)\n    move "A" to client(2) client(3)\n    move 2 to montant(2)\n    move 3 to montant(3)\n    sort ligne on ascending key client\n    move client(1) to precedent\n    perform varying indice from 1 by 1 until indice > 3\n        if client(indice) not = precedent\n            perform editer\n            move 0 to sous-total\n            move client(indice) to precedent\n        end-if\n        add montant(indice) to sous-total\n    end-perform\n    perform editer\n    stop run.\nediter.\n    display precedent ":" sous-total.',
        'Produis un rapport par client avec ordre, sous-totaux et total général vérifiables.',
        'Oublier la dernière rupture perd le sous-total du dernier groupe.',
        documentTopics: [
          'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#SORT',
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Table-SORT",
        ],
        sections: [
          LessonSection(
            "Détecter un rapport qui sépare deux achats du même client",
            "Dans une copie du programme, remplace le bloc allant du premier MOVE au SORT inclus par ces lignes. Avant le tri, A apparaît de part et d’autre de B. Vérifie qu’après le tri le rapport indique 5 pour A et 7 pour B. Remplace ensuite B par A. Le rapport doit contenir une seule ligne de 12. Rétablis B et commente seulement SORT avec *>. Tu obtiens A pour 2, B pour 7 puis A pour 3. La somme reste exacte, mais le client A reçoit deux lignes.",
            code:
                "    move \"A\" to client(1) client(3)\n    move \"B\" to client(2)\n    move 2 to montant(1)\n    move 7 to montant(2)\n    move 3 to montant(3)\n    sort ligne on ascending key client",
          ),
        ],
        questions: [
          QuizQuestion(
            'Pourquoi appeler editer après la boucle ?',
            [
              'Pour trier une seconde fois',
              'Pour effacer le dernier montant',
              'Pour émettre le dernier groupe, qui ne rencontre plus de clé suivante',
            ],
            2,
            'Les changements de clé émettent seulement les groupes précédents. Un lot vide doit, lui, éviter cette édition finale sans groupe.',
          ),
          QuizQuestion(
            "Le rapport doit maintenant afficher un sous-total par client et par mois. Pour A, les mois arrivent dans l’ordre 02, 01, 02. Quelle modification garantit un seul sous-total par couple ?",
            [
              "Trier par client seulement et déclencher la rupture à chaque nouveau mois rencontré.",
              "Trier par client puis par mois et ouvrir un groupe dès que l’un des deux champs change.",
              "Trier par mois seulement et conserver la rupture sur le client seul.",
            ],
            1,
            "Le tri sur les deux champs rapproche toutes les lignes d’un même couple. La comparaison doit porter sur ces mêmes champs pour ne fusionner ni deux mois d’un client ni deux clients d’un mois.",
          ),
        ],
      ),
      ProfessionalModule(
        'Interopérabilité et reprise',
        'Les copies de structure et interfaces d’appel demandent une disposition exacte des champs. Une reprise de lot doit identifier ce qui a déjà été appliqué.',
        '*> Fichier atelier.cob\nidentification division.\nprogram-id. atelier.\ndata division.\nworking-storage section.\n01 quantite pic s9(3) value 3.\n01 total pic 9(4) value 0.\n01 statut pic 9 value 9.\nprocedure division.\n    call "calcul-prix" using by reference quantite total statut\n        on exception\n            display "Sous-programme absent"\n            move 1 to return-code\n        not on exception\n            if statut = 0 display total\n            else display "Quantite refusee" end-if\n    end-call\n    stop run.\n\n*> Fichier calcul-prix.cob, a enregistrer separement\nidentification division.\nprogram-id. calcul-prix.\ndata division.\nlinkage section.\n01 quantite pic s9(3).\n01 total pic 9(4).\n01 statut pic 9.\nprocedure division using by reference quantite total statut.\n    move 1 to statut\n    if quantite < 0 or quantite > 99 goback end-if\n    compute total = quantite * 4\n    move 0 to statut\n    goback.',
        'Sépare les fichiers puis compile cobc -x -free -Wall -debug atelier.cob calcul-prix.cob -o atelier. Attends 0012. Vérifie quantités 0, 99, -1 et 100, puis un nom de CALL absent : refuse un total ancien quand statut vaut 1. Pour le projet de lot, documente séparément identifiant de lot, journal de décisions et publication des résultats ; CALL n’apporte pas de transaction ni de reprise automatique.',
        'Deux programmes d’accord sur les noms peuvent encore être en désaccord sur taille, signe ou encodage des champs.',
        documentTopics: [
          'https://gnucobol.sourceforge.io/HTML/gnucobpg.html#CALL',
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#GOBACK",
        ],
        sections: [
          LessonSection(
            "Empêcher la reprise d’un ancien montant",
            "Dans une copie d’atelier.cob, remplace la partie qui commence à PROCEDURE DIVISION par ce bloc. Utilise le même calcul-prix.cob. Pour 4 articles, note 0016. À la limite de 99, le total passe à 0396. Avec 100, le sous-programme fixe le statut à 1 et revient avant le calcul. La zone total contient toujours 0396. Le contrôle du statut empêche de publier ce montant une deuxième fois. Le 9 placé avant chaque appel permet aussi de repérer un retour sans décision.",
            code:
                "procedure division.\n    move 4 to quantite\n    perform chiffrer\n    move 99 to quantite\n    perform chiffrer\n    move 100 to quantite\n    perform chiffrer\n    stop run.\nchiffrer.\n    move 9 to statut\n    call \"calcul-prix\" using by reference quantite total statut\n        on exception\n            display \"Appel impossible\"\n            stop run returning 1\n    end-call\n    evaluate statut\n        when 0 display \"A publier = \" total\n        when 1 display \"Quantite refusee\"\n        when other\n            display \"Statut inattendu\"\n            stop run returning 1\n    end-evaluate.",
          ),
        ],
        questions: [
          QuizQuestion(
            'Que transmet BY REFERENCE dans ce contrat ?',
            [
              'L’adresse de champs dont la disposition doit correspondre',
              'Une copie profonde de tous les fichiers',
              'Une transaction automatique avec reprise',
            ],
            0,
            'Le sous-programme voit les mêmes zones. Ordre, taille, signe et usage des paramètres font partie de l’interface ; CALL ne fournit pas de reprise métier.',
          ),
          QuizQuestion(
            "L’appelant passe désormais uniquement le dernier argument, statut, BY CONTENT. Pour 4 articles, total devient 0016 mais statut reste à 9 chez l’appelant. Quelle correction rétablit l’échange prévu ?",
            [
              "Initialiser statut à 0 avant chaque appel pour supposer la réussite.",
              "Repasser statut BY REFERENCE pour recevoir la décision du sous-programme.",
              "Passer aussi total BY CONTENT pour recevoir les deux champs ensemble.",
            ],
            1,
            "BY CONTENT donne au sous-programme une copie de statut. Ses écritures sur la copie laissent le 9 d’origine intact. Le contrat exige deux sorties partagées, total et statut.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et exploitation des lots',
        'Un lot fiable produit des comptes de contrôle : lus, acceptés, rejetés et montants. La compilation et l’exploitation doivent être reproductibles avec fichiers d’entrée conservés.',
        "# Terminal Linux ou WSL, dans le dossier de facture.cob\ncobc -V\ncobc -x -free -Wall -debug facture.cob -o facture && ./facture",
        'Livre facturation, jeux d’essai, bilan rapproché et procédure de reprise documentée.',
        'Un programme qui termine sans erreur système peut quand même produire des totaux métier faux.',
        documentTopics: [
          'gnucobol-manual-214a7cf941be75bd4816',
          'gnucobol-manual-e924cffbaea841f7d048',
          "https://gnucobol.sourceforge.io/HTML/gnucobpg.html#STOP",
        ],
        sections: [
          LessonSection(
            "Déceler un centime de trop malgré des comptes justes",
            "Enregistre ce contrôle autonome dans facture.cob. Dans le terminal, && lance le programme si la compilation réussit. Le lot témoin comporte deux factures de 125 et 250 centimes et une ligne rejetée. Calcule à part le montant attendu de 375 centimes. Avec trois lignes lues, deux acceptées, une rejetée et 375 centimes, le bilan est conforme. Pour un lot vide, mets les cinq champs à zéro. Repars enfin du lot témoin en changeant uniquement le montant obtenu en 376. Les comptes restent justes, mais le programme signale un écart et renvoie le code 1.",
            code:
                "identification division.\nprogram-id. facture.\ndata division.\nworking-storage section.\n01 lues pic 9(3) value 3.\n01 acceptees pic 9(3) value 2.\n01 rejetees pic 9(3) value 1.\n01 obtenu-centimes pic 9(6) value 375.\n01 attendu-centimes pic 9(6) value 375.\nprocedure division.\n    evaluate true\n        when lues not = acceptees + rejetees\n            display \"Ecart de lignes\"\n            stop run returning 1\n        when obtenu-centimes not = attendu-centimes\n            display \"Ecart de montant\"\n            stop run returning 1\n        when other\n            display \"Bilan conforme\"\n            stop run returning 0\n    end-evaluate.",
          ),
        ],
        questions: [
          QuizQuestion(
            'Quelle égalité de comptes vérifier dans le bilan du lot ?',
            [
              'Acceptés = nombre de clients dans tous les cas',
              'Lus = acceptés + rejetés, avec unités et totaux rapprochés',
              'Code zéro = tous les montants exacts',
            ],
            1,
            'Le code de sortie renseigne l’issue technique choisie. Les comptes et montants indépendants révèlent pertes, doublons ou erreurs de calcul.',
          ),
          QuizQuestion(
            "Deux factures F17 et F18 valent chacune 250 centimes. Après une reprise, F17 apparaît deux fois et F18 a disparu. Quel contrôle détectera l’erreur malgré le bon total de 500 centimes ?",
            [
              "Comparer les identifiants publiés et leur nombre d’apparitions aux factures attendues.",
              "Recalculer la moyenne des deux montants publiés.",
              "Vérifier une deuxième fois que le programme renvoie zéro.",
            ],
            0,
            "Les deux lignes ont la même valeur, ce qui masque l’échange dans la somme et la moyenne. On attend une occurrence de chaque identifiant. Le pointage révèle deux F17 et aucune F18.",
          ),
        ],
      ),
    ],
  ),
};
