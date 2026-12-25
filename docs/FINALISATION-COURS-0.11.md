# Propositions de compléments des leçons — reprise du 7 décembre 2026

La reprise conserve le travail du lot 0.10 et s'appuie sur ses inventaires. Le catalogue de départ contient 56 cours, 656 étapes de fondations et 1 989 étapes guidées. Les 4 500 activités complémentaires et les passages des 75 manuels sont comptés séparément. Aucun de ces nombres ne prouve qu'un parcours est exhaustif.

## Répartition en cours

| Volet | Mission | Fichiers attribués |
| --- | --- | --- |
| Audit des langages | Comparer les notions déjà publiées avec les branches proposées et les sources officielles | Lecture seule |
| Audit des frameworks, outils et sciences | Rechercher les défauts concrets, versions et consignes encore manquantes | Lecture seule |
| Langages principaux | Proposition conservée pour revue, en doublon du lot déjà intégré | `evidence/course-completion-0.12/proposals/foundations_language_extensions_core.dart` |
| Autres langages | Proposer les prolongements justifiés des quatorze autres langages, puis vérifier les recoupements | `app/lib/data/foundations_language_extensions_systems.dart` |
| Jeux | Proposition conservée pour revue, en doublon du lot déjà intégré | `evidence/course-completion-0.12/proposals/foundations_games_extensions.dart` |
| Intégration des cours | Rapprocher les propositions des leçons écrites par les autres propriétaires, puis publier les seuls compléments retenus | `ses_db1cf1ae7ffehZcBJ36FyxM9hH` |
| Compilation Android | Vérifier et compiler une seule fois les sources stabilisées, sans installation | `ses_db1c5f4fcffeKUbn8hGwEzLypZ` |

Les propositions déjà réalisées dans le lot 0.10 ne sont pas réacquises. Les ajouts sont des explications et exercices internes fondés sur des contrats documentés ; les textes originaux et leurs licences restent attachés à leurs imports existants.

Lors du relais de finalisation, les deux propositions `core` et `games` ci-dessus ont été déplacées hors de `app/lib` sans modifier leurs octets. Leurs `part of 'catalog.dart'` non raccordés produisaient 32 diagnostics Dart. Elles restent non publiées ; les empreintes avant/après sont dans `evidence/course-completion-0.12/relay/proposal-relocation.json`. Le fichier `systems` reste réservé à son propriétaire jusqu’à la remise de son gel, puis à l’intégrateur pour son raccordement sélectif.

**Consigne de coordination reçue pendant cette reprise :** les trois fichiers d'extensions restent isolés. L'intégrateur possède déjà un lot actif pour les dix-neuf langages et un autre pour Unity ; les sujets JSON, tests et DOM peuvent donc se recouper. Cette session ne modifie pas `catalog.dart`, `course_foundations.dart` ou les cours existants et ne lance ni Flutter, ni Gradle, ni compilation Android. Les IDs, contrats, sources et doublons possibles sont transmis avant le gel. Le [suivi de compilation](SUIVI-COMPILATION-2026-12-07.md) fait autorité sur la répartition globale.

## État de reprise et preuves

L'export initial compilé est conservé dans `evidence/lesson-completion-0.11/baseline/foundations.json`. Il décrit les 656 étapes avant ce lot, avec leurs titres, exemples, modèles et références. Les fichiers partagés modifiés par l'intégration disposent aussi de copies initiales dans ce dossier.

La campagne `evidence/delivery-0.10/android-final-4/` a été interrompue par le redémarrage : sa transcription existe, mais aucun `result.json` final n'est présent. La coordination rapporte, après audits indépendants, 1 086 tests Flutter et 400 contrôles Chromium réussis avant l'interruption, avant Gradle ; aucun APK 0.10 n'a été produit. Ces résultats sont ceux de cette campagne antérieure, pas une vérification des propositions de la présente session. La coordination reprend seule la campagne finale après régénération de l'export périmé et gel des contenus.

## Critères de livraison

