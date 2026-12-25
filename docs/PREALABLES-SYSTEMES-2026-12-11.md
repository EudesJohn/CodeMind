# Préalables systèmes — trois modules existants enrichis

Trois remplacements exacts sont prêts en [staging natif](../evidence/course-completion-20261211/languages-systems-native-prerequisites/README.md), pour l’intégrateur exclusif `ses_d9c60bf6dffe8eQjD1IG71a6v2`. Ils concernent uniquement les blocs C9, C++7 et Rust5 de `app/lib/data/curricula/professional_systems.dart`. Aucun fichier applicatif ni API partagée n’a été modifié par l’auteur. Les trois titres, positions et trente activités existantes sont conservés ; aucun nouvel ID n’est créé.

| Bloc réservé | Lacune traitée dans les vrais textes du cours | Programme livré |
| --- | --- | --- |
| `cpp-pro-7-1` et ses activités existantes | Lambda, syntaxe de capture, prédicat, pipe d’adaptateur, paresse, durée de vie et matérialisation avant tri | C++20 ranges, vide/tout refusé/mixte, assertions de résultat, capture par copie et observation de première évaluation |
| `rust-pro-5-1` et ses activités existantes | Closure, capture empruntée, `&i32` après `copied` et `&&i32` sans lui, paresse et consommateur | Rust stable, vide/tout refusé/mixte, résultat possédé, source intacte et compteur de parcours |
| `c-pro-9-1` et ses activités existantes | Création/jonction POSIX, types pthread, mutex et section critique de la décision, erreurs directes, durée de vie et nettoyage | C17 sur Linux, deux travailleurs, trois unités initiales, exactement un retrait de deux et stock final un |

Les textes originaux sont dans [modules.json](../evidence/course-completion-20261211/languages-systems-native-prerequisites/modules.json) et `lessons/`. Chaque bloc contient le programme complet en exemple, ses préalables locaux, sept ou huit sections, trois questions et une construction autonome. Les explications précèdent l’utilisation du filtre ou du protocole de threads dans le principe du module, sans supposer les notions qui n’apparaissaient que plus tard dans le parcours.

## Remplacement réservé et préimages

[replacement.json](../evidence/course-completion-20261211/languages-systems-native-prerequisites/replacement.json) donne les chemins et SHA exacts des trois blocs de remplacement, leurs programmes et les trente IDs conservés. Les fichiers à insérer sont des expressions `ProfessionalModule` complètes et indentées : [C9](../evidence/course-completion-20261211/languages-systems-native-prerequisites/replacements/c-pro-9.dart), [C++7](../evidence/course-completion-20261211/languages-systems-native-prerequisites/replacements/cpp-pro-7.dart) et [Rust5](../evidence/course-completion-20261211/languages-systems-native-prerequisites/replacements/rust-pro-5.dart).

Les anciens blocs sont conservés dans `preimages/` avec [leur reçu](../evidence/course-completion-20261211/languages-systems-native-prerequisites/preimages.json). SHA-256 des préimages :

```text
C9     6d6b8b568e67d8bbaa591aa150195e1db32c7df001d821dbe6fd6c3b3be76920
C++7   341b4a2410ca6ce190787723b4f8396a7b62280fbdf19801071892a37d0badbd
Rust5  065e2c51104bcd93f178fb927a0e68752a2cb76cf20634a45df16c74a3241ea5
```

Le parent remplace chaque préimage exacte une seule fois après contrôle de SHA. Le SHA global du fichier lu au moment de la capture reste un contexte ; il ne permet pas d’écraser les modifications d’autres auteurs sur des blocs différents. La revue séparée et les contrôles réels de l’application appartiennent au parent.

## Exécutions réelles, mutant et restrictions

Les programmes sont dans [programs/](../evidence/course-completion-20261211/languages-systems-native-prerequisites/programs/). Les requêtes et réponses complètes sont conservées sous `runs/`, avec les versions, options et SHA des sources envoyées. Le [manifest](../evidence/course-completion-20261211/languages-systems-native-prerequisites/manifest.json) choisit les cinq reçus finaux ; [verification.json](../evidence/course-completion-20261211/languages-systems-native-prerequisites/verification.json) vérifie l’extraction des exemples et leur rattachement exact à ces preuves.

