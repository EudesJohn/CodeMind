# Java — suite de finalisation v02

**in_progress**. Périmètre intégral conservé ; aucune demande d’acceptation finale.

Départ de zéro ; Java SE 21 sans preview : types/opérateurs/contrôle, méthodes/portées, classes/interfaces/records/égalité, exceptions/ressources, génériques/collections/streams, bibliothèque standard (texte/Unicode/nombres/dates/fichiers/réseau), concurrence/JMM/annulation, tests JUnit, persistance/JDBC/transactions, packages/modules/build/profilage et projet de prêts. Les bibliothèques et adaptateurs supplémentaires exigent leur édition propre ; les frameworks spécialisés ne sont pas implicitement couverts.

Reçu intégrateur lu et lié : `evidence/course-finish-20261207/integration/first-integrated-20261207T121909757001Z/verification.json`, SHA `d4f5480236d0d53af43d8bd5719abfdea286c61c4167dce55292fe8020ee1c94`. Les 14 leçons initiales du lot sont intégrées ; l’ancien export auteur reste conservé.

Les nouvelles propositions v02 restent hors app/lib. Leurs prérequis, corps sources lus, exemples et exercices sont dans `proposals/v02/lessons.v02.json`.

Ajouts de ce cours :

- `java-library-unicode-units` — Compter et comparer du texte Unicode. Après `java-pro-6-1`. Exemple exact exécuté : oui. Full exercise branches still need review.
- `java-library-decimal-rounding` — Calculer un montant avec un arrondi explicite. Après `java-library-unicode-units`. Exemple exact exécuté : oui. Full exercise branches still need review.
- `java-library-clock-calendar` — Choisir une date et rendre l’horloge remplaçable. Après `java-library-decimal-rounding`. Exemple exact exécuté : oui. Full exercise branches still need review.

Les essais d’exemples ne valident pas les variantes autonomes ni les projets complets. Les états practiced/verified restent ouverts. Les reçus de succès sont réutilisés seulement après comparaison du SHA UTF-8 de chaque extrait et du fichier testé.

Lacunes du périmètre initial conservées :

- Exécution sur JVM 25.0.3 avec --release 21 ; essai sur un runtime 21 exact encore absent.
- JAR JUnit 1.11.4 non trouvé ; ateliers JUnit non exécutés dans cette phase.
- Compléter puis exercer texte/Unicode, BigDecimal, dates/horloge, réseau, packages/modules et profils JVM avec leurs corps sources exacts.
- Relier une vraie persistance transactionnelle et conserver la déduplication des demandes après redémarrage ; le projet actuel exporte seulement les stocks.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.
- Versioned complete library lessons authored outside app/lib; integration, autonomous exercise branches and full review remain.

Matrice actuelle : `evidence/course-finish-20261207/languages/courses/java.json`.
Photographie antérieure : `evidence/course-finish-20261207/languages/checkpoints-v02/20261207T191638351244Z/java-before.json`.

Projet durable v02 : 38 assertions observees, compilation --release21 et execution code0. SHA/protocole/pannes/limites dans projects/v02/java/README.md et le recu project-runs-v02/20261207T191120598308Z/java/receipt.json. Cinq avertissements du banc conserves ; aucune garantie JDBC/coupure electrique inventee.

Derniers recus unitaires de campagnes interrompues :

- `java-equality` / `different` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/java-equality--different/receipt.json`.
- `java-equality` / `null` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/java-equality--null/receipt.json`.
- `java-methods` / `signed` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/java-methods--signed/receipt.json`.
- `java-methods` / `zero` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/java-methods--zero/receipt.json`.
- `java-types` / `signed` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/java-types--signed/receipt.json`.
- `java-types` / `zero` : passed, empreintes controlees. `evidence/course-finish-20261207/languages/shared-branches-v02/20261207T191409086871Z/java-types--zero/receipt.json`.

La campagne complete est annulee par redemarrage ; les cas sans recu restent non prouves.
