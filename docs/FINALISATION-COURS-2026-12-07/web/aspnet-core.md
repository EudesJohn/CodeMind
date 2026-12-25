# ASP.NET Core — finalisation du lot web

État : **blocked**. Aucune décision completed et aucune remise ready_for_review à ce stade.

## Périmètre et édition

C#/terminal/HTTP/HTML repris localement, ASP.NET Core 10 et .NET 10 : hôte/configuration/options/DI et portées, pipeline/middleware/routage/binding, Minimal APIs et autres modèles web pertinents, validation/ProblemDetails/erreurs, EF Core/schéma/migrations/transactions/concurrence, authentification/politiques/droits par objet/antiforgery, async/CancellationToken/services de fond, tests d’intégration/logs/diagnostics/limites de requêtes/cache, publication/santé/restauration et API de réservation.

Source : ASP.NET Core 10 : fondamentaux, données, sécurité et tests, Microsoft et contributeurs ASP.NET Core, capture 2026-12-06T21:34:50.613076+00:00. Seules les sections identifiées dans la matrice ont été lues ; 545 sections de cet index restent hors de cette lecture ciblée.

## Lecture et corrections

Les corps, exemples, consignes et questions des leçons principales ont été relus dans la baseline, les quatre réservations et les générateurs. Les lectures documentaires HTML ont en plus été ouvertes dans leurs blocs originaux. Cette lecture ne prouve pas que toutes les réalisations autonomes ont été exécutées.

- SDK10 et fournisseur EF explicitement requis
- portées/interfaces/autorisation et concurrence détaillées
- quiz sur vrai fournisseur SQL et capture scoped

## Vérifications disponibles

Aucune preuve runtime de ce framework dans la remise ; ne pas transposer une preuve de syntaxe JavaScript/TypeScript.

## Travail restant

- dotnet est présent, mais dotnet --list-sdks ne retourne aucun SDK ; ASP.NET Core 10 ne peut être compilé ni exécuté dans cet environnement. Aucune installation globale autorisée.
- Développer localement interfaces/génériques/async/LINQ/transactions/configuration avant les fragments spécialisés ; la simple suppression d’un nom de prérequis ne suffit pas.
- Assembler et exécuter API réelle, EF Core/fournisseur/migrations, autorisations par objet, concurrence et services de fond avec annulation.
- Préparer tests intégration sur vraie base, santé/logs/limites/reprise, publication et restauration après disponibilité du SDK ; aucune réussite inventée.

## Matrice et intégration

La matrice complète est `evidence/course-finish-20261207/web/courses/aspnet-core.json`. Elle distingue lecture de la leçon, lecture source, observable testé et réalisation complète. Les états verified restent faux tant que l’objectif complet n’a pas ses preuves et sa relecture. Les nouveaux objets et positions sont dans `proposals/`. Les SHA de production et l’inventaire isolé y sont liés. Les propositions non intégrées restent ouvertes.

Le cours doit revenir à l’auteur après les constats du vérificateur ; celui-ci est seul à pouvoir signer son acceptation. Le relais préventif décrit les programmes, les échecs conservés et la suite précise.
