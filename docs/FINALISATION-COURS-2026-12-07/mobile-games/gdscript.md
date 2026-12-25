# GDScript — finalisation auteur

**État : en cours. Aucun achèvement revendiqué ; pas encore remis ready_for_review.**

GDScript autonome dans Godot 4.5, syntaxe/types/contrôle/fonctions/collections, classes et ressources, signaux/Callables, repères, mémoire/durée de vie, await, JSON/fichiers, tests/avertissements/performance et bibliothèque de logique de jeu.

Édition/cible : Godot 4.5 standard et son analyseur ; pas de substitution Python. Assertions seulement en débogage.

Les 22 leçons principales de baseline ont été lues dans tous leurs champs pédagogiques. 5 groupes de corrections sont consignés dans la matrice. 29 sections documentaires locales sont identifiées comme effectivement lues ; le reste ne l’est pas.

Matrice détaillée : `evidence/course-finish-20261207/mobile-games/courses/gdscript.json`.
Source réservée actuelle SHA-256 : `813de84a3832262c5a25e3eddbf46c06415e8e131d33f2d8377482ea3d4de985`.

Les corrections concernent les préliminaires locaux, les éditions, les exemples ou leurs contextes manquants et les questions ciblées. Les anciens identifiants sont conservés. La leçon avancée proposée reste hors production en attendant intégration.

Preuves :
- Relecture et procédure seulement ; aucun runtime du cours exécuté.

Le cahier des charges, les productions disponibles, les essais et les procédures restantes figurent dans [projets.md](projets.md). Les projets partiels restent identifiés comme tels. Les tests purs ou d’extraits ne remplacent ni moteur réel ni revue pédagogique.

À poursuivre :
- Intégrer l’atelier copies puis étudier Resource et objets référencés avec règles de duplication exactes
- Propriétés/export, héritage/constructeurs et classes abstraites, match, dictionnaires typés et PackedArrays
- Signaux typés/différés, annulation logique, références libérées et cycles RefCounted éprouvés
- Validation fichiers/version/migrations et banc release avec retours explicites
- Bibliothèque complète, scènes de test, profiler et exécution moteur

Le graphe précis des prérequis et les sources de chaque objectif restent à consolider. Le vérificateur indépendant doit recevoir une photographie finale, puis rendre son verdict explicite lié aux empreintes. Ce rapport ne crée aucun statut completed.
