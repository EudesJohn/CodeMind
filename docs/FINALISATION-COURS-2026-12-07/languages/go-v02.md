# Go — suite de finalisation v02

**in_progress**. Périmètre intégral conservé ; aucune demande d’acceptation finale.

Départ de zéro ; contrat Go 1.22+, version exacte consignée : types/contrôle/fonctions, erreurs/panic/recover, slices/maps/pointeurs/structs/interfaces/génériques, packages/modules, bibliothèque standard (texte/UTF-8/temps/fichiers/JSON/HTTP), goroutines/canaux/context/mutex/modèle mémoire, tests/fuzzing/race/benchmarks, persistance/arrêt du service et projet de suivi de tâches.

Reçu intégrateur lu et lié : `evidence/course-finish-20261207/integration/first-integrated-20261207T121909757001Z/verification.json`, SHA `d4f5480236d0d53af43d8bd5719abfdea286c61c4167dce55292fe8020ee1c94`. Les 14 leçons initiales du lot sont intégrées ; l’ancien export auteur reste conservé.

Les nouvelles propositions v02 restent hors app/lib. Leurs prérequis, corps sources lus, exemples et exercices sont dans `proposals/v02/lessons.v02.json`.

Ajouts de ce cours :

- `go-library-utf8-runes` — Valider UTF-8 avant de compter les points de code. Après `go-pro-3-1`. Exemple exact exécuté : oui. Full exercise branches still need review.
- `go-library-time-clock` — Lire un instant et injecter l’heure des essais. Après `go-library-utf8-runes`. Exemple exact exécuté : oui. Full exercise branches still need review.
- `go-library-panic-boundary` — Comprendre le déroulement de panic, defer et recover. Après `go-pro-5-1`. Exemple exact exécuté : oui. Full exercise branches still need review.

Les essais d’exemples ne valident pas les variantes autonomes ni les projets complets. Les états practiced/verified restent ouverts. Les reçus de succès sont réutilisés seulement après comparaison du SHA UTF-8 de chaque extrait et du fichier testé.

Lacunes du périmètre initial conservées :

- Détecteur de courses et outil C compatible non exécutés ; conserver go test -race et son contexte exact.
- Compléter et exercer UTF-8/runes, temps/horloge, panic/recover, mémoire Go et bibliothèque de fichiers avec sources précises.
- Service de référence en mémoire : dépôt persistant, configuration/serveur réel, santé et arrêt borné à terminer.
- Fuzzing borné et mesures représentatives non exécutés dans cette remise.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.
- Versioned complete library lessons authored outside app/lib; integration, autonomous exercise branches and full review remain.

Matrice actuelle : `evidence/course-finish-20261207/languages/courses/go.json`.
Photographie antérieure : `evidence/course-finish-20261207/languages/checkpoints-v02/20261207T191638351244Z/go-before.json`.