Les anciennes adresses, leur ordre relatif, les textes de code et les sauvegardes doivent rester récupérables. Chaque nouvelle étape doit contenir ses prérequis locaux, un exemple utilisable dans l'environnement annoncé, un déroulement, une manipulation, un quiz et une source précise. Les erreurs, cas vides et refus doivent avoir un résultat expliqué.

La vérification distingue la syntaxe, la compilation, l'exécution et la revue pédagogique. Les moteurs absents ne sont pas simulés. Les résultats exécutés et les limites constatées seront ajoutés à ce rapport après intégration ; les sources présentes seules ne sont pas annoncées comme des leçons vérifiées.

## Remise systèmes et ML — GEL du 7 décembre 2026

Le relais `ses_db0bf40d8ffehJEMjwFh4MPnJe` livre `app/lib/data/foundations_language_extensions_systems.dart` avec **25 sujets dans les 14 langages secondaires**. Les dix sujets présents à la reprise sont conservés ; quinze sujets complètent les huit langages encore absents. Chaque sujet comporte explication des prérequis locaux, exemple complet, déroulement, manipulation, quiz et URL précise. Aucun sujet n'ajoute de `CodeCheck`, de validation par recherche de mots-clés ou de résultat d'exécution inventé.

Le nouveau propriétaire de l'intégration et de la campagne finale est **`ses_db0b8bc1affeu1orxIB9UYa4h3`**, selon le transfert explicite reçu. Ce lot laisse à ce relais le raccordement de `languageSystemsExtensionTopics` : ajouter les listes après les fondations existantes, dans l'ordre ci-dessous, en conservant les anciens IDs. Il n'écrit ni `catalog.dart`, ni `course_foundations.dart`, ni les fondations existantes. Les cinq propositions core et les onze propositions games restent des fichiers de revue pour leurs doublons déjà reconnus. Le classificateur d'exemples, ses tests et les scripts de compilation gelés par le parent ne sont pas modifiés.

### Identifiants, prérequis et contrats d'intégration

Les IDs sont les suffixes exacts de `FoundationTopic.id` ; la forme de leçon attendue reste `${courseId}-zero-${topic.id}`. Les prérequis cités sans nom de cours appartiennent au même parcours. Les compléments eux-mêmes introduisent les nouvelles notations et dépendances avant leur utilisation.

