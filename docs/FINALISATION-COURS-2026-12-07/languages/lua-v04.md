# lua — supplément V04

**in_progress**. Périmètre du cours conservé ; aucune acceptation indépendante demandée pour le cours entier.

Les anciens succès et les remises V01/V02/V03 restent intacts. Les propositions V04 restent hors `app/lib` pendant le gel technique.

| Objectif | Production et cas | Résultat mesurable / état |
| --- | --- | --- |
| Comprendre la pile et la propriete d’un etat Lua cote hote | Sur un poste coordonné avec les en-têtes et la bibliothèque Lua5.4 déjà disponibles, compile ce programme C et relève les options exactes de liaison. Attends2 puis0, code0. Change2 en3 :3 puis0. Supprime l’agrandissement :0 puis0. Explique indices1/-1 pour une pile de trois valeurs et la différence avec le sommet0. Dessine le propriétaire de L et les chemins de sortie : aucun lua_close avant allocation réussie, exactement un après succès, aucun usage après fermeture. Prépare ensuite un appel protégé avec lua_pcall en distinguant code d’erreur et valeur, avant d’exécuter cette extension séparément. | 2 ; 0 ;  Attentes NON exécutées. |

## Sources réellement lues

- `evidence/course-finish-20261207/languages/sources-v04/lua-c-api.txt` SHA `1d0d6b6d4d9d48a6bc665af6fe2a08054392dd50e6776b06e769e91596c89418`, lignes [[1, 48]] seulement.

## Preuves et limites

- lua-v04-lesson-lua-library-host-stack-ownership : Ni runtime Lua5.4 ni bibliothèque/en-têtes hôte validés ici : programme non compilé/non exécuté. Les sorties sont des attentes. Intégration après gel et revue indépendante encore ouvertes.

Les états verified ci-dessus concernent uniquement les cas du projet vérifiés par l’auteur ; ils ne valident pas tous les objectifs historiques ni les futurs travaux des apprenants.
Matrice avec tous les objectifs et lacunes conservés : `evidence/course-finish-20261207/languages/courses/lua.json`.
