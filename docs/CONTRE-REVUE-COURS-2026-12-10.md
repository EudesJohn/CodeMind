# Contre-revue bornée des procédures backend — 10 décembre 2026

**Avis favorable au sous-lot exact inspecté. CP-PROJ-002 est fermé pour les tâches Node/Django affichées et les procédures du ZIP candidat.** Aucun correctif bloquant n’est relevé. Le contrôle indépendant du 10 décembre à **20:02:10 UTC** termine avec **84 vérifications réussies, zéro échec**, sans relancer les programmes des projets.

Le [verdict avec empreintes](../evidence/course-completion-20261210/review/backend-procedure-verdict.json) et le [vérificateur en lecture seule](../evidence/course-completion-20261210/review/verify_backend_review.py) permettent de contrôler cette conclusion. Le script ne lance aucun test Node/Django, ne télécharge aucun SDK et n’exécute ni Flutter, pub ni Gradle.

## Octets approuvés et périmètre du changement

| Artefact | SHA-256 |
| --- | --- |
| `app/lib/data/completions/acceleration_web_backend.dart`, final après correction du format | `12e4cc5c08f0bd086d12e4c042641a08c24bb0edd2d66ffd8f17d1e838b959f4` |
| Copie avant modification, `backend-procedure/acceleration_web_backend.before.dart` | `45074d4b7fa8cbc4551abd4ed8a4c68f132623dc0796f7b72fa27246d56b8553` |
| ZIP candidat `backend-procedure/candidate/cours-20261209-web-backend.zip`, **88 562 octets** | `f9231b2cc1f2074b15a59c695c6b16d52c243e2c6d2071d0821e481db7167dec` |
| ZIP v8 distribué au moment de la revue, **89 135 octets** | `b84cca000a497dd92223f14ef402b46b88e17e83cdedf9efca28db2c25f63b31` |

La comparaison du [source final](../app/lib/data/completions/acceleration_web_backend.dart) avec sa copie avant modification trouve exactement quatre valeurs modifiées : `body`, `task` et `independentPractice` de `nodejs-accel-private-stream-revision`, puis `task` de `django-accel-owner-cancel-outbox`. Les quatre IDs, leur ordre et leurs 26 arguments de constructeur restent présents. Après masquage de ces seules affectations, tous les autres octets du fichier sont identiques, y compris les contenus PHP et ASP.NET. Les autres objectifs, quiz, exemples et variantes autonomes sont conservés.

Le premier contrôle de format, code **1**, n’est pas une réussite. Le présent avis se lie au SHA final recalculé après la correction d’indentation et de fins de ligne. Le nouveau résultat du contrôle central de format reste distinct de cette contre-revue.

## CP-PROJ-002 : procédures utilisables depuis l’extraction

La tâche Node indique le dossier extrait complet, demande `node --version` puis `node demo.mjs`, et renvoie au guide racine pour choisir un `BACKEND_NODE_OUTPUT` neuf avant `node --test service.test.mjs`. Le [README candidat Node](../evidence/course-completion-20261210/backend-procedure/node-import.README.md) donne directement les commandes PowerShell, renouvelle le chemin à chaque lancement et rappelle la conservation des états. Le code de démonstration choisit lui-même un nouveau dossier, utilise un secret aléatoire, ferme le serveur en `finally` et annonce le chemin de sa base.

La tâche Django indique le dossier extrait et `python -B manage.py test bookings --noinput --verbosity 2`. Le [README candidat Django](../evidence/course-completion-20261210/backend-procedure/django-cancellation.README.md) explique l’interpréteur et les variables puis choisit un secret et des chemins neufs pour **la pratique, la base de test et les instantanés**. Les contrôles de migration et de configuration précèdent les tests. La pratique manuelle reste séparée, avec `migrate` puis `shell` et les créations du `setUp` fourni.

