# PySpark — état auteur data-ai

**État : en cours. Aucune remise finale ni décision completed.**

Python/SQL et environnement depuis zéro, exécution driver/exécuteurs/partitions, schémas/types/NULL/expressions, lectures et formats, jointures/fenêtres/agrégations, plans/shuffle/skew/AQE/cache, écritures/catalogues/idempotence, UDF/Pandas/Arrow, Structured Streaming/temps/état/checkpoints, cluster/ressources/déploiement/observabilité et bibliothèques MLlib pertinentes.

Édition : Laboratoire Python 3.11 / Java 17 / PySpark 4.0.1 ; manuel local latest daté distinct des captures /4.0.1 utilisées pour Window/Streaming.

Lecture : 30 leçons principales de baseline, avec corps/sections/quiz/carnets ; les variantes communes ne sont pas comptées comme autant de notions relues. Le fichier réservé a été révisé sans suppression des identifiants. La relecture finale doit être close séparément.

Matrice : [courses/pyspark.json](../../../evidence/course-finish-20261207/data-ai/courses/pyspark.json). Export isolé et manifeste SHA : `evidence/course-finish-20261207/data-ai/isolated-export*.json`.

Les modifications explicitent les préliminaires locaux, les environnements, les données et les résultats/échecs attendus. Chaque module possède une question spécifique avec choix plausibles ; les sources réellement lues sont distinguées des repères encore à consulter.

29 champs pédagogiques corrigés dans les dix modules existants. 2 nouvelles leçons complètes proposées, avec emplacement, prérequis, exercice, résultat et quiz. Elles restent hors du parcours tant que l’intégrateur ne les a pas raccordées.

Preuves disponibles :

- `pyspark-finish-streaming-checkpoint-run-proposal-example` : syntax_checked_only_runtime_pending ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.
- `pyspark-finish-dataframe-vs-driver-proposal-example` : syntax_checked_only_runtime_pending ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.

Travail obligatoire restant :

- Retrouver environnement Python 3.11/PySpark 4.0.1 existant et Java compatible ; aucun vrai moteur Spark exécuté par ce lot.
- Exécuter les scripts exacts, Parquet, cas limites/refus, nouveaux flux/checkpoints et projet complet.
- Compléter formats/options corruption, UDF/Pandas/Arrow et compatibilité des dépendances SQL avec leurs versions.
- Expliquer et éprouver déploiement/ressources/sérialisation/partitions, perte d’exécuteur/skew et performances de cluster ; local[2] ne suffit pas.
- Étendre état/temps/joins de flux, catalogues et transactions externes, MLlib et sélection de modèles distribués selon sources propres.
- Intégration des propositions, graphe détaillé des prérequis, relecture finale, puis remise au vérificateur indépendant.

Le statut ne provient ni du nombre de leçons ni des tests. Le vérificateur actif ses_49002a583a4cc6770a0398519e06515a est seul habilité à accepter le cours sur les SHA finaux.

## Relais v3 — état courant


2 leçons v2 sont intégrées dans la photographie isolée et rapprochées par SHA de la revue préparatoire `evidence/course-finish-20261207/verification/incoming/data-integration-20261207T190420567241Z/review.json`. Les mentions antérieures « non intégré » décrivent la photographie précédente. Aucun cours accepté.

Matrice courante : `evidence/course-finish-20261207/data-ai/courses/pyspark.json`. Auteur actif : `ses_dae18bafcffeoI23McdaGlAggF`. Les limites d’exécution et de couverture antérieures restent ouvertes.
