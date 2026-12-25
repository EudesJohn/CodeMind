# SQLite — état auteur data-ai

**État : en cours. Aucune remise finale ni décision completed.**

Départ de zéro, CLI et pilote, modèle relationnel et SQL SQLite, expressions/types/NULL/collations/fonctions, requêtes composées et récursives, fenêtres, intégrité et transactions, concurrence et WAL, plans/index, vues/triggers et évolutions de schéma, fichiers/JSON/FTS et API pertinentes, sauvegarde/restauration et projet réservable.

Édition : SQLite >=3.37 for STRICT; execution observed 3.50.4 through CPython 3.14.8; official snapshots captured 2026-12-06/07.

Lecture : 25 leçons principales de baseline, avec corps/sections/quiz/carnets ; les variantes communes ne sont pas comptées comme autant de notions relues. Le fichier réservé a été révisé sans suppression des identifiants. La relecture finale doit être close séparément.

Matrice : [courses/sqlite.json](../../../evidence/course-finish-20261207/data-ai/courses/sqlite.json). Export isolé et manifeste SHA : `evidence/course-finish-20261207/data-ai/isolated-export*.json`.

Les modifications explicitent les préliminaires locaux, les environnements, les données et les résultats/échecs attendus. Chaque module possède une question spécifique avec choix plausibles ; les sources réellement lues sont distinguées des repères encore à consulter.

30 champs pédagogiques corrigés dans les dix modules existants. 2 nouvelles leçons complètes proposées, avec emplacement, prérequis, exercice, résultat et quiz. Elles restent hors du parcours tant que l’intégrateur ne les a pas raccordées.

Preuves disponibles :

- `sqlite-pro-1-1-example` : passed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/sqlite-pro-1-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-pro-2-1-example` : passed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/sqlite-pro-2-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-pro-3-1-example` : passed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/sqlite-pro-3-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-pro-4-1-example` : passed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/sqlite-pro-4-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-pro-5-1-example` : passed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/sqlite-pro-5-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-pro-6-1-example` : passed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/sqlite-pro-6-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-pro-7-1-example` : passed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/sqlite-pro-7-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-pro-8-1-example` : passed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/sqlite-pro-8-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-pro-9-1-example` : failed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/sqlite-pro-9-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-pro-10-1-example` : passed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/sqlite-pro-10-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-pro-9-1-example` : passed ; `evidence/course-finish-20261207/data-ai/runs/20261207T105007Z/sqlite-pro-9-1-example.json` ; programme exact et champ liés par SHA.
- `sqlite-finish-recursive-termination-proposal-example` : passed ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.
- `sqlite-finish-json-type-contract-proposal-example` : passed ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.
- `sqlite-project-reference` : author_execution_available_independent_review_pending ; `evidence/course-finish-20261207/data-ai/projects/sqlite-20261207T105847Z/receipt.json` ; programme exact et champ liés par SHA.

Le projet SQLite a un programme et une restauration réellement relue ; voir son reçu et son cahier. Les mesures représentatives et approfondissements ouverts restent distincts.

Travail obligatoire restant :

- Lire/expliquer/exercer les familles de fonctions texte, nombres et temps avec leurs limites de version et de précision.
- Compléter vues, triggers, colonnes générées, UPSERT et clauses de conflits sans modifier les IDs historiques.
- Approfondir affinités/collations et comparaisons, requêtes composées, clés étrangères différées et actions.
- Éprouver FTS5, tables virtuelles/extensions et API de connexion selon les fonctionnalités disponibles ; distinguer modules optionnels.
- Relire les sections pertinentes encore non consultées et fermer leur matrice de couverture ; essais WAL/checkpoints et mesures sur données représentatives restent à compléter.
- Intégration des propositions, graphe détaillé des prérequis, relecture finale, puis remise au vérificateur indépendant.

Le statut ne provient ni du nombre de leçons ni des tests. Le vérificateur actif ses_49002a583a4cc6770a0398519e06515a est seul habilité à accepter le cours sur les SHA finaux.

## Relais v3 — état courant


2 leçons v2 sont intégrées dans la photographie isolée et rapprochées par SHA de la revue préparatoire `evidence/course-finish-20261207/verification/incoming/data-integration-20261207T190420567241Z/review.json`. Les mentions antérieures « non intégré » décrivent la photographie précédente. Aucun cours accepté.

Matrice courante : `evidence/course-finish-20261207/data-ai/courses/sqlite.json`. Auteur actif : `ses_dae18bafcffeoI23McdaGlAggF`. Les limites d’exécution et de couverture antérieures restent ouvertes.

Les 25 attentes historiques ont été remplacées par des valeurs, erreurs et états mesurables ; leurs preuves restent distinctes. Les reçus SQLite 9 sont référencés sans ambiguïté comme échec initial du banc et succès du banc corrigé, sans réexécution.

8 nouvelles leçons v3 complètes : fonctions texte et nombres, temps et unités, UPSERT, politiques de conflits, vue, colonnes générées, triggers et audit atomique. Les huit exemples exacts et leurs variantes ont des reçus de processus distincts ; intégration et revue indépendante restent requises.
