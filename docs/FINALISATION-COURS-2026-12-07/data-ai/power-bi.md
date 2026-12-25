# Power BI — état auteur data-ai

**État : en cours. Aucune remise finale ni décision completed.**

Départ de zéro sans Excel/SQL, sources/Power Query M/qualité, grains et dimensions/faits, relations et modèle en étoile, DAX contextes/itérateurs/temps, visualisations/accessibilité/navigation, RLS et identités, Import/DirectQuery/actualisation/passerelles, performance, publication et gouvernance de laboratoire, projet traçable.

Édition : Power BI Desktop version à relever à l’exécution ; corpus historique commit 033c5c3e3f0e167ff390fad1f94aac0de06e0343 ; CALCULATE et RLS pages Microsoft capturées 2026-12-07.

Lecture : 26 leçons principales de baseline, avec corps/sections/quiz/carnets ; les variantes communes ne sont pas comptées comme autant de notions relues. Le fichier réservé a été révisé sans suppression des identifiants. La relecture finale doit être close séparément.

Matrice : [courses/power-bi.json](../../../evidence/course-finish-20261207/data-ai/courses/power-bi.json). Export isolé et manifeste SHA : `evidence/course-finish-20261207/data-ai/isolated-export*.json`.

Les modifications explicitent les préliminaires locaux, les environnements, les données et les résultats/échecs attendus. Chaque module possède une question spécifique avec choix plausibles ; les sources réellement lues sont distinguées des repères encore à consulter.

19 champs pédagogiques corrigés dans les dix modules existants. 2 nouvelles leçons complètes proposées, avec emplacement, prérequis, exercice, résultat et quiz. Elles restent hors du parcours tant que l’intégrateur ne les a pas raccordées.

Preuves disponibles :

- `power-bi-finish-iterator-context-proposal-example` : procedure_or_native_runtime_not_executed ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.
- `power-bi-finish-inactive-date-proposal-example` : procedure_or_native_runtime_not_executed ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.

Travail obligatoire restant :

- Retrouver Power BI Desktop : chemin usuel absent ; aucun PBIX ni calcul DAX réellement exécuté par ce lot.
- Exécuter la préparation M, relations, mesures et cas de total/BLANK/RLS dans le vrai modèle de référence.
- Compléter transformations M/folding, relation plusieurs-à-plusieurs justifiée, dimensions historiques et dates métier.
- Compléter fonctions DAX et patterns pertinents, modèles composites/incrémental, performance et optimisation avec mesures réelles.
- Éprouver service, licences, passerelles, identités Viewer et publication/retour en environnement de laboratoire autorisé ; source locale ouverte ne vaut pas preuve service.
- Intégration des propositions, graphe détaillé des prérequis, relecture finale, puis remise au vérificateur indépendant.

Le statut ne provient ni du nombre de leçons ni des tests. Le vérificateur actif ses_49002a583a4cc6770a0398519e06515a est seul habilité à accepter le cours sur les SHA finaux.

## Relais v3 — état courant


2 leçons v2 sont intégrées dans la photographie isolée et rapprochées par SHA de la revue préparatoire `evidence/course-finish-20261207/verification/incoming/data-integration-20261207T190420567241Z/review.json`. Les mentions antérieures « non intégré » décrivent la photographie précédente. Aucun cours accepté.

Matrice courante : `evidence/course-finish-20261207/data-ai/courses/power-bi.json`. Auteur actif : `ses_dae18bafcffeoI23McdaGlAggF`. Les limites d’exécution et de couverture antérieures restent ouvertes.
