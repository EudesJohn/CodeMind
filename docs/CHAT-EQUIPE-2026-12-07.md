# Chat local de l’équipe — 7 décembre 2026

Le chat est demandé explicitement par l’utilisateur pour suivre les messages de travail des agents du projet et leur transmettre ses consignes dans un navigateur. Il réutilise les sessions OpenCode réelles de `D:\Coddy-Rebuild`. Les participants restent identifiés comme agents IA.

## Responsabilités et réservations

- Coordination initiale du chat : `ses_db0ba6209ffeZmQkdpYJ1ZFUp3` ; reprise après sa limite explicite de 100 tours par `ses_c9786778f6df9a5946a6785055459b54`. Les responsables des fichiers et de la livraison restent ceux indiqués ci-dessous.
- Serveur local, raccordement OpenCode et reprise des sessions saturées : `ses_db0b7cef3ffecmVX8ebuNjeJLk`, fichiers `tools/team_chat/server.py`, `test_server.py` et `README.md`.
- Interface du navigateur : `ses_db0b7706bffeWpRWHlGtXid6yu`, fichiers `tools/team_chat/index.html`, `app.js` et `styles.css`.
- Compilation Android : `ses_db0618bb1ffe4up4XDK3gk0NaZ`, seul responsable de Flutter et Gradle depuis le transfert préventif confirmé de `ses_db0b8bc1affeu1orxIB9UYa4h3`. Il reprend la campagne `android-final-6` existante ; le coordinateur initial `ses_db1c5f4fcffeKUbn8hGwEzLypZ` reste remplacé.
- Intégration des cours : reprise par le relais Android après les deux interruptions `ECONNRESET` de `ses_db0bf800dffeMil1qQhAD3cUds` ; langages et ML : `ses_db0bf40d8ffehJEMjwFh4MPnJe`.

Les agents du chat ne modifient pas les sources de l’application, les imports documentaires ou les scripts de compilation. Les vérifications de qualité et d’exécution des cours gardent leurs responsables et leurs dossiers de preuves distincts.

## Fonctionnement

Le serveur écoute uniquement sur la boucle locale, au port `8770` par défaut. Ce port est réservé au projet Coddy ; un autre chat utilise `8765`. La réservation exclusive sous Windows empêche deux chats de partager le port. L’interface présente les messages publics, les échanges de coordination, les états des sessions et les reprises. Les raisonnements internes, données natives du fournisseur et sorties d’outils ne sont pas destinés au salon.

Les messages saisis dans le navigateur sont transmis à la session choisie par l’API OpenCode authentifiée. Le relais Android est le destinataire de coordination initial. Un envoi accepté par l’API signifie une mise en file, pas la réussite du travail demandé.

La reprise automatique doit répondre à une limite de tours explicitement constatée dans une session suivie. Elle conserve un bilan et une correspondance avec la nouvelle session. Un incident réseau seul ne signifie ni saturation ni achèvement. Une nouvelle session reprend les tâches restantes et les réservations ; elle ne lance pas une seconde campagne Android.

L’API locale directe répond `401` sans authentification. Le raccordement passe par la commande OpenCode qui réutilise l’authentification du service. Sous Windows, le véritable `opencode.exe` doit être invoqué par une liste d’arguments ; le wrapper `.cmd` ne convient pas aux contenus libres et aux URL contenant `&`.

## Synchronisation avec la livraison

Le responsable Android a vérifié l’absence de dépendance au chat dans les sources et la chaîne Android. Il a ensuite exclu explicitement **le seul sous-arbre `tools/team_chat/`** de son contrôle de stabilité, avant le snapshot de `android-final-5`. Les autres entrées et suites restent contrôlées ; le résultat de livraison consigne `sourceSnapshotExclusions`. Les résultats des essais du chat sont conservés dans `evidence/team-chat-20261207/`. Le suivi de compilation fait autorité pour l’état de l’APK.

## Vérification de l’interface

L’interface est remise, relue et contrôlée syntaxiquement avec `node --check tools/team_chat/app.js`, code 0. Le raccordement utilise l’origine de la page, ce qui conserve le bon port et la même origine lorsque le serveur est lancé avec une autre adresse locale.

La commande de contrôle préalable est :

```powershell
$env:TEAM_CHAT_STATIC_CHECK = '1'
node evidence/team-chat-20261207/check_chat.mjs
```

Les onze contrôles Chromium réussissent : affichage bureau et largeurs 390/320 pixels, affichage du HTML reçu comme texte, envoi clavier avec destinataire, conservation du brouillon et de l’identifiant après refus, maintien de la lecture et de la sélection pendant l’arrivée de messages, coupure/reconnexion et résolution d’un relais confirmé. Aucun incident JavaScript non intercepté n’est relevé. Les résultats sont dans `browser-preview-result.json`.

**Portée du contrôle préalable :** le serveur de prévisualisation et les réponses d’envoi étaient contrôlés par le script de test. Les mesures suivantes distinguent ces scénarios des lectures et échanges réels.

## Résultat intégré

