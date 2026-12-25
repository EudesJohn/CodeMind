# Corrections ciblées des fondations appliquées — 0.12

État du 7 décembre 2026, après lecture de `AUDIT-COMPLEMENTS-0.11.md`, des exigences pédagogiques actives et des rapports antérieurs 0.9/0.10. La nouvelle mission remplace la recherche large de compléments. Le seul fichier de production édité est `app/lib/data/foundations_applied.dart`. Le rapport et les preuves restent dans les emplacements autorisés.

Les **184 étapes antérieures conservent leurs identifiants, leur ordre relatif, tous leurs programmes et tous leurs quiz**. Six champs de trois anciennes étapes changent, précisément détaillés ci-dessous. Sept préliminaires scientifiques portent le total à **191 étapes dans les 18 parcours** ; ce nombre découle des prérequis demandés. Les autres parcours restent identiques à l’instantané initial.

## Corrections des étapes existantes

| Étape | Champs modifiés et résultat |
| --- | --- |
| `pyspark-zero-environnement` | `explanation`, `walkthrough`, `task`, `documentTopics`. Le laboratoire conserve Python 3.11, Java 17 et PySpark 4.0.1. La commande devient `python -m pip install "pyspark[sql]==4.0.1"`. Le rôle de pandas, celui de PyArrow, les guillemets, les extras et les minima SQL de cette édition — pandas 2.0.0 et PyArrow 11.0.0 — sont expliqués avant le quickstart qui les emploie. |
| Même préparation PySpark | La consigne crée un carnet `laboratoire-spark-4.0.1.txt` et fait relever les sorties réelles de `python --version`, `java -version`, `python -m pip --version`, `python -m pip show pyspark pandas pyarrow` et `python -m pip check`. Les versions installées restent distinctes des minima documentaires et du numéro PySpark fixé. Les métadonnées et le contrôle des dépendances ne sont pas présentés comme une exécution Spark/pandas/Parquet. L’exemple Python de départ est inchangé. |
| `plc-zero-introduction` | `documentTopics` uniquement. Les deux libellés libres OpenPLC/cycle sont remplacés par les URL CODESYS exactes *Creating Standard Projects* et *Testing in Simulation Mode*. Elles rattachent la maquette au même projet ST et à la même simulation que la préparation existante. |
| `plc-zero-front` | `documentTopics` uniquement. Les libellés MatIEC/comptage sont remplacés par les URL CODESYS exactes de `R_TRIG` et de l’instruction `IF`. Le contrat CLK/Q et l’appel ST sont rapprochés de la bibliothèque Standard. Le programme et sa séquence de pressions ne changent pas. |

Les liens du projet PySpark et sa préparation extérieure à ce fichier restent à la session parente. La comparaison complète des anciens champs se trouve dans `field-corrections.json` ; elle n’autorise aucune autre différence.

## Préliminaires scientifiques ajoutés

Chaque étape comprend explication, exemple sur données fournies, démarche, manipulation sur papier, résultat attendu et quiz corrigé. Aucun moteur d’exécution n’est déclaré pour ces activités.

| Nouvel identifiant local | Placement et apprentissage vérifiable |
| --- | --- |
| Chimie `configuration-electronique` | Après `atomes`. Couche, sous-couche, orbitale, sens des exposants, capacités s/p et remplissage 1s → 2s → 2p pour les atomes neutres H à Ne dans leur état fondamental. Les totaux de H, He, Li, C et O sont recomptés ; N et Ne sont construits. L’écriture de C totalisant six mais plaçant trois électrons en 1s est refusée par la capacité. |
| Chimie `electrons-valence` | Après la configuration, avant `formules`. Sélection de la couche de plus grand n pour ces petits atomes des groupes principaux ; séparation total/valence/internes. C donne 4 + 2, O 6 + 2, N 5 + 2, F 7 + 2. H et He évitent de généraliser huit électrons à toute couche externe. |
| Chimie `lewis-molecules` | Après la lecture des formules déjà présente, avant `mole`. Points de valence, doublet partagé/non liant, liaison simple, duet de H et octet dans les molécules choisies. H2 utilise 2 électrons ; H2O en utilise 8, dont 4 en liaisons et 4 en doublets non liants. NH3 réutilise un budget de 8 avec trois liaisons et un doublet. Les comptes autour des atomes et le budget global sont distingués. |
| Physique `temperature-transfert` | Après `travail-bilan`, qui a déjà introduit énergie et joules. Température en °C, chaleur comme transfert en J, sens chaud → froid et absence de transfert net à l’équilibre. Calcul de variations +10/-10 °C sans leur attribuer arbitrairement des joules. |
| Physique `chaleur-massique` | Après température/transfert. `Q = m × c × ΔT`, unités, conversion 500 g → 0,50 kg, signe et contrôle inverse. À c ≈ 900 J/(kg·°C), 0,50 kg et +10 °C donnent environ +4500 J ; refroidissement -4500 J, masse doublée +9000 J, variation nulle 0. Objet uniforme, c constant, absence de changement d’état et de travail sont annoncés. |
| Physique `courant-tension-resistance` | Avant la loi d’Ohm. Charge en C, débit I en A, tension U entre deux points en V, résistance au point de fonctionnement en Ω. Avec 0,60 C en 2 s et 3,6 J transférés au composant : 0,30 A, 6 V, 20 Ω. La variante produit 0,60 A, 6 V, 10 Ω ; une division par courant nul reste indéfinie. |
| Physique `loi-ohm` | Après les trois grandeurs. Résistance ohmique de 20 Ω, température constante, source continue et fils idéaux. Prévisions pour 0/3/6/9 V, contrôle `R × I`, conversion A/mA et résistance doublée. Une série donnant successivement 20 et 30 Ω contredit le modèle constant annoncé ; ce désaccord n’est pas transformé en diagnostic matériel établi. |

