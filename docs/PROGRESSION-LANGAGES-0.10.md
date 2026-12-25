# Progression des langages — finalisation du complément 0.10

Finalisation du **7 décembre 2026** des ajouts déjà écrits dans `app/lib/data/foundations_languages.dart`, après interruption de leur session propriétaire. Le fichier est repris à **253 étapes dans 19 parcours**. La baseline du lot précédent contient **193 étapes** : la différence est de **60 ajouts existants**, tous conservés. Le bilan intermédiaire `review-before-finalization.json` s’arrêtait à 247 étapes et 54 ajouts ; les six étapes supplémentaires concernent Assembleur, Verilog, Solidity et COBOL. Ce nombre décrit le contenu constaté, sans quota pédagogique.

**Aucune nouvelle étape ni branche avancée n’est créée pendant cette reprise.** Le nouveau test d’intégration et les preuves finalisent les contenus déjà présents. Les corrections de dictionnaire vide Python/Lua et de préparation du serveur de modules JavaScript, signalées par la coordination, sont présentes à la reprise et restent identiques. Les travaux C#/TypeScript, frameworks, sciences/outils, index et runtime Pyodide confiés aux autres sessions ne sont pas repris ici. Le rapport de recherche 0.11 reste inchangé.

Les écritures de cette finalisation sont limitées au fichier des langages, au nouveau `app/test/language_foundations_progression_test.dart`, à ce rapport et à `evidence/progression-0.10/languages/`. Les seules modifications sémantiques apportées au fichier repris concernent trois listes `documentTopics`, précisées plus bas ; le reste est le formatage Dart. Aucun programme, quiz, consigne, modèle initial ou identifiant n’est réécrit.

## Conservation vérifiée et provenance de la baseline

Les preuves antérieures ne manquent pas :

- `baseline.json` conserve les IDs, l’ordre et le SHA-256 du bloc source de chacune des **193 étapes** ; `published-content.json` conserve aussi leurs empreintes hors références documentaires.
- `inherited.dart` et `inherited.json` sont conservés tels que trouvés ; ils ne sont pas remplacés par une nouvelle baseline issue du fichier courant.
- L’ancien export réel `language-foundations-0.10-export.json`, retrouvé dans le dossier temporaire documenté par `LECONS-LANGAGES-0.10.md`, contient les 56 cours. Sa sélection historique des **193 étapes de langages** est conservée dans `previous-export-languages.json`, avec chemin d’origine et empreinte du fichier complet. Les titres, langages de code, exemples et modèles initiaux y correspondent au fichier actuel.
- `finalization-entry.dart` fixe les **253 étapes à l’entrée de cette reprise**. L’analyse syntaxique des champs compare cet état au fichier final : seules trois listes de références diffèrent. Le formatage ne modifie aucune valeur des champs pédagogiques.

Les contrôles retrouvent **les 193 IDs antérieurs dans leur ordre relatif**, tous les champs pédagogiques antérieurs identiques hors références et les **19 introductions pédagogiques identiques**. Sept anciennes étapes COBOL ont déjà reçu des corrections de références avant cette reprise ; leurs programmes et quiz sont inchangés. Les adresses de leçon restent `${courseId}-zero-${topic.id}` : aucune migration d’ID, de progression ou de brouillon n’est introduite.

## Ajouts déjà intégrés, conservés pendant la reprise

