# Relecture des fondations des langages — 0.9

Seconde relecture du 6 décembre 2026, limitée à `app/lib/data/foundations_languages.dart`. Les 19 parcours comptent désormais **172 étapes** : 150 avant la refonte, 18 ajoutées lors de la première passe et **4 ajoutées dans cette seconde passe**. Les **168 identifiants présents au début de cette reprise et leur ordre relatif sont conservés**, ainsi que leurs exemples, modèles et langages de code. Les nouvelles étapes s’insèrent dans le chapitre de fondations ; aucune sauvegarde n’est migrée ou renommée.

Les trois seuls fichiers du dépôt modifiés par cette mission sont les fondations, `app/test/language_foundations_review_test.dart` et ce bilan. Les titres libres des références Python, JavaScript et TypeScript ont été remplacés par des ancres stables après lecture des passages correspondants, conformément au complément d’intégration. Les références restent des métadonnées destinées à la Documentation finale.

**Aucun test Flutter ni aucune build n’a été lancé pendant cette seconde passe**, afin de laisser la campagne globale à la session d’intégration. Le résultat de huit tests Flutter conservé plus bas appartient à la première passe. Aucun commit ni changement dans les fichiers confiés aux autres agents.

## Corrections concrètes

Chaque introduction explique maintenant comment avancer : lire, prédire, modifier un élément, observer la sortie dans l’environnement présenté à l’étape suivante, puis expliquer le résultat avec le quiz. Le mode d’emploi porte sur les manipulations réellement disponibles ; il ne prétend pas que tous les langages possèdent un moteur embarqué.

La seconde passe précise la notion de programme dans les introductions TypeScript, Ruby, Lua, C++, assembleur et Solidity, et définit localement le terminal dans Kotlin, C et C++. Verilog conserve son vocabulaire de circuits et de simulation. La boucle simple Ruby précède désormais les transformations par bloc ; Solidity prépare une somme bornée ; les routines assembleur et paragraphes COBOL préparent la réutilisation d’actions sans exiger C ou un autre cours.

