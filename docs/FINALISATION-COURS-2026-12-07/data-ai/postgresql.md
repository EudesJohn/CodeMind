# PostgreSQL — état auteur data-ai

**État : en cours. Aucune remise finale ni décision completed.**

Débutant sans SQLite préalable, client/serveur/psql, SQL et types PostgreSQL, relations/CTE/fenêtres/fonctions et requêtes avancées, transactions MVCC/isolation/verrous, JSONB et recherche, index/statistiques/maintenance, rôles/RLS, migrations, procédures/fonctions/triggers, partitionnement, sauvegardes logiques/physiques/PITR et exploitation.

Édition : PostgreSQL 18, manuel /docs/18 ; aucun serveur PostgreSQL exécuté par ce lot à ce stade.

Lecture : 29 leçons principales de baseline, avec corps/sections/quiz/carnets ; les variantes communes ne sont pas comptées comme autant de notions relues. Le fichier réservé a été révisé sans suppression des identifiants. La relecture finale doit être close séparément.

Matrice : [courses/postgresql.json](../../../evidence/course-finish-20261207/data-ai/courses/postgresql.json). Export isolé et manifeste SHA : `evidence/course-finish-20261207/data-ai/isolated-export*.json`.

Les modifications explicitent les préliminaires locaux, les environnements, les données et les résultats/échecs attendus. Chaque module possède une question spécifique avec choix plausibles ; les sources réellement lues sont distinguées des repères encore à consulter.

25 champs pédagogiques corrigés dans les dix modules existants. 2 nouvelles leçons complètes proposées, avec emplacement, prérequis, exercice, résultat et quiz. Elles restent hors du parcours tant que l’intégrateur ne les a pas raccordées.

Preuves disponibles :

- `postgresql-finish-isolation-snapshots-proposal-example` : procedure_or_native_runtime_not_executed ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.
- `postgresql-finish-rls-two-roles-proposal-example` : procedure_or_native_runtime_not_executed ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.

Travail obligatoire restant :

- Retrouver ou obtenir par coordination un serveur et client PostgreSQL 18 existants ; exécuter les vrais exemples, rôles et deux sessions.
- Compléter CTE récursives, tableaux/ranges/domaines, fonctions temporelles, vues et vues matérialisées.
- Expliquer et pratiquer fonctions/procédures PL/pgSQL, erreurs et triggers, puis partitionnement et maintenance de gros volumes.
- Éprouver sauvegarde physique, archivage WAL/PITR, réplication et observabilité de laboratoire ; ne pas les certifier par un dump.
- Exécuter le service de référence complet depuis son cahier, migrations/retour et restauration avec droits.
- Intégration des propositions, graphe détaillé des prérequis, relecture finale, puis remise au vérificateur indépendant.

Le statut ne provient ni du nombre de leçons ni des tests. Le vérificateur actif ses_49002a583a4cc6770a0398519e06515a est seul habilité à accepter le cours sur les SHA finaux.

## Relais v3 — état courant


2 leçons v2 sont intégrées dans la photographie isolée et rapprochées par SHA de la revue préparatoire `evidence/course-finish-20261207/verification/incoming/data-integration-20261207T190420567241Z/review.json`. Les mentions antérieures « non intégré » décrivent la photographie précédente. Aucun cours accepté.

Matrice courante : `evidence/course-finish-20261207/data-ai/courses/postgresql.json`. Auteur actif : `ses_dae18bafcffeoI23McdaGlAggF`. Les limites d’exécution et de couverture antérieures restent ouvertes.
