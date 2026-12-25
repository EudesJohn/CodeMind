# CSS — finalisation du lot web

État : **in_progress**. Aucune décision completed et aucune remise ready_for_review à ce stade.

## Périmètre et édition

HTML nécessaire repris localement puis syntaxe, cascade complète et héritage, sélecteurs/pseudo-classes/pseudo-éléments, valeurs/unités/fonctions et étapes de calcul, modèle de boîte/flux/minima intrinsèques/débordement, texte/polices/couleurs, Flexbox/Grid/subgrid, modes d’écriture/propriétés logiques, média/conteneurs, positionnement/empilement, états accessibles, transitions/animations et interruption, performances mesurées, architecture/thèmes/impression et catalogue responsive livré.

Source : CSS : premiers styles et référence, MDN contributors, capture 2026-12-06T13:07:16.681609+00:00. Seules les sections identifiées dans la matrice ont été lues ; 19133 sections de cet index restent hors de cette lecture ciblée.

## Lecture et corrections

Les corps, exemples, consignes et questions des leçons principales ont été relus dans la baseline, les quatre réservations et les générateurs. Les lectures documentaires HTML ont en plus été ouvertes dans leurs blocs originaux. Cette lecture ne prouve pas que toutes les réalisations autonomes ont été exécutées.

- subgrid contrôlé par largeur de piste effective
- pan-y conserve explicitement pinch-zoom
- transition expliquée avec changement réel de valeur

## Vérifications disponibles

- `evidence/course-finish-20261207/web/execution/browser-reuse.json` — SHA `89ac0e7fa34a7ef12dd20a382992dc20c1fa6746eb20d0d2fd39e4b59125fdee` ; voir limites du reçu.
- `evidence/course-finish-20261207/web/execution/proposed/browser-receipt.json` — SHA `60dacf356ddb602c32db96a9398030277907400e3fd0320bcd0bee10fad93f73` ; voir limites du reçu.

## Travail restant

- Étendre la matrice aux sélecteurs, typographie/polices, cascade importante/couches et valeurs CSS non encore reliées à leurs corps sources.
- Intégrer la leçon sur var et valeur invalide au calcul ; compléter fusion des marges, polices, couleur moderne, nesting/scoping et diagnostics de valeurs.
- Assembler et éprouver le catalogue responsive complet : texte extrême, tailles intermédiaires, zoom réel, impression et thèmes. Les propriétés isolées ne remplacent pas ce projet.
- Essai tactile réel de pan-y pinch-zoom non réalisé ; procédure : défilement vertical, pincement et annulation du geste personnalisé, sans utiliser le téléphone réservé par la mission.

## Matrice et intégration

La matrice complète est `evidence/course-finish-20261207/web/courses/css.json`. Elle distingue lecture de la leçon, lecture source, observable testé et réalisation complète. Les états verified restent faux tant que l’objectif complet n’a pas ses preuves et sa relecture. Les nouveaux objets et positions sont dans `proposals/`. Les SHA de production et l’inventaire isolé y sont liés. Les propositions non intégrées restent ouvertes.

Le cours doit revenir à l’auteur après les constats du vérificateur ; celui-ci est seul à pouvoir signer son acceptation. Le relais préventif décrit les programmes, les échecs conservés et la suite précise.
