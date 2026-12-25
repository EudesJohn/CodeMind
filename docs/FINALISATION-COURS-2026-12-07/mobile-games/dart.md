# Dart — finalisation auteur

**État : en cours. Aucun achèvement revendiqué ; pas encore remis ready_for_review.**

Dart autonome depuis zéro, types/null safety, contrôle/fonctions, collections/génériques/classes/mixins/extensions, records/motifs, bibliothèques/packages, JSON/fichiers/réseau, Future/Stream/isolate, tests/outils/performance et interfaces de plateforme.

Édition/cible : Exemples natifs Dart 3.10.3 ; documentation capturée reflétant Dart 3.14 ; ateliers package:test 1.32.0 exigent >=3.11 et restent distincts.

Les 27 leçons principales de baseline ont été lues dans tous leurs champs pédagogiques. 9 groupes de corrections sont consignés dans la matrice. 42 sections documentaires locales sont identifiées comme effectivement lues ; le reste ne l’est pas.

Matrice détaillée : `evidence/course-finish-20261207/mobile-games/courses/dart.json`.
Source réservée actuelle SHA-256 : `813de84a3832262c5a25e3eddbf46c06415e8e131d33f2d8377482ea3d4de985`.

Les corrections concernent les préliminaires locaux, les éditions, les exemples ou leurs contextes manquants et les questions ciblées. Les anciens identifiants sont conservés. La leçon avancée proposée reste hors production en attendant intégration.

Preuves :
- `dart-module-1` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-module-2` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-module-3` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-module-4` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-module-5` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-module-6` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-module-7` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-module-8` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-module-9` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-nonexhaustive` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-required-missing` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-stream-previous-exact` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `dart-project-execution` : `evidence/course-finish-20261207/mobile-games/projects/dart/execution-receipt.json` ; exactitude courante : True.
- `dart-proposal-example` : `evidence/course-finish-20261207/mobile-games/proposal-execution/report.json` ; exactitude courante : True.
- `dart-project-cli` : `evidence/course-finish-20261207/mobile-games/projects/dart/cli-cases/report.json` ; exactitude courante : True.

Le cahier des charges, les productions disponibles, les essais et les procédures restantes figurent dans [projets.md](projets.md). Les projets partiels restent identifiés comme tels. Les tests purs ou d’extraits ne remplacent ni moteur réel ni revue pédagogique.

À poursuivre :
- Intégrer records et frontières de bibliothèque proposés
- Constructeurs, mixins, extensions et types d’extension : explications/exercices complets
- Bibliothèque standard au-delà du noyau : URI/date/math, convert, IO/réseau, annulation et backpressure
- Tests ports/isolate durables, propagation d’erreurs, pause/reprise et flux broadcast
- Projet : migration depuis version antérieure, interruptions de remplacement et véritable package:test compatible
- FFI, web/interopération et publication avec versions et sources exactes

Le graphe précis des prérequis et les sources de chaque objectif restent à consolider. Le vérificateur indépendant doit recevoir une photographie finale, puis rendre son verdict explicite lié aux empreintes. Ce rapport ne crée aucun statut completed.