Ces deux tâches et ces deux README ne demandent plus le `run_proofs.py` absent. Sa mention historique reste dans des rapports anciens et dans l’explication du `LIRE-MOI.md` racine, qui fournit précisément la procédure autonome de remplacement. Aucun script du poste auteur ni chemin privé d’interpréteur n’est requis par les nouvelles consignes. Les dépendances Node/Django préinstallées restent explicitement requises ; une extraction ne les installe pas.

Les contrats essentiels restent présents : refus du tiers, UTF-8/CRLF, limites et publication conditionnelle Node, échec tardif sans publication, frontière avant/après commit et arrêt ; annulation propriétaire unique, CSRF distinct du droit, stock/outbox atomiques, verrou SQLite et reprise d’un reçu SQL Django. La nouvelle preuve Node 24 retire seulement le manque effectivement résolu pour ce projet précis ; les autres objectifs du parcours ne sont pas déclarés achevés.

Le [manifeste d’overlay](../evidence/course-completion-20261210/backend-procedure/manifest-overlay.json) cible uniquement les deux README. Le [script d’assemblage](../evidence/course-completion-20261210/assemble_package.py) vérifie le ZIP v8 et son inventaire, produit un candidat neuf hors des assets, régénère `CONTENU.json`, contrôle CRC/entrées/contenus puis vérifie que le ZIP source n’a pas changé. La vérification indépendante confirme **40 entrées, aucun ajout ni retrait**, exactement les deux README et `CONTENU.json` modifiés, et **39 liaisons taille/SHA conformes**. Les sources exécutables et le guide racine sont identiques à v8. Les deux README intégrés correspondent exactement aux candidats relus.

## Node 24 : liaison des résultats existants au projet distribué

Le [reçu Node du 10 décembre](../evidence/course-completion-20261210/node24/run-20261210T194606644935Z/receipt.json) a le SHA `f6d24e2141b32d4cb067f2efacb5e469eabc2b1c47d1f27bf635bb4a8e268f3e`. Les commandes détaillées et leurs fichiers JSON concordent ; leurs codes valent zéro.

Le contrôle utilise les artefacts déjà conservés, sans téléchargement. Le ZIP portable provenant de `https://nodejs.org/dist/v24.24.0/` a le SHA `97cde0e6f2bfc44422cdb37ea507ca06f257b8bd70852ee532d44684e46561fc`, identique à sa ligne dans `SHASUMS256.txt`. L’empreinte du fichier de sommes est `b32739fdcdf461db1b6a446350f9fbc8fe147e65bc38976015c6553181de21cb`. Le binaire conservé est identique à l’entrée `node.exe` de cette archive et possède le SHA `48d1892809ac34d21aed7b21b3fbf6d6a4273b34a6637215e02f2d8fcefcb38e`. Licence, version **24.24.0** et empreinte du script de campagne concordent aussi.

`service.mjs`, `service.test.mjs` et `demo.mjs` sont identiques entre v8, le candidat, les sources auteurs et la copie exécutée. L’exemple de publication de la leçon est inchangé et ses instructions exécutables correspondent exactement au fragment de `importItems` testé ; seuls ses commentaires pédagogiques diffèrent de ceux du projet.

Les sept résultats TAP sont tous `ok`, sans échec, annulation ni test ignoré : décodage Unicode/limite/vide ; refus tardifs ; découpes CRLF ; limites du corps et du nombre d’objets ; révision/annulation ; vrai HTTP local ; arrêt d’une requête incomplète et réouverture de base. Le fichier de frontières contient bien les **259 découpes acceptées à 256 octets** et les **260 refusées à 257**, soit **519 observations**, avec les positions attendues. Le test du CR isolé à EOF est un contrôle additionnel du même test, hors de ces 519 lignes.

Les états HTTP donnent 404/200/412/400 dans les cas enregistrés ; Bob reste à la révision zéro. La frontière de commit conserve l’état publié après l’annulation tardive. L’arrêt observé dure environ **220,8 ms**, ferme l’écoute et retrouve révision zéro et liste vide. La démonstration rend **200**, révision **1**, objet `bois`. Ces valeurs décrivent cette campagne et ses scénarios ; elles ne constituent ni borne universelle d’arrêt, ni mesure de débit, ni preuve de tout Node 24 ou du cours Node entier.

