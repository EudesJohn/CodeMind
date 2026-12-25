# Relais exclusif pendant la campagne Android

Propriétaire effectif : **`ses_d9e3cbe75ffeeF9PCMtqBD0GHk`**. Le prédécesseur `ses_d9e5baf3dffeb0hMoMa6IBX32B` a dénombré 76 messages assistant avant la création inactive du successeur et transmet avant 85. Il cesse les écritures applicatives, preuves et rapports après ce reçu et les seules notifications du relais. Le but utilisateur demeure un **nouvel APK vérifié**, pas une préparation ; aucune confirmation ou installation sur téléphone n'est nécessaire. Plusieurs agents et la continuité avant saturation sont explicitement autorisés.

## Priorité : préserver l'unique campagne active

La commande déjà lancée est `python -B evidence/supervision-20261210/run_sealed_delivery.py --seal-receipt evidence/supervision-20261210/delivery-preparation/inputs-0.11.0-20261210/seal-result.json`.

- Shell harness : **`sh_261be900a001TtSqz2gfxTaqjE`**. Fin notifiée à la session prédécesseur ; celle-ci peut la transmettre sans reprendre les écritures.
- Au contrôle unique de passation du **10 décembre à 21:02:13 UTC** : shell PowerShell **6616**, Python **16628**, vérificateur PowerShell **3276**. Leurs commandes complètes et heures de création sont dans `evidence/supervision-20261210/campaign-transfer-state.json` ; relevé initial `campaign-process-identity.json`.
- Aucun `result.json` terminé à cette heure. Le JSON adjacent de commande est ouvert, encore vide/non finalisé ; ne pas le traiter comme reçu réussi.
- Sorties neuves : `evidence/supervision-20261210/delivery-preparation/runs/android-0.11.0-20261210/`, journal brut adjacent `android-0.11.0-20261210-command.log`, reçu adjacent `android-0.11.0-20261210-command.json`.
- **Ne pas relancer le runner, Flutter, pub ou Gradle pendant cette campagne. Ne pas arrêter ses processus.** Rattacher une seule attente de sortie au processus validé en arrière-plan si nécessaire, puis lire ses reçus finis ; aucune boucle de polling du log.

Le runner réel possède une seule invocation du vérificateur, le verrou exclusif `evidence/delivery-android.lock`, les inventaires avant/après et les suites complètes. La chaîne comprend documents/manuels/runtime, dépendances hors connexion, analyse, tests Flutter, exports, références Python/JS/TS et Chromium, préparation release puis Gradle hors connexion. L'APK final est copié sans écrasement ; la version est **0.11.0+14**. Aucun drapeau Install.

## État des gels et préparation acquis

Les deux équipes ont terminé et arrêté toutes les écritures. Lire `evidence/course-completion-20261210/CLOTURE.md` et `evidence/course-quality-20261210/CLOTURE.md`. Les trois références authentiques distinctes sont :

- Gel commun `content-freeze-20261210T204738515958Z.json`, SHA `5b95a0c72e2f54a6474c7ddb70d60ad15e0ac20a7ac5860345004b84d2bfe0a7`.
- Gel systèmes `native-handoff-final.json`, SHA `bf83e6c808f6da5551401e75eac53132c1decf53591d83221e861893fb9c3b24`.
- Addendum systèmes CRLF `native-handoff-fixture-crlf-addendum.json`, SHA `466d87d76ddcd1383bf97accd7f60d79190fec2a7ddd61adfdc89920fff3441e`.

Le rapprochement effectif `content-reconciliation-20261210.json` réussit sur **188 références**, SHA `8475fb9cd71283171536275dac3ed820567c8c433a5bd094562f319c334cfc92`. Aucun original n'est réécrit. Le lot commun a passé 40 020 contrôles et trois commandes code 0 sur 111 SHA stables ; les comptes sont **56 cours, 6 796 leçons, 2 296 principales, 4 500 complémentaires, 6 548 IDs historiques préservés, 164 existantes enrichies + une Rust, 14 archives/100 associations**. Toujours **0/56 acceptées**, 55 `in_progress`, ASP.NET `blocked`, 56 décisions `pending`.

