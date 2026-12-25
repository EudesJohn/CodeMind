# Relais final du successeur mobile-games

Session auteur sortante : `ses_5a4114acaeef41d98f4623f8f7548825`. Coordinateur confirmé : `ses_dae25ab37ffeN19gAm0hQFXt7V`. Vérificateur confirmé au dernier contrôle : `ses_dae09f76effePD1rhSDmSJ2SXf`. Le manifeste `assignments.json` demeure l’autorité pour un changement ultérieur. Ne réveiller ni l’ancien auteur `ses_284f0531d75e40aca52d31d329c61845`, ni les anciens coordinateurs ou vérificateurs saturés.

Le reçu `evidence/course-finish-20261207/mobile-games/handoff-stop-v2.json` indique l’arrêt effectif des écritures, ses SHA et les processus encore actifs. Lire ce reçu avant de reprendre. Ce document prépare le transfert exclusif ; seul le coordinateur le raccorde à un successeur. Aucun agent nouveau n’a été créé ici. Préparation préventive antérieure : `RELAIS-V2-PREPARATION.md`, dont les PID et le vérificateur sont historiques. Le dernier décompte API observé était 66 réponses avant la préparation finale : l’arrêt intervient avant les limites demandées.

## Réservation et état

La réservation de production reste uniquement `app/lib/data/curricula/professional_mobile.dart`, SHA inchangé `813de84a3832262c5a25e3eddbf46c06415e8e131d33f2d8377482ea3d4de985`. Je n’ai pas modifié ce fichier après le transfert initial. Toutes mes écritures se situent dans les deux dossiers mobile-games. Aucun build, Flutter/pub/Gradle, installation, appareil, runtime global ou appel payant.

Les dix cours restent `in_progress`, jamais `ready_for_review` ou `completed`. Les acquisitions, ajouts et preuves de programmes ne remplacent pas la relecture complète des parcours finaux et de leurs projets. Le périmètre intégral de `course_scopes.json` reste inchangé. Les lacunes antérieures ne sont pas fermées automatiquement par les matrices versionnées.

## Remises immuables et destinataires

Le paquet initial est figé dans `deliveries/v1-frozen/manifest.json`, SHA `f4c2f7a51550ecd2d7045a6d1548bdef0361803f2471d2f27f1fe6a1a4965d1f`. Les quinze Lesson de `proposals/advanced_lessons.dart`, les trois corrections de champs partagés et tous les reçus antérieurs restent intacts. Son reçu d’arrêt initial concordait exactement avec `7a88168360d8cefba2cd063972090d84fa3f5896a553d02b786a5001fd6524ec`.

Le paquet v2 est `deliveries/v2/manifest.json`, SHA `3481840cd4d9f80da727152eebf4656176741d131ecf82f13dac3b81ae25af2d`. Il contient vingt objets Lesson complets : six remplacements par même ID et quatorze ajouts. `proposals/v2/lessons_v2.dart` : SHA `9884bc47bd51f0f1f331c08b11e02202982edb06a885bcf3c67ac6adce30b6b4`. L’ordre est dans `integration-v2.json` et `proposed-order-v2.json`. Ne pas ajouter deux fois un ID de remplacement. Le vrai export baseline est dans `proposals/v2/exports/20261207T185942Z-r0jdjirp/receipt.json`, code 0 ; le contexte baseline/réservation et l’adaptateur approuvé metadata-2 ont leurs SHA contrôlés. Aucun fichier auteur concurrent en cours d’écriture n’a été importé.

Le coordinateur courant a effectivement reçu v2 : `msg_66435c96b5de082d562cdbe29df31c85`. Le vérificateur précédent l’avait reçu : `msg_7a008bd3b2f859aea6c9085e6896b3a3`. Les tentatives interrompues par redémarrage ont été reprises avec les mêmes identifiants déterministes, après constat de l’absence des PID concernés. Les accusés durables sont dans le dossier de remise.

Le paquet v3 projets est `deliveries/v3-projects/manifest.json`, SHA `c344b06763fc6a84f600d10efb9319562595bc2593c8ee63ca5d30a8f1c68585`. Ses 40 fichiers relient les productions, rapports, lectures et matrices. Le coordinateur l’a reçu : `msg_b940b3c27fb4614419897adee28f05af`. Le vérificateur courant l’a reçu : `msg_2876010f3159532fffe2dc26820a0dde`, avec le manifeste v2 remis à nouveau. Les trois paquets ont été contrôlés ensemble : 37, 27 et 40 entrées respectivement, aucun SHA divergent. Ces nombres décrivent les livrables, pas un quota pédagogique.

## Corrections et leçons v2