| Parcours | ID d'extension, dans l'ordre remis | Prérequis et contrat distinct |
| --- | --- | --- |
| Go | `wrapped-file-error-tests` | `errors`, `text-files`, `table-file-tests` ; `%w` conserve la cause pour `errors.Is`, absence différente d'une erreur de lecture de dossier. Ce n'est pas une seconde introduction à `testing.T`. |
| Ruby | `file-block-regression-tests` | `file-block-write`, `minitest-contracts` ; fermeture de l'accès après exception et conservation du texte déjà écrit. Ce n'est pas une transaction de sauvegarde. |
| Kotlin | `mutable-property-copy-experiment` | `data-classes`, listes et fonctions ; copie explicite du conteneur mutable de chaînes, différente de la copie superficielle de la data class. |
| Kotlin | `suspension-scope-cancellation` | `functions`, `handled-exceptions` ; builders, scope, annulation coopérative et nettoyage. Dépendance kotlinx-coroutines-core **1.11.0** expliquée ; plugin, Gradle et JDK compatibles à relever. |
| Lua | `metatable-index-fallback` | `keyed-tables`, `protected-errors` ; accès direct, repli `__index`, `rawget`, puis refus. Lua **5.4**, sans API d'hôte. |
| Luau | `table-shape-sealing` | `tables`, `optional-dictionary` ; forme scellée différente de valeurs immuables, diagnostic dans le vrai analyseur strict. |
| Luau | `generic-reverse-copy` | Fonctions et tableaux typés, puis sujet précédent ; générique qui conserve le type dans une nouvelle séquence dense, y compris vide. |
| Luau | `three-state-union-refinement` | Tables typées et contrôles précédents ; trois variantes étiquetées, raffinement des champs, succès vide différent d'attente ou d'erreur. |
| C | `asan-use-after-free-diagnostic` | `owned-allocation`, `separate-compilation` ; diagnostic d'un défaut volontaire puis correction de durée de vie, environnement Linux/Clang avec runtime ASan. |
| C | `asan-heap-bounds-diagnostic` | Sujet ASan précédent et tableaux ; diagnostic de borne exclue, parcours logique vide sans accès. Aucun résultat numérique défini du programme fautif n'est promis. |
| C++ | `explicit-destructor-unwinding` | `structures`, `resources`, `handled-exceptions` ; constructeur/destructeur explicites et destruction en ordre inverse lors du déroulement de pile, **C++20**. |
| C++ | `iterator-algorithms-empty-range` | `vectors`, fonctions et portée ; plage semi-ouverte, tri, comptage et recherche avec contrôle de `end`, y compris plage vide. |
| Rust | `file-and-conversion-error-tests` | `results`, `file-propagation`, `unit-tests` ; cinq cas réels de fichier dans un test Cargo : entier, absence, UTF-8 invalide, vide et texte non numérique. Enum distincte pour I/O et conversion. |
| Assembleur | `array-scaled-addressing` | `loops`, `procedures`, `preserve-register` ; adresse de base, indice et échelle de huit octets, borne vérifiée avant lecture et longueur zéro. NASM ELF64/Linux x86-64. |
| Assembleur | `sysv-c-caller-stack-alignment` | Sujet précédent ; appelant C complet, arguments entiers/pointeurs, résultat, registre préservé et pile alignée avant l'appel interne. ABI System V, avec les notations C expliquées localement. |
| Verilog | `width-signedness-four-state-time` | `bits-vectors`, `clock`, `separate-testbench` ; largeur dimensionnée/non dimensionnée, signé/non signé, `x`, `z`, débordement et temps simulé. Option Icarus `-gstrict-expr-width`. |
| Verilog | `clocked-state-machine-priority` | Horloge et banc, puis sujet précédent ; deux états, reset et priorité d'arrêt explicites, entrées au front descendant, assertions après mise à jour non bloquante. |
| Solidity | `storage-memory-calldata-experiment` | `state`, `functions`, `loops` ; référence storage, copie memory et entrée calldata en lecture seule. Compilateur exact **0.8.30**, Remix VM locale. |
| Solidity | `external-call-revert-contract-tests` | Erreurs et emplacements introduits localement, `transaction-events` déjà connu ; banc autonome qui contrôle succès, sélecteur de refus, stock conservé après refus capturé et indépendance des essais. |
| Swift | `defer-success-and-throw` | `dictionaries`, `handled-errors` ; `guard`, action de sortie enregistrée et exécutée avant retour normal ou propagation d'erreur. Règle de stock sans mutation. |
| Swift | `swift-testing-stock-contract` | Règle précédente ; package, cibles, macros `@Test`/`#expect`, erreurs exactes et cas paramétrés. Toolchain **Swift 6** fournissant Testing, sans dépendance au dépôt main. |
| Dart | `stream-consumption-error-cancellation` | `future-errors`, fonctions et listes ; générateur async*, flux vide/complet/en erreur, consommation puis annulation avec nettoyage. |
| Dart | `package-test-stream-contract` | Sujet précédent ; vrais tests d'événements, fin et nettoyage, `expectLater` attendu. Dart **>=3.11.0 <4.0.0**, package:test **1.32.0** et lockfile à conserver. |
| COBOL | `line-sequential-file-status` | `group-record`, `perform` ; fichier LINE SEQUENTIAL non optionnel, statuts 00/10/35, fermeture seulement après ouverture réussie et code de sortie. |
| COBOL | `subprogram-reference-status-contract` | `paragraphs`, `pictures`, règle de quantité ; deux unités complètes, LINKAGE, BY REFERENCE, statut métier distinct de l'indisponibilité du sous-programme et retour GOBACK. |