| Parcours | Avant → actuel | IDs ajoutés depuis la baseline de 193 | Progression enseignée |
| --- | ---: | --- | --- |
| Python | 10 → 16 | `dictionaries`, `input-conversion`, `handled-exceptions`, `text-files`, `local-modules`, `regression-assertions` | Présence de clé distincte de zéro ; saisie/entier ; refus ciblé ; fichier UTF-8 fermé ; deux fichiers de module ; assertions avec échec provoqué. |
| JavaScript | 11 → 16 | `keyed-maps`, `handled-exceptions`, `regression-checks`, `async-results`, `browser-modules` | Map, exception, attente indépendante, promesse réussie/rejetée, trois vrais fichiers de modules servis par HTTP. Le terminal, son dossier et le serveur local sont expliqués. |
| TypeScript | 12 → 15 | `unknown-validation`, `discriminated-results`, `generic-first` | Contrôles exécutés sur `unknown`, lien discriminant/données, paramètre de type et résultat absent d’un tableau vide. Compilation stricte et refus intentionnels sont distingués de l’exécution. |
| Java | 11 → 15 | `encapsulation`, `growable-lists`, `handled-exceptions`, `text-files` | Invariant derrière méthodes, `ArrayList<String>`, conversion refusée et `Files` avec erreur d’I/O. |
| C# | 10 → 13 | `dictionaries`, `handled-exceptions`, `text-files` | `TryGetValue`, erreurs de format/capacité, lecture d’un petit fichier et panne d’accès. Les autres cours C# ne sont pas modifiés. |
| Go | 11 → 15 | `structures`, `maps`, `text-files`, `unit-tests` | Champs et copie de valeur, présence de clé, deux résultats de `os.ReadFile`, vrais fichiers `_test.go` et `go test`. |
| Ruby | 12 → 15 | `instances`, `handled-exceptions`, `text-files` | Instances indépendantes, refus `ArgumentError`/`rescue`, lecture UTF-8 et fichier absent distinct du fichier vide. |
| Kotlin | 11 → 14 | `data-classes`, `when-values`, `handled-exceptions` | Construction/copie de données, résultat de `when`, `require` et traitement ciblé. La copie superficielle est explicitement signalée. |
| Lua | 8 → 13 | `numeric-for`, `keyed-tables`, `protected-errors`, `module-checks`, `text-files` | Bornes inclusives, clés sans ordre promis, `pcall`, module et assertions, fichier et fermeture. L’essai de table vide retire les ajouts. |
| Luau | 8 → 10 | `optional-dictionary`, `protected-checks` | Valeur éventuellement absente, appel protégé et tests exécutables ; analyse des types distincte de l’exécution, absence de `io` standard expliquée. |
| C | 8 → 13 | `bounded-strings`, `structures`, `owned-allocation`, `file-status`, `separate-compilation` | Terminateur de chaîne, champs/copie, allocation et libération, EOF distinct d’une panne, en-tête et unités compilées avec assertions. |
| C++ | 12 → 14 | `structures`, `handled-exceptions` | Type composé de valeurs et copie, accès vérifié `at` et gestion `std::out_of_range` ; les crochets non vérifiés restent distingués. |
| Rust | 14 → 17 | `structures`, `file-propagation`, `unit-tests` | Type propre soumis aux règles de propriété, lecture avec propagation `?`, tests reconnus par Cargo et attentes d’égalité. |
| Assembleur | 8 → 9 | `preserve-register` | Sauvegarde/restauration de `rbx`, `push`/`pop`, pile équilibrée avant `ret`, cible Linux x86-64 explicite. Pas de convention Windows ni d’appel C complet revendiqué. |
| Verilog | 8 → 9 | `separate-testbench` | Circuit et banc en deux fichiers ; compilation conjointe, racine `-s`, simulation après compilation réussie et diagnostic du module absent. |
| Solidity | 9 → 11 | `mapping-presence`, `transaction-events` | Présence distincte de la valeur zéro, comptes simulés indépendants, événement/journal distinct de l’état relu par le contrat ; Remix VM sans fonds réels. |
| Swift | 12 → 15 | `enumerations`, `dictionaries`, `handled-errors` | Cas d’énumération et exhaustivité, recherche optionnelle, erreur `Error` et chemin `throws`/`try`/`do-catch`. |
| Dart | 9 → 12 | `instances`, `maps`, `future-errors` | Référence partagée ou nouvel objet, clé absente distincte de zéro, Future rejetée et nettoyage `finally`. |
| COBOL | 9 → 11 | `group-record`, `size-error-path` | Champs imbriqués 01/05 et essai effectif d’un total trop grand, affichage valide réservé à `NOT ON SIZE ERROR`. |

Chaque ajout garde explication, programme ou fichiers complets, déroulement, consigne modifiable et quiz corrigé. Les environnements externes restent nécessaires ; aucun `CodeCheck` ni challenge fictif n’est ajouté pour simuler leur exécution.

## Contrôle des sources et corrections documentaires

La lecture de `EXIGENCE-PEDAGOGIQUE.md`, de `manuals/README.md`, du fichier actuel et des preuves précédentes précède les contrôles. `read-bodies.json` relie les ajouts et anciennes étapes corrigées aux **80 sections locales distinctes**, avec texte hors titre, URL, chemin et empreinte de partie. Les **39 parties locales** concernées correspondent aux empreintes annoncées par leurs manuels. Neuf contrats de source discriminants sont vérifiés dans leurs corps : conversion `int(input(...))`, résultat générique absent, copie Kotlin superficielle, échec `pcall`, copie des tableaux d’une structure C, propagation `?`, compilation de plusieurs fichiers Icarus, journal Solidity non relu par le contrat et attente d’une erreur asynchrone Dart.