- **C++20**, Compiler Explorer officiel, GCC 15.2 x86-64, `-std=c++20 -Wall -Wextra -Wpedantic -Wconversion -Werror` : compilation et exécution 0, cas attendus confirmés. Le mutant séparé `>` → `>=` a compilé puis échoué sur l’assertion d’égalité au seuil, code 134/SIGABRT dans ce bac.
- **Rust**, Playground officiel, Rust 1.100.1 stable, édition 2021, debug : compilation puis exécution réussies, code 0, assertions de vide/refus/mixte et paresse terminées. Versions identiques avant/après. L’API ne transmet pas librement `-D warnings` ; le source contient `#![deny(warnings)]`, et aucun avertissement n’a été observé.
- **C17 pthreads**, Compiler Explorer officiel, GCC 15.2 x86-64, `-std=c17 -Wall -Wextra -Wpedantic -Wconversion -Werror -pthread`, Linux `7.0.0-1021-aws` : vraie création et jonction de deux travailleurs, code 0 et `remaining=1 withdrawn=2 accepted=1 created=2 joined=2`.
- **Création partielle C**, même programme final avec `--fail-create-second` : un vrai travailleur créé et rejoint ; refus simulé avant toute seconde création, code 1 attendu et `created=1 joined=1`. Ce n’est pas un épuisement réel du système ni un modèle remplaçant toutes les fonctions pthread.

La revue d’auteur a ajusté les assertions du programme C pour respecter aussi une première création réellement refusée ; les deux modes C ont été exécutés sur cette version finale. Les deux reçus C antérieurs restent historiques et ne servent pas de preuve pour les octets actuels. C++ et Rust n’ont pas été rejoués après leurs essais, leurs octets restant identiques. Aucun binaire natif n’a été exécuté sur Windows, aucun compilateur bloqué n’a été relancé, aucun gist, secret ou shortlink n’a été publié.

Le module C explique pourquoi `lock` peut bloquer, pourquoi une course de données est indéfinie et comment un interblocage diffère d’une simple attente. Toute lecture parent des résultats partagés suit les jonctions. Une erreur `unlock` ou `join` choisit l’arrêt du processus avec 70 ; aucun nettoyage sûr n’est promis dans ces branches. Les erreurs réelles de mutex/jonction, tous les ordonnancements, les sanitizers et performances ne sont pas testés. Cet atelier couvre une notion manquante et ne prétend pas livrer un service complet ou accepter tout le cours.

## Commandes et contrôle sans rejeu

Les commandes natives complètes, exécutables nommés et résultats attendus sont dans les modules et le README : C++20 `-o ranges-filter`, Rust `--edition=2021 -D warnings ... -o iterator-filter`, C17 `-pthread ... -o stock-threads`. Les assertions C et C++ restent actives, sans `NDEBUG`. Le cas C injecté rend 1 attendu ; le mutant C++ est un test négatif séparé.

Pour contrôler le gel existant sans réseau, compilateur, écriture ou rejeu, depuis la racine du staging :

```sh
python tools/verify_delivery.py
```

Le vérificateur est en lecture seule sans `--seal`. Le parent reçoit aussi les outils de génération et les reçus complets. Ne rejouer les compilations que si une modification de code ou un besoin de cible le justifie.

## Sources consultées et gel publication

Neuf documents officiels ont été réellement consultés : brouillon WG21 N4861 pour les lambdas et ranges C++20 ; Rust Book 13.1/13.2 et `Iterator` de std 1.100.1 ; pages Linux `pthread_create`/`pthread_join` ; spécifications POSIX.1-2024 pour lock/unlock et init/destroy. [Le reçu des lectures](../evidence/course-completion-20261211/languages-systems-native-prerequisites/sources/consulted.json) conserve neuf réponses HTTP 200, leurs SHA et dix-neuf courts passages retrouvés. Les textes et programmes sont originaux ; aucune copie intégrale de manuel n’est distribuée.

Le lot publication corrigé `PUB-REVIEW-01` reste au gel favorable indépendamment relu : manifest `3db01a96cf3ae914b05e78aede8305523603721a7ce1a2e398956695b5a46824`, candidat `14c3cb8df8ea586f22f3e2eaf6bdfe9b426ecb0104d113ace60f1dfea4a112e8`, CLI `f6c86ff5acecb6b0755eb649a4507e9042bc91486e52a02c7b31025f5b149693`. Aucun rejeu de publication n’a eu lieu ; sa revue favorable ne vaut pas intégration ou acceptation des cours entiers.
