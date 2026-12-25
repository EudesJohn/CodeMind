# Point de coordination et d’avancement — 8 décembre 2026

## État vérifié des 56 cours

Les matrices du vérificateur ont été relues et comptées depuis `evidence/course-finish-20261207/verification/courses/` :

| État | Nombre |
| --- | ---: |
| En travail | 44 |
| À examiner | 12 |
| Terminé et accepté | 0 |
| Décision indépendante en attente | 56 |

Les 56 matrices ont `finalSourceHashes` nul et leur décision est `pending`. Aucun cours ne peut donc être annoncé comme achevé. Les 12 cours dont la revue substantielle n’a pas commencé sont Arduino, Assembly, C, C++, Chemistry, Cybersecurity, JavaScript, Physics, PLC Programming, Rust, Solidity et Verilog.

La livraison Android `0.10.0+13` reste un état historique réussi. Elle ne contient pas les travaux de cours ultérieurs et ne constitue pas une acceptation pédagogique.

## Coordination et réservations

La coordination des contenus a été reprise par `ses_da8ddde6bffetWqgN2Cz4FbCw5`, à la demande de l’utilisateur. L’ancien coordinateur `ses_2d1a4fde383e43aa978fc3c18d0cf0e4` avait terminé sa session avec `outcome: succeeded` et n’était plus actif. Le transfert conserve les huit lots, leurs fichiers et le vérificateur indépendant. La copie des affectations antérieures et les empreintes sont dans `evidence/course-finish-20261207/coordination-20261208/coordinator-adoption.json`.

Le lot Web a été transféré à `ses_da8c81a5fffe44sp7L0764J2p9` après vérification du gel écrit par l’ancien auteur, de son arrêt et des quatre SHA de production. Le nouveau propriétaire reçoit seulement les corrections du module Angular `angular-pro-6-1` dans son fichier réservé. Le coordinateur conserve les fichiers d’intégration partagés. Le reçu de transfert est `evidence/course-finish-20261207/coordination-20261208/web-author-freeze-verification.json`.

Les sessions d’audit restent en lecture seule sur la production. Aucune compilation Flutter/Gradle n’est lancée avant le gel global des lots.

## Travail et vérifications de cette reprise

- Un audit indépendant en lecture seule a recensé les lacunes de cours. Il n’a modifié aucun fichier de production.
- Pour le paquet Web v3, le vérificateur avait relevé 15 entrées d’intégration pour 9 leçons, les trois identifiants Angular étant répétés trois fois. Une copie de coordination garde la première occurrence de chaque ID dans le même ordre que le paquet figé : `evidence/course-finish-20261207/integration/web-v3-deduplicated/integration-v3.json`.
- Le contrôle indépendant de cette copie confirme les 9 IDs attendus, les métadonnées des leçons, les 24 empreintes des artefacts figés et les 4 empreintes de production du gel auteur. Reçu : `evidence/course-finish-20261207/coordination-20261208/web-v3-dedup-independent-review.json`.
- Les contrôles antérieurs de chargement des neuf objets et de la fixture HTML sont réutilisés sans relance. Le serveur de réception HTML avait trois scénarios réussis et s’était fermé proprement.
- Des sources officielles actuelles Angular et RxJS ont été recherchées. Elles appuient les explications prévues pour `Observable`, `Subject`, `pipe`, `distinctUntilChanged`, `debounceTime`, `switchMap`, `catchError`, les abonnements et `HttpClient`. Elles ne fournissent pas une preuve d’exécution : Angular/RxJS n’a pas été compilé ni exécuté.

## Lacunes prioritaires encore ouvertes

1. Le manifeste Web v3 corrigé est encore une copie d’intégration ; les leçons ne sont pas raccordées aux parcours applicatifs.
2. Le parcours Angular/RxJS et les exemples de la v3 restent sans preuve d’exécution.
3. Vue conserve des objectifs et projets non exécutés, et des sections de manuel non lues.
4. Tailwind CSS conserve une chaîne Tailwind 4 non compilée et des sections documentaires manquantes.
5. Node.js a des résultats sous Node 26.13.1, mais pas encore les vérifications ciblées correspondant à l’édition Node 24 annoncée.
6. PySpark conserve des objectifs streaming/checkpoint et exploitation sans pratique ni vérification enregistrées.
7. Kubernetes conserve des exercices et projets de cluster non exécutés ; la présence de manifestes ne prouve pas leur fonctionnement.
8. Dart conserve des pratiques non exécutées ; le SDK local 3.10.3 ne satisfait pas le minimum Dart 3.11 de `package:test` 1.32.0.
9. Les 12 matrices `not_started` citées plus haut restent à examiner.

Ces constats n’annulent pas les contrôles ciblés déjà réussis ; ils en gardent la portée exacte. Les limites d’environnement restent ouvertes et aucun échec de programme n’est converti en réussite.

## Prochaines étapes

1. Revoir les remises de l’audit, de la recherche documentaire et de la correction Web v3, avec leurs SHA et réservations.
2. Raccorder les neuf leçons v3 validées à l’ordre des parcours et aux prérequis, avec conservation de tous les IDs et clés de sauvegarde.
3. Poursuivre les lots non examinés et les lacunes des cours en travail, en gardant séparés lecture, explication, pratique, exécution et revue indépendante.
4. Après stabilisation des propriétaires, produire un export global et des SHA finaux, puis transmettre chaque cours au vérificateur. Aucun cours ne passe à `completed` sans décision indépendante liée à la version finale.
5. Ne transmettre le gel au responsable Android qu’après stabilisation de tous les lots ; la compilation reste centralisée et viendra après ce gel.