Les **27 URL externes utilisées dans le fichier final** sont effectivement consultées, en **20 pages distinctes** après regroupement des fragments. `web-sources.json` conserve URL finale, empreinte, date UTC, marqueurs et présence des fragments ; il inclut aussi la page générique du guide COBOL consultée puis retirée de l’introduction. Les requêtes passent par `tools/documentary/network.py` avec `require_proxy=True` et TLS vérifié, sans enregistrer la configuration du proxy ou ses secrets. Le corps de ces nouvelles réponses externes n’est pas importé dans les assets ; un titre ou une réponse HTTP ne certifie pas le contenu du cours.

| Corrections | État initial et décision finale |
| --- | --- |
| Sept anciennes étapes COBOL, déjà corrigées avant reprise | `introduction`, `structure`, `pictures`, `assignment`, `calculations`, `conditions`, `perform` diffèrent de la baseline **uniquement par `documentTopics`**. Les ancres du guide sont vérifiées ; la section locale Compiler Configuration soutient le réglage d’affichage de `pictures`. |
| `cobol/introduction`, corrigée pendant reprise | Le libellé `gnucobol-manual: 1.1 Hello, world!` n’est pas un identifiant et faisait échouer le contrôle. Il devient `gnucobol-manual-9131bf5b4b426ea3999c`, section locale avec vrai programme. Le lien générique redondant est retiré. |
| `javascript/handled-exceptions` et `javascript/regression-checks`, corrigées pendant reprise | La courte section générale « Les instructions pour gérer les exceptions » pointait surtout vers deux sous-sections. Les références deviennent les passages précis du guide sur `throw` et de la référence `throw` : texte sur l’exception et interruption du chemin normal effectivement lu. Le `try/catch` détaillé du premier atelier est conservé. Aucun exemple ni quiz n’est modifié. |

Le premier script de contrôle hérité échouait sur le libellé COBOL ; son message de validation est rendu explicite, puis le contrôle est relancé avec succès. Ce défaut ne devient pas une justification pour reconstruire les baselines ou changer les programmes.

Les versions et limites ne sont pas effacées : Oracle API cible **Java 21** ; ses tutoriels historiques visent **JDK 8** et ne sont pas présentés comme un manuel Java récent. Microsoft API est demandé avec **.NET 8** ; Ruby avec **3.4**. Le brouillon C++ vivant sert uniquement à des constructions prévues par le cours **C++20**, sans être présenté comme une publication ISO. Le guide GnuCOBOL HTML annonce **July2020 / 3.1 RC-1** malgré les PDF 3.2 proposés ailleurs ; aucun PDF plus récent n’est prétendu lu ici. Les URL `latest` glibc et les pages Go ne fixent pas la version du compilateur de l’élève.

Les notices et licences des manuels locaux restent celles de leurs imports ; aucune licence n’est modifiée. Les nouvelles URL Oracle, Microsoft, Ruby, GNU/glibc, Go, C++ et GnuCOBOL servent de références externes. Leur consultation n’est pas assimilée à une permission universelle de republier leur prose. Les explications et exercices sont des adaptations pédagogiques du projet, distinctes des textes et corrections d’origine ; les droits et limites détaillés du rapport de recherche 0.11 restent consultables sans être réécrits ici.

## Vérifications réalisées et limites d’exécution

