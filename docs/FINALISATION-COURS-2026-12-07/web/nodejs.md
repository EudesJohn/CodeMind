# Node.js — finalisation du lot web

État : **in_progress**. Aucune décision completed et aucune remise ready_for_review à ce stade.

## Périmètre et édition

JavaScript/terminal/HTTP/HTML repris localement, Node API 24 : runtime/modules/paquets et configuration, promesses/event loop/erreurs/annulation, octets/encodages/fichiers/chemins/flux/contre-pression, HTTP et limites, événements/ressources, persistance/transactions/concurrence, identité/autorisation/idempotence/tâches, crypto/réseau/TLS/processus/worker threads, tests/diagnostics/AsyncLocalStorage/mesures, arrêt/restauration et exploitation. Le poste utilise Node 26.13.1 et ne prouve pas l’exécution Node 24.

Source : Node.js 24 : bibliothèque et API, Node.js contributors, capture 2026-12-06T13:25:37.504525+00:00. Seules les sections identifiées dans la matrice ont été lues ; 5153 sections de cet index restent hors de cette lecture ciblée.

## Lecture et corrections

Les corps, exemples, consignes et questions des leçons principales ont été relus dans la baseline, les quatre réservations et les générateurs. Les lectures documentaires HTML ont en plus été ouvertes dans leurs blocs originaux. Cette lecture ne prouve pas que toutes les réalisations autonomes ont été exécutées.

- référence Node API 24 fixée
- transaction SQLite expliquée
- idempotence clé/contenu et effet atomique
- arrêt idempotent et différence Windows
- projet API/tâches SQL exécuté avec concurrence

## Vérifications disponibles

- `evidence/course-finish-20261207/web/execution/nodejs/receipt.json` — SHA `3adade63799aea7513ac6e5ad861355689f56899c72b96cdbf7e58b81548c051` ; voir limites du reçu.
- `evidence/course-finish-20261207/web/execution/nodejs/shutdown-receipt.json` — SHA `f49e3905cc293a64ca7ef7bfb7dd6b44ea073a3d3bc057f3d120a76b14d157b8` ; voir limites du reçu.
- `evidence/course-finish-20261207/web/execution/proposed/stream-receipt.json` — SHA `6f9386c518aa37b1108430d1639347bfa5d422b3001f4ad98072d84a7959e8c6` ; voir limites du reçu.

## Travail restant

- Nouveaux essais exécutés sous Node 26.13.1 ; Node 24 enseigné n’est pas exécuté. Refaire seulement les contrats dépendants de version dans un runtime coordonné disponible.
- Compléter octets/encodages/chemins/fichiers, événements, streams, workers/processus enfants, DNS/TLS/crypto, contexte async et diagnostics avec exercices et sources exactes.
- Nouvelle leçon pipeline/annulation fournie ; exécution de ses cas et intégration dans l’ordre des prérequis en attente.
- Projet API exécuté localement, mais expiration/rotation des jetons, limitation de débit, effet distant durable et restauration complète restent ouverts.

## Matrice et intégration

La matrice complète est `evidence/course-finish-20261207/web/courses/nodejs.json`. Elle distingue lecture de la leçon, lecture source, observable testé et réalisation complète. Les états verified restent faux tant que l’objectif complet n’a pas ses preuves et sa relecture. Les nouveaux objets et positions sont dans `proposals/`. Les SHA de production et l’inventaire isolé y sont liés. Les propositions non intégrées restent ouvertes.

Le cours doit revenir à l’auteur après les constats du vérificateur ; celui-ci est seul à pouvoir signer son acceptation. Le relais préventif décrit les programmes, les échecs conservés et la suite précise.
