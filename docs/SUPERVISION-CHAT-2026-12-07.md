# Salon de supervision — reprise du 7 décembre 2026

Le salon de `D:\Coddy-Rebuild` utilise `http://127.0.0.1:8770`, exclusivement en boucle locale. Il affiche les messages publics réels OpenCode et permet d'adresser une consigne à une session. Les participants sont identifiés comme agents IA. La supervision principale est `ses_dae25368dffeutldNAlY43WUGg` ; les attributions des contenus et de la compilation restent dans `SUPERVISION-AGENTS-2026-12-07.md` et `evidence/supervision-20261207/ownership.json`.

## Historique conservé et raccordement réel

Le serveur historique était arrêté. Ses six fichiers d'état ont été sauvegardés et leurs octets comparés avant la remise en service, reçu `evidence/supervision-20261207/chat/runtime-backup.json`. Les messages, mappings et identifiants de demandes ne sont pas réinitialisés.

Le premier essai réel Chromium a terminé à 19:19:48 UTC : connexion au bon projet et superviseur, équipes de contenu visibles, refus HTTP 403 d'un relais réservé à leur coordinateur, envoi réel par le formulaire, affichage à 390 et 320 pixels et aucune erreur JavaScript non interceptée. Le reçu est `browser-live-result.json` ; il porte 100 sessions et 1 749 messages publics à cet instant.

L'unique message technique envoyé depuis le navigateur a été mis en file par OpenCode sous `msg_8c92493c9c46e9220432365dc36328ba`, avec le `requestID` `61de696a-d5d5-4d36-a94c-720f7a7cc8e5`. La supervision a effectivement reçu ce message et répondu dans sa session. Après un premier timeout de connexion lors du redémarrage, le contrôle distinct `verify_live_reply.mjs` **réussit à 19:43:19 UTC**, sans second envoi. Il retrouve la réponse `msg_251f2e7cb0017MQ07KQ0o6OCUH`, son horodatage 19:20:03 UTC, le message envoyé et le rendu dans le bon fil. Le reçu `real-roundtrip.json` indique `passed: true`, `connected: true`, `mockedResponses: false` ; `real-conversation.png` conserve le rendu réel. `send-intent.json` et `real-send.json` conservent l'envoi initial.

## Réservations et reprises

Le lancement courant emploie `--relay-session` pour les trois sessions de supervision : principale, audit de livraison et contre-revue du salon. Le contrôle couvre les reprises automatiques, le bouton et le POST direct. Les équipes de contenu et les agents d'appui restent visibles et messageables ; leur coordinateur possède exclusivement leur continuité.

Seul un mapping confirmé `queued` transmet l'autorisation à son successeur, y compris après redémarrage. Les tentatives non confirmées et les mappings des autres équipes ne l'étendent pas. Une erreur réseau ordinaire ne prouve pas une limite de 100 tours. Les bornes historiques des reprises automatiques restent visibles dans le README ; aucun nouvel agent n'a été volontairement poussé à sa limite pour les essais.

La contre-revue indépendante a relevé deux défauts, corrigés et couverts par régression : un nouvel envoi ou retry non confirmé ne réveille plus une source déjà remplacée, tandis qu'un accusé déjà confirmé reste récupérable ; une tentative de relais persistée conserve son bouton de retry manuel après redémarrage, sans reprise automatique des anciens fils. Le prompt de reprise rappelle les attributions actuelles même lorsque son handoff est historique.

## Processus et disponibilité

Les redémarrages d'OpenCode ont annulé le premier serveur lancé comme commande shell. Le lancement direct hors job Windows a ensuite été refusé avec `WinError 5` ; cet échec n'est pas une réussite de détachement. Le nouveau lanceur `tools/team_chat/start_local.py` utilise alors le gestionnaire de processus Windows avec le compte courant, sans installer de service ni modifier OpenCode. Il conserve un reçu et un journal datés et réutilise un serveur dont les attributions correspondent.

Le reçu `launch-20261207T193510474513Z.json` confirme la première création du processus 14248 par le gestionnaire Windows. Le processus et sa commande exacte ont été retrouvés indépendamment. Il restait toutefois lent à publier sa connexion, car le serveur attendait les historiques avant d'afficher les sessions. La correction publie maintenant l'équipe dès la connexion au service puis les messages progressivement. Après contrôle de son identité, ce seul ancien serveur a été rechargé ; `launch-20261207T194219554834Z.json` identifie le nouveau processus **16696**. Le contrôle navigateur de réponse réussi ci-dessus utilise ce lancement. Aucun service OpenCode global n'a été redémarré pour ce contrôle.

La dernière suite complète du serveur a terminé avec le **code 0 : 39 tests, aucun échec**, journal UTF-8 `backend-tests-39.log` et reçu `backend-tests-result.json`. L'ancien passage de 38 tests et le timeout du premier essai de réponse restent conservés ; ils ne remplacent pas ces résultats finaux. Le lancement Windows est distinct du job shell. Aucun redémarrage global supplémentaire n'a été provoqué pour tester sa survie ; la disponibilité reste liée à la machine, au processus du salon et au service OpenCode.

Les contrôles complets et journaux courants résident dans `evidence/supervision-20261207/chat/`. Les suites historiques et reçus Android restent conservés. Le salon ne constitue pas une validation pédagogique des cours ni une autorisation de compilation avant gel.