Sous `delivery-preparation/preflight-0.11.0-20261210/` : reçu d'adaptation de version prouvant la seule ligne modifiée ; génération registre release code 0/SHA inchangé `462f4a...0f54` ; export frais `course-inventory.json`, SHA `268c4dd3ebd9774a1811aeac98f0c9dd538ec6f3276d3d146d4dcd842856bbd4`, et rapport vérifié/manuels code 0. 75 manuels, 715 premiers pas ; 64 projets documentaires sourcés, compteur distinct des archives distribuées.

Le **sceau terminal est passed à 20:56:17 UTC**, **4 205 sources**, sous `delivery-preparation/inputs-0.11.0-20261210/` :

- `global-freeze.json` SHA `3b74cca410e89b443d94674ebfd2363a2e36c95354789c7b0d60267630e65343`.
- `release-manifest.json` SHA `c55d7bcf5d8778a8eb2d3709974538599cd317a5fc63cb98ce6e6a84200de642`.
- `seal-result.json` SHA `5f579fe33b7caff0c7e69c3ef890502fdeb091a784e80ac9b1b204e3f5839e4e`.

Leur auteur reste le superviseur lanceur historique ; le relais n'en modifie pas les octets. `prepare_frozen_manifest.py`, `reconcile_current_handoffs.py` et l'entrée obligatoire ont reçu une contre-revue : deux P2 HR-01/02 corrigés, captures octets/données/SHA, recontrôle final, reçu terminal obligatoire. Dernier avis `chat-audit/final-pre-campaign-review.json`, SHA `445bc05fa3b87adb8ac78535134584cb95a261b2667dad764d49ca5459c2e397`. Les huit refus ciblés sont acquis ; ne pas rejouer. Les trois scripts de livraison et 43 tests sont inchangés. Correctif Hidden/README et parsing PS déjà validés 19/19 avec témoin 17, clos indépendamment. Ne pas refaire ce travail.

## Les trois auditeurs existants restent réservés

- `ses_d9e7bf52bffeQu6BE1rzSFcX7B` : **inspection indépendante du vrai APK après succès du runner**, preuves seulement `release-audit/`. Il a déjà contre-vérifié gel systèmes/addendum, 232 contrôles/126 fichiers. Disponible. Lui envoyer une nouvelle consigne attribuée avec resume true quand le runner est réellement terminé avec exit 0, `passed`, sources stables.
- `ses_d9e7c28adffeTEGDZcZol9sXHT` : audit salon/outillage et dernières contre-revues terminés, preuves `chat-audit/`. Pas de nouvel agent en doublon ; peut relire les reçus terminaux si nécessaire.
- `ses_d9e75646fffe4D8BYj5YAFDNkY` : préparation/Hidden/README terminés, réservation `delivery-preparation/` rendue ; la supervision crée uniquement les nouvelles entrées/sorties de livraison. Ne pas le réveiller pour rejouer ses 43 tests.

L'outil sous-agent n'est pas exposé dans cette session malgré recherche. Le relais API utilise les schémas réels `/openapi.json` et `OpenCodeAPI` existant ; `coordinate.py notice --target ... --text-file ... [--resume]` envoie un synthetic attribué idempotent. Message texte obligatoirement sous la réservation supervision. `resume:false` pour agents actifs, `true` pour réelle remise utile à un auditeur disponible. Tout reçu est conservé dans `messages/`.

