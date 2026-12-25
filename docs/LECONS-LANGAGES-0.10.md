# Fondations des langages — compléments pédagogiques 0.10

Relecture du 6 décembre 2026 des **19 parcours de `app/lib/data/foundations_languages.dart`**, depuis le point de vue d’un débutant absolu. **21 étapes distinctes** complètent les lacunes observées dans Java, C++, C#, Kotlin, Rust, Swift, Ruby et Go : le fichier passe de **172 à 193 étapes**. Ce nombre décrit les ajouts justifiés par le contenu ; il ne fixe aucun quota pour la suite.

Les trois fichiers du dépôt écrits par cette mission sont :

- `app/lib/data/foundations_languages.dart` ;
- `app/test/language_foundations_completion_test.dart`, nouveau ;
- ce bilan.

Le contrôle avant/après retrouve les **172 identifiants antérieurs dans leur ordre relatif**, les **19 introductions strictement identiques**, et les exemples, langages de code, modèles initiaux, solutions et réponses de quiz des anciennes étapes inchangés. Les nouveaux identifiants restent de la forme `${courseId}-zero-${topic.id}` grâce au catalogue existant. Aucun fichier de progression, catalogue, index, source documentaire ou fichier confié à une autre mission n’a été modifié. Les étapes n’ajoutent aucun correcteur structurel pour simuler l’exécution d’un langage.

## Changements par parcours

