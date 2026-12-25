# Machine Learning — état auteur data-ai

**État : en cours. Aucune remise finale ni décision completed.**

Python et calcul depuis zéro, données/probabilités/statistiques/algèbre nécessaires, décision/cible/horizon/collecte, protocole indépendant et fuite, préparation hétérogène/pipelines, régression/classification/arbres/ensembles et familles pertinentes, hyperparamètres, clustering/PCA/non-supervisé, réseaux/optimisation puis approfondissements de deep learning et GPU avec éditions propres, évaluation/incertitude/équité/explication, persistance/déploiement/dérive et projet.

Édition : Python 3.14.8 ; sklearn 1.9.1, NumPy 2.5.3 et SciPy 1.18.1 conservés ; MLP /1.9 consulté ; dépendances externes séparées.

Lecture : 26 leçons principales de baseline, avec corps/sections/quiz/carnets ; les variantes communes ne sont pas comptées comme autant de notions relues. Le fichier réservé a été révisé sans suppression des identifiants. La relecture finale doit être close séparément.

Matrice : [courses/machine-learning.json](../../../evidence/course-finish-20261207/data-ai/courses/machine-learning.json). Export isolé et manifeste SHA : `evidence/course-finish-20261207/data-ai/isolated-export*.json`.

Les modifications explicitent les préliminaires locaux, les environnements, les données et les résultats/échecs attendus. Chaque module possède une question spécifique avec choix plausibles ; les sources réellement lues sont distinguées des repères encore à consulter.

18 champs pédagogiques corrigés dans les dix modules existants. 4 nouvelles leçons complètes proposées, avec emplacement, prérequis, exercice, résultat et quiz. Elles restent hors du parcours tant que l’intégrateur ne les a pas raccordées.

Preuves disponibles :

- `machine-learning-finish-heterogeneous-pipeline-proposal-example` : syntax_checked_only_runtime_pending ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.
- `machine-learning-finish-hyperparameter-search-proposal-example` : syntax_checked_only_runtime_pending ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.
- `machine-learning-finish-clustering-stability-proposal-example` : syntax_checked_only_runtime_pending ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.
- `machine-learning-finish-mlp-optimization-proposal-example` : syntax_checked_only_runtime_pending ; `evidence/course-finish-20261207/data-ai/proposal-verification.json` ; programme exact et champ liés par SHA.

Observation d’environnement : 180-second timeout after versions and pro-1 pass; per-case JSON was not yet written. Capture : `evidence/course-finish-20261207/data-ai/runtime-outcomes/new-ml-campaign-timeout.combined-output.txt` ; code observé par le harness : 143.

Observation d’environnement : 25-second diagnostic ends in native extension loading in sklearn metrics pairwise reduction; root cause unconfirmed. Capture : `evidence/course-finish-20261207/data-ai/runtime-outcomes/native-ml-import-stack.combined-output.txt` ; code observé par le harness : 1.

Travail obligatoire restant :

- Retrouver les journaux bruts des trois anciens programmes : identités et rapport conservés, reçus commande/stdout/stderr/exit non retrouvés dans les racines inspectées. Ne pas rouvrir le défaut PCA clos.
- Résoudre la sonde d’import expirée de sklearn avec les chemins existants et exécuter les nouveaux programmes modifiés uniquement.
- Compléter préliminaires mathématiques, statistiques et optimisation au niveau nécessaire avant les modèles concernés.
- Étendre familles de modèles, calibration/seuils, déséquilibre, sélection de variables et interprétation/équité avec preuves adaptées.
- Approfondissements réseaux profonds, PyTorch/tensors/autograd/CNN/séquences et GPU demandent versions, sources et essais propres ; ne pas limiter le périmètre aux dix trames.
- Construire et relire le projet complet, incertitude par unité indépendante et surveillance après dérive.
- Intégration des propositions, graphe détaillé des prérequis, relecture finale, puis remise au vérificateur indépendant.

Le statut ne provient ni du nombre de leçons ni des tests. Le vérificateur actif ses_49002a583a4cc6770a0398519e06515a est seul habilité à accepter le cours sur les SHA finaux.

## Relais v3 — état courant


4 leçons v2 sont intégrées dans la photographie isolée et rapprochées par SHA de la revue préparatoire `evidence/course-finish-20261207/verification/incoming/data-integration-20261207T190420567241Z/review.json`. Les mentions antérieures « non intégré » décrivent la photographie précédente. Aucun cours accepté.

Matrice courante : `evidence/course-finish-20261207/data-ai/courses/machine-learning.json`. Auteur actif : `ses_dae18bafcffeoI23McdaGlAggF`. Les limites d’exécution et de couverture antérieures restent ouvertes.

La remise `v3/followup/delivery-prerequisites/manifest.json` ajoute trois préalables concrets, avec quinze cas Python standard passés, et une correction d’environnement liée aux sources venv/pip et installation scikit-learn effectivement lues. Les fonctions natives ML n’ont pas été importées ; les commandes d’installation restent non exécutées. L’overlay cp314 existant n’est pas un venv et n’est pas associé à Python 3.12. Les calculs de prévision, dispersion et pente ne ferment pas les autres préalables mathématiques/statistiques ni les objectifs de modèles réels. Voir `prealables-v3.md` et la matrice courante.