| Parcours | Étapes avant la refonte → état final | Relecture et correction |
| --- | ---: | --- |
| Python | 7 → 10 | Diagnostic de `NameError` et `SyntaxError`, liste avant boucle, puis accumulation avec `range` avant `def`. Les premières consignes restent des programmes directs, sans fonction à définir. La consigne d’environnement demande de comparer l’affichage au texte enregistré au lieu de « retrouver la même version » dans l’éditeur. |
| JavaScript | 8 → 11 | Tableau avant parcours, parcours et somme avant profil combiné, fonction renvoyant un nombre avant fonction renvoyant un objet. Rechargement de la console expliqué : effacer les messages ne supprime pas les variables ; relancer le bloc entier après rechargement. La saisie de plusieurs lignes avec Maj+Entrée est maintenant expliquée. |
| TypeScript | 9 → 12 | Définition d’un programme, tableaux `number[]`, parcours et somme, puis objet concret avant interface. Les limites d’indice sont distinguées du type des éléments. La procédure exige une compilation réussie avant `node`, car `--noEmitOnError` laisse éventuellement un ancien `.js` sur le disque. L’exécution dans l’application ne remplace pas la vérification complète de `tsc`. |
| Java | 7 → 8 | Première décision numérique séparée de la comparaison du contenu d’une `String` avec `equals`. Le cadre complet de `Bonjour.java` reste utilisable. |
| C# | 8 → 8 | Cadre .NET, listes et fonctions locales relus. Le commentaire d’affichage indique que la culture .NET peut montrer `3,5` alors que le littéral du code garde son point. |
| Go | 8 → 8 | Installation et module, affectations, `append`, parcours `range`, fonctions et retour d’erreur relus. Pas de nouvel intervalle pédagogique nécessaire dans ces fondations. |
| Ruby | 8 → 10 | Boucle `while` simple après les comparaisons, avec compteur, test avant le corps et cas sans passage. Lecture, longueur et ajout dans un tableau avant la transformation par bloc et `map`. Le rôle d’une méthode est défini avant les appels sur le tableau. `p`, `puts`, les indices absents et `nil` sont distingués. |
| Kotlin | 9 → 9 | Cadre JVM, `val`/`var`, listes, fonctions, nullabilité puis lambda explicite avant `it` relus. Le terminal est défini dans ce cours. |
| Lua | 7 → 8 | Séquence, indices à partir de 1 et modification avant table de profil et parcours `ipairs`. `#` est limité explicitement aux séquences sans trou. |
| Luau | 8 → 8 | Outil autonome distingué de Roblox, analyse et exécution séparées, types, tables et `ipairs` relus. `_` est correctement décrit comme une variable ordinaire choisie par convention, et non comme un nom ayant un pouvoir spécial d’ignorance. |
| C | 7 → 8 | Fonction sur une copie d’entier, avec retour, avant fonction qui reçoit l’adresse de l’entier. L’original reste à 3 et le résultat vaut 4 dans le nouvel exemple. Le terminal est défini localement. |
| C++ | 8 → 9 | Même préparation par valeur avant référence. Programme et terminal définis localement. L’étape sur les valeurs affiche directement du texte et n’introduit plus une déclaration de variable avant son explication. Vecteur et propriétaire RAII relus. |
| Rust | 9 → 11 | Tableau de taille fixe puis parcours et somme avant fonctions, possession et emprunt. Les accès par indice, la taille et `mut` sont explicités séparément. |
| Assembleur | 7 → 8 | Cible Linux x86-64, NASM, code de sortie, registres, octets de texte et sauts relus. Une routine complète introduit maintenant `call`, l’adresse de retour sur la pile et `ret`, avec entrée dans `edi` et résultat dans `eax` explicitement convenus. `_start` se termine toujours par l’appel système de fin. Les commandes ne sont pas présentées comme exécutables sous Windows ou ARM sans environnement adapté. |
| Verilog | 7 → 8 | Décision `if`/`else` avec bits connus avant l’horloge et le reset. Simulation et synthèse restent distinctes ; le nouveau choix dans `initial` n’est pas présenté comme une relation continue. |
| Solidity | 8 → 9 | Simulation Remix VM, types, état, fonctions et autorisation relus. Une boucle `for` locale calcule une somme, avec limite de cinq tours, cas zéro et refus d’une entrée trop grande. Le rappel JavaScript précise le nouvel onglet, les déclarations de console et la modification locale sans transaction. La procédure explique le remplacement du fichier, la recompilation et une nouvelle instance ; modifier le source ne transforme pas une instance existante. |
| Swift | 8 → 9 | Fonction nommée, étiquettes d’arguments et retour numérique avant closure passée à `map`. Optionnels et absence restent traités sans déballage forcé. |
| Dart | 9 → 9 | Cadre autonome, types, listes mutables sous `final`, fonctions, nullabilité et `Future` relus. Une consigne demandant de prédire après l’essai est remise dans le bon ordre. |
| COBOL | 8 → 9 | Format libre, divisions, images `PIC`, affectation, calculs, choix et boucle relus. `PERFORM` d’un paragraphe nommé distingue maintenant réutilisation et répétition, champs partagés, retour à l’appelant et arrêt avant la poursuite naturelle. L’affichage de `PIC 9(3)V99` est corrigé : GnuCOBOL réinsère normalement le point (`002.50`) ; `-fno-pretty-display` produit `00250`, sans changer la valeur numérique ni le stockage de la virgule implicite. |

Les nouveaux identifiants de sujet sont :

- Python : `debugging`, `lists`, `counting`.
- JavaScript : `arrays`, `iteration`, `function-values`.
- TypeScript : `arrays`, `loops`, `javascript-objects`.
- Java : `numeric-conditions`.
- Ruby : `arrays`, puis `loops` dans la seconde passe.
- Lua : `sequences`.
- C et C++ : `functions` dans chacun de ces deux cours.
- Rust : `arrays`, `loops`.
- Assembleur : `procedures` dans la seconde passe.
- Verilog : `conditions`.
- Solidity : `loops` dans la seconde passe.
- Swift : `functions`.
- COBOL : `paragraphs` dans la seconde passe.

Leurs identifiants de leçon sont construits par le catalogue existant : `${courseId}-zero-${topic.id}`. Aucun nouveau correcteur structurel n’est ajouté pour faire passer une lecture de code pour une exécution.

## Sources réellement consultées

Lecture de `catalog.dart`, `course_foundations.dart`, des exigences `EXIGENCE-PEDAGOGIQUE.md` et de `manuals/PEDAGOGIE-DOCUMENTS.md`. La conversion existante de `FoundationTopic` vers `Lesson` et les capacités de `platform/code_runner_types.dart` ont été vérifiées sans les modifier.

Extraction en lecture seule des pages physiques des PDF originaux avec PyMuPDF :

