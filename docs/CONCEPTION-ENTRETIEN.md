# Conception du mode Entretien

## Mode disponible dans les sources 0.12

Dans **Entraînement** ou **Plus**, ouvre **Entretien de code**. Chaque série reprend trois ateliers du catalogue avec leurs consignes, leurs indices et leurs solutions. Sur Android et sur le Web, le moteur exécute le code avec les trois appels publics du problème. La comparaison porte sur les lignes affichées, dans l’ordre. Une sortie supplémentaire fait échouer la comparaison. Le temps affiché porte sur la tentative depuis l’ouverture du problème. Une modification du code efface le résultat courant. Le bilan conserve les étapes déjà franchies.

La sauvegarde reprend le brouillon et la position dans chaque série. Les filtres, la date cible, les cas cachés et l’historique détaillé décrits dans la conception ci-dessous restent à développer.

Le contrôle `node tools/web_validation/check_interview.mjs evidence/recovery/curricula.json` exécute les neuf solutions du catalogue exporté dans Chromium avec les fichiers du moteur embarqué. Les tests Flutter de `app/test/practice_modes_test.dart` couvrent séparément les interactions et la progression.

## Objectif

Le mode Entretien aide à pratiquer un problème à la fois dans un langage choisi.
Il guide la compréhension de l’énoncé, l’écriture d’une solution, les essais et
la relecture. Une séance locale ne prétend pas reproduire le jugement d’un
recruteur ni certifier une compétence.

L’application observe dans la référence un plan de problèmes, une date cible,
des niveaux et séries de problèmes, un objectif quotidien, plusieurs langages,
des filtres par thème et un éditeur séparant énoncé, code, tests et solution.
Les règles de correction et d’exécution de la référence n’ont pas été
vérifiées. La conception ci-dessous décrit notre propre mode.

## Parcours de séance

1. **Préparer** : choisir une date cible facultative, un langage et un objectif
   de pratique. L’écran montre aussi « Continuer sans objectif ».
2. **Composer la séance** : choisir une série courte, un niveau et zéro ou
   plusieurs thèmes. Le nombre de problèmes est affiché avant de démarrer.
3. **Lire** : afficher l’énoncé, les contraintes, les entrées/sorties et les
   exemples. Le chronomètre ne démarre qu’au choix explicite **Commencer**.
4. **Résoudre** : écrire dans un éditeur avec sauvegarde du brouillon et
   boutons Exécuter, Indice et Terminer. Les tests visibles sont présentés
   avant soumission.
5. **Évaluer** : exécuter les cas autorisés et afficher chaque résultat, la
   sortie réelle, la sortie attendue et l’erreur éventuelle.
6. **Revoir** : voir les cas réussis/échoués, le temps écoulé et les indices
   consultés. La solution de référence reste repliée jusqu’à **Voir une
   solution**, avec rappel que sa lecture ne vaut pas résolution.
7. **Terminer** : reprendre le problème, passer au suivant ou conclure la
   séance. Le bilan ne calcule pas un score global de compétence.

```text
Objectif → Série et thèmes → Problème → Essais → Revue → Prochain problème
```

## Écrans

### Préparation

- Date cible facultative, présentée comme repère personnel.
- Sélecteur de langages fondé sur les moteurs réellement disponibles.
- Séries et niveaux accompagnés de leur taille et de leur critère de sélection.
- Thèmes en filtres cumulables ; l’état vide explique pourquoi aucun problème
  ne correspond et permet d’enlever un filtre.
- Durée suggérée facultative ; aucune limite de temps imposée par défaut.

### Problème

Sur téléphone, l’énoncé et le code sont dans une même page défilante avec des
sections repliables. Sur grand écran, ils peuvent être côte à côte. L’éditeur
garde une hauteur utile minimale et ne se réduit pas quand le clavier ouvre.

Actions, dans l’ordre :

- **Exécuter** lance réellement le code si un moteur compatible est présent ;
- **Arrêter** annule cette exécution et annonce son état ;
- **Indice** montre une seule piste à la fois, avec compteur visible ;
- **Tester** lance les cas disponibles et distingue tests publics et tests
  cachés, lorsqu’ils existent réellement ;
- **Terminer** demande si l’apprenant veut soumettre, passer ou abandonner.

La solution n’est jamais injectée dans l’éditeur sans action explicite. Le
brouillon se sauvegarde à chaque modification et se restaure en rouvrant le
même problème.

### Bilan

Le bilan liste les problèmes commencés, exécutés, réussis, passés ou abandonnés.
Il distingue le temps passé à coder de la lecture de solution seulement si ces
événements sont effectivement enregistrés. Les essais et erreurs restent
consultables par problème. Un indicateur de série quotidienne décrit le nombre
de problèmes travaillés, jamais une maîtrise ou un taux de réussite
professionnel.