| Contrôle | Résultat et portée |
| --- | --- |
| Audit avant/après | **193 IDs et ordre relatif conservés**, 60 ajouts déjà présents, aucune modification pédagogique entre la reprise et l’état final ; trois listes de références corrigées. Comparaison des champs exportés historiques et des empreintes complètes hors références. |
| Sources | **67 étapes contrôlées** : 60 ajouts et 7 anciennes étapes documentaires ; **111 occurrences de référence**, 80 corps locaux distincts, 27 URL externes finales vérifiées. Aucun titre seul admis comme corps. |
| Format Dart direct | `dart format --output=none --set-exit-if-changed lib/data/foundations_languages.dart test/language_foundations_progression_test.dart` : **2 fichiers, 0 changement** après application du formatage par patch. |
| Analyse Dart directe | `dart analyze lib/data/foundations_languages.dart test/language_foundations_progression_test.dart` : **No issues found**. |
| Export réel du catalogue | `dart --packages=.dart_tool/package_config.json tool/export_foundations.dart ../evidence/progression-0.10/languages/catalog-export.json` réussit : **56 cours et 656 étapes globales observées**, dont les **253 étapes de langages**. Le total global appartient à l’intégration des lots, pas à cette seule mission. |
| Exemples disponibles | **20 commandes aux résultats attendus**, dont **3 versions d’outils**, **15 exécutions réussies de programmes** et **2 échecs attendus**. Les détails, commandes et sorties sont dans `available-examples.json`. Ce compteur ne désigne pas 20 tests de l’application. |
| Python | Six nouveaux modèles distincts exécutés : dictionnaire, saisie/conversion, exceptions, fichier, modules et assertions. Saisies 3 et 0 réussies, texte invalide refusé avec `ValueError` ; attente d’assertion volontairement fausse refusée, modèle conservé relancé avec succès. Les fichiers sont isolés dans les preuves. |
| JavaScript | Quatre modèles console exacts exécutés avec Node : Map, exception, contrôles et promesse/rejet. Aucun navigateur, serveur de modules ou DOM n’est revendiqué exécuté par ce contrôle. |
| Dart | Les trois nouveaux modèles autonomes exécutés avec le Dart SDK déjà présent : partage d’instance, map et Future en échec ; sorties comparées exactement. Aucune commande Flutter n’est utilisée pour ces programmes. |
| Test d’intégration applicatif | Nouveau fichier analysé, **cinq tests préparés**, mais **non exécutés dans Flutter** pendant cette mission. La campagne de l’intégrateur reste nécessaire pour constater leurs résultats réels. |

Les premières comparaisons ont aussi rencontré un encodage PowerShell d’un marqueur typographique dans une sonde en ligne ; le contrôle de preuve est ensuite placé dans un fichier Python UTF-8 et vérifie les neuf contrats. Aucun texte de cours n’est corrigé pour contourner cet échec de sonde.

Les nouveaux exemples Java, Kotlin, C#, Go, Ruby, Lua/Luau, C/C++, Rust, assembleur, Verilog, Solidity, Swift et COBOL ne sont **pas déclarés exécutés** par cette finalisation. Les anciennes preuves Java/Kotlin du lot de 193 étapes ne sont pas réattribuées à leurs nouveaux ajouts. Aucun outil n’est réinstallé, aucun `pub get`, Flutter, Gradle, build Android ou commit n’est lancé.

## Test d’intégration remis à l’intégrateur

`app/test/language_foundations_progression_test.dart` utilise la baseline et l’export réellement antérieurs. Ses cinq tests couvrent :

1. Conservation des 193 adresses, ordre relatif, titres, programmes, langages et modèles de brouillons.
2. Ordre local des prérequis avant les activités combinées, et démarrage Python sans fonction exigée avant son introduction.
3. Conversion des nouveaux topics en vraies leçons : explication, programme, consigne, déroulement et références publiés, quiz utilisable, absence de faux challenge d’exécution.
4. Résolution des références vers des corps locaux non réduits aux titres ou vers les URL externes effectivement consultées, avec neuf passages discriminants.
5. Sauvegardes v1 dans les 19 langages : anciens terminés, brouillons Unicode, carnet personnel et **137 XP** conservés après lecture et réécriture ; aucune écriture au simple chargement ; première nouvelle étape proposée, ou ancienne étape inachevée prioritaire. Ce test s’appuie sur le vrai `LearningController` sans modifier le moteur de sauvegarde.

La commande Flutter ciblée à inclure **par l’intégrateur dans sa campagne unique**, depuis `app/`, est `flutter test --no-pub test/language_foundations_progression_test.dart --reporter expanded`. Elle n’est pas lancée ici.

Pour reproduire les audits sans réseau ni Flutter, depuis la racine :

```powershell
python -B -X utf8 evidence/progression-0.10/languages/finalize_audit.py
python -B -X utf8 evidence/progression-0.10/languages/verify.py review
```

L’état final et les empreintes sont consignés dans `final-verification.json` et `checksums.json`. Le fichier de langages stabilisé conserve **253 étapes** ; la complétude des spécialisations et la maîtrise de l’apprenant ne sont pas déduites de ce nombre.
