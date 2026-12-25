# Next.js — finalisation du lot web

État : **in_progress**. Aucune décision completed et aucune remise ready_for_review à ce stade.

## Périmètre et édition

JavaScript/React/Node/terminal/HTTP expliqués localement puis App Router : conventions de fichiers et URL/layouts/paramètres, frontières Server/Client et sérialisation, données/streaming/Suspense, caches et invalidation selon édition, Server Functions/mutations/validation/autorisations, Route Handlers/HTTP/cookies/sessions, erreurs/métadonnées/images/polices, tests en développement et production, migrations/observabilité/publication/retour arrière. La capture locale non versionnée doit être liée à une version réelle avant les essais de cache.

Source : Next.js : premiers projets et App Router, Vercel et contributeurs Next.js, capture 2026-12-06T13:03:56.774182+00:00. Seules les sections identifiées dans la matrice ont été lues ; 4039 sections de cet index restent hors de cette lecture ciblée.

## Lecture et corrections

Les corps, exemples, consignes et questions des leçons principales ont été relus dans la baseline, les quatre réservations et les générateurs. Les lectures documentaires HTML ont en plus été ouvertes dans leurs blocs originaux. Cette lecture ne prouve pas que toutes les réalisations autonomes ont été exécutées.

- params asynchrone et notFound dans un exemple autonome
- frontières de Server Functions expliquées avec quiz de droits
- version de la capture et verrou requis explicites

## Vérifications disponibles

Aucune preuve runtime de ce framework dans la remise ; ne pas transposer une preuve de syntaxe JavaScript/TypeScript.

## Travail restant

- Aucune installation locale Next retrouvée ; fixer Next/React/Node et le verrou puis vérifier les API de la capture locale dans cette édition. Ne pas employer @latest comme contrat reproductible.
- Créer le portail avec Server/Client Components, lecture différée, session, autorisations, mutations transactionnelles et caches privés/publics ; exécuter les scénarios sur le vrai framework.
- Compléter routes dynamiques, paramètres async, routes parallèles/interceptées, cache/invalidation, streaming, cookies/headers et erreurs par des explications et exercices distincts.
- Production build/démarrage/rechargement direct/invalidation/migrations/restauration non éprouvés ; procédure documentée dans les modules, outils locaux manquants visibles.

## Matrice et intégration

La matrice complète est `evidence/course-finish-20261207/web/courses/nextjs.json`. Elle distingue lecture de la leçon, lecture source, observable testé et réalisation complète. Les états verified restent faux tant que l’objectif complet n’a pas ses preuves et sa relecture. Les nouveaux objets et positions sont dans `proposals/`. Les SHA de production et l’inventaire isolé y sont liés. Les propositions non intégrées restent ouvertes.

Le cours doit revenir à l’auteur après les constats du vérificateur ; celui-ci est seul à pouvoir signer son acceptation. Le relais préventif décrit les programmes, les échecs conservés et la suite précise.
