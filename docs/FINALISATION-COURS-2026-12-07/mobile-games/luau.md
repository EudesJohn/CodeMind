# Luau — finalisation auteur

**État : en cours. Aucun achèvement revendiqué ; pas encore remis ready_for_review.**

Luau depuis zéro : syntaxe Lua 5.1 et extensions propres, types progressifs/stricts, tables/unions/génériques, fonctions/closures/modules, validation/erreurs, métatables, bibliothèque standard, coroutines/performance/sandbox et bibliothèque typée indépendante de l’hôte.

Édition/cible : Release/commit de luau et luau-analyze à fixer ; documentation capturée du 6 et 7 décembre 2026, nouveautés à confronter à l’exécutable.

Les 26 leçons principales de baseline ont été lues dans tous leurs champs pédagogiques. 4 groupes de corrections sont consignés dans la matrice. 26 sections documentaires locales sont identifiées comme effectivement lues ; le reste ne l’est pas.

Matrice détaillée : `evidence/course-finish-20261207/mobile-games/courses/luau.json`.
Source réservée actuelle SHA-256 : `813de84a3832262c5a25e3eddbf46c06415e8e131d33f2d8377482ea3d4de985`.

Les corrections concernent les préliminaires locaux, les éditions, les exemples ou leurs contextes manquants et les questions ciblées. Les anciens identifiants sont conservés. La leçon avancée proposée reste hors production en attendant intégration.

Preuves :
- Relecture et procédure seulement ; aucun runtime du cours exécuté.

Le cahier des charges, les productions disponibles, les essais et les procédures restantes figurent dans [projets.md](projets.md). Les projets partiels restent identifiés comme tels. Les tests purs ou d’extraits ne remplacent ni moteur réel ni revue pédagogique.

À poursuivre :
- Analyseur et runtime exacts pour tous les cas valides et négatifs des premiers pas et modules
- Intégrer copies/gel ; bibliothèque standard string/UTF8/bit32/buffer/vector/math/os/debug section par section
- Type packs, intersections, refinements et modules avec versions du solveur
- Coroutines, coûts, borne de travail et sandbox hôte sans confondre typage et isolation
- Projet inventaire complet, bancs statiques/runtime, documentation des API hôtes et revue

Le graphe précis des prérequis et les sources de chaque objectif restent à consolider. Le vérificateur indépendant doit recevoir une photographie finale, puis rendre son verdict explicite lié aux empreintes. Ce rapport ne crée aucun statut completed.