## Contrat d’évaluation

Chaque problème définit versionnément : langage et version du moteur, signatures
d’entrée/sortie, contraintes, cas publics, cas cachés éventuels, limites de
temps et de sortie, tests, solution et indices. La réussite requiert tous les
cas obligatoires du contrat courant. Le rapport attache chaque résultat au SHA
du code exécuté, au problème et à la version du moteur. Toute modification du
code invalide l’ancien verdict pour la nouvelle version.

États séparés :

- `draft` : problème ouvert, aucun résultat courant ;
- `running` : exécution en cours, annulation disponible ;
- `passed` : tous les contrôles du contrat ont réussi sur le code courant ;
- `failed` : au moins un contrôle a échoué ;
- `unsupported` : aucune exécution disponible pour ce langage ;
- `cancelled` ou `timeout` : arrêt sans verdict de réussite.

Un contrôle de texte ou de structure n’est jamais affiché comme une
exécution. Une solution de référence exécutée par les outils de développement
ne prouve pas que le code saisi sur le téléphone a été exécuté.

## Langages et limitations d’environnement

Le sélecteur ne promet que les langages renvoyés par la capacité réelle de
l’exécuteur. Les moteurs disponibles actuellement exposent Python,
JavaScript, TypeScript et SQLite, avec les limites décrites par
`codeRunnerCapability` : pas de saisie interactive, de paquets ni d’accès
réseau ; JavaScript n’a pas DOM/Node ; TypeScript est transpilé sans vérification
complète des types. Le mode doit présenter ces limites avant le départ.

Un langage sans moteur reste lisible et copiable dans son environnement
indiqué, mais reçoit l’état **Exécution indisponible ici**. La séance peut
conserver le brouillon et une note de pratique ; elle ne peut annoncer de tests
réussis.

## Modèle de persistance

Une séance possède un identifiant, ses choix, ses dates de début/fin et une
liste de tentatives. Chaque tentative conserve l’identifiant et la version du
problème, le langage, le brouillon, le SHA du code exécuté, les résultats par
cas, les indices consultés, les durées observées et le dernier état. Les
anciennes tentatives restent consultables ; un nouvel essai crée une nouvelle
version plutôt que d’effacer le diagnostic précédent.

Les dates de rappel sont locales et facultatives. Le système ne demande ni
compte, ni disponibilité, ni notification pour pratiquer. Les données privées
restent dans la sauvegarde de progression et sont exportées/restaurées selon le
contrat existant.

## Erreurs et interruptions

| Situation | Retour présenté |
| --- | --- |
| Aucun problème ne correspond aux filtres | Résumé des filtres actifs et bouton pour les modifier. |
| Langage sans moteur | Instructions d’environnement, brouillon copiable et aucun faux test. |
| Erreur de syntaxe | Sortie et emplacement fournis par le moteur, si disponibles ; brouillon conservé. |
| Cas échoué | Cas, entrée non secrète, sortie réelle et attente affichés séparément. |
| Délai dépassé | Résultat `timeout`, arrêt du processus et possibilité de corriger ou réduire l’entrée. |
| Annulation | Résultat `cancelled`, aucun succès ajouté. |
| Fermeture pendant sauvegarde | Fermeture attend la sauvegarde ; sur échec, l’éditeur reste ouvert et le texte modifiable. |
| App interrompue | Reprise du brouillon au prochain chargement, sans relancer automatiquement le programme. |

## Critères de revue UX et technique

- Le départ d’un chronomètre et l’abandon demandent une action explicite.
- Énoncé, contraintes, exemples et tests restent accessibles pendant la saisie.
- Le clavier, le texte agrandi et 320 px de largeur ne masquent ni le code ni
  Exécuter/Arrêter.
- Un lecteur d’écran annonce problème, langage/version, état du moteur et
  résultats des cas dans un ordre stable.
- Une exécution est annulable, bornée en durée et en sortie ; son résultat est
  lié au code exact.
- Un échec de persistance ne supprime ni le brouillon ni les tentatives
  précédentes.
- Les cas cachés ne sont ni transmis dans le code client avant soumission ni
  réutilisés après exposition de leur résultat détaillé.
- Aucun XP, classement ou certificat ne transforme une séance autodéclarée en
  validation professionnelle.

La conception reste distincte de l’implémentation. La référence observée est
inventoriée dans [FEATURES.md](FEATURES.md), et le contrat d’exécution local
est défini dans [code_runner_types.dart](../app/lib/platform/code_runner_types.dart).
