# Continuité de supervision du salon et de la compilation

Ce dossier de continuité est préparé avant la limite de session. Il ne transfère pas encore la responsabilité : propriétaire actuel `ses_dae25368dffeutldNAlY43WUGg`. Ne pas ouvrir un second serveur, relancer les auteurs de contenu ni lancer une seconde compilation.

## Autorisation et réservations

L'utilisateur demande plusieurs agents, une vérification des travaux existants, des relais après saturation, un salon navigateur réel et la compilation lorsque tout est prêt. L'accord intersessions confie **exclusivement les contenus, leur intégration et leur gel à `ses_dae25ab37ffeN19gAm0hQFXt7V`**. Son soutien `ses_dae2623e4ffe1wqK0wupLbe8n6` écrit uniquement sous `evidence/quality-supervision-20261207/support/`. Les deux agents d'appui `ses_dae1c82c6ffeUjt2HY8KPiqJ8B` et `ses_dae1c81d1ffeNbBZQimkznCEH4` ne sont pas des auteurs à remplacer automatiquement.

La présente supervision possède `tools/team_chat/`, ses preuves, ses rapports et **l'unique prochaine compilation, seulement après gel explicite du coordinateur des contenus**. Aucun Flutter, pub, Gradle, version applicative ou test partagé n'a été modifié ou lancé par cette supervision. Le salon ne reprend pas les auteurs. Les affectations de contenu sont à lire dans leurs manifestes courants, pas à réinventer depuis les anciennes sessions.

Les deux sous-agents de supervision sont `ses_dae24504affeaPURoKxPO3CCMa` (audit de livraison remis, puis contre-revue du salon remise) et `ses_dae245014ffeOxbyD1jeoc5LYo` (plusieurs interruptions ECONNRESET, réaffecté en lecture seule). Ne pas traiter ces interruptions comme des limites de 100 réponses. Tous les correctifs du salon ont été écrits par la supervision principale après attribution explicite.

## Ce qui est établi

- L'APK historique 0.10.0+13 a été rehaché par l'auditeur et reste intact : 272 592 178 octets, SHA-256 `5778bd1e986ec95670a138a24941f9b9cbddb2c279275992c4436b0852b542fd`. Son installation antérieure est historique ; les cours actuels ont changé depuis.
- Le premier contrôle réel Chromium du salon a passé sept contrôles à 19:19:48 UTC. Un seul message technique a été envoyé par le vrai formulaire à la supervision et réellement reçu. Reçus `browser-live-result.json`, `send-intent.json`, `real-send.json` dans `evidence/supervision-20261207/chat/`. **Ne jamais relancer `check_live_chat.mjs --send`** : son garde refuse volontairement un second envoi.
- Le contrôle de la réponse **a réussi à 19:43:19 UTC** : `real-roundtrip.json` porte `passed: true`, `connected: true`, sans réponse interceptée. Il lie l'envoi initial au vrai message assistant `msg_251f2e7cb0017MQ07KQ0o6OCUH` et à son rendu dans `real-conversation.png`. Le premier timeout est historique ; ne pas relancer un contrôle de réponse déjà réussi sans nouveau motif.
- **39 tests serveur passent**, code 0, sous `backend-tests-39.log` et `backend-tests-result.json`. Ils couvrent notamment les réservations de relais, leur héritage après `queued`, le refus de réveiller une source remplacée, le retry manuel durable et la publication de connexion avant la fin d'un historique lent.
- L'historique a été sauvegardé avant lancement, avec comparaison d'octets : `runtime-backup.json` et `runtime-before-20261207T191406Z/`. Le journal courant reste `evidence/team-chat-20261207/runtime/`.

## Processus du salon

URL `http://127.0.0.1:8770`, boucle locale uniquement. Le lancement foreground via l'outil shell a été annulé par les redémarrages OpenCode. Le détachement direct hors job a échoué avec WinError 5. `start_local.py` utilise alors le gestionnaire de processus Windows avec le compte courant, sans service ni changement de configuration OpenCode ; le reçu distingue ce mode et garde les échecs précédents.

La dernière création connue est **PID 16696**, reçu `launch-20261207T194219554834Z.json`. Elle remplace explicitement le seul ancien serveur PID 14248, dont l'identité et la commande ont été contrôlées avant arrêt. Une création de processus n'est pas à elle seule la preuve de disponibilité : vérifier le reçu réel de navigateur et le HTTP courant avant de conclure. Les anciens PID ne doivent jamais être arrêtés sans recontrôle de leur commande, car Windows peut les réutiliser.

Les trois `--relay-session` autorisés sont la supervision et ses deux auditeurs. La liste autorisée est conservée dans la commande du reçu ; ses successeurs confirmés héritent du droit. Les sessions des autres équipes restent visibles et messageables. Le serveur a été corrigé pour publier l'équipe dès la connexion à OpenCode, puis les messages au fil de leur chargement, sans attendre les vieux fils volumineux.

Le navigateur de l'utilisateur a reçu une ouverture du salon par `Start-Process`. Les captures Chromium disponibles sont `desktop.png`, `mobile-320.png` et éventuellement `real-conversation.png` lorsque le contrôle de réponse est réussi. Aucune réponse d'agent n'est fabriquée ni interceptée dans ces tests réels.

## Reste à faire