## Django : sept résultats et quatorze instantanés vérifiés

Le [reçu autonome du candidat](../evidence/course-completion-20261210/backend-procedure/django-run-20261210T195345930655Z/receipt.json) a le SHA `2f137d3841f0087bfe9dab43bf8adbc2e9f12855a8003ffe5bb5840be92bda2b`. Il lie le ZIP `f9231b2c…` aux **13 fichiers du projet** ; tous correspondent encore aux octets du candidat et de l’extraction exécutée. Les versions consignées sont **Python 3.12.15, Django 5.2.20 et SQLite 3.53.1**.

Versions, cohérence des migrations, `manage.py check` et suite terminent avec le code zéro. Les sorties indiquent « No changes detected », aucun problème système et sept tests réussis :

| Test enregistré | État final observé |
| --- | --- |
| Anonyme / CSRF absent / méthode refusée | Réservation active, stock 0, aucune tâche ni reçu. |
| Verrou réel puis reprise | Annulation, stock 2, une tâche non traitée. Le code exact teste d’abord 503 puis le succès après libération. |
| Panne entre stock et outbox puis reprise | Annulation, stock 2, une tâche après la reprise. Le test exact vérifie aussi le rollback intermédiaire. |
| Annulation normale et rejeu | Stock 2, une seule tâche, aucun reçu. |
| Tiers avec CSRF valide | Réservation d’origine active et stock 0 ; une seconde réservation de Bob est créée par la fixture pour obtenir son jeton. |
| Échec de reçu puis reprise | Une tâche `done=true` et un seul reçu SQL local. |
| Deux connexions | Un seul changement et un rejeu dans cette campagne ; stock 2, une tâche. |

Les **14 fichiers** sont exactement les paires `setUp` / fin des sept tests et leurs SHA correspondent tous au reçu. Ce ne sont pas quatorze captures de chaque branche intermédiaire : ces garanties supplémentaires sont portées par les assertions des tests exacts dont les résultats passent. La suppression de `test.sqlite3` est annoncée dans la sortie et vérifiée sur les artefacts. Secret et chemins neufs sont construits explicitement par le vérificateur de campagne et par les commandes documentées.

Le client Django traverse les vues et middlewares ; aucun serveur réseau ni navigateur n’est démarré. La concurrence porte sur SQLite fichier et ne valide pas les verrous PostgreSQL/MySQL. Outbox démontre un reçu SQL local, sans livraison distante.

## Suites séparées et limites

Cet avis autorise une conclusion sur les **octets sources et le ZIP candidat ci-dessus**, pas sur une publication encore absente au moment de la vérification. Le remplacement de l’asset, la préservation de v8, la conservation du project ID, les nouveaux SHA/taille de l’index et l’ajout des quatre associations historiques doivent être liés aux fichiers effectivement publiés lors du contrôle d’intégration.

Les quatre arguments `ProfessionalModule.assignment` de `professional_web.dart` sont encore chez leur auteur au moment de cette remise. Leur texte, leurs renvois aux leçons finales et l’ordre des préalables nécessitent **un addendum distinct**, sans retarder le verdict de CP-PROJ-002. Aucune attente active ni interrogation répétée de leur remise n’a été effectuée.

L’audit demeure en lecture seule sur la production. Il ne prononce aucune acceptation des **56 cours**, aucun gel global et aucun verdict Flutter/Android/export Web. PHP et ASP.NET, l’authentification de production, les autres moteurs SQL, les frameworks et l’autonomie d’une production d’apprenant restent hors du périmètre vérifié ici.

## Addendum backend — quatre consignes et raccord publié