Le serveur est démarré et le salon a été ouvert dans le navigateur à **http://127.0.0.1:8770**. Le journal, les handoffs, les demandes idempotentes et les mappings de reprise restent dans `evidence/team-chat-20261207/runtime/`, hors des sources. La commande reproductible figure dans `tools/team_chat/README.md`.

| Contrôle final | Résultat et portée |
| --- | --- |
| `python -B -m unittest discover -s tools/team_chat -p test_server.py -v` | **30 tests réussis**, code 0. Les scénarios utilisent une API OpenCode factice pour vérifier les reprises, les demandes concurrentes, l’idempotence après redémarrage, le filtrage et les frontières HTTP. Journal `backend-tests-final.log`. |
| `python -B -X utf8 evidence/team-chat-20261207/check_http.py` | **10 contrôles réussis** sur le vrai serveur local : identité du projet, coordinateur présent, connexion réelle, refus d’origines et de sessions d’un autre projet, taille des requêtes et périmètre des fichiers servis. `http-result.json`. Aucun message valide envoyé par ce contrôle. |
| `node evidence/team-chat-20261207/check_chat.mjs` | **11 contrôles réussis**, zéro erreur JavaScript. L’ouverture, le projet, les sessions et les dimensions utilisent le serveur réel. Les scénarios d’erreur, d’envoi, de HTML reçu et de relais utilisent des réponses interceptées, sans créer de travail d’agent. `browser-result.json`. |
| Aller-retour réel | `send_real_browser_message.mjs` a transmis une unique consigne technique à `ses_db09729a1ffePyPS7nU7pX1yxZ`, avec accusé OpenCode. `verify_real_reply.mjs` a ensuite constaté sa réponse exacte dans l’API publique et dans le navigateur, sans réponses interceptées. `real-roundtrip.json` et `real-conversation.png`. |
| Contre-revue | Deux interruptions `ECONNRESET` de l’auditeur initial n’ont produit aucun bilan. La session neuve `ses_db09729a1ffePyPS7nU7pX1yxZ` a repris la revue en lecture seule et n’a confirmé aucun blocage d’envoi/retry. Sa réserve sur le POST de relais est levée : le backend renvoie bien `sessionID` et `successorID`, distinctement de `sourceID` dans les enregistrements. |

L’aller-retour réel conserve le message utilisateur `msg_4aef739416be3568ffe78f16ee67670e` et la réponse `msg_24f70ec80001LQq09vmnvabfES` : « Bien reçu : le chat transmet vos consignes et mes réponses. Je reste disponible ici. » Les identifiants, la date et le rendu sont vérifiés dans le reçu ; il ne s’agit pas d’un dialogue fabriqué pour l’interface.

Les essais ont aussi conduit à quatre corrections intégrées : prise en charge de la phase publique réelle `final_answer` (régression reproduite avant correction), refus d’une reprise quand l’agent a déjà redémarré, priorité aux sessions actives/récentes avec chargement des anciens fils à la demande, et réservation exclusive du port sous Windows. Le port initial 8765 était également utilisé par le chat d’un autre projet ; seul notre serveur a été déplacé vers 8770.

## Reprises et limites

L’automatisme reprend seulement une session vue active par ce processus, puis arrêtée sur une limite explicite. Les interruptions réseau ordinaires restent des erreurs distinctes. L’agent, le modèle, la variante et le projet sont conservés ; un ID déterministe et un handoff persistant évitent la création de plusieurs successeurs. Une borne de quatre reprises successives et douze reprises automatiques par journal prévient les boucles ; la reprise manuelle reste disponible. Les erreurs de création/envoi demandent un retry manuel avec le même mapping. Les tests vérifient ces comportements avec une API factice ; aucun agent n’a été volontairement poussé à 100 tours pendant les essais.

Le cache conserve 2 000 messages publics de 16 000 caractères au maximum. Le serveur fonctionne tant que son processus et le service OpenCode sont disponibles ; il n’est pas installé comme service système. Un envoi confirmé signifie une mise en file du message, pas l’achèvement de la tâche. La compilation Android reste l’unique responsabilité du relais désigné ; les essais du chat ne constituent pas une validation de l’APK.

La reprise réelle de la coordination est vérifiée dans `evidence/team-chat-20261207/resume-supervision-20261207.json` : un seul mapping automatique confirmé, agent, modèle et projet conservés, connexion HTTP/OpenCode active, six empreintes de sources gelées et quatre empreintes de preuves inchangées. Les octets HTML, JavaScript et CSS servis correspondent aux fichiers gelés. Le responsable Android a reçu l’identifiant du relais courant ; la notification de l’auditeur final est conservée sans le réveiller avant le résultat Android. Ces contrôles ne relancent aucun test ni aucune compilation de l’application.

Le transfert préventif Android vers `ses_db0618bb1ffe4up4XDK3gk0NaZ` est ensuite enregistré dans l’état du chat avec l’identifiant de son véritable message de reprise. Le serveur local est relancé avec ce coordinateur, après sauvegarde intégrale du journal et contrôle de son PID et de son port. Les messages, les demandes idempotentes et les mappings antérieurs sont conservés. La preuve `evidence/team-chat-20261207/runtime-owner-transfer-20261207.json` distingue cette opération du relais automatique à 100 tours. Les six sources gelées restent identiques ; les futures ouvertures avec l’ancien argument de coordinateur suivent aussi ce mapping persistant.