| Document fourni | Pages PDF relues | Conséquence retenue |
| --- | --- | --- |
| `0740-programmation-avec-le-langage-python.pdf` | 5, 6, 8 | L’installation présuppose des outils et l’exemple d’affectation contient déjà `for`/`range`. Les préliminaires sont enseignés d’abord. Le contexte historique des accents est conservé dans ce bilan et relié à son chapitre de source, sans enseigner l’erreur Python 2 comme comportement normal de Python 3. |
| `Cours-Complet-HTML-et-CSS-2020-fdvhe8.pdf` | 25, 31, 35, 39 | Travail local, balises, structure de page, enregistrement et affichage. Le préalable HTML de l’étape JavaScript `web-files` est bien présent dans ce cours. |
| `Cours-Complet-JavaScript-2020-1-4uoujg.pdf` | 6, 14, 16, 19 | HTML/CSS et éditeur supposés connus par le document ; leur rappel local est conservé. Fichier `.js` et attribut `src` relus. |
| `pdfcoffee.com-cours-typescript.pdf` | 3, 4, 5 | Trajet `.ts` → `.js` → résultat, outils `node`/`npm`/`tsc`. L’exemple complet ne reprend pas la ligne `outDir` tronquée du PDF. |
| `Cours-Complet-PHP-et-MySQL-2020.pdf` | 12, 14, 20, 661 | Client/serveur, réponse HTML, fichier `.php`, environnement local et formulaire. PHP appartient au fichier d’un autre agent, voir le relais ci-dessous. |

Les index de manuels embarqués ont été lus pour Python, JavaScript, TypeScript, PHP, Ruby, Go, Kotlin, Lua, Luau, C, Rust, Swift, Dart et GnuCOBOL. Lecture des blocs originaux utilisés pour les ajouts, notamment listes et `range` Python, tableaux TypeScript, fonctions JavaScript/C/Swift, tableau et parcours Rust, et tableau Ruby. Des identifiants de section existants ont été ajoutés comme ancres lorsque ces sections sont disponibles localement ; le test vérifie leur existence dans les index.

Lors de la première passe, deux références supplémentaires ont été consultées en lecture sur le Web :

