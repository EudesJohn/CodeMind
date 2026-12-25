# Lua 5.4 — suite de finalisation v02

**in_progress**. Périmètre intégral conservé ; aucune demande d’acceptation finale.

Départ de zéro ; Lua 5.4 standard : valeurs/portées/environnements/contrôle, fonctions/closures/retours multiples, tables/séquences/itérateurs, métatables/protocoles, texte/motifs/UTF-8, modules, erreurs/ressources/<close>, coroutines/GC, bibliothèque standard et frontières avec l’hôte/API C, tests/mesures/sérialisation validée et moteur de règles. Les API moteur et Luau demandent un autre contrat explicite.

Reçu intégrateur lu et lié : `evidence/course-finish-20261207/integration/first-integrated-20261207T121909757001Z/verification.json`, SHA `d4f5480236d0d53af43d8bd5719abfdea286c61c4167dce55292fe8020ee1c94`. Les 14 leçons initiales du lot sont intégrées ; l’ancien export auteur reste conservé.

Les nouvelles propositions v02 restent hors app/lib. Leurs prérequis, corps sources lus, exemples et exercices sont dans `proposals/v02/lessons.v02.json`.

Ajouts de ce cours :

- `lua-library-utf8-boundary` — Valider UTF-8 avant de parcourir ses points de code. Après `lua-pro-6-1`. Exemple exact exécuté : non. Interpréteur Lua absent des outils connus ; résultats attendus, pas observés.
- `lua-library-weak-cache-lifetime` — Choisir les références qui gardent un objet en vie. Après `lua-pro-9-1`. Exemple exact exécuté : non. Lua 5.4 absent ; collecte de démonstration et sortie encore à confirmer par exécution.
- `lua-library-closure-iterator` — Créer un parcours avec un état privé par itérateur. Après `lua-pro-3-1`. Exemple exact exécuté : non. Interpréteur absent ; corps du for générique lu dans sa section exacte, exécution encore requise.

Les essais d’exemples ne valident pas les variantes autonomes ni les projets complets. Les états practiced/verified restent ouverts. Les reçus de succès sont réutilisés seulement après comparaison du SHA UTF-8 de chaque extrait et du fichier testé.

Lacunes du périmètre initial conservées :

- Aucun interpréteur Lua 5.4 trouvé dans PATH, temp OpenCode et outils connus ; exécuter les sources exactes avec un runtime coordonné, sans prétendre à une simulation.
- Compléter l’atelier API C (pile/protection/userdata/ownership) avec préliminaires C expliqués localement et outils hôte.
- Compléter itérateurs/GC/bibliothèque standard, puis production du moteur de règles et campagne de référence.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Initial 14 lessons and 14 shared corrections integrated; native example scope and remaining tools kept distinct.
- Vérification des consignes autonomes, compléments de bibliothèque, sources manquantes et projets à poursuivre sans réduire le périmètre.
- Versioned complete library lessons authored outside app/lib; integration, autonomous exercise branches and full review remain.

Matrice actuelle : `evidence/course-finish-20261207/languages/courses/lua.json`.
Photographie antérieure : `evidence/course-finish-20261207/languages/checkpoints-v02/20261207T191638351244Z/lua-before.json`.