| Parcours effectivement relu | Avant → après | Compléments et corrections de cette passe |
| --- | ---: | --- |
| Python | 10 → 10 | Relecture des étapes d’installation, valeurs, affectation, diagnostic, condition, liste, boucle, accumulation et fonction. Aucun nouvel ajout dans cette passe. |
| JavaScript | 11 → 11 | Relecture de la console, des fichiers web, valeurs, variables, tableaux, parcours, objets et retours de fonction. Aucun nouvel ajout dans cette passe. |
| TypeScript | 12 → 12 | Relecture de la compilation stricte, des bases JavaScript reprises localement, annotations, tableaux, objets, interfaces et unions. Aucun nouvel ajout dans cette passe. |
| Java | 8 → 11 | `compiler-diagnostics` provoque puis corrige un nom absent et une ponctuation manquante ; il distingue le source courant d’une ancienne classe. `array-basics` prépare indices, remplacement, `length` et tableau vide avant `arrays-loops`. `instances` sépare classe, constructeur, champ, instance et méthode sur un objet, avec deux compteurs indépendants dans un seul `Bonjour.java`. `conditions` définit maintenant référence et `null` avant l’explication de `equals`. |
| C# | 8 → 10 | `list-basics` prépare `List<string>`, `new`, `Add`, remplacement, `Count`, indices et liste vide avant `foreach`. `shared-instance` montre qu’une affectation de variable de classe partage la référence, puis compare avec un nouveau `Profil`. L’environnement explique le remplacement complet de `Program.cs` et `dotnet --list-sdks` quand seul le runtime est présent. |
| Go | 8 → 11 | `unused-diagnostics` fait observer séparément variable et import inutilisés. `slice-basics` prépare indices, `len`, remplacement, `append` et slice vide avant `range`. `slice-sharing` distingue description partagée et stockage indépendant avec `make` puis `copy`, en faisant varier l’ordre de la copie et de l’écriture. Le terminal est défini localement ; la procédure demande un seul exemple `main.go` à la fois. |
| Ruby | 10 → 12 | `string-interpolation` prépare un message contenant un nombre avec `#{...}` et distingue texte déjà construit et nouvelle interpolation. `each-block` introduit un bloc avec `do`, `end` et `\|nombre\|` avant la transformation par `map`, avec accumulateur et cas vide. La consigne de condition remplace maintenant concrètement le test par `0`, au lieu de demander de saisir un `if 0` incomplet. |
| Kotlin | 9 → 11 | `list-basics` sépare liste mutable, vue `List`, liaison `val`, `add`, remplacement et contenu partagé avant le parcours. `safe-number` applique `toIntOrNull`, le test de présence et le smart cast avant un calcul, en distinguant zéro, texte invalide et entier hors capacité. L’environnement exige une recompilation réussie avant le lancement d’un JAR qui pourrait être ancien. |
| Lua | 8 → 8 | Relecture de l’environnement Lua 5.4, des valeurs, variables locales, conditions, séquences, tables, `ipairs` et fonctions. Aucun nouvel ajout dans cette passe. |
| Luau | 8 → 8 | Relecture des outils autonomes, types, tables, indices à partir de 1, convention du nom `_` et fonctions. Aucun nouvel ajout dans cette passe. |
| C | 8 → 8 | Relecture du cadre complet, des formats `printf`, variables initialisées, bornes de tableau, fonction par valeur puis passage d’adresse. Aucun nouvel ajout dans cette passe. |
| C++ | 9 → 12 | `string-values` introduit réellement `std::string`, son en-tête, l’assemblage de texte et la copie indépendante. `vector-basics` prépare méthodes, `push_back`, remplacement, `size`, `at`, vecteur vide et limites avant le parcours. `block-lifetime` rend visibles portée et fin de vie avant le propriétaire `unique_ptr` de l’étape RAII existante. `+=` est développé localement dans la fonction par référence. |
| Rust | 11 → 14 | `mutable-borrow` complète l’emprunt partagé par un accès de modification `&mut`, une méthode `push_str` et un conflit contrôlé. `option-values` enseigne énumération, variante, `Some`, `None` et `match` avant `Result`. `vectors` distingue tableau fixe et `Vec`, puis `get` avec `Option<&i32>` pour traiter une position absente. L’explication de `Result` reprend explicitement le raisonnement acquis avec `Option`. |
| Assembleur | 8 → 8 | Relecture de la cible Linux x86-64/NASM, code de sortie, registres, octets, branche, boucle et routine `call`/`ret`. Aucun nouvel ajout dans cette passe. |
| Verilog | 8 → 8 | Relecture de la simulation Icarus, bits, signaux, relation continue, ports, banc de test, choix et front d’horloge. Aucun nouvel ajout dans cette passe. |
| Solidity | 9 → 9 | Relecture de Remix VM, du rappel JavaScript, des types, état, fonctions, refus, boucle bornée et appelant. Aucun nouvel ajout dans cette passe. |
| Swift | 9 → 12 | `array-basics` prépare modification, `append`, `count`, tableau vide et comportement de valeur avant le parcours. `safe-number` utilise `Int(texte)` et `if let`, avec succès, zéro, texte vide et refus. `structures` définit propriétés, instance, initialiseur par propriétés et copie, puis distingue `let` sur l’instance et sur une propriété. L’environnement donne maintenant le lancement explicite `swiftc bonjour.swift -o bonjour.exe` puis `.\bonjour.exe` pour PowerShell Windows, ainsi que les commandes macOS/Linux. La compétence `write-swift` a guidé le choix d’un petit type valeur. |
| Dart | 9 → 9 | Relecture du programme autonome, variables, liste mutable sous `final`, fonction, valeur absente et `Future`. Aucun nouvel ajout dans cette passe. |
| COBOL | 9 → 9 | Relecture du format libre, divisions, champs `PIC`, remplacement, calcul, décision, répétition et paragraphe appelé. Aucun nouvel ajout dans cette passe. |

Chaque ajout comporte une explication française, un programme complet, son déroulement avec résultat attendu, une tâche modifiable, un quiz à trois réponses plausibles et une ancre. Les cas vides sont décrits en retirant aussi les accès devenus invalides ; ils ne demandent pas de remplacer aveuglément une collection non vide par une collection vide en conservant des lectures hors limites.

