# Excel — état auteur data-ai

**État : en cours. Aucune remise finale ni décision completed.**

Classeur/cellules depuis zéro, formules/références/types/erreurs, tableaux/validation, texte/dates/recherches/agrégations/tableaux dynamiques, Power Query/M, TCD/graphique/indicateurs, modèles/scénarios/fonctions statistiques et financières, audit/partage/protection/automatisation et livraison reproductible.

Édition : Microsoft 365 Desktop français ; Excel 16.0 build 20326, langue 1036 observés par COM ; OpenStax 2024 commit 0e37690f4d4f38e1aea6dd133bdb5b13aa1b09bb.

Lecture : 22 leçons principales de baseline, avec corps/sections/quiz/carnets ; les variantes communes ne sont pas comptées comme autant de notions relues. Le fichier réservé a été révisé sans suppression des identifiants. La relecture finale doit être close séparément.

Matrice : [courses/excel.json](../../../evidence/course-finish-20261207/data-ai/courses/excel.json). Export isolé et manifeste SHA : `evidence/course-finish-20261207/data-ai/isolated-export*.json`.

Les modifications explicitent les préliminaires locaux, les environnements, les données et les résultats/échecs attendus. Chaque module possède une question spécifique avec choix plausibles ; les sources réellement lues sont distinguées des repères encore à consulter.

23 champs pédagogiques corrigés dans les dix modules existants. 2 nouvelles leçons complètes proposées, avec emplacement, prérequis, exercice, résultat et quiz. Elles restent hors du parcours tant que l’intégrateur ne les a pas raccordées.

Preuves disponibles :

- `excel-finish-validation-rejection-proposal-example` : procedure_or_native_runtime_not_executed ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.
- `excel-finish-powerquery-m-contract-proposal-example` : procedure_or_native_runtime_not_executed ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.

Observation d’environnement : 120-second timeout; no completed receipt for the corrected attempt. Capture : `evidence/course-finish-20261207/data-ai/runtime-outcomes/excel-native-timeout.combined-output.txt` ; code observé par le harness : 143.

Travail obligatoire restant :

- Achever le banc COM interrompu et lier ses adaptations de formules aux champs exacts ; essais natifs partiels ne prouvent pas l’interface.
- Construire le classeur de référence complet avec vraies tables, Power Query, TCD, graphiques et actualisation ; rouvrir et faire relire.
- Compléter références nommées/mixtes, LET/LAMBDA, recherche approchée contrôlée, tableaux dynamiques et compatibilité de version.
- Expliquer/exercer scénarios, valeur cible/Solveur quand disponible, statistiques/finance avec hypothèses et fonctions pertinentes.
- Automatisation VBA ou Office Scripts, modèles de sécurité des fichiers et partage/concurrence restent à expliquer et éprouver avec éditions propres.
- Intégration des propositions, graphe détaillé des prérequis, relecture finale, puis remise au vérificateur indépendant.

Le statut ne provient ni du nombre de leçons ni des tests. Le vérificateur actif ses_49002a583a4cc6770a0398519e06515a est seul habilité à accepter le cours sur les SHA finaux.

## Relais v3 — état courant


1 leçons v2 sont intégrées dans la photographie isolée et rapprochées par SHA de la revue préparatoire `evidence/course-finish-20261207/verification/incoming/data-integration-20261207T190420567241Z/review.json`. Les mentions antérieures « non intégré » décrivent la photographie précédente. Aucun cours accepté.

Matrice courante : `evidence/course-finish-20261207/data-ai/courses/excel.json`. Auteur actif : `ses_dae18bafcffeoI23McdaGlAggF`. Les limites d’exécution et de couverture antérieures restent ouvertes.

La leçon M retenue possède une proposition de remplacement v3, au même identifiant, dans `v3/followup/delivery-prerequisites/manifest.json`. Les corps Microsoft du contrat try et des erreurs Power Query ont été lus ; le texte distingue try sans otherwise, HasError, Value/Error, données brutes, admis et rejets. La spécification et le guide présentent une divergence de libellé conservée dans les originaux et explicitée dans `prealables-v3.md`. Aucun moteur M ni classeur n’a été exécuté dans ce relais : ce manque reste visible. Les fichiers v2 ne sont pas modifiés.
