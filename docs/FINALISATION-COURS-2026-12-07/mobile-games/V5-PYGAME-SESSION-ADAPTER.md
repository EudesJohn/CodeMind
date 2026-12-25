# Mobile-games v5 — tranche de liaison Pygame/record

## État et préservation

Cette continuation s’appuie sur le relais V2, la matrice V4 et le manifeste V4 sans les remplacer. Les remises V1/V2/V3/V4 et leurs réussites restent gelées. La production `app/lib/data/curricula/professional_mobile.dart` reste réservée/gelée : SHA contrôlé `813de84a3832262c5a25e3eddbf46c06415e8e131d33f2d8377482ea3d4de985`, aucune écriture dans `app/lib`.

Les dix cours restent `in_progress`; aucune remise `ready_for_review`, aucun `completed` et aucune réduction du périmètre de `course_scopes.json`.

## Delta v5 limité au projet Pygame

Le jeu existant `projects/pygame/jeu.py` et la logique v1 ne sont pas modifiés. Le nouveau dossier `projects/pygame/v3/` ajoute `SessionRecord`, un adaptateur Python pur au-dessus du stockage v2. Il n’importe pas Pygame et ne prétend pas intégrer une fenêtre.

Contrat exercé :

- une paire principal/secours absente peut initialiser un record mémoire à zéro ; une paire présente passe toujours par la récupération/validation ;
- le record v1 est normalisé en v2 en mémoire et aucun fichier n’est écrit par la simple ouverture ;
- les scores égaux ou inférieurs ne déclenchent pas d’écriture ;
- un nouveau record ne devient « durable » qu’après succès de `RecordStore.save` ;
- en cas d’erreur, le score de la partie reste consultable mais le record durable confirmé ne change pas ;
- booléens, fractions, négatifs et valeurs au-delà de la borne sont refusés ;
- un principal corrompu et un temporaire d’interruption ne sont pas promus/écrasés par l’adaptateur.

`projects/pygame/v3/execution-receipt.json` consigne six tests réussis sous Python 3.12.15, le 8 décembre 2026. Il s’agit uniquement de logique de session et de fichiers. Les succès V2 de stockage ne sont pas rejoués dans cette passe.

## Suite coordonnée

Étape suivante : revue éditoriale de l’adaptateur, puis seulement dans une version ultérieure et sur l’environnement autorisé, raccordement du record confirmé à la vraie boucle de jeu. La validation de focus, fermeture, clavier, affichage, audio, ressources, masques, caméra, packaging et performances requiert encore Python 3.12/Pygame 2.6.1 et une vraie fenêtre ; rien de cela n’a été simulé ou revendiqué ici.

`evidence/course-finish-20261207/mobile-games/courses/v5/continuation-matrix.json` garde les dix périmètres, les SHA gelés V1–V4, la preuve de cette tranche et les objectifs ouverts. Le manifeste correspondant est `evidence/course-finish-20261207/mobile-games/deliveries/v5/manifest.json`.