Le rapprochement structurel retrouve **zéro collision d'ID** entre ces sujets et les listes courantes de `foundations_languages.dart`. Cette vérification d'identifiants complète la revue de contenu ; elle ne transforme pas des variantes en compétences indépendantes par leur seul nom.

### Sources contrôlées et limites des exemples de langages

Les **53 URL de `documentTopics`**, regroupées en **42 pages**, ont été consultées par `tools/documentary/network.py` avec proxy requis, HTTPS et vérification TLS, entre **07:10:23 et 07:10:29 UTC**. La vérification des fragments a repéré la graphie inexistante `data-location-and-assignment-behaviour` ; la référence finale utilise l'ancre effectivement présente [`data-location-and-assignment-behavior`](https://docs.soliditylang.org/en/v0.8.30/types.html#data-location-and-assignment-behavior). Les autres fragments demandés sont présents. Les corps ne sont pas importés comme de nouveaux manuels.

Les références C++ sont les sources du brouillon `exceptions.tex` (`except.ctor`) et `algorithms.tex` (plages, tri, comptage, recherche), pas une publication ISO. Leurs SHA-256 consultés sont respectivement `adcfaffc4c43dc23738f81d339f5b9557ec2d7a01aafa869fa42b1f5edc2195d` et `3c3201c49a50fa6cac5c4955ee070157898211ee0d6b337bbbe52391f7a850b5`. Le source psABI Linux est `low-level-sys-info.tex`, SHA-256 `2d42f2ab76b99a3b8456e6bc07e18314e85991119f72db90ca1175328e27b705`. Les chemins `main`/`master` restent flottants ; la version de l'outil de l'élève est à relever.

Solidity utilise les pages **0.8.30** Types, SHA-256 `a43b6c514085a1ed38ae79756f79ad611ef2beb662f3d374ddcf61b59f0d172c`, et Control Structures, SHA-256 `15400ca1ecfd03ce40b7281715bb1883a0531ea7f633910ce068047bc7e16431`. Le guide COBOL exact est l'HTML **July2020 / 3.1 RC-1**, SHA-256 `1f06eb2a5b4e07b904747dd64f411c248fc9f2cab94255173f9cde7c3c530c8a`, cité par ses ancres SELECT/READ/OPEN/CLOSE/CALL/GOBACK ; il n'est pas renommé manuel 3.2. Les notices distinctes des sites, bibliothèques, normes et corpus restent celles décrites par la recherche.

Le contrôle local utilise **Dart 3.10.3** : format des deux fichiers stable, analyse sans anomalie d'une copie de données combinée aux véritables définitions `FoundationTopic`/`CodeCheck` du dépôt, puis analyse sans anomalie des deux sources Dart de flux extraites. Aucun contrôle de mots-clés de leçon n'est exécuté. Ce contrôle de données isolé ne charge pas le catalogue Flutter et ne prouve pas son intégration. Les quatre tests package:test de la leçon demandent le SDK >=3.11 déclaré ; ils ne sont pas lancés avec le SDK 3.10.3 présent.

Les nouveaux programmes de langages, compilateurs, simulateurs, VM et lanceurs de tests de cours ne sont **pas déclarés exécutés** dans ce lot. Les sorties de ces leçons sont des attentes à observer. Les limites concrètes restent enseignées : ASan ne prouve pas tous les chemins, les ABI Windows/ARM sont distinctes, les tests Verilog ne prouvent pas la synthèse, le banc Solidity ne valide ni autorisation ni gas ni réentrance, et le dossier Rust peut rester présent après une assertion ratée.

### Trois modules ML autonomes et exécutions réelles

Les deux corrections MLP1 étaient déjà présentes à la reprise et sont conservées : import/données de Ridge, puis classificateur LogisticRegression propre, entraîné, choix de colonne via `classes_.tolist().index(label_positif)` et seuil illustratif. Le défaut PCA signalé ensuite est corrigé dans le seul module « Apprentissage non supervisé et réseaux » : huit lignes autonomes à **trois caractéristiques**, `PCA(n_components=2, svd_solver="full")`, formes et parts de variance affichées. L'explication enseigne centrage sans réduction automatique des échelles, limite de dimensions et réutilisation de `transform` sur les nouvelles données. Les autres fragments professionnels ne sont pas élargis.

