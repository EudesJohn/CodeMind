# AI Engineering — état auteur data-ai

**État : en cours. Aucune remise finale ni décision completed.**

Python/HTTP/JSON et API depuis zéro, contrats/SDK/erreurs/reprises/budgets, ingestion/provenance/droits/découpage, lexical/vecteurs/hybride/reclassement/RAG/citations, outils/autorisation/idempotence/agents bornés, streaming/async/cache, évaluation/observabilité/sécurité/coût, déploiement/évolution et projet documentaire complet.

Édition : Python standard 3.14 ; Cookbook commit dfd760b4de0bd175b51ad05b9b5260c36dfea09c ; SDK README main capturé/empreinté 2026-12-07, version installée à relever pour tout appel.

Lecture : 28 leçons principales de baseline, avec corps/sections/quiz/carnets ; les variantes communes ne sont pas comptées comme autant de notions relues. Le fichier réservé a été révisé sans suppression des identifiants. La relecture finale doit être close séparément.

Matrice : [courses/ai-engineering.json](../../../evidence/course-finish-20261207/data-ai/courses/ai-engineering.json). Export isolé et manifeste SHA : `evidence/course-finish-20261207/data-ai/isolated-export*.json`.

Les modifications explicitent les préliminaires locaux, les environnements, les données et les résultats/échecs attendus. Chaque module possède une question spécifique avec choix plausibles ; les sources réellement lues sont distinguées des repères encore à consulter.

24 champs pédagogiques corrigés dans les dix modules existants. 2 nouvelles leçons complètes proposées, avec emplacement, prérequis, exercice, résultat et quiz. Elles restent hors du parcours tant que l’intégrateur ne les a pas raccordées.

Preuves disponibles :

- `ai-engineering-pro-1-1-example` : executed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/ai-engineering-pro-1-1-example.json` ; programme exact et champ liés par SHA.
- `ai-engineering-pro-2-1-example` : executed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/ai-engineering-pro-2-1-example.json` ; programme exact et champ liés par SHA.
- `ai-engineering-pro-3-1-example` : executed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/ai-engineering-pro-3-1-example.json` ; programme exact et champ liés par SHA.
- `ai-engineering-pro-4-1-example` : executed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/ai-engineering-pro-4-1-example.json` ; programme exact et champ liés par SHA.
- `ai-engineering-pro-5-1-example` : executed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/ai-engineering-pro-5-1-example.json` ; programme exact et champ liés par SHA.
- `ai-engineering-pro-6-1-example` : executed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/ai-engineering-pro-6-1-example.json` ; programme exact et champ liés par SHA.
- `ai-engineering-pro-7-1-example` : executed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/ai-engineering-pro-7-1-example.json` ; programme exact et champ liés par SHA.
- `ai-engineering-pro-9-1-example` : executed ; `evidence/course-finish-20261207/data-ai/runs/20261207T103117Z/ai-engineering-pro-9-1-example.json` ; programme exact et champ liés par SHA.
- `ai-engineering-finish-async-boundary-proposal-example` : executed ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.
- `ai-engineering-finish-cosine-contract-proposal-example` : passed_targeted_magnitude_regression ; `evidence/course-finish-20261207/data-ai/cosine-v2-receipt.json` ; programme exact et champ liés par SHA.
- `ai-local-project-reference` : local_double_contracts_only_independent_review_pending ; `evidence/course-finish-20261207/data-ai/projects/ai-reference-20261207T112942Z.json` ; programme exact et champ liés par SHA.

Le projet IA local vérifie ses contrats avec un double déterministe explicitement identifié. Il ne valide pas un fournisseur ni une génération réelle. Voir le cahier et le reçu de projet.

Travail obligatoire restant :

- Exécuter la vraie API avec accès, modèle, SDK et budget autorisés ; les doubles locaux testent seulement les contrats déterministes.
- Compléter tokenisation/découpage/embeddings/reranking réels, index/ACL/suppression et budgets de contexte.
- Approfondir client HTTP, streaming partiel/cancellation, concurrence, cache et idempotence/persistance des actions.
- Éprouver évaluations de bout en bout, observabilité, attaques indirectes, dérive et retour du système complet.
- Projet local avec doubles à finaliser et relire, puis composante modèle réelle à maintenir ouverte tant qu’elle n’est pas observée.
- Intégration des propositions, graphe détaillé des prérequis, relecture finale, puis remise au vérificateur indépendant.

Le statut ne provient ni du nombre de leçons ni des tests. Le vérificateur actif ses_49002a583a4cc6770a0398519e06515a est seul habilité à accepter le cours sur les SHA finaux.

## Relais v3 — état courant


2 leçons v2 sont intégrées dans la photographie isolée et rapprochées par SHA de la revue préparatoire `evidence/course-finish-20261207/verification/incoming/data-integration-20261207T190420567241Z/review.json`. Les mentions antérieures « non intégré » décrivent la photographie précédente. Aucun cours accepté.

Matrice courante : `evidence/course-finish-20261207/data-ai/courses/ai-engineering.json`. Auteur actif : `ses_dae18bafcffeoI23McdaGlAggF`. Les limites d’exécution et de couverture antérieures restent ouvertes.
