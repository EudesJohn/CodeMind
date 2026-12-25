# Pygame — finalisation auteur

**État : en cours. Aucun achèvement revendiqué ; pas encore remis ready_for_review.**

Pygame depuis les bases Python/coordonnées/boucles jusqu’au jeu 2D : temps, événements, surfaces/rects/sprites/masques, audio, UI, états, niveaux/sauvegarde, tests, performance et distribution.

Édition/cible : Python 3.12/Pygame 2.6.1 pour la cible ; Python 3.14.8 exécute seulement les règles pures ici. Tutoriel historique 1.9 signalé comme tel.

Les 30 leçons principales de baseline ont été lues dans tous leurs champs pédagogiques. 6 groupes de corrections sont consignés dans la matrice. 15 sections documentaires locales sont identifiées comme effectivement lues ; le reste ne l’est pas.

Matrice détaillée : `evidence/course-finish-20261207/mobile-games/courses/pygame.json`.
Source réservée actuelle SHA-256 : `813de84a3832262c5a25e3eddbf46c06415e8e131d33f2d8377482ea3d4de985`.

Les corrections concernent les préliminaires locaux, les éditions, les exemples ou leurs contextes manquants et les questions ciblées. Les anciens identifiants sont conservés. La leçon avancée proposée reste hors production en attendant intégration.

Preuves :
- `pygame-pure-module-8` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `pygame-pure-module-9` : `evidence/course-finish-20261207/mobile-games/execution-20261207T104632Z/report.json` ; exactitude courante : True.
- `pygame-project-execution` : `evidence/course-finish-20261207/mobile-games/projects/pygame/execution-receipt.json` ; exactitude courante : True.
- `pygame-proposal-example` : `evidence/course-finish-20261207/mobile-games/proposal-execution/report.json` ; exactitude courante : True.

Le cahier des charges, les productions disponibles, les essais et les procédures restantes figurent dans [projets.md](projets.md). Les projets partiels restent identifiés comme tels. Les tests purs ou d’extraits ne remplacent ni moteur réel ni revue pédagogique.

À poursuivre :
- Intégrer la politique de pas fixe proposée et comparer les stratégies de collision rapide
- Projet : vraie fenêtre et Pygame 2.6.1, focus, touches, rendu, fermeture et relecture
- Audio facultatif, ressources autorisées, masques/caméra/animation et menus accessibles dans le jeu complet
- Formats de niveau/migration et interruption de sauvegarde
- Profilage scène chargée et distribution démarrant depuis un autre dossier

Le graphe précis des prérequis et les sources de chaque objectif restent à consolider. Le vérificateur indépendant doit recevoir une photographie finale, puis rendre son verdict explicite lié aux empreintes. Ce rapport ne crée aucun statut completed.