1. Préserver les contrôles réels du salon désormais réussis et le processus courant. Ne pas rejouer le message technique ni relancer les tests sans changement pertinent ou nouveau défaut.
2. Lire `SUPERVISION-CHAT-2026-12-07.md` et `ownership.json` avec leurs reçus ; un contrôle HTTP ponctuel suffit lors d'une reprise si l'état du processus est nécessaire. Ne pas recopier les anciens compteurs comme un nouvel essai.
3. Transmettre au coordinateur des contenus et à son soutien le lien du salon et la confirmation des réservations. Les messages explicites de coordination ont leurs reçus dans `evidence/supervision-20261207/`.
4. Attendre la remise explicite de gel. Le coordinateur doit transmettre inventaire global, SHA, remises et revues, propositions intégrées ou exclues, défauts restants et périmètre réel. À ce stade aucun gel n'est annoncé ; `ownership.json` conserve `awaiting_explicit_content_freeze`, `freezeReceipt: null`. Le dernier suivi connu n'accepte aucun cours ; ne pas annoncer 56 formations terminées.
5. Après gel seulement, appliquer les adaptations consignées dans `PREPARATION-LIVRAISON-APRES-GEL-2026-12-07.md`, produire une nouvelle identité de version et des preuves inédites, puis une seule chaîne Android complète et son inspection indépendante. Ne jamais écraser l'APK 0.10, ses journaux ou ses reçus de revue.

## Tests de contenu à rapprocher du gel

Le soutien a exécuté un contrôle Dart pur sur une photographie historique : 53 cours examinés, 31 affectés et 134 groupes de comparaisons, sans exécution de tests Flutter. Les attentes périmées du test de programme concernent aussi `requiresPractice`, comptes d'activités, chapitres, leçons principales et dix éléments par chapitre. Sa proposition est transmise à l'intégrateur. La supervision ne corrige pas ces fichiers partagés avant attribution explicite.

Remise d'appui suivante reçue et lue : `support/coordination/sealed-bundles-20261207T194621184586Z.json`, sous `evidence/quality-supervision-20261207/`, constate 63 contrôles et 57 artefacts sans défaut ; portée limitée aux empreintes, tailles et nombres. Le sous-dossier `mobile-tools/stream-workshop` est exclu. Ses quatre tests Dart exacts restent en cours chez `ses_dae1c82c6ffeUjt2HY8KPiqJ8B` ; attendre le reçu sans dupliquer la commande. PowerShell 7 charge CoreCLR puis expire à vingt secondes sans version : limite explicite, pas succès. Le soutien confirme que les tests partagés ont été corrigés par l'intégrateur ; cela reste à relier au gel et à ses sources finales. Aucun gel n'est transmis par le soutien.

**Actualisation suivante :** gel du seul lot sciences/sécurité reçu, quatre contrôles du soutien sans défaut, source sciences inchangée depuis baseline. Références et SHA dans `PREPARATION-LIVRAISON-APRES-GEL-2026-12-07.md`. Les matrices/propositions continuent hors `app/lib` ; ni cours accepté ni gel global. L'atelier Dart CLI a désormais son reçu : timeout sans événement, **zéro test confirmé**, cas zéro et mutations non lancés. Le même agent d'appui possède maintenant l'hypothèse distincte `support/mobile-tools/stream-direct/`, exécution directe du fichier exact via mécanisme test_core, sans CLI ni installation. Ne pas relancer l'ancien runner ni dupliquer ce travail ; attendre son nouveau reçu. `ownership.json` doit rester en attente du gel explicite du coordinateur des contenus.

**Remise directe ultérieure reçue :** `support/mobile-tools/stream-direct/20261207T195008Z/receipt.json` SHA `952936f636e3059e202684600506c65524ab4272cad7dfc11ac252dc3edcf4d1` et rapprochement indépendant `support/coordination/stream-direct-handoff-20261207T201644886621Z.json`. La base exacte passe 4/4, code 0 ; le cas `[0]` séparé passe 1/1 ; les deux mutants échouent chacun au test prévu, code 255. Aucun cumul des réussites partielles des mutants. Le champ exact garde son SHA `7342c84a…7e6090`. La preuve concerne le vrai moteur natif `package:test` en mode direct, SDK 3.14/test 1.32, **pas le runner CLI qui reste en timeout**. L'appui termine ses campagnes bornées ; aucun processus à attendre. Auteur mobile et reviewer doivent relier cette preuve à l'objectif et décider ; aucune acceptation ou compilation implicite. Les détails sont dans le document de préparation. Ne rejouer aucune de ces commandes déjà éprouvées.

## Passation effective si nécessaire

La dernière mesure enregistrée de cette session trouvait 58 messages assistant à 19:35:48 UTC ; son curseur n'est pas une preuve d'absence de pages supplémentaires. Préparer la passation avant 85 réponses, sans attendre une erreur à 100. Le successeur lit `ownership.json`, les rapports et les reçus présents, vérifie les processus une fois et reprend seulement les tâches ouvertes.

Un relais confirmé par le serveur conserve son mapping, son handoff et l'autorisation de la supervision, et met à jour son coordinateur courant. Après reprise effective, le successeur consigne son ID dans les responsabilités et prévient directement le coordinateur des contenus et le soutien pour que le gel lui soit adressé. L'ancien propriétaire cesse ses écritures. Aucune reprise ne donne le droit de toucher aux contenus en cours ni de compiler avant leur gel explicite.