Les IDs complets suivent la convention existante `<cours>-zero-<identifiant>`. L’export du vrai catalogue confirme leur place dans les fondations en tête de chaque cours, avant les contenus spécialisés. Aucun changement de progression, sauvegarde ou règle d’XP n’est implémenté dans ce lot.

## Références exactes et portée documentaire

Les textes, questions, données fictives et calculs sont des adaptations pédagogiques locales. Les URL restent dans `documentTopics`. Aucun manuel, PDF, index ou asset documentaire n’est importé ou réécrit.

- **Apache Spark 4.0.1** : [Installation](https://spark.apache.org/docs/4.0.1/api/python/getting_started/install.html), ancres `using-pypi` et `spark-sql` ; [Quickstart: DataFrame](https://spark.apache.org/docs/4.0.1/api/python/getting_started/quickstart_df.html), ancres `DataFrame-Creation` et `Applying-a-Function`. Les quatre références de la préparation pointent vers cette édition. Le numéro fixé de PySpark ne constitue pas un verrouillage de toutes les dépendances transitives.
- **CODESYS** : [Creating Standard Projects](https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_creating_standard_project.html), [Testing in Simulation Mode](https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_testing_in_simulation_mode.html), [R_TRIG](https://content.helpme-codesys.com/en/libs/Standard/Current/Trigger/R_TRIG.html) et [ST Statement: IF](https://content.helpme-codesys.com/en/CODESYS%20Development%20System/_cds_st_instruction_if.html). Les pages `Current` sont des références de bibliothèque consultées, pas une version CODESYS installée ou testée ici.
- **OpenStax Chemistry 2e** : [§6.4 Electronic Structure of Atoms](https://openstax.org/books/chemistry-2e/pages/6-4-electronic-structure-of-atoms-electron-configurations), qui présente aussi les électrons de valence ; [§7.3 Lewis Symbols and Structures](https://openstax.org/books/chemistry-2e/pages/7-3-lewis-symbols-and-structures). Le [résumé officiel du chapitre 6](https://openstax.org/books/chemistry-2e/pages/6-summary) énumère les sections 6.1 à 6.5 : la mention « 6.7 » de la demande ne correspond pas à une section de cette édition. Aucune référence 6.7 n’est inventée ; les notions demandées sont rattachées à 6.4 et 7.3.
- **OpenStax University Physics Volume 2, en ligne** : [§1.4 Heat Transfer, Specific Heat, and Calorimetry](https://openstax.org/books/university-physics-volume-2/pages/1-4-heat-transfer-specific-heat-and-calorimetry) et [§9.4 Ohm’s Law](https://openstax.org/books/university-physics-volume-2/pages/9-4-ohms-law). Les définitions du courant et de la tension s’appuient aussi sur [§9.1 Electrical Current](https://openstax.org/books/university-physics-volume-2/pages/9-1-electrical-current) et [§7.2 Electric Potential and Potential Difference](https://openstax.org/books/university-physics-volume-2/pages/7-2-electric-potential-and-potential-difference).

**Le volume 2 n’est pas annoncé comme copie locale.** Le manifeste existant `physics-book.json`, relevé en lecture seule avec son empreinte, s’identifie comme *University Physics Volume 1 — édition historique 2024*. Les nouvelles références de physique sont des URL du volume 2, sans identifiant du volume 1 réemployé pour ces chapitres. `local-manifests.json` relève des métadonnées et ne prétend pas contenir une nouvelle lecture intégrale des manuels locaux.

`official-sources.json` conserve **13 réponses HTTP 200** avec date, URL demandée/finale, titre, taille, empreinte SHA-256, ancres et courts extraits de contrôle. Les **18 occurrences de références nouvelles ou remplacées** sont résolues exactement, y compris les quatre ancres Spark. La consultation d’une page ne prouve ni l’installation d’un logiciel ni l’intégration de son texte hors connexion.

## Vérifications exécutées

Les commandes, sorties et codes de retour de la campagne finale sont dans `evidence/course-completion-0.12/applied/checks.json` et les fichiers `.log` correspondants.

| Contrôle | Résultat observé et limite |
| --- | --- |
| Export Dart direct avant/après et `verify_corrections.py` | 18 parcours ; 184 anciennes étapes conservées ; 7 ajouts ; 191 étapes finales. Tous les anciens codes, quiz et champs hors les six exceptions sont identiques. Tous les ordres relatifs et identifiants sont conservés. |
| `verify_catalog.dart` dans la VM Dart | Les 191 fondations se trouvent au début des vrais cours et dans `lessonsById`. Chimie : 12 ; physique : 14. Les activités scientifiques ne déclarent aucun moteur pris en charge. Aucun runtime Flutter n’est lancé. |
| `dart analyze --no-fatal-warnings lib/data/foundations_applied.dart` | `No issues found!`, code de sortie 0. |
| `dart format --output=none --set-exit-if-changed` | Fichier de production et deux scripts Dart de preuve : trois fichiers, zéro changement demandé, code de sortie 0. |
| Python standard **3.14.8 réellement disponible** | 13 blocs PySpark analysés avec `ast.parse`. Seuls les trois exemples précédant SparkSession, sans import externe, sont exécutés : message/5, montant 6.0, premier tuple et longueur 3. Le laboratoire cible Python 3.11 reste distinct de cet interpréteur de contrôle. |
| Calculs de sciences | 29 cas consignés : populations électroniques, valence, budgets de Lewis, températures, chaleur, grandeurs électriques, tableau d’Ohm, incohérence de résistance et dénominateur nul. Contrôles numériques sur les données fournies, sans mesure physique ni simulation de matériel. |
| Sources | 13 pages officielles avec marqueurs retrouvés ; 18 références exactes contrôlées. Les deux manifestes locaux sont seulement lus. |

Le premier contrôle de format demandait des ajustements de présentation ; ils ont été appliqués par patch. Un second passage a relevé uniquement le format du nouveau script `verify_catalog.dart`, corrigé ensuite. Le dernier passage ci-dessus réussit intégralement. Un essai de lecture ponctuelle des métadonnées par commande inline avait aussi échoué sur les guillemets PowerShell ; la lecture est réalisée par le script enregistré `consult_sources.py`.

Reproduction depuis la racine, avec la configuration Dart déjà présente :

```powershell
python -B -X utf8 evidence/course-completion-0.12/applied/run_checks.py
```

La consultation HTTP documentaire, indépendante de l’exécution des cours, est reproductible avec `python -B -X utf8 evidence/course-completion-0.12/applied/consult_sources.py`. Cette commande ne lance ni pip ni téléchargement de paquet.

## Limites et gel

PySpark, Java/Spark, pandas, PyArrow, les commandes pip, Parquet et CODESYS ne sont **pas exécutés** par cette intervention. Aucun environnement Python 3.11 cible n’est installé ni validé. Les relevés de versions demandés par la leçon sont à produire dans le laboratoire de l’apprenant. Aucune expérience thermique ou électrique, simulation PLC, exécution Web/Android, commande Flutter ou Gradle n’est effectuée.

Le lien et la préparation du projet PySpark restent au parent ; le contenu de ce fichier est prêt pour son intégration et ses essais dans les environnements cibles. Les préliminaires ajoutés restent bornés aux petits atomes, liaisons simples et modèles thermiques/électriques explicitement enseignés.

**GEL explicite : aucune nouvelle addition de cours après cette passe.** L’empreinte du fichier vérifié est `d0fe3ae09baeb45420d214a9ee6a2226c62a067ede89151dbd2194ba96f4792c`. `gel.json` rapproche cette empreinte des exports et des cinq commandes finales réussies.
