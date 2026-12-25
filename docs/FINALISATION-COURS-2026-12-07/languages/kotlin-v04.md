# kotlin — supplément V04

**in_progress**. Périmètre du cours conservé ; aucune acceptation indépendante demandée pour le cours entier.

Les anciens succès et les remises V01/V02/V03 restent intacts. Les propositions V04 restent hors `app/lib` pendant le gel technique.

| Objectif | Production et cas | Résultat mesurable / état |
| --- | --- | --- |
| Compiler ensemble une frontière Java et un appelant Kotlin | Frontiere.java + Atelier.kt ; javac--release21, Kotlin-jvm-target21, classe Java au classpath runtime ; absent/vide/Ada et fichier présent/absent. | Compile0+0,exécute0 ; Absent/0/3/IOException observee et5contrats. Avertissements Unsafe conservés. Exécuté sur les cas liés. |

## Sources réellement lues

- `evidence/course-finish-20261207/languages/sources-v2/kotlin-local.txt` SHA `374d7f967ce075bf93b4778567105601f2f3bbfa2fb5d61ae1364c1e46de25e2`, lignes [[7, 25]] seulement.

## Preuves et limites

- kotlin-v04-java-multifile : Coroutines-test absent, JRE21 exact et packaging de livraison non éprouvés ; revue globale du cours ouverte.
  Preuve `evidence/course-finish-20261207/languages/kotlin-multifile-v04/20261207T200326565857Z/receipt.json`, SHA `3bcaaf449f317ceaa0c2a463bc2b3910ad68e4e7d6268f6f9923cd8acb6b0d18`.

Les états verified ci-dessus concernent uniquement les cas du projet vérifiés par l’auteur ; ils ne valident pas tous les objectifs historiques ni les futurs travaux des apprenants.
Matrice avec tous les objectifs et lacunes conservés : `evidence/course-finish-20261207/languages/courses/kotlin.json`.
