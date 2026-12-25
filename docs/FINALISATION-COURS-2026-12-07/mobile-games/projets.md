# Projets de référence et limites d’exécution

Le cahier des charges complet reste celui des quatre exigences de chaque ProfessionalProgram. Les productions ci-dessous sont des réalisations d’auteur destinées à la revue ; elles ne certifient pas les réalisations futures des apprenants. Les cours conservent leurs approfondissements : une partie de projet livrée n’est pas renommée projet terminé.

## Dart : bibliothèque de budget et importateur

Production : `evidence/course-finish-20261207/mobile-games/projects/dart/budget.dart` et `checks.dart`. Chaque dépense possède identifiant, catégorie et centimes bornés. La collection refuse les doublons, expose une vue non modifiable, traite JSON syntaxiquement puis par schéma et domaine, et effectue un aller-retour Unicode. Le CLI lit un chemin, distingue usage (64), refus d’import (65) et lecture impossible (74). L’enregistrement à écrivain unique écrit un temporaire fermé, garde un secours puis remplace ; il ne garantit pas la durabilité après coupure matérielle. L’isolate reçoit un calcul sans état partagé.

Procédure avec le SDK existant : depuis le dossier du projet, `dart --packages=<app/.dart_tool/package_config.json absolu> checks.dart`, puis le CLI sur un JSON valide, un fichier absent, une version inconnue et un argument manquant. Attentes et sorties exactes sont conservées dans le reçu. Tests restants : migration réelle depuis une ancienne version, interruptions entre les étapes de remplacement, limites de taille pendant une lecture concurrente et adaptation package:test sur SDK compatible. Le programme actuel refuse les versions inconnues ; ce refus ne constitue pas une migration implémentée.

## Pygame : jeu de collecte

Production : `projects/pygame/regles.py`, `jeu.py` et `test_regles.py`. Le joueur se déplace avec les flèches, reste dans la fenêtre, collecte une fois, se met en pause avec P ou à perte de focus, recommence avec R et ferme par Échap ou la croix. Le record versionné refuse booléens, négatifs et fichiers invalides avant écriture. Les formes et la police par défaut évitent des assets tiers. Le delta est plafonné à 0.05 seconde après retard : cette politique abandonne du temps, elle doit être expliquée au joueur et mesurée.

Les quatre scénarios unitaires couvrent fraction, repos, pause, collecte unique, bords, retard, refus numérique et sauvegarde conservée. Ils fonctionnent sans Pygame. La fenêtre requiert Python 3.12 et Pygame 2.6.1 déjà présents dans un environnement d’essai ; ces outils sont absents du poste contrôlé et aucune installation n’est effectuée. À réaliser sur cet environnement : lancer `python jeu.py`, tester le vrai focus/clavier/fermeture, le changement de dossier courant, l’affichage, puis audio facultatif, masques, scène chargée et distribution. Le projet complet conserve ces exigences ouvertes.

## Swift et SwiftUI

Les scripts corrigés du cours et les objets Lesson proposés fournissent les productions de départ. Swift : compiler chaque fichier exact avec Swift 6, exécuter le paquet Swift Testing existant, réaliser les essais Codable invalides et le projet de budget avec fichier et acteur. SwiftUI : créer une App iOS 17 minimum, remplacer ContentView pour chaque exemple, puis assembler liste, édition, navigation, stockage et restauration. L’atelier Observation proposé doit conserver le même modèle pendant les recompositions. Capturer Xcode, SDK, diagnostics et sorties. Les projets complets, essais Swift Testing, VoiceOver, cycle de vie et mesure sur appareil Apple restent ouverts faute d’outils/matériel. Les sources ne sont pas assimilées à des applications compilées.

## Flutter

Le projet Carnet existant et son test widget sont relus ; le formulaire corrigé donne le cycle de vie des contrôleurs et l’atelier proposé distingue confirmation d’écriture et dépôt de laboratoire. À intégrer : vrai stockage versionné, migrations, navigation, données après redémarrage et tests d’échec. Les commandes Flutter/pub/build et le matériel restent exclusivement à l’intégrateur : aucun résultat graphique ou de livraison n’est inventé. Le test natif Dart d’une règle ne valide pas l’interface Flutter.

## Unity

Le laboratoire U1–U5 reste la base : Unity 6000.3 exact, Input System 1.17.0, assemblies et Test Framework du cœur. Les exemples professionnels corrigés et l’atelier StockInstance proposé sont des fichiers de production à déposer aux noms indiqués. Construire ensuite niveau, inventaire, états, menus, sauvegarde versionnée et restauration. Essais : Edit Mode des règles, Play Mode des triggers, clavier/manette/focus, déplacement à fréquences mesurées, ressource absente, fichier cassé, build Windows complet et autre joueur. Unity étant absent, ces productions ne sont pas annoncées exécutées ; les fichiers et le cahier des charges doivent être assemblés et relus dans l’éditeur.

## Godot et GDScript

Godot 4.5 standard : les scènes des premiers pas, CharacterBody2D corrigé, Area2D proposé, groupe joueur et signaux forment le laboratoire de collecte. Conserver project.godot, toutes les scènes/scripts, Input Map, couches/masques, formes et noms. GDScript : bibliothèque de règles, conteneurs et copies, banc SceneTree avec sorties explicites en release ; ne pas utiliser les assertions pour les effets utiles. Tester nœud retiré/libéré, attente obsolète, ressource partagée, JSON invalide et sauvegarde temporaire avant remplacement. Export jouable, projet complet, reprises et mesures restent à exécuter avec le moteur absent ici.

## Roblox et Luau

Roblox : Script serveur corrigé, RemoteEvent DemanderCle, Part Balise et LocalScript de demande constituent le laboratoire d’autorité ; l’atelier de transformation propose un banc pur avant le vrai UpdateAsync. Relever canal/version de Studio, effectuer deux clients, latence, requêtes forgées/répétées, nettoyage, budgets, chargement refusé et départ. DataStore nécessite une expérience privée de laboratoire séparée et l’autorisation de son propriétaire ; aucun accès à un jeu publié ou à ses données n’a eu lieu. Le registre d’une dernière requête ne résout pas les transactions entre plusieurs clés.

Luau : analyser puis exécuter les fichiers exacts, y compris cas de type négatifs, bibliothèque d’inventaire à état privé, validation NaN/infini, copie/gel et coroutines. Les propositions n’utilisent pas l’interpréteur Lua comme substitut. Le moteur Luau et son analyseur sont absents dans les emplacements examinés. Le projet complet reste à assembler et éprouver ; conserver cette limite dans les cours et dans la revue.