Les manipulations passent par les outils réels : `javac` puis `java`, `dotnet run`, `go fmt .` puis `go run .`, `ruby bonjour.rb`, `kotlinc` puis `java -jar`, `g++` puis l’exécutable, `cargo check`/`cargo run`, et l’outil Swift décrit dans l’environnement. Les instructions indiquent où remplacer le fichier entier et comment relancer. Le quiz, les XP et le carnet n’attestent pas à eux seuls que ces commandes ont été exécutées.

## Documents effectivement consultés

Les explications et exercices sont des **adaptations pédagogiques rédigées pour ces parcours**. Ils ne sont pas présentés comme des traductions ou des citations intégrales des manuels. L’ordre et les exemples ont été simplifiés pour enseigner leurs prérequis. Les textes originaux n’ont pas été réécrits dans les assets documentaires.

Les fichiers `RELECTURE-LANGAGES-0.9.md`, `EXIGENCE-PEDAGOGIQUE.md`, `manuals/PEDAGOGIE-DOCUMENTS.md`, le type `FoundationTopic`, sa conversion en leçon et la gestion existante des sauvegardes ont été lus. Les cinq PDF fournis concernent Python et le web ; aucune lecture de ces PDF n’est attribuée aux nouveaux ajouts Java, C++, C#, Go, Ruby, Kotlin, Rust ou Swift. La présente passe s’appuie sur les corps locaux suivants, effectivement ouverts, et sur les pages externes précisées après le tableau.

| Manuel local | Passages originaux lus pour les ajouts |
| --- | --- |
| `csharp-manual.json` | « Modifier le contenu de la liste » (`4792fa1b50a7ed041582`), « Augmenter et réduire une séquence avec List<T> » (`509a1572d5f2119547e1`), « L’affectation partage une référence » (`ebfd0b7aa7314ffe9c5b`). |
| `go-tutorials.json` | « Unused imports and variables » (`3e677c16bf4cf56a41d8`), « Slice types » (`d439db92ba129fb83890`), « Appending to and copying slices » (`ea8090c7f7494966222b`), « Index expressions » (`432bfd3520b67fed6530`). |
| `ruby-manual.json` | « Double-Quoted String Literals » (`e386d369f006c032a698`), « Block Argument » de la syntaxe des appels (`6af0138e62c6298dd6d1`), « Methods for Iterating » de `Array` (`bd43509e3f1c302041d5`). Les sections homonymes d’autres types ne sont pas utilisées à sa place. |
| `kotlin-manual.json` | « List » du tour (`8304219f9d005ec6d173`), « List » des types de collection (`d82aa3cdce52947c0d3d`), « String conversion » (`08dfb13222c0e4f598e4`), « Check for null with the if conditional » (`58d65c40ed12986e9bfb`). |
| `rust-book.json` | « Mutable References » (`2b248113855e7b91c4bb`), « The Option Enum » (`038c56a41986acb4c43a`), « The Option<T> match Pattern » (`3fbd5f9b97ffc51478f2`), création, mise à jour et lecture d’un vecteur (`ad3f7b0a84b4594dfb54`, `94382fc49bfb3434ded1`, `385eabb930e384a0325e`). |
| `swift-book.json` | « Accessing and Modifying an Array », « Creating an Empty Array », « Optionals », « Optional Binding », « Definition Syntax », « Structure and Class Instances », « Memberwise Initializers for Structure Types », « Structures and Enumerations Are Value Types » et « Stored Properties of Constant Structure Instances ». Le snapshot local vient du commit `16a2a4caa408c86fc85bde1e1dfff4745b6e454c` du Swift Book. |

Ces **29 corps distincts** sont présents dans les parties indiquées par leurs index ; le contrôle indépendant vérifie aussi les SHA-256 de ces parties. Les passages complémentaires lus pour se repérer, dont l’introduction à `List<T>`, ne sont pas comptés comme des preuves supplémentaires de couverture des ajouts.

En l’absence de manuels locaux Java et `cpp-draft.json`, ces pages ont été lues sur Internet :

