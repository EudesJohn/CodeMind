# Rapport complet Code Libre — 7 décembre 2026

Ce rapport rassemble les résultats enregistrés de l'intégration des contenus, de leur contrôle et de la livraison Android **0.10.0+13**. Demandé pendant la campagne `android-final-6`, il est actualisé après sa clôture du **7 décembre 2026 à 09:02:36 UTC** et après l'inspection finale réussie. Sa version intermédiaire est conservée dans `evidence/delivery-0.10/final-docs-relay-6/before-completion/`. Les anciennes campagnes gardent leurs propres résultats.

L'intégration des contenus et les remises des équipes sont terminées et gelées. **L'APK 0.10.0+13 ARM64 est compilé et vérifié : campagne et inspection finale réussies**, code de commande 0, `status: passed`, `stableSources: true`, **4 132 fichiers sources identiques** et zéro différence. À la demande explicite suivante de l'utilisateur, cet APK est **installé sur le Motorola Edge 2024 le 7 décembre à 09:25 UTC** ; la version, l'empreinte installée et le démarrage sont vérifiés séparément. La complétude pédagogique de tous les cours et modules reste non établie.

## 1. Périmètre et responsabilité

- Projet : Code Libre Flutter, `D:\Coddy-Rebuild\app`.
- Version cible : `0.10.0+13` ; identifiant Android `dev.coderebuild.code_libre` ; architecture ARM64.
- Responsable exclusif actif de l'intégration, de la compilation et des rapports : `ses_db0618bb1ffe4up4XDK3gk0NaZ`.
- Revue indépendante finale des reçus et de l'APK : `ses_db0784572ffeQTtpubNzrWnmFM`.
- Coordination du chat à notifier : `ses_c9786778f6df9a5946a6785055459b54`.
- Dernière version installée documentée : **0.10.0+13**, en mise à jour de 0.9.0+12 sur le Motorola Edge 2024. La campagne de compilation initiale reste sans installation ; une nouvelle instruction de l'utilisateur a autorisé l'installation séparée après sa réussite.

Les anciens responsables ont transféré leur autorité. Aucune remise de contenu ou permission supplémentaire n'est attendue. Les sources et preuves présentes sont conservées, y compris les campagnes échouées ou interrompues ; aucun nettoyage global du dépôt n'est effectué.