Le défaut Roblox signalé par l’intégrateur est corrigé hors app/lib dans `proposals/v2/roblox_transform.luau`, identique au code de remplacement `roblox-finish-pure-update`. Maximum 999999, score admissible vérifié et borne de mutation testée avant addition. Le registre copie ses entrées, reconnaît une ancienne requête avant les bornes, ne supprime aucun ancien reçu pour accepter un nouveau, et refuse les nouvelles récompenses au maximum ou à 128 reçus. A,B,A donne 1,2,2 par contrôle de flux. Les anciennes tables restent inchangées. V1 n’enregistrait qu’une dernière requête : on refuse d’inventer l’historique perdu. `roblox-review-v2.json` et `PROJETS-V2.md` donnent la trace éditoriale et les assertions natives. **Aucune exécution Luau/Studio n’est revendiquée.**

Six objets v1 reçoivent leurs locateurs de corps effectivement lus : Swift API valeur, SwiftUI Observation, Flutter sauvegarde, deux leçons Unity et transformation Roblox. `readings-v2.json` relie 46 locateurs à leurs corps/SHA. State et Binding ont été relus dans les premiers pas SwiftUI ; le nouveau préliminaire Bindable se place après `swiftui-pro-3-1` et avant Observation.

Les autres leçons abordent initialisation/propriétés/sous-script Swift, constructeurs/mixin/extension Dart, focus/restauration SwiftUI, durée de vie FocusNode Flutter, candidat de restauration Godot, conteneurs typés GDScript, migration Pygame, UTF-8 et protocole de coroutine Luau. Ne pas les déclarer disponibles avant raccordement par le coordinateur. Le contrôle `integration/first-integrated-20261207T121909757001Z/verification.json` porte sur 69 ajouts d’autres lots ; il ne prouve pas l’intégration finale de ces objets mobile.

## Exécutions à conserver, sans replay

`proposals/v2/execution/20261207T190125Z-i5d6tze2/report.json` : trois exemples Dart et un exemple Python exacts réussis, plus refus statiques de constructeur privé depuis une autre bibliothèque et de getter abstrait de mixin manquant. Les sorties binaires et SHA d’extrait/programme sont conservés. Réutiliser seulement après égalité exacte. Swift, SwiftUI, Flutter, Unity, Godot/GDScript, Roblox et Luau ne sont pas devenus exécutés par l’export des constructeurs Lesson.

Dart v2 : `projects/dart/v2/budget_v2.dart` SHA `a64ef30de2306b0bb6e972e1cd6156e5f6ebe40ac5a67a78e8f28669f66f8a5a`, `checks_v2.dart` SHA `e253c62482513f8fadceda115a821bc2f95c43d5ba9688b6da7820a73ddb8d39`. `execution-v2/20261207T115044Z-buce_p52/report.json` prouve migration v1→v2, taille réellement lue, schémas refusés, exclusion du même écrivain, secours/corruption et trois sorties réelles de processus entre étapes fermées suivies de reprise. Aucune coupure électrique ni interruption au milieu d’un appel système.

Pygame stockage v2 : `projects/pygame/v2/stockage.py` SHA `113400fc58102d6de2e80fe1c5f9b357823528caaa87e529ee6edfa96774e95a`, `test_stockage.py` SHA `55b05003aecadc180399e6b46551c50ec5e0f201d757cf1dd8683237ade5207a`. Le premier reçu a perdu une sortie par décodage Windows. Une unique reprise de ce contrôle incomplet a conservé les octets. Son prédicat LF a ensuite été réconcilié avec CRLF sans troisième exécution : `execution-v2/python-output-repair-ep8_o1yq/reconciled-receipt.json`, SHA `fe9251985e8b427eb3c936d15988d7d3a9d1f9ab2f11aeee8042fd4d6f816a39`. Cinq tests réussis sur Python 3.14.8, dont les trois sorties enfant ; aucune fenêtre Pygame/Python 3.12.

Ne pas relancer `prepare_lessons_v2.py`, `map_readings_v2.py`, `finalize_v2.py`, `finalize_projects_v3.py`, `check_godot_project_v1.py`, `continuation_v2.py freeze` ou les réconciliateurs pour régénérer les mêmes chemins. Leurs sorties exclusives existent. Les campagnes de preuves réussies ont leurs reçus ; les futurs changements nécessitent de nouveaux fichiers/versionnements. Ne jamais relancer le réparateur historique `repair_metadata_placement.py`.

## Projets effectivement assemblés v3

Godot/GDScript : `projects/godot/v1/`, onze fichiers. `project.godot`, trois scènes, scripts joueur/clé/monde, règles privées, sauvegarde stable-ID avec migration et secours, menu/pause/fin, test SceneTree avec retours explicites en release. FLOATING convient à la vue de dessus. `v1-structural-receipt.json` SHA `9dcc748a6ca0ac24c4337ffdb157aa6f3e3890636ce225a9e63d1eea8fba206d` vérifie références et couches littérales, **pas** le parseur, l’analyseur, la fenêtre ou le moteur. Les interruptions de ce banc sont des retours injectés, pas des sorties de processus ; ne pas confondre avec les essais Dart/Python. Les API 4.5 DirAccess/FileAccess/CharacterBody2D/Area2D ont été capturées et leurs corps pertinents lus dans `deliveries/v3-projects/source-readings.json`.

