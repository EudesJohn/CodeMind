# terminal — état auteur du 7 décembre 2026

**En cours ; aucun achèvement déclaré.** Les corrections sont implémentées dans la réservation ; les ajouts restent des propositions jusqu’à intégration. Le projet et les cas disponibles sont remis pour poursuite et revue, pas pour transformer les tests en verdict pédagogique.

De zéro à la composition fiable de commandes et scripts Bash 5, fichiers/chemins, expansions, flux, contrôle, fonctions, collections, outils texte GNU, environnement, permissions, tâches/signaux, archives, publication et diagnostic ; inclut les approfondissements de programmation shell et un projet de reprise. Les contrats Unix multiutilisateur restent à éprouver sur Unix.

Matrice : `evidence/course-finish-20261207/operations/courses/terminal.json`. Export isolé : `evidence/course-finish-20261207/operations/current-export.json`, SHA `9b8bbf5b767a7b3395db39d4e4d2678f428c1df2567d464c853e5859850a2e65`. Source réservée : SHA `f0abaf0eb85c12189e61ed683243083b86c0786b47f170856fa7516204b94c2f`. Les identifiants historiques sont conservés dans cet export.

Les premiers pas et les dix modules principaux ont été relus ; les explications de la réservation précisent maintenant préparation, syntaxe, attentes et limites. Les quiz génériques ont été remplacés par une question propre à chaque module, avec choix plausibles et feedback. Les références exactes sont dans documentTopics et dans la matrice ; les sections encore non lues restent ouvertes.

Lectures de corps documentaires liées : 16 sections, sans revendication de lecture du manuel intégral. Propositions de nouvelles notions : 4 objets Lesson complets. Les compteurs ne déterminent aucun état de fin.

Projet : `evidence/course-finish-20261207/operations/projects/terminal/README.md`. Les fichiers de production et leurs SHA figurent dans la matrice. Les commandes, sorties, codes et liaisons exactes aux extraits sont dans les reçus ; les échecs initiaux restent conservés.

Points à fermer :

- Intégrer les nouvelles leçons et corrections partagées proposées, dans l’ordre explicite ; elles ne comptent pas encore comme cours disponible.
- Poursuivre les lectures des corps pertinents, résoudre les locateurs URL et couvrir les approfondissements non encore expliqués/exercés ; la matrice conserve les manques par objectif.
- Relecture finale de l’ensemble intégré et des projets par ses_3927c0b6dea84d73ade9dd1af309ed3a ; aucun completed auteur.
- Droits Unix multiutilisateur, liens/retours à la ligne selon le système, interruption contrôlée et garanties de publication à compléter.

| Objectif | Leçon | État de pratique | Manque |
| --- | --- | --- | --- |
| Introduction à l’utilisation du terminal | `terminal-zero-introduction` | exercise_specified_execution_pending | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Ouvrir Bash et préparer son dossier d’exercice | `terminal-zero-environnement` | exercise_specified_execution_pending | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Se déplacer avec des chemins relatifs | `terminal-zero-chemins` | exercise_specified_execution_pending | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Écrire et relire un indice | `terminal-zero-fichier` | exercise_specified_execution_pending | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Nommer un chemin et préserver ses espaces | `terminal-zero-variables` | exercise_specified_execution_pending | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Faire voyager des lignes dans un pipeline | `terminal-zero-pipeline` | exercise_specified_execution_pending | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Distinguer une lecture vide d’une lecture impossible | `terminal-zero-statut-flux` | exercise_specified_execution_pending | Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Ne pas confondre le compteur final avec le succès du pipeline | `terminal-zero-pipeline-erreur` | exercise_specified_execution_pending | Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Se repérer dans les dossiers | `terminal-path` | exercise_specified_execution_pending | Métadonnées documentaires absentes dans cette leçon historique ; compléter les locateurs par corps réellement lu. Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Lire avant de modifier | `terminal-files` | exercise_specified_execution_pending | Métadonnées documentaires absentes dans cette leçon historique ; compléter les locateurs par corps réellement lu. Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Relier deux commandes | `terminal-pipe` | exercise_specified_execution_pending | Métadonnées documentaires absentes dans cette leçon historique ; compléter les locateurs par corps réellement lu. Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Shell et chemins | `terminal-pro-1-1` | exact_example_executed | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. |
| Arguments et citations | `terminal-pro-2-1` | exact_example_executed | Relecture indépendante des explications, cas et productions encore requise. |
| Flux et redirections | `terminal-pro-3-1` | exact_example_executed | Relecture indépendante des explications, cas et productions encore requise. |
| Recherche et texte | `terminal-pro-4-1` | exact_example_executed | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. |
| Fichiers et sélections fiables | `terminal-pro-5-1` | exact_example_executed | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. |
| Permissions et identité | `terminal-pro-6-1` | exact_example_executed | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. La commande a tourné sous Git Bash/NTFS ; le refus Unix multiutilisateur reste non vérifié. |
| Processus et signaux | `terminal-pro-7-1` | exact_example_executed | Relecture indépendante des explications, cas et productions encore requise. |
| Scripts et erreurs | `terminal-pro-8-1` | exact_example_executed | Relecture indépendante des explications, cas et productions encore requise. |
| Archives et reprise | `terminal-pro-9-1` | exact_example_executed | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. |
| Livraison et diagnostic shell | `terminal-pro-10-1` | exercise_specified_execution_pending | Toutes les sources de cette leçon ne sont pas encore lues et liées au niveau section ; ne pas déduire la couverture de l’URL. Pas de preuve d’exécution du champ example exact pour cette leçon dans la campagne actuelle, ou procédure seulement. |
| Décider et parcourir sans découper les chemins | `terminal-finish-conditions-boucles` | proposed_example_executed | Objet Lesson complet remis en proposition ; intégration, lecture des sections restantes et exécution/revue de tous les cas à poursuivre. |
| Fonctions, paramètres et portée | `terminal-finish-fonctions-arguments` | proposed_example_executed | Objet Lesson complet remis en proposition ; intégration, lecture des sections restantes et exécution/revue de tous les cas à poursuivre. |
| Tableaux et lecture de lignes | `terminal-finish-tableaux-lecture` | proposed_example_executed | Objet Lesson complet remis en proposition ; intégration, lecture des sections restantes et exécution/revue de tous les cas à poursuivre. |
| Environnement, locale et transformation de texte | `terminal-finish-environnement-texte` | proposed_example_executed | Objet Lesson complet remis en proposition ; intégration, lecture des sections restantes et exécution/revue de tous les cas à poursuivre. |