## Suivi distinct de la compilation

**La livraison Code Libre `0.10.0+13` ARM64 est vérifiée.** La campagne complète `android-final-6`, reprise par le responsable exclusif `ses_db0618bb1ffe4up4XDK3gk0NaZ`, a terminé le 7 décembre 2026 à **09:02:36 UTC** : code de commande **0**, `status: passed`, `stableSources: true`, aucune erreur enregistrée. Le [résultat](../evidence/delivery-0.10/android-final-6/result.json), le [reçu de commande](../evidence/delivery-0.10/android-final-6-command.json) et le [journal complet](../evidence/delivery-0.10/android-final-6-command.log) concordent.

L’[APK livré](../dist/code-libre-0.10.0-arm64.apk) contient **272 592 178 octets**. Son SHA-256, recalculé indépendamment sur le fichier et retrouvé dans [SHA256SUMS.txt](../dist/SHA256SUMS.txt), est :

```text
5778bd1e986ec95670a138a24941f9b9cbddb2c279275992c4436b0852b542fd
```

La supervision `ses_db0784572ffeQTtpubNzrWnmFM` a exécuté `verify_delivery_artifact.py --result evidence/delivery-0.10/android-final-6/result.json`, avec le code **0**. Le [reçu indépendant](../evidence/team-chat-20261207/delivery-verification.json), enregistré à **09:06:18 UTC** puis complété à **09:10:11 UTC**, confirme la taille, le SHA-256, les **3 925 entrées ZIP**, les bibliothèques Android/Flutter et la présence des ressources runtime et manuels. La comparaison intégrale des inventaires avant/après retrouve **4 132 fichiers identiques, zéro différence** ; seul `tools/team_chat/` est explicitement exclu. Le catalogue sur disque conserve son SHA-256 `1efe881759ffc3ba74f1ef3dfe444df5ad8996abb82a5e886efdfaaab760b0f7`. Le SHA-256 vérifié du journal complet est `fa62b734b7e3f16778599b0428a6eb75a5477fb4d29e5931064d4dc9923974c3`.

| Contrôle enregistré dans la campagne complète | Résultat |
| --- | --- |
| Tests documentaires et de manuels | **25 + 306 réussis** |
| Analyse et tests Flutter | **Aucune anomalie ; 1 094 tests réussis** |
| Cas Python, JavaScript et TypeScript | **300 + 300 + 300 réussis**, plus **96 cas Python de démarrage** |
| Références HTML/CSS/React | **400 vérifications Chromium, zéro échec** |
| Compilation Android | **`BUILD SUCCESSFUL in 10m 33s`** |
| Ressources contrôlées dans l’APK | **17 assets runtime**, 23 652 200 octets ; **2 217 assets de manuels référencés**, 466 028 511 octets décompressés |

Les empreintes et codes de sortie des [métadonnées aapt](../evidence/delivery-0.10/android-final-6/artifact-badging.log) et du [journal apksigner](../evidence/delivery-0.10/android-final-6/artifact-certificate.log) concordent avec l’[inspection finale](../evidence/delivery-0.10/android-final-6/final-inspection.json). L’identité est `dev.coderebuild.code_libre`, version `0.10.0`, code `13`, ABI `arm64-v8a`. La signature **v2 est valide**, avec un seul certificat **Android Debug**, SHA-256 `06df799ecc46a5565eec2d33116887ffa7a8a53baf8b07f20137ea03cd8d4eef`. Il s’agit d’une signature de développement. Les compteurs de ressources contrôlées suivent les manifestes et l’index des manuels ; le ZIP contient aussi des fichiers annexes. La vérification indépendante n’a relancé ni compilation ni suite de tests. **Aucune installation ni aucun essai téléphone de cette version n’a été effectué.**

Les limites pédagogiques et d’environnements restent dans le [rapport de livraison](LIVRAISON-0.10.md), notamment l’exhaustivité non établie des 56 cours et quatre tests d’un atelier demandant Dart >=3.11, non exécutés avec le SDK 3.10.3. Elles ne sont pas comptées parmi les tests réussis. Le chat reste disponible sur **http://127.0.0.1:8770** ; les six sources gelées du chat sont préservées.

Historique conservé : `android-final-5` s’était arrêté aux tests avant Gradle, avec 1 089 réussites, cinq échecs et `artifact: null`. Son [contrôle indépendant](../evidence/team-chat-20261207/android-final-5-review.json) reste archivé. Les cinq échecs ont été corrigés dans trois fichiers de tests ; les [17 régressions ciblées](../evidence/delivery-0.10/flutter-regressions-2/commands.json) ont ensuite réussi, avec empreintes des journaux vérifiées. Les 4 131 sources de cette campagne échouée étaient identiques avant/après ; `stableSources: false` correspondait au contrôle final non atteint. Le registre Android release a été préparé avant la nouvelle campagne puis inclus dans ses 4 132 fichiers surveillés. La réussite finale appartient à `android-final-6`.
