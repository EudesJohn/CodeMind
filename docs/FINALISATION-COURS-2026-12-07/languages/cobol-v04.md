# cobol — supplément V04

**in_progress**. Périmètre du cours conservé ; aucune acceptation indépendante demandée pour le cours entier.

Les anciens succès et les remises V01/V02/V03 restent intacts. Les propositions V04 restent hors `app/lib` pendant le gel technique.

| Objectif | Production et cas | Résultat mesurable / état |
| --- | --- | --- |
| Lire une case de fichier relatif avec une cle numerique | Sur un poste coordonné équipé de GnuCOBOL, crée un dossier neuf et vérifie cobc -V. Compile avec -x -free -Wall -debug puis exécute : deux lignes attendues et code0. Dans une copie du programme, écris aussi la case2 puis adapte sa branche : elle doit rendre son contenu avec statut00. Dans une autre copie, saute la création et demande un fichier absent : conserve le statut observé et attends code1, sans afficher une ancienne ligne. Conserve les fichiers binaires et les commandes exactes ; ne simule pas ces résultats par un parseur Python. Avant une reprise de lot, définis séparément l’identité et la déduplication des opérations, encore hors du contrat de cette leçon. | Case 3=CARTE ; Case absente ;  Attentes NON exécutées. |

## Sources réellement lues

- `evidence/course-finish-20261207/languages/sources/cobol-programmer-guide.txt` SHA `4b7b13f73de82de455d2668bb7f6863c1a4b0a5641f3281ddb9aa94bae558f74`, lignes [[3440, 3510], [3592, 3637]] seulement.

## Preuves et limites

- cobol-v04-lesson-cobol-library-relative-records : GnuCOBOL absent : source relue et attentes documentées, ni compilation ni comportement natif revendiqués. Intégration après gel et revue indépendante encore ouvertes.

Les états verified ci-dessus concernent uniquement les cas du projet vérifiés par l’auteur ; ils ne valident pas tous les objectifs historiques ni les futurs travaux des apprenants.
Matrice avec tous les objectifs et lacunes conservés : `evidence/course-finish-20261207/languages/courses/cobol.json`.