**Avis favorable au 10 décembre à 20:34:32 UTC : aucun défaut bloquant de formulation ni de raccord relevé sur ce sous-lot.** Le [verdict de cet addendum](../evidence/course-completion-20261210/review/backend-assignments-published.json) et son [vérificateur indépendant](../evidence/course-completion-20261210/review/verify_backend_addendum.py) conservent **129 contrôles réussis**, code zéro, sans nouvelle exécution des projets. Cet addendum clôt l’attente des quatre consignes et du raccord réel exprimée plus haut ; il ne remplace pas les preuves historiques du premier avis.

Le SHA final de [professional_web.dart](../app/lib/data/curricula/professional_web.dart) est `609c995b0c60fdc42145e8ef44d964ca9a365b08f1fdce8ae9fe0730dc187727`. La reconstruction depuis le snapshot et les quatre ajouts retrouve exactement le fichier courant : aucun octet hors des quatre arguments `ProfessionalModule.assignment` ne diffère. Les 28 artefacts du manifeste auteur ont été rehashés. Le reçu Dart, son stdout et le snapshot de catalogue concordent : **7 247 contrôles consignés** ; la comparaison indépendante retrouve les quatre programmes publics attendus et leurs **40 activités dérivées**, sans changement d’ID ou d’ordre.

Chaque consigne conserve son exercice initial, puis renvoie explicitement à la leçon de projet finale après les préalables locaux. Dans l’export vérifié, les projets se trouvent après le module 10 et tous les modules nommés : PHP position 117 après son module historique position 74 ; Node 111 après 36 ; Django 125 après 94 ; ASP.NET 107 après 76 (positions à partir de zéro). L’accès au ZIP depuis ces modules ne rend pas obligatoire un mécanisme avancé avant son explication.

| Consigne | Conclusion pédagogique bornée |
| --- | --- |
| PHP, `php-pro-6-1` | Quantités 1 et 8 **avec stock adapté**, zéro et stock insuffisant, rejeu, CSRF, propriétaire, rollback et dernière place sont distingués. Le stock initial de `contract.php` vaut 2 ; le cas quantité 8 demande donc une variante autonome. Aucun résultat PHP déjà passé ni stock illimité n’est revendiqué. La transaction commande/lignes initiale reste exigée. |
| Node, `nodejs-pro-3-1` | L’import NDJSON borné en mémoire complète l’import de gros fichiers et son nettoyage, qui demeurent demandés. Les limites, sorties neuves, permissions, révision, annulation et arrêt correspondent au projet examiné. |
| Django, `django-pro-7-1` | Les deux réservations simultanées initiales restent demandées. Le complément d’annulation conserve droits et CSRF séparés, rollback stock/outbox et reprise d’un reçu SQL local. SQLite ne prouve pas `SELECT FOR UPDATE` ni une notification distante. |
| ASP.NET, `aspnet-core-pro-7-1` | Le dépôt mémoire et `--contract` sont séparés du pipeline HTTP et des travaux persistants. Le refus d’une révision négative est une vérification supplémentaire à construire : le code la traite, mais le programme `--contract` fourni ne la teste pas. EF Core et migrations restent à réaliser, sans preuve inventée. |

Le contrôle central [du 10 décembre à 20:04 UTC](../evidence/course-completion-20261210/prepublication-check/catalogue-check.json) consigne **33 192 contrôles**, 6 795 IDs et 6 548 IDs historiques préservés. Les valeurs backend de son export sont égales à celles de l’export auteur relu. Des travaux natifs et données/mobile ont modifié d’autres entrées depuis : ce contrôle est un état de prépublication, pas le contrôle global final actuel. Le présent avis réutilise ses seules données pertinentes au backend.

Le **raccord publié** est maintenant vérifié : l’asset backend est identique au candidat `f9231b2c…` de **88 562 octets**, CRC et 39 liaisons de contenu conformes. Le ZIP v8 `b84cca00…` de **89 135 octets** est conservé dans [la sauvegarde de publication](../evidence/course-completion-20261210/publication/20261210T202701260517Z/cours-20261209-web-backend.before.zip). Le reçu de publication conserve aussi l’empreinte exacte du premier avis indépendant.

