# Projets documentaires proposés pour les 26 cours sans projet — 0.10

Consultations du 6 décembre 2026. Le catalogue séparé propose **27 réalisations pour les 26 cours ciblés** : 17 cours utilisent exclusivement un identifiant de source déjà enregistré ; neuf autres ont besoin d’une source supplémentaire. Une dixième source supplémentaire fournit une alternative Swift sans SwiftUI.

Ce travail n’a modifié ni `docs/manuals/sources.json`, ni les index, ni les assets, ni le code Dart. Les projets ne sont pas encore publiés dans les parcours. **Aucun des 27 projets n’a été exécuté** : tous portent `executionStatus: not_run` dans leurs métadonnées de revue. Les consultations, contrôles d’identifiants et lectures de passages locaux ne sont pas des preuves de réalisation.

Le résultat à fusionner est [course_projects_extension.json](../tools/manuals/course_projects_extension.json). Les contrôles sont dans [test_project_extension.py](../tools/manuals/test_project_extension.py). Les reçus de consultation sont conservés dans [evidence/parallel-0.10/projects](../evidence/parallel-0.10/projects).

## Critères de sélection

Une proposition doit fournir une réalisation identifiable : fichiers à créer, programme à lancer, rapport à construire, protocole à suivre ou défi de laboratoire avec résultat attendu. Un sommaire, une référence générale ou une simple annonce commerciale ne suffit pas. Les projets d’initiation courts restent nommés comme tels ; ils ne sont pas présentés comme des applications métier complètes.

Les URLs des 27 propositions ont réellement été consultées, directement ou après la redirection consignée dans leur reçu. Les 48 reçus retenus pour les propositions contiennent date UTC, URL demandée et finale, titre observé, taille, empreinte SHA-256 et courts extraits qui étayent la sélection. Le dossier contient aussi les tentatives infructueuses et les pistes écartées. Le texte intégral de ces nouvelles sources n’est pas distribué dans l’application.

La consultation de la source ne vérifie pas automatiquement ses vidéos, archives, fichiers de données, clés API, images, dépendances ou matériels. Les limites propres à chaque projet figurent dans `projectReviews`, à côté des reçus correspondants.

## Propositions utilisant une source existante

Les clés ci-dessous sont les identifiants stables `cours:projet`. Les prérequis exacts sont ceux de l’extension JSON.