L'environnement isolé installé par le parent est réutilisé via `sys.path.insert(0, r'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\coddy-ml-check-verified-20261207')`, sans installation supplémentaire. Les versions observées sont **CPython 3.14.8, scikit-learn 1.9.1, NumPy 2.5.3, SciPy 1.18.1**. Les preuves d'installation du parent restent dans `evidence/delivery-0.10/ml-environment-verified-proxy-20261207/environment.json` et `pip-report.json`.

Les programmes exécutés sont extraits directement des chaînes brutes du fichier, analysés avec `ast.parse`, puis exécutés avec un espace de noms neuf. Les SHA-256 ci-dessous portent sur les octets UTF-8 exacts entre `r'''` et `'''`, sans réécriture du code.

| Module | SHA-256 du programme | Sortie réellement observée |
| --- | --- | --- |
| Préparation et pipelines | `80aebcc2b0077e2dccf6cfbb0e0e3112cee4d4125c5b99c83e9997e5ec59be46` | `Previsions : [3.4, 6.6]` |
| Classification et seuils | `6a992574b7d59072f7740242e658a6ded5648f87816a354bba4a1ea2317e6640` | classes `['complet', 'places']`, colonne positive **0**, probabilités `[0.2376163369848886, 0.7623836630151115]`, décisions `[False, True]` |
| Apprentissage non supervisé et réseaux | `175feec67689422eeef2652ebb2a8cc83fff0a3690948db2265e4ec9da8e133d` | forme projetée `(8, 2)`, axes `(2, 3)`, parts de variance `[0.9813758362690438, 0.01653416522785716]` |

Les seuils **0.3 et 0.7** appliqués aux probabilités réellement obtenues conservent ici `[False, True]`. Deux variantes PCA réelles sont refusées par `ValueError` : trois lignes à une caractéristique, puis une ligne à trois caractéristiques ; le message indique `n_components=2 must be between 0 and min(n_samples, n_features)=1 with svd_solver='full'`. Le validateur vérifie aussi explicitement les formes du modèle valide et la correspondance de la colonne de `complet`. Aucun score de généralisation, calibration ou seuil de production n'est inféré de ces petites données fictives.

Ridge et LogisticRegression ont été exécutés avant la correction PCA, à l'empreinte de fichier `7c6e5c0f18a1670bdee6933fbe0655e602e9caf1c3e2bde3a4d592d766bb2cf4`. Leurs deux programmes conservent exactement les SHA-256 ci-dessus dans le fichier final. PCA est exécuté sur le fichier final `professional_data.dart`, SHA-256 **`595a839bed547ce21be741ad7379ea6a8768e0ca412b0bae99050db70f11e9fc`**.

Les références exactes sont [Ridge](https://scikit-learn.org/stable/modules/generated/sklearn.linear_model.Ridge.html) et [LogisticRegression, ordre des colonnes de predict_proba](https://scikit-learn.org/stable/modules/generated/sklearn.linear_model.LogisticRegression.html), déjà consultées par l'audit parent, puis [PCA](https://scikit-learn.org/stable/modules/generated/sklearn.decomposition.PCA.html), consultée par ce relais le **7 décembre 2026 à 07:07:10 UTC**, SHA-256 `f29dcb6601392d74b84e85656ea36e4a615c9b822b28705a37fbf43d7360bf0d`.

**GEL explicite du lot systèmes + ML.** Aucun Flutter, Gradle, build, `pub get`, test Flutter ou installation n'est lancé par ce propriétaire. Les empreintes finales des deux sources et du présent rapport sont remises directement au relais `ses_db0b8bc1affeu1orxIB9UYa4h3` avant sa campagne centrale ; ce relais confirme le raccordement puis régénère l'export final et assure seul la compilation.
