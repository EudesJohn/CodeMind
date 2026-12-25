# Vue — finalisation du lot web

État : **in_progress**. Aucune décision completed et aucune remise ready_for_review à ce stade.

## Périmètre et édition

HTML/JavaScript/outils repris localement, SFC/Composition API/script setup/templates, réactivité/ref/reactive/computed/watch/nextTick, props/events/slots et leur portée, listes/formulaires/identité, cycle de vie/composables/nettoyage, requêtes annulables, routeur et magasin avec leurs versions, TypeScript/API avancées/provide-inject/Teleport/KeepAlive, sécurité/accessibilité/tests/performance, rendu serveur/hydratation et livraison du catalogue.

Source : Vue : guide et référence, Evan You et contributeurs Vue, capture 2026-12-06T12:13:06.065340+00:00. Seules les sections identifiées dans la matrice ont été lues ; 943 sections de cet index restent hors de cette lecture ciblée.

## Lecture et corrections

Les corps, exemples, consignes et questions des leçons principales ont été relus dans la baseline, les quatre réservations et les générateurs. Les lectures documentaires HTML ont en plus été ouvertes dans leurs blocs originaux. Cette lecture ne prouve pas que toutes les réalisations autonomes ont été exécutées.

- minuteur SFC complet, imports et nettoyage
- contraintes du callback de nettoyage expliquées
- proposition de slots avec portée complète

## Vérifications disponibles

Aucune preuve runtime de ce framework dans la remise ; ne pas transposer une preuve de syntaxe JavaScript/TypeScript.

## Travail restant

- Compilateur SFC/runtime Vue/routeur/magasin non retrouvés localement ; aucune exécution Vue déduite des tests React ou du parsing JavaScript.
- Intégrer et exécuter Resume.vue/App.vue pour la portée des slots. Compléter les composables et requêtes sur une vraie interface Vue.
- Provide/inject, Teleport/KeepAlive, mises à jour DOM/nextTick, TypeScript, SSR/hydratation et bibliothèques de routage/magasin demandent leurs explications et preuves versionnées.
- Construire puis relire catalogue/réservations avec données validées, nettoyage, droits serveur, accessibilité et production.

## Matrice et intégration

La matrice complète est `evidence/course-finish-20261207/web/courses/vue.json`. Elle distingue lecture de la leçon, lecture source, observable testé et réalisation complète. Les états verified restent faux tant que l’objectif complet n’a pas ses preuves et sa relecture. Les nouveaux objets et positions sont dans `proposals/`. Les SHA de production et l’inventaire isolé y sont liés. Les propositions non intégrées restent ouvertes.

Le cours doit revenir à l’auteur après les constats du vérificateur ; celui-ci est seul à pouvoir signer son acceptation. Le relais préventif décrit les programmes, les échecs conservés et la suite précise.
