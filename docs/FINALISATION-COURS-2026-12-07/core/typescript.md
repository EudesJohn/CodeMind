# TypeScript — matrice core enrichie

État : **`in_progress`**. Photographie isolée du curriculum : `123` leçons dans le snapshot lié par SHA. Les propositions v3 (5) restent hors application et ne sont pas comptées comme disponibles. Aucune acceptation indépendante ni achèvement n’est déclaré.

Matrice : `evidence/course-finish-20261207/core/courses/typescript.json`. Objectifs détaillés : 146. Lectures source reliées : 119 lues dans un corps et 14 encore à lire. 0 objectifs ont un test exact de leçon relié et réussi ; une preuve historique seule ne fait pas basculer l’état `verified`.

Snapshot : `evidence/course-finish-20261207/core/executions/worker-structural-v3-20261207T192303902670Z/core-export-v3.json` (SHA-256 `9162440f3cddf82ddce92946fc60d4cdbf36e3808b67600ab6e357ae946e260d`), reçu `evidence/course-finish-20261207/core/executions/worker-structural-v3-20261207T192303902670Z/receipt.json`. Curriculum réservé : SHA-256 `ebec18a4d2c2833c1d401e5441961666c6cff7b489d52c616d2934b3c12fb46d`. Le snapshot n’est pas un export final global.

## Pratique et preuves

Chaque objectif conserve son exercice/contrat attendu, les sections exactes avec leurs empreintes, les états read/explained/practiced/verified séparés et une lacune concrète. Les essais unitaires des projets de référence sont liés aux artefacts et reçus, mais ne sont pas assimilés à l’exécution de toutes les leçons ni à une revue indépendante. Les tests v3 des propositions sont liés à leur paquet gelé tout en restant marqués non intégrés.

## Limites

- Compléter void/contextual callbacks, call/construct signatures, tuples variadiques, classes abstraites/génériques/héritage/initialisation, NoInfer, enums, namespaces et fusion/augmentation des déclarations.
- Compiler puis exécuter un projet ESM multi-fichiers et son consommateur neuf, vérifier import type, déclarations, configuration et échec réel du pipeline.
- Reprendre localement promesses, collections Map/Set, DOM/HTTP et erreurs avant leur usage avancé. Les 17 premiers pas couvrent déjà les valeurs, variables, conditions, tableaux, boucles, fonctions, objets, unions et unknown ; retirer seulement javascript de la métadonnée ne complète pas les autres préliminaires.
- Réaliser les essais complets et obtenir la relecture indépendante du projet.
- No course is ready_for_review/completed. A reviewer must reread current integrated lessons, exercise exact objectives and reference projects, then bind a decision to final production/source hashes.
- Practice tasks are instructions, not completed learner work. Every project includes authored suites, but no learner artifacts or production review are claimed.
- 5 frozen v3 lessons remain outside the application curriculum. Their proposal tests do not make them available learning steps.
- TS v1 6-solution/18-case log is retained and passed historically, but no contemporaneous input/program/checker SHA was captured. Do not replay or promote to verified.
- Advanced local JavaScript introductions for promises, Map/Set, DOM/HTTP and errors remain necessary before the corresponding TypeScript topics; existing proposal alone does not close them.
- The strict NodeNext multi-file domain and fresh v3 consumer tests pass for proposed material; the integrated reference project still lacks a finished browser adapter and independent project review.
