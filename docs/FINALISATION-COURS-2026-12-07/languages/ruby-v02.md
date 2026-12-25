# Ruby — suite de finalisation v02

**in_progress**. Périmètre intégral conservé ; aucune demande d’acceptation finale.

Départ de zéro ; Ruby 3.4 : objets/expressions/contrôle/méthodes/arguments, tableaux/Hash/Enumerable/blocs/Proc/lambda, classes/modules/mixins/lookup/visibilité, exceptions/ressources/texte/encodages/JSON, bibliothèque standard (temps/fichiers/CLI), tests Minitest 5.25.4, concurrence Thread/Fiber et garanties de l’implémentation, gems/Bundler/coûts/livraison et gestionnaire de dépenses. Les extensions Ractor et bibliothèques supplémentaires demandent leur état/version et leurs propres sources.

Reçu intégrateur lu et lié : `evidence/course-finish-20261207/integration/first-integrated-20261207T121909757001Z/verification.json`, SHA `d4f5480236d0d53af43d8bd5719abfdea286c61c4167dce55292fe8020ee1c94`. Les 14 leçons initiales du lot sont intégrées ; l’ancien export auteur reste conservé.

Les nouvelles propositions v02 restent hors app/lib. Leurs prérequis, corps sources lus, exemples et exercices sont dans `proposals/v02/lessons.v02.json`.

Ajouts de ce cours :

- `ruby-library-mixin-lookup` — Suivre une méthode dans les ancêtres et sa visibilité. Après `ruby-pro-5-1`. Exemple exact exécuté : oui. Full exercise branches still need review.
- `ruby-library-encoding-boundary` — Distinguer étiquette d’encodage et conversion des octets. Après `ruby-pro-7-1`. Exemple exact exécuté : oui. Full exercise branches still need review.
- `ruby-library-injected-time` — Tester une échéance avec une horloge reçue en argument. Après `ruby-library-mixin-lookup`. Exemple exact exécuté : oui. Full exercise branches still need review.

Les essais d’exemples ne valident pas les variantes autonomes ni les projets complets. Les états practiced/verified restent ouverts. Les reçus de succès sont réutilisés seulement après comparaison du SHA UTF-8 de chaque extrait et du fichier testé.

Lacunes du périmètre initial conservées :

- Manuel local master consulté ; distinguer les sections valables en 3.4 et acquérir les corps stables nécessaires avant figer la couverture.
- Compléter mixins/lookup/visibilité, encodages avancés, temps/CLI, coûts et limites Thread/Fiber/Ractor selon Ruby 3.4.
- Gem/CLI et verrou Bundler du projet doivent être finalisés et éprouvés sans dépendance globale implicite.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.
- Versioned complete library lessons authored outside app/lib; integration, autonomous exercise branches and full review remain.

Matrice actuelle : `evidence/course-finish-20261207/languages/courses/ruby.json`.
Photographie antérieure : `evidence/course-finish-20261207/languages/checkpoints-v02/20261207T191638351244Z/ruby-before.json`.
