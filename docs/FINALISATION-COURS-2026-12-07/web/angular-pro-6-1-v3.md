# Angular `angular-pro-6-1` - correction de contenu v3

Le corps, l’exemple et la section du module HTTP correspondent maintenant exactement aux champs `newBody`, `newExample` et `newSection` de `review-corrections-v3.json`. Le contrôle Dart ciblé confirme les quatre champs. La mise en forme Dart retourne exit 0 sans changement supplémentaire.

## Séquence encore bloquée

Le contrôle charge le cours Angular généré : `angular-pro-6-1` est à l’index 68, et les trois IDs prérequis sont absents du cours :

- `angular-deep-v3-subject-pipe-distinct`
- `angular-deep-v3-debounce-silence`
- `angular-deep-v3-switchmap-inner-error`

Le modèle `ProfessionalModule` de `professional_web.dart` n’offre aucun point d’insertion d’objets Lesson ni de déclaration de prérequis. Leur insertion et leur ordre sont gérés par des fichiers de registry/complétion hors de la réservation d’auteur et explicitement exclus de cette tâche. Ils n’ont pas été modifiés. Le contrôle ciblé retourne exit 2 pour signaler ce blocage après réussite des vérifications de contenu.

Aucun test Flutter, commande pub, Gradle, build, installation ou runtime Angular/RxJS n’a été exécuté. Aucun statut `ready` ou `completed` n’est déclaré.

## Preuves

Voir `evidence/course-finish-20261207/web/authoring/angular-pro-6-1-20261208/receipt.json`, `matrix-angular-v3-authoring.json`, `professional_web.before.dart` et `professional_web.diff`.