- [C++ draft — General function definitions](https://eel.is/c++draft/dcl.fct.def.general), pour la définition, les paramètres et le résultat d’une fonction simple.
- [Icarus — Simulation Using Icarus Verilog](https://steveicarus.github.io/iverilog/usage/simulation.html), notamment le modèle de simulation, les instances et les choix dans les bancs de test.

`cpp-draft.json` et `iverilog-manual.json` n’étaient pas présents dans les manuels locaux consultés. Les références externes ne sont donc pas annoncées comme des manuels intégralement embarqués. Les libellés documentaires des autres langages qui n’ont pas été rapprochés de passages précis restent du texte ; tous ne sont pas des identifiants résolus automatiquement.

La seconde passe a relu les corps locaux nécessaires aux remplacements d’ancres Python/JavaScript/TypeScript, le `while Loop` Ruby, les listes d’instructions `CALL`/`RET` de NASM et la configuration GnuCOBOL `pretty-display: yes`. Elle a aussi consulté [les structures de contrôle Solidity 0.8.24](https://docs.soliditylang.org/en/v0.8.24/control-structures.html#control-structures), [le PERFORM procédural du guide GnuCOBOL](https://gnucobol.sourceforge.io/HTML/gnucobpg.html#Procedural-PERFORM) et le code de GnuCOBOL : [affichage numérique dans termio.c](https://raw.githubusercontent.com/OCamlPro/gnucobol/master/libcob/termio.c) et [transmission de l’option dans codegen.c](https://raw.githubusercontent.com/OCamlPro/gnucobol/master/cobc/codegen.c). Ces deux derniers fichiers confirment la réinsertion du séparateur par `pretty_display_numeric` quand `flag_pretty_display` est actif ; ils ne constituent pas une exécution du programme COBOL.

## Ancres précises pour l’intégration

Les **83 références des 33 étapes Python, JavaScript et TypeScript** sont maintenant des identifiants exacts de section de manuel, de chapitre PDF ou de page PDF. L’audit direct des sources retourne `exact: 83`, sans suggestion normalisée, référence non résolue ni erreur d’intégrité. La présence et le contenu non vide des corps locaux de 56 sections référencées dans six manuels ont également été contrôlés séparément ; ce nombre couvre aussi Ruby, NASM et la configuration GnuCOBOL.

La sélection ne repose pas sur les titres seuls. Par exemple, l’objet concret de `typescript/javascript-objects` renvoie à la section MDN sur les initialisateurs d’objets ; l’interface renvoie aux sections TypeScript `Object Types` de `everyday-types.html`, `Interfaces` et `Optional Properties`. Les tableaux JavaScript renvoient aussi aux passages sur création, indice, longueur et ajout ; `for...of` possède son ancre propre. `web-files` utilise les chapitres PDF réels `javascript-2020/environnement`, `javascript-2020/ecrire` et les rappels HTML fournis.

Les anciens commentaires ajoutés aux locateurs ont été ramenés à des identifiants purs. Leur justification reste ici : le chapitre Python d’introduction conserve le contexte Python 2 des accents ; le chapitre des variables et la page physique 8 sont utilisés après avoir enseigné l’affectation, puis `for` et `range` ; l’installation TypeScript se rattache à la page 4 et à `tsc`, sans recopier la configuration `outDir` tronquée page 5.

Les détails de provenance restent dans `documentTopics` et ce rapport, sans notice répétée dans les textes d’apprentissage.

## Relais PHP et HTML, hors écriture de cette mission

Le PHP est défini dans `foundations_frameworks.dart`. Lors de sa lecture pendant la première passe, l’ordre observé était introduction → environnement → HTML → valeurs/variables → conditions → fonctions → formulaire HTML → lecture GET → validation POST. L’installation, le serveur local, `index.php`, l’adresse HTTP et la réponse HTML étaient donc bien présentés avant les variables. Aucune modification de ce fichier n’a été effectuée ici.

Le point transmis à son responsable concernait `requete-get`, qui introduisait à la fois le tableau associatif `$_GET`, l’accès par clé, `??`, `is_string`, `!` et `htmlspecialchars`. Le bloc `post-validation` mêlait aussi deux fichiers dans son exemple. Ces remarques concernent la première version observée pendant le travail parallèle ; elles ne sont pas des défauts confirmés de l’état final. La seconde passe n’a pas repris cette mission voisine.

Le cours HTML autonome relève également de ce fichier voisin. La présente mission a relu ses sources PDF et le HTML nécessaire au JavaScript, sans modifier son parcours.

## Vérifications de la seconde passe

Les preuves de cette reprise ont pour préfixe `C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\language-foundations-0.9-second-`. La sélection contrôlée contient uniquement les 19 langages et leurs 172 étapes, même si l’exporteur du catalogue lit aussi les cours modifiés en parallèle par d’autres missions.

| Vérification | Résultat observé |
| --- | --- |
| `dart format --output=none --set-exit-if-changed lib/data/foundations_languages.dart test/language_foundations_review_test.dart` | `Formatted 2 files (0 changed)`. |
| `dart analyze lib/data/foundations_languages.dart test/language_foundations_review_test.dart` | `No issues found!`. |
| Comparaison des exports avant/après | 168 sujets existants retrouvés, ordre relatif conservé, aucune modification de leurs exemples, modèles ou langages ; quatre nouveaux sujets, aucun retrait. |
| `python -B -X utf8 tools/manuals/audit_foundation_alignment.py --course python --course javascript --course typescript` | 3 cours, 33 étapes, 83 locateurs exacts, aucune lacune ni erreur d’intégrité. |
| Contrôle indépendant des parties locales de manuels | Les corps de 15 sections Python, 20 MDN, 16 TypeScript, 2 Ruby, 2 NASM et 1 GnuCOBOL référencées sont présents et non vides. |
| Python 3.14.8 | 9 exemples exécutés ; sorties exactes comparées aux valeurs annoncées. `NameError` et `SyntaxError` provoquées séparément puis vérifiées. Variantes `range(1, 6)` → 15 et `range(1, 1)` → 0 confirmées. |
| `node tools/check_foundation_examples.mjs <sélection-langages.json> <rapport.json>` | 11 exemples JavaScript analysés et 11 exemples TypeScript vérifiés en mode strict avec le compilateur local 6.0.3 ; aucune erreur. |
| Node 26.13.1 et transpilation TypeScript 6.0.3 | 11 exemples JavaScript et 11 exemples TypeScript exécutés séparément avec comparaison exacte des sorties. Inclut le rappel JavaScript de Solidity ; n’exécute pas les contrats Solidity. Six variantes confirment sommes avec ajout, tableaux vides, branche numérique de l’union et recalcul local de `suivant` dans le rappel Solidity. |
| Dart 3.10.3 local | Les 8 exemples Dart exécutés séparément produisent les sorties annoncées, y compris l’ordre `Patiente` puis `Bonjour` de la `Future`. |
| Tests/build Flutter | Non lancés pendant cette reprise, conformément à la coordination d’intégration. |

Le fichier de test contient maintenant **neuf tests préparés pour la campagne globale** : conservation des 150 identifiants historiques et des 18 de première passe, mode d’emploi, ordre des prérequis (y compris les quatre ajouts), exemples Python avant `def`, outils, sections locales, locateurs exacts des trois premiers langages, quiz et reprise d’une ancienne sauvegarde Python avec brouillon inchangé. L’analyse ciblée de ce fichier est passée ; ses assertions Flutter n’ont pas été exécutées dans cette reprise.

Les fichiers de preuve sont `language-foundations-0.9-second-review-check.json`, `language-foundations-0.9-second-languages.json`, `language-foundations-0.9-second-python-check.json`, `language-foundations-0.9-second-typescript-check.json`, `language-foundations-0.9-second-js-runtime-check.json` et `language-foundations-0.9-second-dart-check.json`. `language-foundations-0.9-second-before.dart` et `language-foundations-0.9-second-export-before.json` conservent la base de 168 sujets. L’empreinte SHA-256 des fondations contrôlées est `beee8c000e472cf520b154d9109a2c1314ff0861c7fb77ba894c056b6ae2210e`. Ces preuves temporaires ne sont pas embarquées dans l’application.

## Résultat historique de la première passe

La première passe avait exécuté `flutter test --no-pub test/language_foundations_review_test.dart --reporter expanded` : **8 tests réussis**, sortie finale `00:03 +8: All tests passed!`. Ce résultat concernait les 168 étapes et les huit tests d’alors, pas l’état courant de 172 étapes et neuf tests.

Le premier lancement du wrapper avait échoué avant les tests à cause de la propriété Git du SDK `D:/tools/flutter`. Le lancement ciblé suivant utilisait ces variables dans le seul processus, sans modifier la configuration Git globale :

```powershell
$env:GIT_CONFIG_COUNT = '1'
$env:GIT_CONFIG_KEY_0 = 'safe.directory'
$env:GIT_CONFIG_VALUE_0 = 'D:/tools/flutter'
& 'D:\tools\flutter\bin\flutter.bat' test --no-pub test/language_foundations_review_test.dart --reporter expanded
```

Les preuves historiques gardent le préfixe `language-foundations-0.9-` sans `second-` dans le même dossier temporaire. `language-foundations-0.9-before.dart` conserve la base de comparaison des 150 sujets. Elles ne remplacent pas les contrôles de cette reprise.

## Limites explicites

- Il s’agit d’une relecture des fondations, pas d’une vérification exhaustive de tous les chapitres, exercices spécialisés ou manuels. L’extension continue au-delà de ce fichier et peut encore contenir des sauts à traiter par ses responsables.
- Les quatre ajouts de cette seconde passe — boucle Ruby, routine assembleur, boucle Solidity et paragraphe COBOL — ont été relus contre les références indiquées, mais n’ont pas été exécutés dans leurs interpréteurs, assembleur, compilateur ou VM. Aucun `ruby`, `nasm`, `cobc` ou compilateur Solidity n’est accessible dans le PATH contrôlé. La correction d’affichage COBOL repose sur la configuration et le code de GnuCOBOL, pas sur une exécution locale.
- Les nouvelles étapes C, C++, Rust, Java, Ruby, Lua, Swift et Verilog ont été relues contre leurs règles et sources ; leurs compilateurs/interpréteurs ne sont pas disponibles dans le PATH de ce poste. Ces exemples ne sont pas déclarés exécutés. `dotnet` est présent, mais aucun SDK n’est listé : aucun lancement C# n’est revendiqué. Les autres environnements non exécutés ne sont pas validés par un simple test Dart du catalogue.
- Les commandes d’installation et les chemins sur les différents systèmes n’ont pas fait l’objet d’une installation sur une machine vierge. Les téléchargements et dépendances des outils externes nécessitent une connexion.
- Les exécutions Python, JavaScript et TypeScript sont des contrôles du contenu sur le poste, pas des essais du bouton Exécuter dans l’application ni une validation des différences de version avec Pyodide Python 3.12. Les capacités de l’application restent celles de son moteur existant.
- Les vérifications TypeScript statiques et les comparaisons runtime sont séparées. La transpilation ne prouve pas à elle seule la vérification des types ; l’invocation distincte du compilateur strict apporte cette vérification pour les 11 exemples sélectionnés.
- Aucun test d’écran, de petit écran ou de navigation finale n’est inclus. Aucune build ni suite globale n’a été lancée ici.
- Aucun résultat d’exécution PHP, Solidity, matériel Verilog ou Linux x86-64 n’est simulé par cette mission. Le carnet, le quiz et la présence d’une référence ne sont pas présentés comme une preuve de maîtrise.