L’[index distribué](../app/assets/projects/index.json), SHA `b189190a75cf13ff7779bb7902fbc970510e650a2adad83354cf1870fbf1fad0`, garde le project ID, le titre et le chemin de l’asset. Son entrée backend diffère de l’ancienne uniquement par SHA, taille et ajout des quatre associations `php-pro-6-1`, `nodejs-pro-3-1`, `django-pro-7-1`, `aspnet-core-pro-7-1`. Chacun de ces IDs existe, est unique dans les associations et rejoint le même paquet ; les quatre associations des leçons finales restent présentes. Les douze autres entrées historiques et l’ordre des treize project IDs sont conservés. Le total actuel de l’index est **14 archives et 100 associations** avec l’ajout natif indépendant ; ce comptage ne vaut pas relecture du projet natif.

La lecture de `LessonProjects.forLesson` confirme le lookup par ID et la vérification taille/SHA de l’asset. Aucun clic d’export Flutter, fournisseur Android ou téléchargement Web n’a été exécuté par cette contre-revue. Le verdict reste favorable au contenu et au raccord backend exacts, sans acceptation de cours ni gel global.

## Addendum données/mobile — AUD-01 / AUD-02 / AUD-03

**Avis favorable au 10 décembre à 20:41:21 UTC, sans correction bloquante, sur le dernier texte VM/JavaScript.** Le [rapport indépendant distinct](../evidence/course-completion-20261210/review/data-mobile/REPORT.md) et le [verdict lié aux empreintes](../evidence/course-completion-20261210/review/data-mobile/verdict.json) conservent **355 contrôles réussis**, sans relancer les programmes inchangés. Le sceau relu est `d288dfa536ce8e66da77442e67d5a9a5b49c31a13600242044adcad4fdf5a539`.

Les sources finales sont `professional_data.dart` SHA `7518c633e97ea6214593114d21b26fda74287672a6d6ac5fa73087c559edd49f` et `professional_mobile.dart` SHA `a580948a4a0eb2c1d7f544e926ca3e2de0ba02045eded78af4bfc10255284671`. Hors des six blocs réservés et des deux lignes du helper autorisées, leurs octets restent identiques aux snapshots initiaux.

DimDate est préparée avant les relations avec Nouvelle table, formule nommée, bornes et contrôles ; le module suivant de ratios la réutilise. Le contrôle SQL possède ses préalables, ses fichiers complets, deux modes de lancement et ses données initiales, distincts du PBIX/DAX/Power Query. Les sorties et variantes SQL existantes se lient aux mêmes codes SHA que les sections finalement chargées.

Le parseur Dart reste identique aux **15 cas VM native** conservés. Le texte final explique correctement que `1.0` et `0.0` sont refusés par cette VM, mais acceptés par la version JavaScript compilée testée dans Node. Un test `int` ne garantit pas l’écriture lexicale du JSON sur toutes les cibles. Les preuves VM et dart2js/Node sont distinctes ; aucune campagne Android ou navigateur n’en est déduite.

Le vrai export final, et non la copie privée de préparation, contient les sections et références attendues dans les **50 activités dérivées**. Le seul raccord du helper est comparé sur **90 modules, 9 cours et 1 077 leçons** : les huit autres cours restent identiques ; seuls `sections` et `documentTopics` de 20 activités Power BI sont transmis. Les **640 contrôles auteurs** correspondent à cet export réel. Son total de **6 796 leçons** inclut l’ajout Rust indépendant ; l’ordre des deux parcours relus reste identique.

AUD-01/AUD-02/AUD-03 sont fermés pour ces corrections locales. **Power BI Desktop/DAX demeure non exécuté**, et aucune acceptation des 56 cours ou validation de production autonome n’est prononcée. Le premier script backend du rapport décrit son état de prépublication ; pour le raccord publié, utiliser le vérificateur de l’addendum backend, qui lit la sauvegarde v8 et les assets actuels.
