# csharp — supplément V04

**in_progress**. Périmètre du cours conservé ; aucune acceptation indépendante demandée pour le cours entier.

Les anciens succès et les remises V01/V02/V03 restent intacts. Les propositions V04 restent hors `app/lib` pendant le gel technique.

| Objectif | Production et cas | Résultat mesurable / état |
| --- | --- | --- |
| Lire un flux avec une limite et une duree de vie explicites | Dans un projet console net8.0/LangVersion12, exécute puis consigne le SDK et les sorties. Teste limite0 avec 0 puis 1 octet (0 puis Refus), limite3 avec 2/3/4 octets (2/3/Refus), limite-1 et4097 (ArgumentOutOfRangeException). Écris un Stream d’essai qui ne rend qu’un octet par Read : les résultats doivent rester identiques. Une panne IOException injectée après deux octets doit se propager sans publication d’état ; prouve que le flux de l’appelant reste utilisable et que le temporaire est fermé. N’utilise pas une taille de fichier lue avant ouverture comme seule protection. | 0 ; 3 ; Refus ;  Attentes NON exécutées. |

## Sources réellement lues

- `evidence/course-finish-20261207/languages/sources-v04/csharp-stream-net8.txt` SHA `a3fccb199cb591dfc65c468677d49fdbe525d1d5e5b4b0cdb8f84308a47db456`, lignes [[209, 251], [305, 308]] seulement.
- `evidence/course-finish-20261207/languages/sources-v04/csharp-using.txt` SHA `b6460ca5c4a2f9f5d8ee60bd3c74967cf6fa9b2498523a724c1ed9743f8ecba3`, lignes [[108, 156]] seulement.

## Preuves et limites

- csharp-v04-lesson-csharp-library-bounded-stream : SDK .NET8 toujours absent : exemple et attentes relus, pas de compilation/exécution .NET8 revendiquée. Intégration après gel et revue indépendante encore ouvertes.

Les états verified ci-dessus concernent uniquement les cas du projet vérifiés par l’auteur ; ils ne valident pas tous les objectifs historiques ni les futurs travaux des apprenants.
Matrice avec tous les objectifs et lacunes conservés : `evidence/course-finish-20261207/languages/courses/csharp.json`.
