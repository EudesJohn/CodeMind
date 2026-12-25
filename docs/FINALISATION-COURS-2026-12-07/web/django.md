# Django — finalisation du lot web

État : **in_progress**. Aucune décision completed et aucune remise ready_for_review à ce stade.

## Périmètre et édition

Python/terminal/fichiers/classes/imports/HTTP/HTML/SQLite repris depuis zéro ; Django 5.2 : projet/applications/configuration/URL/vues/templates/formulaires, modèles/migrations/ORM/relations/contraintes/transactions et concurrence selon moteur, sessions/authentification/droits par objet/CSRF, fichiers/API/pagination/cache/localisation/administration, asynchronisme/ASGI/limites des transactions, tests/diagnostics/optimisation de requêtes, sécurité de production/statiques/sauvegarde/restauration et projet de réservations.

Source : Django 5.2 : tutoriel et manuel, Django Software Foundation, capture 2026-12-06T12:38:25.851125+00:00. Seules les sections identifiées dans la matrice ont été lues ; 4517 sections de cet index restent hors de cette lecture ciblée.

## Lecture et corrections

Les corps, exemples, consignes et questions des leçons principales ont été relus dans la baseline, les quatre réservations et les générateurs. Les lectures documentaires HTML ont en plus été ouvertes dans leurs blocs originaux. Cette lecture ne prouve pas que toutes les réalisations autonomes ont été exécutées.

- champ actif déclaré dans Atelier
- POST vide lié
- décrément conditionnel et rollback
- limite SQLite de select_for_update
- on_commit sans garantie de livraison
- sauvegarde UTF-8 avec restauration réellement relue

## Vérifications disponibles

- `evidence/course-finish-20261207/web/execution/django/receipt.json` — SHA `3529c8a54483420e0ef7e1228738edf382c0391dcb8de786e4213f552d7d677a` ; voir limites du reçu.
- `evidence/course-finish-20261207/web/execution/django/notification-receipt.json` — SHA `e389f8b3b7ca08fc1f44fb0c351427648c3ac8bb29e4cb302ce514aad0a16d51` ; voir limites du reçu.

## Travail restant

- Relations ORM avancées, migrations de données/retour arrière, administration, pagination/cache/i18n/fichiers, ASGI/async et diagnostics doivent être couverts par des leçons et exercices distincts.
- Client Django et base réelle éprouvés ; navigation et tâche complète dans un navigateur réel, focus/zoom et production/statiques ne sont pas encore vérifiés.
- La preuve concurrence est SQLite. Les variantes PostgreSQL/MySQL avec select_for_update exigent TransactionTestCase sur ces moteurs, sans transposer ce succès.
- Le service de réservation exécuté et la restauration UTF-8 doivent être intégrés et relus indépendamment ; ils ne remplacent pas toute la couverture Django 5.2.

## Matrice et intégration

La matrice complète est `evidence/course-finish-20261207/web/courses/django.json`. Elle distingue lecture de la leçon, lecture source, observable testé et réalisation complète. Les états verified restent faux tant que l’objectif complet n’a pas ses preuves et sa relecture. Les nouveaux objets et positions sont dans `proposals/`. Les SHA de production et l’inventaire isolé y sont liés. Les propositions non intégrées restent ouvertes.

Le cours doit revenir à l’auteur après les constats du vérificateur ; celui-ci est seul à pouvoir signer son acceptation. Le relais préventif décrit les programmes, les échecs conservés et la suite précise.
