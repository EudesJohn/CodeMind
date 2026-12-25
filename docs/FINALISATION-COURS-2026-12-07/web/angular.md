# Angular — finalisation du lot web

État : **in_progress**. Aucune décision completed et aucune remise ready_for_review à ce stade.

## Périmètre et édition

HTML/JavaScript/TypeScript/classes/terminal repris localement, standalone/components/templates/propriétés/événements, inputs/outputs/projection, signaux et dérivations, injection et portées, formulaires réactifs et validation, Observables/RxJS/HTTP/annulation et nettoyage, routes/chargement différé/paramètres, droits serveur et sécurité, accessibilité, tests de composants/services/HTTP, rendu serveur/hydratation selon édition, performances et livraison du back-office.

Source : Angular : tutoriels, guides et référence, Google et contributeurs Angular, capture 2026-12-06T13:04:43.063393+00:00. Seules les sections identifiées dans la matrice ont été lues ; 1126 sections de cet index restent hors de cette lecture ciblée.

## Lecture et corrections

Les corps, exemples, consignes et questions des leçons principales ont été relus dans la baseline, les quatre réservations et les générateurs. Les lectures documentaires HTML ont en plus été ouvertes dans leurs blocs originaux. Cette lecture ne prouve pas que toutes les réalisations autonomes ont été exécutées.

- durée de vie HTTP/Observable et placement de catchError expliqués
- proposition complète FormControl avec imports

## Vérifications disponibles

Aucune preuve runtime de ce framework dans la remise ; ne pas transposer une preuve de syntaxe JavaScript/TypeScript.

## Travail restant

- Angular/CLI/compilateur non retrouvés localement ; ne pas confondre parsing TypeScript antérieur et exécution Angular. Version exacte et banc TestBed/HTTP à préparer avec outils coordonnés.
- Nouvelle leçon FormControl complète fournie hors production ; intégration et essai de la liaison DOM/modèle en attente.
- Expliquer localement Observable, abonnements, opérateurs, catchError intérieur, async pipe/toSignal et durée de vie avant le projet de recherche.
- Assembler services/forms/routage/guards/API et vérifier les rôles côté serveur, SSR/hydratation si retenus, accessibilité et production.

## Matrice et intégration

La matrice complète est `evidence/course-finish-20261207/web/courses/angular.json`. Elle distingue lecture de la leçon, lecture source, observable testé et réalisation complète. Les états verified restent faux tant que l’objectif complet n’a pas ses preuves et sa relecture. Les nouveaux objets et positions sont dans `proposals/`. Les SHA de production et l’inventaire isolé y sont liés. Les propositions non intégrées restent ouvertes.

Le cours doit revenir à l’auteur après les constats du vérificateur ; celui-ci est seul à pouvoir signer son acceptation. Le relais préventif décrit les programmes, les échecs conservés et la suite précise.