Preuves : [relais complet](RELAIS-LIVRAISON-FINALE-2026-12-07.md), [suivi de compilation](SUIVI-COMPILATION-2026-12-07.md), [reçu de reprise et d'attente](../evidence/delivery-0.10/relay-event-wait-6.json).

## 2. Catalogue final intégré

| Élément | Quantité établie |
| --- | ---: |
| Cours | 56 |
| Cours avec au moins un manuel local | 56 |
| Manuels locaux distincts | 75 |
| Sections documentaires originales | 261 733 |
| Parties de manuels | 2 141 |
| Premiers pas, inclus dans les étapes guidées | 715 |
| Étapes guidées | 2 048 |
| Activités complémentaires facultatives | 4 500 |
| Activités du registre total | 6 548 |
| Projets sourcés | 64 |
| Identifiants historiques conservés dans leur ordre relatif | 6 489 |

Les **59 nouveaux premiers pas** se répartissent en 16 ajouts de langages principaux, 11 de jeux, 7 de sciences et 25 compléments systèmes dans 14 parcours. Le bilan des fondations est de **294** pour les langages, **230** pour les frameworks et jeux et **191** pour les domaines appliqués.

Les 25 sujets systèmes sont raccordés après les listes existantes des parcours concernés. Les propositions `core` et `games` qui répétaient des ajouts déjà intégrés sont archivées hors du catalogue, avec leurs octets conservés. Les 656 identifiants historiques de fondations sont préservés ; les exceptions de modification de champs PLC/PySpark restent précisément enregistrées.

La progression principale suit `learningLessons`. Les variantes répétitives restent disponibles comme compléments facultatifs, avec conservation des adresses, brouillons, validations et XP historiques.

L'export compilé final est `evidence/course-completion-0.12/final-catalog.json`, lié à **42 sources**. Son SHA-256 est :

```text
1efe881759ffc3ba74f1ef3dfe444df5ad8996abb82a5e886efdfaaab760b0f7
```

Le précontrôle 5 conserve trois commandes terminées avec le code 0 : formatage de douze fichiers, génération/vérification du catalogue et contrôle des identités. Le précontrôle 6 confirme le catalogue inchangé. La revue finale enregistre `passed: true` pour l'identité et le rattachement des preuves ; cette portée reste distincte de la compilation Android et de l'évaluation pédagogique.

Sources : [inventaire des 56 cours](ETAT-COURS-0.11.md), [commandes du catalogue final](../evidence/delivery-0.10/final-preflight-5/commands.json), [revue d'intégration](../evidence/course-completion-0.12/final-integration/review.json).

## 3. Corrections de contenu et de fonctionnement

Les références Unity ont été précisées ; les ancrages Go et Pygame renvoient à des passages utiles. Les commandes TypeScript utilisent le compilateur local via `npx`. Les indications PySpark précisent l'édition 4.0.1 et les dépendances nécessaires. Les références PLC et les sept ajouts scientifiques sont intégrés.

Les préparations de projets expliquent les limites concrètes du ZIP Docker historique, de l'ancien terminal Kubernetes et de l'édition PySpark. Les originaux documentaires et les identifiants de carnets sont conservés. TypeScript DOM, Angular Homes et Arduino Blink disposent de lectures effectivement raccordées ; le sketch Blink est accessible intégralement.

Le lecteur supprime les fragments des URL lors de la sélection des portées, libère les requêtes en échec pour autoriser un nouvel essai et présente les attributions, versions, transformations et restrictions dans « Source et licence ».

Le classificateur Python dirige les exemples utilisant réellement `__file__` vers un fichier exécuté avec CPython sur ordinateur. Les cas de commentaires et de chaînes restent distincts des utilisations effectives. Les moteurs embarqués sont Python standard, JavaScript, TypeScript et SQLite ; HTML/CSS utilisent l'aperçu.

Les nouveaux imports et compléments conservent leur provenance et leur édition : OpenAI Cookbook, SwiftUI, OpenStax, OWASP WSTG v4.2, Excel, Flowbite, GameBook, Unity et autres corpus déjà inventoriés. Les droits et restrictions Unity NC/ND restent attachés aux originaux. Une consultation externe ne devient pas automatiquement un texte embarqué.

Le banc antérieur du lecteur Dart de production a mesuré six projets, soit **242 sections et 206 blocs de code**, avec 16 parties vérifiées par SHA-256. Il prouve la sélection des consignes, sans valider l'exécution des projets.

Source détaillée : [rapport de livraison 0.10](LIVRAISON-0.10.md).

## 4. Défauts PHP et Machine Learning corrigés

Le module PHP `php-pro-8-1` distinguait incorrectement objet et liste JSON. La correction décode en objet, exige `stdClass` et vérifie un champ `quantite` entier strictement positif. Les clés manquantes, null, booléens, décimaux et chaînes numériques sont traités explicitement.

Les preuves PHP 8.5.13 enregistrent la reproduction de **trois anciens faux positifs**, puis **18 cas réussis** et un contrôle syntaxique réussi sur le programme exact. Tous les octets hors du module sont conservés. Le reçu indépendant confirme les empreintes et sorties sans relancer les essais.

Les trois programmes ML exacts ont été exécutés dans l'environnement isolé déjà préparé, avec CPython 3.14.8 et scikit-learn 1.9.1 :

| Programme | Résultat observé |
| --- | --- |
| Ridge | Prévisions `[3.4, 6.6]` |
| LogisticRegression | Classes `['complet', 'places']`, colonne positive 0, probabilités `[0.2376163369848886, 0.7623836630151115]`, décisions `[False, True]` |
| PCA | Huit lignes et trois caractéristiques ; projection `(8, 2)`, axes `(2, 3)`, variances expliquées `[0.9813758362690438, 0.01653416522785716]` |

Deux entrées de dimensions insuffisantes sont réellement refusées par `ValueError`. Les programmes finaux sont liés à leurs SHA-256. Aucune nouvelle installation ML ni nouvelle exécution n'est nécessaire pour réutiliser ces preuves. Aucun score de généralisation, de calibration ou seuil de production n'est déduit des petites données fictives.

Sources : [suivi qualité](SUIVI-QUALITE-COURS-0.12.md), [finalisation et sorties ML](FINALISATION-COURS-0.11.md), [preuve PHP](../evidence/quality-review-0.12/php-object-contract/verification.json), [réception indépendante PHP](../evidence/quality-execution-0.12/php-receipt-check.json).

## 5. Exécutions ciblées terminées

| Lot | Nouveaux contrôles réussis | Résultats antérieurs réutilisés |
| --- | ---: | ---: |
| Python | 16 | 13 |
| JavaScript / TypeScript | 50 | 7 |
| Dart / SQLite | 23 | 0 |
| Total de ce lot | 89 | 20 |

Ces compteurs regroupent des mesures différentes : cas d'entrée, compilations acceptées ou refusées intentionnellement, scénarios Chromium et essais SQL. Les 18 cas PHP et les résultats ML restent des preuves séparées ; ils ne sont pas ajoutés au compteur de 89.

Le rapprochement indépendant contrôle **77 fichiers de preuve** et rattache **18 champs de code sur 15 leçons** à leurs empreintes exécutées. Il confirme l'intégrité et l'identité des extraits, sans attribuer les résultats à tous les autres exemples du même fichier.

La limite Dart est explicite : le SDK local est **3.10.3**, tandis que l'atelier `package:test 1.32.0` exige **Dart >=3.11**. Ses quatre tests ne sont pas déclarés exécutés. Le générateur de flux et son lanceur natif ont leurs vérifications propres. Les 16 cas SQLite utilisent le vrai moteur natif **3.50.4** en mémoire ; ils ne constituent pas des essais SQLite Android ou PostgreSQL.

Sources : [rapport d'exécution ciblée](EXECUTION-CIBLEE-COURS-0.12.md), [rattachement indépendant des preuves](../evidence/quality-review-0.12/execution-handoff-bindings.json).

## 6. Campagnes Android et correctifs de tests

| Campagne ou contrôle | Résultat enregistré | Portée |
| --- | --- | --- |
| `android-final-4` | 25 tests documentaires, 306 tests de manuels, analyse sans anomalie, 1 086 tests Flutter et 400 contrôles Chromium rapportés avant interruption | Anciennes sources ; pas de clôture ni d'APK 0.10 attesté |
| `android-final-5` | Échec : 1 089 tests Flutter réussis, cinq échecs, `artifact: null` | Arrêt avant Gradle |
| `flutter-regressions-2` | 17 tests réussis, code 0 | Trois fichiers de tests corrigés, dont les cinq cas en échec |
| `release-registration-6b` | Code 0, retrait du plugin de développement confirmé | Préparation du registre Android release |
| `final-preflight-6` | `passed: true`, catalogue inchangé | Préparation de la campagne complète |
| `android-final-6` | Code 0, `status: passed`, `stableSources: true` ; 25 tests documentaires, 306 tests de manuels, 1 094 tests Flutter et 400 contrôles Chromium réussis ; Gradle `BUILD SUCCESSFUL` | Campagne complète terminée ; APK 0.10.0+13 produit et inspection finale réussie |

Cette campagne vérifie également **300 cas Python, 300 JavaScript et 300 TypeScript**, avec 100 solutions TypeScript compilées en mode strict, puis **96 cas Python de démarrage**. Les contrôles de fondations sont distingués des exécutions : syntaxe de **86 exemples Python**, de **30 exemples JavaScript** et contrôle de **23 exemples TypeScript**. Les 300 références HTML/CSS/React produisent 400 contrôles Chromium parce que les références React sont aussi vérifiées en mode strict. Aucun échec n'est enregistré.

Les cinq échecs de la campagne 5 concernaient trois fichiers de tests : inventaire appliqué devenu ancien, refus de références externes pourtant consultées et clic Kubernetes tenté avant la fin du défilement. Les corrections conservent les assertions des anciennes activités, bornent les remplacements autorisés et exigent un bouton réellement cliquable.

Le champ `stableSources: false` du résultat échoué de la campagne 5 reste conservé. Il correspond au contrôle final non atteint ; l'inspection séparée retrouve **4 131 fichiers identiques**, zéro différence et `passed: false`, puisque la campagne a échoué. Cette inspection n'est pas transformée en succès Android.

Un défaut de préparation release a également été établi dans le SDK : `--no-pub` saute la régénération des outils de plateforme. Le registre gardait donc `integration_test`, alors que Gradle release l'exclut. Le helper `tools/prepare_android_release.dart` appelle explicitement le générateur du SDK en mode release, avec le contexte de modèles requis. Son essai réel termine avec le code 0 et retire le plugin de développement, sans résolution réseau. Le registre reste inclus dans les empreintes. Cet adaptateur devra être revérifié lors d'une mise à jour du SDK Flutter.

Sources : [résultat campagne 5](../evidence/delivery-0.10/android-final-5/result.json), [inspection campagne 5](../evidence/delivery-0.10/android-final-5/final-inspection.json), [17 régressions](../evidence/delivery-0.10/flutter-regressions-2/tests.log), [préparation release](../evidence/delivery-0.10/release-registration-6b/verification.json), [précontrôle 6](../evidence/delivery-0.10/final-preflight-6/final-verification.json).

## 7. Continuité de la campagne existante

Le contrôle unique de reprise a confirmé que le PID wrapper **6576** correspond à cette commande :

```powershell
python -B -X utf8 evidence/delivery-0.10/run_final_delivery_20261207.py --evidence evidence/delivery-0.10/android-final-6 --catalog evidence/course-completion-0.12/final-catalog.json
```

À ce contrôle, `result.json` était absent. L'attente `System.Diagnostics.Process.WaitForExit()` a été rattachée à la nouvelle session dans le shell `sh_24f9f53b4001sqbJm6guDiarl4`, lancé en foreground avec timeout **1 000 ms**, puis poursuivi automatiquement en arrière-plan. **Sa notification de fin a bien été reçue par le relais**, qui a lu le résultat, le reçu et le journal complet. Aucun doublon, interruption, boucle de contrôle ou installation n'a été lancé. Le reçu de reprise consigné à **08:30 UTC** conserve les notifications aux deux superviseurs actifs.

La chaîne complète a réussi : contrôles documentaires et runtime, dépendances hors connexion, analyse et tous les tests Flutter, exports et contrats Python/JavaScript/TypeScript, **400 contrôles Chromium**, préparation release puis Gradle `--offline assembleRelease`. Le journal atteste **`BUILD SUCCESSFUL in 10m 33s`**. Signature, ressources runtime, manuels, identité/version, copie dans `dist/` et SHA-256 ont ensuite été contrôlés. Les 2 873 lignes du journal sont conservées ; leur empreinte correspond au reçu.

L'inventaire surveille les sources applicatives, tests, assets, configuration et outils. Le seul sous-arbre supplémentaire explicitement exclu est **`tools/team_chat/`**, après vérification de son indépendance. Le registre Java release reste surveillé. Les exclusions techniques existantes `node_modules` et `__pycache__` restent inchangées.

## 8. Chat d'équipe

Le chat indépendant utilise **http://127.0.0.1:8770**. Ses preuves enregistrent **30 tests backend, 11 contrôles Chromium, 10 contrôles HTTP** et un aller-retour OpenCode réel. Les six fichiers sources sont gelés avec leurs SHA-256. Il reste hors APK.

Le transfert de propriétaire de l'exécution du chat vers le relais actuel est enregistré séparément. La sauvegarde conserve **1 023 messages**, **deux demandes idempotentes** et les anciens mappings. Le reçu indique que les six empreintes sont conservées et qu'aucune source de l'application ou de compilation n'est modifiée. Il contient aussi une vérification du service à **08:36 UTC** ; cela ne constitue pas un nouveau test de cette session.

Sources : [vérification du chat](../evidence/team-chat-20261207/final-verification.json), [transfert du propriétaire](../evidence/team-chat-20261207/runtime-owner-transfer-20261207.json).

## 9. Livrable vérifié, preuves et reproduction

Le fichier livré est [dist/code-libre-0.10.0-arm64.apk](../dist/code-libre-0.10.0-arm64.apk), de **272 592 178 octets**, environ **260 Mio**. Son SHA-256 est confirmé sur les octets de l'APK, dans le résultat, dans l'inspection finale et dans [SHA256SUMS.txt](../dist/SHA256SUMS.txt) :

```text
5778bd1e986ec95670a138a24941f9b9cbddb2c279275992c4436b0852b542fd
```

`aapt` confirme `dev.coderebuild.code_libre`, version **0.10.0**, code **13**, architecture **arm64-v8a**, Android API **24 minimum** et cible API **36**. `apksigner` valide la signature v2 avec un signataire `C=US, O=Android, CN=Android Debug`, certificat SHA-256 `06df799ecc46a5565eec2d33116887ffa7a8a53baf8b07f20137ea03cd8d4eef`.

Le script d'inspection demandé a terminé avec le code **0**, `passed: true`, zéro différence et **4 132 fichiers sources identiques**. Le registre release est inclus. Le contrôle de contenu de la campagne retrouve **17 assets runtime** de 23 652 200 octets et **2 217 fichiers documentaires** de 466 028 511 octets décompressés : index, 75 manuels et 2 141 parties, couvrant les 261 733 sections.

Les preuves finales sont [le résultat](../evidence/delivery-0.10/android-final-6/result.json), [le reçu de commande](../evidence/delivery-0.10/android-final-6-command.json), [le journal complet](../evidence/delivery-0.10/android-final-6-command.log), [la revue du journal et des reçus](../evidence/delivery-0.10/android-final-6/campaign-review.json), [l'inspection finale](../evidence/delivery-0.10/android-final-6/final-inspection.json), [les métadonnées](../evidence/delivery-0.10/android-final-6/artifact-badging.log) et [la signature/certificat](../evidence/delivery-0.10/android-final-6/artifact-certificate.log). Le SHA-256 du journal est `fa62b734b7e3f16778599b0428a6eb75a5477fb4d29e5931064d4dc9923974c3` et concorde avec le reçu.

La [revue indépendante des reçus et des vrais octets de l'APK](../evidence/team-chat-20261207/delivery-verification.json), datée de **09:06:18 UTC**, confirme la taille, le SHA-256, la cohérence résultat/reçu/journal et les entrées requises Android, Flutter, runtime et manuels. Le ZIP compte **3 925 entrées**. Cette revue ne lance ni compilation ni campagne de tests supplémentaire.

README, le rapport de livraison et le suivi sont actualisés avec ces résultats. Les documents précédents restent archivés dans `final-docs-relay-6/`. Les deux superviseurs actifs reçoivent directement résultat, reçu, journal, signature, SHA et revue indépendante ; le coordinateur initial reçoit la remise finale. L'ancien parent arrêté à sa limite de 100 tours n'est pas relancé.

Pour reproduire la campagne, utiliser un nom de dossier de preuves encore inexistant et conserver `android-final-6` :

```powershell
python -B -X utf8 evidence/delivery-0.10/run_final_delivery_20261207.py `
  --evidence evidence/delivery-0.10/android-reproduction-1 `
  --catalog evidence/course-completion-0.12/final-catalog.json
python -B -X utf8 evidence/delivery-0.10/inspect_final_delivery_20261207.py `
  --evidence evidence/delivery-0.10/android-reproduction-1
```

## 10. Limites qui accompagnent la livraison

Les tests logiciels, consultations et volumes de manuels ne prouvent pas l'exhaustivité des 56 formations. Leur `completionStatus` reste `not_established`. La relecture complète des objectifs, l'évaluation des productions d'apprenants et la correction indépendante de tous les projets restent ouvertes.

Plusieurs copies documentaires sont partielles ou historiques. Les figures, simulations, vidéos, classeurs et autres ressources externes ne sont pas tous embarqués. Les droits, éditions et restrictions restent explicités ; l'intégration ne transforme pas ces corpus en documentation actuelle exhaustive.

Les moteurs de jeux, compilateurs spécialisés, matériels et frameworks externes demandent leurs environnements réels. Les exemples non exécutés ne reçoivent pas de résultat inventé. Les limites historiques JUnit, Minitest, encodage Ruby et autres toolchains restent attachées à leurs preuves.

L'APK release utilise la **clé de développement locale** : une signature valide ne vaut pas signature de publication sur une boutique. Les essais téléphone ajoutés après autorisation portent sur l'installation, l'empreinte et le démarrage ; ils ne couvrent pas exhaustivement toutes les fonctions ou sauvegardes privées. Les services de production, le professeur documentaire et les autres lots fonctionnels gardent leur propre périmètre ouvert.

Le journal conserve les avertissements réels des outils présents : version XML du SDK, fonctions Gradle dépréciées avant Gradle 10 et accès natif Java d'apksigner. Ils n'empêchent pas la réussite de cette campagne. L'adaptateur de génération des plugins dépend de l'API du SDK Flutter local et reste à revérifier lors d'une mise à jour de cet outil.

## 11. Installation après demande explicite de l'utilisateur

La nouvelle demande « si tu finis installe le sur le telephone il es brancher » autorise l'installation du livrable déjà vérifié. Le Motorola Edge 2024 **`ZY22JR5PLH`**, sous Android 16, est reconnu. Le **7 décembre à 09:25 UTC**, `adb install -r` réussit avec le code **0** et `Success`, en mise à jour de **0.9.0+12 vers 0.10.0+13**, sans désinstallation ni commande d'effacement.

Le SHA-256 du `base.apk` réellement installé correspond exactement au livrable : **`5778bd1e986ec95670a138a24941f9b9cbddb2c279275992c4436b0852b542fd`**. Le gestionnaire de paquets confirme version 0.10.0, code 13 et ABI ARM64. `MainActivity` démarre à froid avec **`Status: ok`**, 1 056 ms annoncées ; son processus et son activité reprise au premier plan sont contrôlés. Les preuves sont dans [installation-verification.json](../evidence/delivery-0.10/phone-install-20261207/installation-verification.json). Les documents avant installation sont archivés dans `post-install-docs-20261207/before/`. Aucune recompilation n'est réalisée et les reçus de compilation/revue gelés restent inchangés.

La question suivante sur l'achèvement de tous les cours et modules reçoit une réponse distincte : **non, leur achèvement pédagogique complet n'est pas établi**. Les 56 parcours ont des contenus, un manuel local et un projet sourcé ; tous leurs objectifs, exemples, environnements réels et productions n'ont pas été exécutés et évalués indépendamment. Les quatre tests d'atelier Dart non exécutés, les copies partielles, les projets externes et les autres limites exposées plus haut restent ouverts.
