# Mobile-games — continuation V4

## État de transfert et réservation

Le stop V2 est vérifié avant écriture : `handoff-stop-v2.json` indique `writesStopped=true`,
`activeProcesses=[]` et le SHA de production
`813de84a3832262c5a25e3eddbf46c06415e8e131d33f2d8377482ea3d4de985`.
Le reçu de processus est `process-state-stop-v2.json` (code 0, aucun processus actif) et
la supervision confirme `authorInactive=true` dans `stop-mobile-games.json`.
Le transfert V4 est confirmé par `deliveries/v4/adoption-message.txt` et sa notification
durable `msg_482fdb8f87dccd5e49a1bb5834f217d2.json`. La production réservée reste gelée;
aucune écriture n’a été faite dans `app/lib`.

## Matrice

La matrice détaillée, versionnée sans remplacement des matrices V2/V3, est
`evidence/course-finish-20261207/mobile-games/courses/v4/continuation-matrix.json`.
Elle conserve les dix cours `in_progress`, les paquets V1/V2/V3 figés, les preuves V4,
les objectifs restants et les limites par environnement. Aucun compteur de contrôles ne
constitue une décision pédagogique et aucun cours n’est `ready_for_review` ou `completed`.

## V4 effectivement ajouté

- **Swift** : projet `projects/swift/v2` avec lecture réellement bornée par
  `FileHandle.read(upToCount:)`, sentinelle de dépassement, fermeture explicite,
  annulation entre blocs et tests Swift Testing préparés. Aucun Swift/Xcode n’est
  disponible ici : aucune exécution native n’est revendiquée.
- **Dart** : six programmes V4 exécutés avec Dart 3.10.3. Le reçu
  `execution-v4/20261207T195711Z-s4g_tm72/report.json` (SHA
  `c68273b6b47993edb58914e9d97db58601c4d606a34c447f1ee65d595e3d0690`) indique six
  cas passés, dont un refus de compilation attendu. `package:test` 1.32.0 reste
  volontairement non résolu car il requiert Dart >=3.11.
- **Flutter** : laboratoire `projects/flutter/v1` raccordé au stockage natif
  `dart:io`, avec publication après confirmation, secours en lecture seule,
  contrôle `mounted`, libération des contrôleurs et test widget préparé. Aucune
  commande Flutter/pub/build/install n’a été lancée.

## Limites maintenues

Godot, GDScript, Unity, Roblox, Luau, SwiftUI et Pygame gardent leurs limites V2/V3 :
les moteurs, éditeurs, appareils et toolchains natifs ne sont pas simulés. Les projets
et lectures existants sont réutilisés par SHA uniquement. Les suites précédemment
réussies ne sont pas rejouées.

## Suite coordonnée

1. Faire relire le delta V4 et les SHA par le coordinateur et le vérificateur.
2. Sur toolchains disponibles, exécuter Swift 6/Swift Testing et le laboratoire
   Flutter/Dart selon les procédures, sans déplacer les preuves existantes.
3. Garder Dart 3.10.3 comme limite et ne pas installer/mettre à jour SDK ou packages.
4. Poursuivre les objectifs `course_scopes.json` restants pour les dix cours avant
   toute remise `ready_for_review`.

Les détails append-only sont dans `evidence/course-finish-20261207/mobile-games/worklog.jsonl`.