- Oracle : [Common Problems](https://docs.oracle.com/javase/tutorial/getStarted/problems/index.html), [Arrays](https://docs.oracle.com/javase/tutorial/java/nutsandbolts/arrays.html), [Objects](https://docs.oracle.com/javase/tutorial/java/javaOO/objects.html), [Providing Constructors](https://docs.oracle.com/javase/tutorial/java/javaOO/constructors.html) ; l’[API `String.equals` de Java 21](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/String.html#equals(java.lang.Object)) a aussi été lue précisément pour la condition sur texte et `null`. Les tutoriels historiques visent JDK 8 ; les petites constructions retenues sont conservées dans le cadre JDK 21 ou ultérieur du cours.
- Brouillon C++ : [en-tête string](https://eel.is/c++draft/string.syn), [constructeurs et affectations de string](https://eel.is/c++draft/string.cons), [vector](https://eel.is/c++draft/vector), [exigences générales des conteneurs](https://eel.is/c++draft/container.reqmts), [conteneurs séquentiels, dont `at`](https://eel.is/c++draft/sequence.reqmts), [portée de bloc](https://eel.is/c++draft/basic.scope.block) et [déclaration et destruction des variables locales](https://eel.is/c++draft/stmt.dcl). Le brouillon servi cite le commit `52a6c452fec27a8cc09f6930961ef26517006828` ; seules des constructions disponibles en C++20 sont employées.
- Swift.org : [installation Windows](https://www.swift.org/install/windows/), [Getting Started](https://www.swift.org/getting-started/) et [Build a Command-line Tool](https://www.swift.org/getting-started/cli-swiftpm/) ont été consultés pour le contexte des outils. Ils ne constituent pas une installation ou un essai de Swift sur le poste.

Les liens Oracle et C++ des ajouts restent des URL explicites ; ce sont **11 URL distinctes**, auxquelles s’ajoute la référence exacte à `String.equals` dans une ancienne étape corrigée. Ils ne deviennent pas des manuels hors connexion par leur seule présence dans `documentTopics`. Le test ne prétend pas vérifier leur contenu par HTTP. La tentative de consultation de `vector.access` a reçu une 404 ; la règle de `at` a donc été lue dans `sequence.reqmts` et c’est cette URL valide qui est utilisée.

## Vérifications et preuves

Les contrôles de source et les exemples s’exécutent dans un dossier temporaire hors du dépôt. Leur préfixe commun est `C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\language-foundations-0.10-`.

| Vérification | Résultat |
| --- | --- |
| `dart format --output=none --set-exit-if-changed lib/data/foundations_languages.dart test/language_foundations_completion_test.dart` | `Formatted 2 files (0 changed)`. Le format a été appliqué par patch après comparaison de la sortie du formateur. |
| `dart analyze lib/data/foundations_languages.dart test/language_foundations_completion_test.dart` | `No issues found!`. |
| Export pur : `dart --packages=.dart_tool/package_config.json tool/export_foundations.dart <temp>/language-foundations-0.10-export.json` | Export réussi. Le résultat global lit aussi les fichiers des autres missions ; seule la sélection des 19 langages, **193 étapes**, est attribuée ici. |
| `python -B -X utf8 <temp>/language-foundations-0.10-check.py review` | **172 étapes antérieures conservées**, **19 introductions identiques**, exemples/modèles/solutions/langages/quiz antérieurs inchangés, **21 ajouts**, **29 corps locaux distincts**, empreintes de leurs parties conformes. |
| Java — JDK 25.0.3, cible `--release 21` | **10 modèles compilés puis exécutés**, **18 exécutions réussies au total** avec comparaison exacte des sorties, **2 refus de compilation volontaires** confirmés. Les deux anciennes classes copiées avant les refus gardent leur SHA-256 et ne sont pas exécutées. |
| Kotlin — 2.3.20, cible JVM 21, JRE 25.0.3 | **10 modèles compilés puis exécutés**, **18 exécutions réussies au total** avec comparaison exacte des sorties, **2 refus de compilation volontaires** confirmés. |
| Tests/build Flutter, Gradle, `pub get` et commit | **Aucun lancement par cette mission**. |

Le JDK et Kotlin ne figurent pas dans le PATH contrôlé, mais existent dans Android Studio : `C:\Program Files\Android\Android Studio\jbr\bin\javac.exe` annonce **25.0.3**, et le compilateur `plugins\Kotlin\kotlinc\bin\kotlinc.bat` annonce **2.3.20**, avec ce JRE 25.0.3. Ils sont appelés par leur chemin explicite. `dotnet --list-sdks` ne retourne aucun SDK. Aucun `g++`, `rustc`, `swift`, `ruby` ou `go` n’est accessible dans le PATH relevé. Aucune installation n’a été lancée.

Le banc Java vérifie les programmes des étapes `introduction`, `values`, `variables`, `compiler-diagnostics`, `numeric-conditions`, `conditions`, `array-basics`, `arrays-loops`, `methods` et `instances`. Les huit variantes exécutées confirment la réparation du programme après diagnostic, un tableau de trois éléments, un tableau vide correctement adapté, les deux compteurs indépendants à 4 et 5, les comparaisons avec `null` et avec un autre titre, le stock positif et les deux résultats de `tripler`. Les deux variantes refusées isolent `cannot find symbol` et `';' expected`.

Le banc Kotlin vérifie les programmes des étapes `introduction`, `values`, `variables`, `conditions`, `list-basics`, `lists-loops`, `functions`, `nullability`, `safe-number` et `lambdas-filter`. Les huit variantes exécutées confirment les conversions de zéro, d’un texte invalide, d’un entier hors capacité et du texte vide ; l’ajout visible dans la vue `List` ; la liste vide ; le nom présent et le nom vide. Les refus vérifient `lecture.add(...)` et la réaffectation de `nom` déclaré `val`. Un premier lancement avait dépassé la limite de 45 secondes du banc ; la reprise terminée avec une limite de 90 secondes par commande apporte les résultats ci-dessus.

Pour reproduire ces contrôles sans Flutter depuis la racine :

```powershell
python -B -X utf8 'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\language-foundations-0.10-check.py' review
python -B -X utf8 'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\language-foundations-0.10-check.py' java
python -B -X utf8 'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\language-foundations-0.10-check.py' kotlin
```

Chaque cas Java est enregistré dans un sous-dossier isolé sous `language-foundations-0.10-java-runs`, avec un `Bonjour.java` complet. Le script appelle `javac --release 21 Bonjour.java`, puis `java -cp . Bonjour` seulement après une compilation réussie, par les chemins de JDK cités ci-dessus. `language-foundations-0.10-java.json` conserve les commandes, codes de sortie, sorties attendues et sorties réellement observées. `language-foundations-0.10-review.json` conserve les correspondances et empreintes des parties ; `language-foundations-0.10-before.dart` est l’instantané initial de comparaison. L’empreinte SHA-256 finale des fondations est `aa870097741f1e7d2defac81a858f0f0ca72dc665f9b6f7c652734b8adee7de1`. La preuve Java porte sur l’état précédant la précision de procédure Swift ; les dix fichiers Java exécutés ont ensuite été comparés aux exemples finaux et restent strictement identiques.

Les cas Kotlin sont isolés de la même manière sous `language-foundations-0.10-kotlin-runs`, chacun avec `Bonjour.kt`. Le script utilise `kotlinc Bonjour.kt -jvm-target 21 -include-runtime -d bonjour.jar`, puis `java -jar bonjour.jar` après réussite, et conserve les observations dans `language-foundations-0.10-kotlin.json`. `JAVA_HOME` est fourni au seul processus enfant afin qu’il trouve le JDK, sans changer la configuration de l’ordinateur. Les dix modèles Kotlin exécutés ont aussi été comparés aux exemples finaux : ils sont identiques. **36 exécutions de programmes et 4 refus de compilation volontaires** sont donc confirmés pour Java et Kotlin réunis ; aucune de ces commandes ne lance Gradle ou le moteur de l’application.

Le nouveau fichier de test prépare **cinq tests pour la campagne Flutter d’intégration** : conservation des 172 identifiants et de leur ordre, ordre des nouveaux prérequis, contrat complet des ajouts sans faux correcteur, existence des corps des ancres locales, et chargement/réécriture d’anciennes sauvegardes dans chacun des huit langages enrichis. Ce dernier conserve les brouillons de toutes les anciennes étapes et les 137 XP du jeu d’essai tout en proposant la première nouvelle étape. Ces tests ont été analysés, **pas exécutés dans Flutter** pendant cette mission.

Après intégration par la session parente, le test ciblé préparé est `flutter test --no-pub test/language_foundations_completion_test.dart --reporter expanded`, depuis `app/`.

## Notions encore à traiter

Cette passe complète des fondations ; elle ne certifie ni l’exhaustivité des parcours ni la maîtrise professionnelle. Les cours relus conservent notamment les approfondissements suivants hors des ajouts :

| Parcours | Notions non traitées par cette passe |
| --- | --- |
| Python | Entrées utilisateur, dictionnaires/ensembles, exceptions, fichiers, modules, environnements, tests et bibliothèques spécialisées. |
| JavaScript | DOM et événements détaillés, portée approfondie, modules, erreurs, promesses, réseau et tests dans un navigateur réel. |
| TypeScript | Paramètres génériques, discriminants avancés, configuration de projet complète, validation des données externes et tests de contrats. |
| Java | Encapsulation, visibilité détaillée, héritage/interfaces, exceptions, collections génériques, fichiers et tests automatisés. |
| C# | Nullabilité, exceptions, interfaces, collections approfondies, LINQ, fichiers, tâches asynchrones et tests. |
| Go | Structures, maps, interfaces, contrats d’erreurs propres au domaine, fichiers, tests et concurrence. |
| Ruby | Classes/modules, partage d’objets imbriqués, exceptions, fichiers, gems, tests et applications web. |
| Kotlin | Classes et classes de données, `when`, exceptions, génériques, séquences, coroutines, tests et Android. |
| Lua | Boucles numériques, métatables, modules, erreurs, fichiers et API concrète d’un hôte. |
| Luau | Variantes de tables et de types, fonctions génériques, erreurs, tests et intégration Roblox. |
| C | Chaînes et entrées, arithmétique des pointeurs, allocation/libération, contrats de durée de vie, fichiers et outils de diagnostic mémoire. |
| C++ | Classes définies par l’apprenant, constructeurs/destructeurs propres, exceptions et `try`/`catch`, itérateurs, algorithmes, templates et concurrence. |
| Rust | Structures/énumérations propres, traits, durées de vie explicites, propagation `?`, itérateurs, tests, fichiers et concurrence. |
| Assembleur | Convention d’appel complète, alignement et discipline de pile, adressage approfondi, représentation signée et interaction avec d’autres langages. |
| Verilog | Unités de temps, contraintes de largeur, états inconnus, machines à états, vérification approfondie et synthèse sur matériel. |
| Solidity | Collections et emplacements des données, appels externes, limites du gas, modèles d’autorisation, tests de contrats et interface transactionnelle. |
| Swift | Dictionnaires, énumérations, protocoles, capture des closures, erreurs, concurrence, tests et interfaces SwiftUI. |
| Dart | Classes, maps, erreurs de Future, streams, tests et intégration Flutter. |
| COBOL | Enregistrements, fichiers, erreurs de taille exercées, formatage métier, sous-programmes et interopérabilité. |

Les sorties attendues des nouveaux exemples C#, Go, Ruby, C++, Rust et Swift sont fondées sur la lecture et le déroulement de leurs règles ; elles ne sont pas présentées comme des sorties observées sur ce poste. Les installations vierges, différences entre systèmes, navigation dans l’application, boutons d’exécution et écrans restent à vérifier lors de l’intégration. Les références libres des anciennes étapes hors des passages corrigés ne sont pas toutes transformées en ancres exactes par cette mission.