Luau : `projects/luau/v1/`, module d’inventaire à état privé, domaine/UTF-8, bornes avant mutation, instantané recopié et gelé par couches, remplacement validé complet avant publication. `tests.luau` et `types_invalides.luau` sont distincts. Aucun runtime/analyseur ; ne pas substituer Lua/Python. Le résolveur `require("./Inventaire")` doit être testé sur release exacte. Les références tables/string/math sont déjà dans les sourceReadings hérités (SHA de la partie Luau `50863445e9d92422eae68bbf3571cdcacde4a40a63cd38a5c17eee140d924fb9`), et UTF-8 dans v2.

Swift : `projects/swift/v1/`, Package.swift Swift tools 6.0, bibliothèque BudgetCore et tests Swift Testing. Codable valide en passant par le constructeur, migration centimes EUR, copies, acteur à méthode synchrone sans await entre validation et commit, secours et panne avant commit. `.atomic` est documenté par le corps Apple NSData lu : auxiliaire puis remplacement après achèvement. La lecture Data charge avant la limite ; une lecture réellement bornée reste une correction concrète à faire. Aucun Swift disponible, aucune compilation/test. Les sources Apple Codable/Data.write et atomic sont liées avec leur SHA ; les anciennes routes 404 sont conservées.

SwiftUI : `projects/swiftui/v1/BudgetApp.swift`, source App iOS17 reliée au package précédent selon son README, modèle Observable/MainActor, State, Form, liste à IDs stables, saisie/focus, chargement et confirmation d’écriture. L’assemblage Xcode doit encore être créé et compilé ; ne pas prétendre qu’un projet .xcodeproj ou une App installée existe. Les tests UI/a11y et le reste du périmètre restent ouverts.

## Matrices courantes et suite concrète

Pour Swift, SwiftUI, Godot, GDScript et Luau, utiliser `courses/v3/<id>.json` avec leurs rapports `<id>-v3.md`. Pour Dart, Flutter, Unity, Pygame et Roblox, utiliser `courses/v2/<id>.json`. Les fichiers racine `courses/<id>.json` sont les matrices historiques figées du premier auteur et gardent leurs SHA. `PROJETS-V2.md` décrit les nouveaux stockages et les limites ; les READMEs v3 sont les procédures d’essai des assemblages.

Prochaines tâches prioritaires, sans réduire le périmètre :

- Swift : lecture fichier réellement bornée, essais Swift 6/Swift Testing, accès/génériques/some-any, groupes bornés/AsyncSequence, mémoire/macros/interop et projet complet.
- SwiftUI : intégrer les leçons v2 ; créer l’App Xcode depuis les sources, restauration de navigation et brouillons, import/export, SwiftData/migrations sourcés, tests UI/VoiceOver/grand texte/cycle de vie et mesures.
- Dart : intégrer leçons v2, types d’extension et bibliothèque standard, protocole durable ports/streams, package:test compatible sans résolution non autorisée, FFI/web/publication et revue du budget complet.
- Flutter : raccorder le stockage réel au projet Carnet et à ses tests, migrations/redémarrage, navigation restaurable/deep links, plugins et plateformes versionnés ; commandes/outils réservés à l’intégrateur.
- Unity : assembler réellement le laboratoire et les scripts dans un dossier projet, ressources/configuration et états individuels, C# local complémentaire, caméra/IA/audio/animation, inventaire/migration et bancs Edit/Play.
- Godot : éprouver le projet fourni avec moteur 4.5, corriger les diagnostics constatés, puis ressources/copies, audio/animation/tilemaps/IA/caméra, performances et export extérieur.
- Pygame : relier le stockage v2 au jeu, vraie fenêtre 3.12/2.6.1, niveaux/audio/ressources/masques/caméra, profilage et distribution depuis autre dossier.
- GDScript : analyser/exécuter le banc release fourni, propriétés/exports/héritage/abstract/match/PackedArrays, Resource/copies, signaux/durée de vie/await et profiler.
- Roblox : remplacer la proposition pure par v2, natif maximum/répétition/nouvelle requête/immutabilité, projet serveur privé avec deux clients, demandes forgées, budgets/retries/session/shutdown et UI/physique/réseau.
- Luau : fixer runtime/analyseur et éprouver l’inventaire fourni, puis sections restantes string/bit32/buffer/vector/os/debug, packs/intersections/refinements/modules, coroutines/budgets/sandbox et performance.

Poursuivre la lecture et l’implémentation, puis seulement une vraie relecture du périmètre final autorisera un cours à `ready_for_review`. Aucune déclaration globale blocked ne remplace ces travaux réalisables.
