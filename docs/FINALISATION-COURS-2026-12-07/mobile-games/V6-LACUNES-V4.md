# Mobile-games V6 — index borné des prochaines lacunes

Cette note courte pointe les travaux restants dans la matrice V4 sans la modifier ni remplacer les paquets précédents. Le tableau exhaustif des dix prochains jalons est dans `evidence/course-finish-20261207/mobile-games/continuation-v6/next-gaps-v4.md` ; l'index des sources et de leurs SHA est dans `.../source-index.json`.

## Priorités immédiates

1. **Raccordement éditorial des leçons v2 par ID** : appliquer l'ordre/prérequis de `proposals/v2/integration-v2.json` et `proposed-order-v2.json` dans l'extension détenue par le coordinateur. Remplacer les six IDs existants, ne jamais les append en doublon; garder les corrections partagées sous leurs gardes.
2. **Validation native du Swift v2** : exécuter lecture bornée, limites, annulation, secours et Swift Testing avec Swift 6/Xcode seulement dans un environnement autorisé. Ici, les fichiers existent mais leur exécution n'est pas acquise.
3. **Pygame après le delta v5** : faire relire `projects/pygame/v3/session_record.py`; seule une vraie cible Python 3.12/Pygame 2.6.1 peut valider le raccord à `jeu.py`, la fenêtre/focus/fermeture, audio/ressources et la livraison.
4. **Flutter** : l'intégrateur doit examiner le service v4 et réserver les commandes Flutter/pub/build/tests widget; les tests et migrations UI restent en attente.
5. **Autres moteurs/hôtes** : Godot/GDScript, Unity, Roblox Studio et Luau demandent leurs exécutables exacts; leurs scènes/tests sources ne valent pas une exécution.

## Garde-fous

- SHA de réservation observé : `813de84a3832262c5a25e3eddbf46c06415e8e131d33f2d8377482ea3d4de985`; production `app/lib` non écrite.
- Les paquets V1 à V5 et les reçus V1–V4 restent référencés par manifeste; cette note n'en relance aucun.
- Le scope de `course_scopes.json` reste intégral. Les dix cours demeurent `in_progress`; pas de `ready_for_review` ni `completed`.
- `package:test` 1.32.0 exige Dart >=3.11; le SDK disponible 3.10.3 ne permet pas de le résoudre dans cette mission.
- Aucun Flutter/pub/Gradle/build/device/install, moteur ou matériel n'a été utilisé pour cette synthèse.