Les coordinations de contenu conservent leurs auteurs et gels : backend/index/fixture **`ses_d9e5f1e31ffejFDqjlMm28xaY1`**, systèmes **`ses_d9e63cb92ffeIF5UD6XPQiXlUM`**. Leur annoncer le successeur sans leur réattribuer de contenu. Aucun changement de contenu sous gel sans correction d'un vrai échec et remise bornée actualisée par son propriétaire ; ne pas retirer un test ou une suite pour passer. Si une vraie erreur de la campagne nécessite correction, conserver intégralement tentative et APK historiques, traiter la cause puis vérifier les suites complètes et réviser les entrées dans de nouveaux dossiers. Aucune tentative concurrente.

## Salon à réattribuer par le successeur

URL utilisateur ouverte : **http://127.0.0.1:8770**. Serveur Python **15980** au dernier contrôle du relais précédent, commande désignant le projet, runtime consolidé `evidence/supervision-20261210/team-chat/runtime`, ancien coordinateur `ses_d9e5baf3dffeb0hMoMa6IBX32B` et les trois seuls auditeurs. Les registres 10 et compatibilité 7 désignent déjà le nouveau superviseur et gardent currentReport 10. Ils annoncent le changement du serveur encore pending.

Vérifier **une fois** HTTP, écouteur et commande actuelle ; arrêter uniquement ce serveur Python validé, puis relancer `tools/team_chat/start_local.py` avec même port/runtime, `--coordinator TONID` et `--relay-session TONID` plus les trois auditeurs. Préserver reçus/historique/41 envois/9 mappings/8 handoffs et cache2000. Aucun faux mapping queued, aucun service OpenCode à redémarrer et aucun relais de contenu à autoriser. Adapter `verify_chat_browser.mjs` à TONID et aux deux coordinateurs actuels, **dossier de preuves neuf** (l'actuel `browser-supervision-relay-20261210` existe), puis un seul contrôle read-only sans --send ; changement de destinataire justifie ce contrôle. Mettre PID/preuves et statut à jour. Les sept contrôles précédents sont intacts et attestés sous `chat-audit/closure-receipt.json`.

## Terminer après la campagne

Lire les vrais fichiers de fin et code du runner. Après succès, confier l'exécution **une seule fois** de `inspect_release_delivery.py --manifest .../release-manifest.json` à l'auditeur indépendant déjà nommé : ses sorties contrôlées sont prévues dans le dossier de campagne, et ses preuves supplémentaires dans sa réservation. Exiger égalité inventaires figé/avant/après, APK SHA/taille, version/code/package/ABI, signature/certificat, tous octets de l'index et 14 ZIP embarqués. Runtime et manuels sont contrôlés dans la chaîne, à rapprocher de leurs journaux ; pas d'installation/appareil. Le build reste signé par la configuration debug existante, ne pas inventer un certificat éditeur de confiance.

Préserver les **dix APK historiques**, tous rehachés dans `historical-apks-campaign-baseline.json` (787 407 612 octets cumulés) ; 0.10 SHA `5778bd1e986ec95670a138a24941f9b9cbddb2c279275992c4436b0852b542fd`. Les douze sauvegardes initiales sont sous `delivery-backups/20261210T201840731376Z/`, vérifiées dans `preserved-history-before-release.json`. Après le build, vérifier leurs octets conservés et les anciennes lignes de checksum en plus de la nouvelle. Un reçu supplémentaire `campaign-input-assets-receipt.json` contrôle les 14 archives/100 associations sources, mais ne remplace pas l'inspection APK.

Finaliser `docs/LIVRAISON-ANDROID-0.11.0-2026-12-10.md`, suivi et registres avec vrais compteurs/code/chemin/SHA et preuves. Le document est préparé mais annonce encore compilation/inspection à établir. Limites : CLI C vrais fichiers/NASM/Verilog non exécutés, Verilog arrêté CodeIntegrity sans relance ; C/C++/Rust distants, Solidity EVMJS locale ; PowerBI/DAX/PHP/.NET/Angular/Vue/Next non revendiqués ; huit propositions recherche non intégrées ; **zéro formation entière acceptée**. Donner le chemin cliquable du nouvel APK, taille/hash, résultats réels et limites, et continuer jusqu'à ce résultat sans demander confirmation.
