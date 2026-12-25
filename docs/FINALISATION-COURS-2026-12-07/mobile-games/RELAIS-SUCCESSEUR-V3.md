# Relais successeur mobile-games v3

## État et réservation

Le transfert explicite est confirmé par le coordinateur appelant. La réservation de production reste limitée à `app/lib/data/curricula/professional_mobile.dart`. Avant les écritures, son SHA était `813de84a3832262c5a25e3eddbf46c06415e8e131d33f2d8377482ea3d4de985`; le contrôle v3 le confirme après les écritures. Les paquets `deliveries/v1-frozen`, `deliveries/v2` et `deliveries/v3-projects` n'ont pas été modifiés et leurs manifestes ont été contrôlés par SHA.

Les dix cours restent `in_progress`. Aucun cours n'est `ready_for_review` ou `completed`. Les IDs historiques et les remises V1/V2/V3 restent gelés.

## Corrections et vérifications de cette passe

- `projects/swift/v2/Budget.swift` ajoute une variante versionnée et non intégrée au gel : la lecture du dépôt utilise `FileHandle.read(upToCount:)`, compte les octets reçus et applique la limite avant de charger toute l'entrée. Swift n'est pas disponible, donc cette correction est statique et attend un banc Swift 6/Swift Testing.
- `projects/swift/v2/README.md` documente précisément la différence avec V1 et la limite d'exécution.
- `successor-v3/validation-receipt.json` vérifie SHA de production, les trois manifestes, les fichiers listés par ces manifestes, l'absence de doublons dans l'extension d'intégration et le maintien des dix statuts `in_progress`.
- `successor-v3/execution-receipt.json` conserve les deux commandes exécutées avec les outils exacts disponibles : Dart 3.10.3 et Python 3.12.15. Le banc Dart v2 passe ; les cinq tests de stockage Pygame v2 passent sous Python 3.12.15.

Les sorties complètes, les chemins de travail et les limites sont dans les reçus. La preuve Pygame reste un banc de stockage sans fenêtre, et les sorties d'interruption sont des sorties à checkpoints terminés, pas des coupures système.

## Limites conservées

`package:test` n'est pas exécuté : le SDK courant est Dart 3.10.3 alors que l'atelier exige Dart >=3.11. Aucun Flutter/pub/Gradle/build/install/téléphone/global install n'a été lancé. Swift, SwiftUI, Flutter, Unity, Godot/GDScript, Roblox Studio et Luau n'ont pas d'outil exact disponible dans ce contrôle ; aucun moteur ou matériel n'a été simulé.

## Suite destinée au coordinateur

Le coordinateur doit intégrer les propositions v2 par ID sans duplication, raccorder les corrections de champs partagés avec leurs gardes, puis organiser les essais natifs sur les toolchains exactes. La lecture Swift bornée v2 attend une compilation et des tests Swift 6. Les projets complets, la relecture finale intégrée, les sources restantes, les bibliothèques avancées et l'acceptation indépendante restent ouverts.

Reçu de travail : `evidence/course-finish-20261207/mobile-games/successor-v3/worklog-entry.json`.
