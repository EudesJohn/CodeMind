# Kotlin/JVM — suite de finalisation v02

**in_progress**. Périmètre intégral conservé ; aucune demande d’acceptation finale.

Départ de zéro ; Kotlin/JVM avec JDK 21 : valeurs/contrôle/fonctions/lambdas/extensions, nullabilité/conversions, classes/data/sealed/égalité, génériques/variance/projections, collections/séquences/fonctions de portée, bibliothèque standard/texte/nombres/temps/fichiers, erreurs/use, coroutines/Flow/annulation/état partagé/tests de temps, interop Java, build et catalogue. Android, Native et JS sont des cibles distinctes, pas des preuves implicites pour JVM. kotlinx.coroutines exige sa version propre.

Reçu intégrateur lu et lié : `evidence/course-finish-20261207/integration/first-integrated-20261207T121909757001Z/verification.json`, SHA `d4f5480236d0d53af43d8bd5719abfdea286c61c4167dce55292fe8020ee1c94`. Les 14 leçons initiales du lot sont intégrées ; l’ancien export auteur reste conservé.

Les nouvelles propositions v02 restent hors app/lib. Leurs prérequis, corps sources lus, exemples et exercices sont dans `proposals/v02/lessons.v02.json`.

Ajouts de ce cours :

- `kotlin-library-java-platform-boundary` — Rendre explicite l’absence venant d’une API Java. Après `kotlin-pro-7-1`. Exemple exact exécuté : oui. Full exercise branches still need review.
- `kotlin-library-supervision-failures` — Choisir la propagation des échecs entre coroutines. Après `kotlin-pro-8-1`. Exemple exact exécuté : oui. Full exercise branches still need review.
- `kotlin-library-stateflow-state` — Publier un état avec StateFlow sans promettre chaque événement. Après `kotlin-pro-9-1`. Exemple exact exécuté : oui. Full exercise branches still need review.
- `kotlin-library-virtual-test-time` — Faire avancer un délai avec un ordonnanceur de test. Après `kotlin-library-stateflow-state`. Exemple exact exécuté : non. JAR coroutines-test-jvm 1.8.0 non trouvé dans les preuves d’outillage ; aucune exécution revendiquée. La bibliothèque est distincte du JAR core existant.

Les essais d’exemples ne valident pas les variantes autonomes ni les projets complets. Les états practiced/verified restent ouverts. Les reçus de succès sont réutilisés seulement après comparaison du SHA UTF-8 de chaque extrait et du fichier testé.

Lacunes du périmètre initial conservées :

- Leçon partagée kotlin-zero-suspension-scope-cancellation exige 1.11.0 ; seul le JAR 1.8.0 existant est disponible. Les essais 1.8.0 ne sont pas transférables à cette exigence.
- Temps virtuel kotlinx-coroutines-test, échecs frères/supervision, Flow partagé et état mutable encore à expliquer/exercer au-delà des exemples actuels.
- Bibliothèque standard/interop et projet catalogue complet avec persistance restent à finaliser.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.
- Versioned complete library lessons authored outside app/lib; integration, autonomous exercise branches and full review remain.

Matrice actuelle : `evidence/course-finish-20261207/languages/courses/kotlin.json`.
Photographie antérieure : `evidence/course-finish-20261207/languages/checkpoints-v02/20261207T191638351244Z/kotlin-before.json`.

Derniers recus unitaires de campagnes interrompues :

- `kt-filter` / `empty` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/kt-filter--empty/receipt.json`.
- `kt-filter` / `threshold` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/kt-filter--threshold/receipt.json`.
- `kt-null` / `empty` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/kt-null--empty/receipt.json`.
- `kt-null` / `present` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/kt-null--present/receipt.json`.
- `kt-val` / `signed` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/kt-val--signed/receipt.json`.

La campagne complete est annulee par redemarrage ; les cas sans recu restent non prouves.