| Cours | Projet et consignes consultées | Source existante | Passages locaux sélectionnés |
| --- | --- | --- | --- |
| Ruby | `ruby:megagreeter` — [Créer et lancer MegaGreeter](https://www.ruby-lang.org/fr/documentation/quickstart/3/) | `ruby-intro` | Aucun ; programme et lancement dans le volet 3, explications dans le volet 4 |
| Kotlin | `kotlin:console-greeting` — [Application console qui demande un nom](https://kotlinlang.org/docs/jvm-get-started.html) | `kotlin-manual` | 3 sections : création du projet, application, lancement |
| C | `c:fibonacci-program` — [Programme Fibonacci complet et compilation](https://www.gnu.org/software/c-intro-and-ref/manual/html_node/Complete-Program.html) | `gnu-c` | 1 section de code ; compilation sur la page sœur consultée, hors de cette sélection |
| Assembly | `assembly:dos-hello-exe` — [Assembler objexe.asm pour DOS](https://www.nasm.us/doc/nasm10.html#section-10.1.1) | `nasm-manual` | 1 section ; cible DOS 16 bits, pile, segments et résultat attendu |
| Verilog | `verilog:counter-testbench` — [Compteur et banc de test Icarus Verilog](https://steveicarus.github.io/iverilog/usage/getting_started.html) | `iverilog-manual` | 1 section présente dans le fichier ajouté par l’acquisition parallèle ; index à fusionner par le parent |
| Swift | `swift:landmarks-first-views` — [Premières vues de Landmarks](https://developer.apple.com/tutorials/swiftui/creating-and-combining-views) | `swiftui-tutorial` | Aucun ; consignes DocC consultées, prérequis SwiftUI et Xcode explicites |
| Dart | `dart:dartpedia-cli` — [Client Wikipédia Dartpedia en CLI](https://dart.dev/learn/tutorial) | `dart-tutorial` | Aucun ; nouveau chemin `/learn/tutorial/`, non présent dans la capture du langage |
| Luau | `luau:fading-platform` — [Plateforme qui disparaît au contact du joueur](https://create.roblox.com/docs/tutorials/use-case-tutorials/scripting/basic-scripting/fading-trap) | `roblox-manual` | Aucun ; Roblox Studio requis, code final et consigne de test fournis |
| R | `r:sample-analysis-session` — [Graphiques et modèles dans la session guidée](https://cran.r-project.org/doc/manuals/r-release/R-intro.html#A-sample-session-1) | `r-intro` | Annexe A uniquement, 1 section ; session pratique et non application autonome |
| Excel | `excel:olympics-data-model` — [Importer les données olympiques et créer un modèle](https://support.microsoft.com/en-us/excel/tutorial-import-data-into-excel-and-create-a-data-model) | `excel-manual` | Aucun ; texte anglais, fichiers de données non téléchargés |
| AI Prompts | `ai-prompts:topical-prompt-guardrail` — [Filtre de pertinence avec des instructions au modèle](https://developers.openai.com/cookbook/examples/how_to_use_guardrails#1-input-guardrails) | `openai-cookbook` | Aucun ; notebook Python, exemples de demandes et limites fournis |
| Git | `git:repository-branches-collaboration` — [Dépôt, branches, fusion et collaboration](https://git-scm.com/docs/gittutorial) | `git-manual` | 8 sections opératoires, arrêt avant « Next Steps » |
| AI Engineering | `ai-engineering:structured-math-tutor` — [Tuteur de mathématiques à réponses structurées](https://developers.openai.com/cookbook/examples/structured_outputs_intro#example-1-math-tutor) | `openai-cookbook` | Aucun ; sélection de l’exemple 1 jusqu’à l’exemple 2 exclu |
| COBOL | `cobol:hello-fixed-free` — [Compiler un programme en formats fixe et libre](https://gnucobol.sourceforge.io/doc/gnucobol.html#Hello-world_0021) | `gnucobol-manual` | 1 section ; deux programmes et commandes `cobc` |
| Node.js | `nodejs:http-hello-server` — [Serveur HTTP Hello World](https://nodejs.org/learn/getting-started/introduction-to-nodejs) | `nodejs-start` | Aucun ; section de réalisation précise, URL canonique après redirection |
| Power BI | `power-bi:financial-excel-report` — [Rapport financier depuis un classeur Excel](https://learn.microsoft.com/fr-fr/power-bi/create-reports/desktop-excel-stunning-report) | `powerbi-manual` | Aucun ; import, Power Query, visuels, segment et enregistrement |
| PowerShell | `powershell:script-module-manifest` — [Module de script et manifeste](https://learn.microsoft.com/fr-fr/powershell/scripting/learn/ps101/10-script-modules) | `powershell-manual` | Aucun ; chapitre non présent dans la capture locale inspectée |

La réutilisation entre cours est intentionnelle et vérifiée : `swiftui-tutorial` est déjà enregistré pour SwiftUI, `roblox-manual` pour Roblox et `openai-cookbook` pour AI Engineering. Les projets conservent ces attributions, avec leurs prérequis. Ils ne sont pas attribués artificiellement à `swift-book`, `luau-manual` ou au guide général `openai-prompting`.

Le lecteur peut retrouver **16 sections pour 7 projets** dans les fichiers de manuels présents au moment du contrôle. Cela comprend une sélection partielle pour C. La disponibilité dans une version publiée dépend encore de l’index et de la fusion du parent ; aucun asset n’a été écrit par cette mission.

## Sources supplémentaires indispensables et alternative Swift

Ces projets sont placés dans `sourceAdditions[].projects`. Ils ne sont pas placés dans `courseProjects` tant que leur source n’est pas enregistrée. Chaque nouvel identifiant est explicite, sans licence de copie présumée.

| Cours | Source proposée | Réalisation documentée | Limites à préserver lors de la fusion |
| --- | --- | --- | --- |
| Lua | `lua-pil-first-edition` | `lua:interactive-factorial` — [Calculateur de factorielle interactif](https://www.lua.org/pil/1.html) | Première édition officielle de *Programming in Lua*, rédigée pour Lua 5.0. Exemple d’initiation ; compatibilité Lua 5.4 non exécutée. La notice autorise la consultation personnelle et interdit la redistribution du livre. |
| C++ | `cmake-cpp-tutorial` | `cpp:cmake-square-root` — [Calculateur C++ et bibliothèque MathFunctions](https://cmake.org/cmake/help/latest/guide/tutorial/Getting%20Started%20with%20CMake.html) | Exercices 1 à 4 du Step 1 de CMake 4.5.1 consulté. Projet de construction C++ avec sources en partie fournies, pas un cours complet du langage. |
| Swift, alternative | `swift-cli-tutorial` | `swift:ascii-cli` — [Outil mycli avec arguments, Figlet et tests](https://www.swift.org/getting-started/cli-swiftpm/) | Véritable tutoriel Swift.org sans SwiftUI. Compilation et dépendances non exécutées ; construction statique décrite pour Linux. |
| C# for Unity | `unity-learn-roll-a-ball` | `unity:roll-a-ball` — [Jeu Roll-a-Ball](https://learn.unity.com/project/roll-a-ball) et contrôleur C# | Page du projet et « Moving the Player » consultés. Unity 6 annoncé, démarrage observé en 6.3 ; compatibilité 6.6 du catalogue non établie. Vidéos et parcours complet non vérifiés. |
| Terminal | `swcarpentry-shell` | `terminal:nelle-data-pipeline` — [Pipeline de Nelle dans un script shell](https://swcarpentry.github.io/shell-novice/06-script.html#nelles-pipeline-creating-a-script) | Atelier Software Carpentry avec boucles, arguments et jeu de fichiers. Archive proposée mais non téléchargée ; Bash requis. |
| Chemistry | `rsc-chemistry-experiments` | `chemistry:magnesium-oxide-formula` — [Déterminer la formule de l’oxyde de magnésium](https://edu.rsc.org/balanced-chemical-equations/microscale-finding-the-formula-of-magnesium-oxide/4024591.article) | Protocole de la Royal Society of Chemistry, matériel, sécurité et relevés M1/M2/M3. Laboratoire et encadrement nécessaires ; aucun essai ni droit de copie vérifié. |
| Cybersecurity | `owasp-juice-shop-guide` | `cybersecurity:juice-shop-score-board` — [Installer le laboratoire et découvrir le Score Board](https://pwning.owasp-juice.shop/companion-guide/latest/part2/score-board.html) | Installation consultée séparément. Défi élémentaire dans l’instance pédagogique Juice Shop de l’apprenant ; aucune instance lancée ni validation de défi. |
| Physics | `openstax-physics-lab` | `physics:ball-position-time` — [Mesurer le déplacement d’une balle et tracer son mouvement](https://openstax.org/books/physics/pages/2-3-position-vs-time-graphs#fs-id1167067250582) | Activité « Graphing Motion » : matériel, sept étapes, relevés et discussion. Le livre *Physics* est distinct de *University Physics Volume 1* enregistré. |
| PLC | `arduino-plc-tutorial` | `plc:iec-counter` — [Compteur dans les cinq langages IEC 61131-3](https://github.com/arduino/docs-content/blob/main/content/software/plc-ide/tutorials/02.plc-programming-introduction/content.md) | Source Markdown officielle consultée : ST, IL, LD, SFC, FBD, tâches et observation des variables. Arduino PLC IDE, Windows x64 et matériel/licence compatibles requis. Pages web du tutoriel sans texte lisible dans ce contrôle. |
| Tailwind | `tailwind-workcation-v1` | `tailwindcss:workcation-v1` — [Construire l’interface Workcation](https://v1.tailwindcss.com/course/setting-up-tailwind-and-postcss) | Série gratuite officielle avec vidéos et dépôt de code ; version Tailwind **1**, à signaler à côté du manuel Tailwind 4 actuel. Les vidéos n’ont pas été visionnées. L’artefact est une interface, sans serveur de réservation. |

## Lacunes et pistes écartées

**Cours pour lesquels aucun vrai candidat n’a pu être trouvé : aucun**, lorsque les ajouts de sources ci-dessus sont admis. **Sous la contrainte stricte des sources actuellement enregistrées, neuf cours restent sans projet directement fusionnable : Lua, C++, C# for Unity, Terminal, Chemistry, Cybersecurity, Physics, PLC et Tailwind.** Leur tableau `courseProjects` reste donc vide dans l’extension ; seuls leurs candidats accompagnés d’un ajout de source sont proposés.

Les limites de profondeur restent visibles. Lua et COBOL ont ici des premiers programmes courts ; R a une session pratique plutôt qu’une application autonome ; Assembly cible un ancien environnement DOS ; le premier laboratoire de cybersécurité comporte un seul défi. Ces propositions ne suffisent pas à déclarer les cours terminés ou leur pédagogie évaluée.

Plusieurs réponses HTTP réussies ont été écartées après lecture du contenu : une URL supposée d’indicateur au chou rouge affichait la synthèse d’aspirine ; des chemins Autonomy Logic PLC renvoyaient un accueil général ; une page Tailwind Plus renvoyait une connexion. Les chapitres théoriques OpenStax sur les pendules n’ont pas été renommés en projets expérimentaux. L’ancien exemple Markov de *Programming in Lua* utilise `table.getn` ; il n’a pas été retenu comme programme prêt pour Lua 5.4. Les reçus de ces recherches restent dans le dossier de consultation.

## Format de l’extension et fusion

Le fichier JSON ne se substitue pas au manifeste partagé. Son contrat est le suivant :

- `schemaVersion: 1` identifie ce format d’extension.
- `courseProjects` contient exactement les 26 cours ciblés. Chaque tableau contient les objets de projet déjà compatibles avec le manifeste : `id`, `title`, `url`, `source`, `requires`, et éventuellement `scope`/`until`. Les neuf tableaux vides sont des lacunes de registre, pas des projets fictifs.
- `sourceAdditions` contient des objets `{courseId, source, reason, projects}`. `source` est le triplet `[id, titre, URL]` attendu par `courses[].sources`. Le parent doit d’abord ajouter ce triplet au cours concerné, puis ajouter ses projets. L’alternative Swift est facultative ; les neuf autres ajouts ferment les neuf lacunes de registre.
- `projectReviews` est une table séparée indexée par `cours:idProjet` : nature de la réalisation, livrable étayé, reçus, disponibilité, couverture locale, limites et statut d’exécution. Ces métadonnées ne réécrivent pas les consignes originales.
- `uncoveredCourses` est vide au niveau des **candidats trouvés** ; il ne décrit ni la couverture publiée ni le nombre de projets exécutés.

La fusion doit ajouter les projets aux listes existantes et préserver les autres projets du parent. `merge_for_validation()` fournit un exemple de fusion **en mémoire uniquement**, idempotent et refusant un identifiant déjà utilisé avec un contenu différent. La fonction ne publie aucun fichier et ne copie aucune licence.

Le contrat `ManualDocument.forProject` a été relu : une URL avec fragment exige un début exact ; `until` est une borne exclusive ; une URL terminée par `/` peut sélectionner tout son sous-arbre. Les portées locales sont donc précises : section NASM 10.1.1 uniquement, annexe A de R uniquement, sections opératoires de Git, trois sections du tutoriel Kotlin. Pour C, les pages du chapitre sont dispersées dans la capture ; la sélection conserve seulement le programme complet et signale la compilation sur une page sœur. Aucun préfixe englobant tout un manuel n’a été ajouté pour contourner cette limite.

## Vérification automatisée

Commande exécutée avec succès :

```powershell
python -m unittest discover -s tools/manuals -p test_project_extension.py -v
```

**9 tests réussis.** Ils contrôlent les 26 identifiants de cours, les 27 identifiants de projet, les 17 rattachements à des sources existantes, les dix propositions de sources distinctes, les prérequis et URLs, la présence des reçus de consultation, les fragments de section, la fusion temporaire avec `validate_manifest`, les sélections conformes au lecteur Dart et les empreintes des parties locales lues. Ils imposent aussi que tous les projets restent `not_run`.

Le [résultat structuré du contrôle](../evidence/parallel-0.10/projects/validation.json) conserve les empreintes de l’extension et du fichier de tests, les compteurs et l’horodatage de cette exécution. Le [journal des neuf tests](../evidence/parallel-0.10/projects/validation.txt) est également conservé.

Les contrôles ne téléchargent pas les projets, ne lancent pas leurs commandes et ne prouvent pas leur disponibilité future. La publication de l’extension et le contrôle pédagogique complet restent au parent ; aucun Flutter, Gradle, commit ou sous-agent n’a été lancé par cette mission.
