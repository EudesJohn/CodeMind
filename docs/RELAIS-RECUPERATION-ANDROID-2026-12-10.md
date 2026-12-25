# Relais exclusif pendant la campagne Android de reprise

**Propriétaire effectif : `ses_d9e17e6d5ffev12T1DsR4ZJhU5`.** Le prédécesseur `ses_d9e3cbe75ffeeF9PCMtqBD0GHk` a dénombré 77 réponses avant la création inactive du successeur et transfère avant 85. Il cesse toute écriture applicative, preuve et rapport après le présent relais et ses seules notifications. La demande utilisateur autorise plusieurs agents et les relais préventifs avant 100 ; continuer jusqu'au **nouvel APK vérifié**, sans confirmation ni installation sur téléphone. Les originaux gardent leur auteur.

## Priorité : ne pas dupliquer la campagne déjà active

La première tentative `runs/android-0.11.0-20261210` a **fini failed/exit 1/artifact null** à 21:08:41 UTC sur 49 infos fatales à Flutter analyze, après 25 tests documentaires et 306 tests de manuels réussis. Aucun test Flutter ni Gradle n'était atteint. Tous ses reçus, journaux, inventaires et le premier sceau sont conservés ; ce n'est plus la campagne à attendre.

**La campagne actuellement active est la reprise `android-0.11.0-20261210-recovery-1`.** Sa commande a été lancée exactement une fois :

`python -B -X utf8 evidence/supervision-20261210/run_sealed_delivery.py --seal-receipt evidence/supervision-20261210/delivery-preparation/inputs-0.11.0-20261210-recovery-1/seal-result.json`

- Shell harness **`sh_261e86857001F3K5hJiR3C3aHM`**, sortie notifiée au prédécesseur, qui peut la transmettre sans reprendre propriété.
- Relevé unique de passation **21:42:55 UTC** dans `evidence/supervision-20261210/recovery-campaign-transfer-state.json` : PowerShell **17684**, Python **15944** (conhost 14716 auxiliaire). Commandes complètes et heures de création y sont liées. Le vérificateur pouvait ne pas encore être créé, l'entrée obligatoire validant d'abord tous les fichiers scellés.
- Aucun `result.json` terminé au relevé. Sorties : `evidence/supervision-20261210/delivery-preparation/runs/android-0.11.0-20261210-recovery-1/` ; journal brut et reçu adjacents `android-0.11.0-20261210-recovery-1-command.log` et `-command.json`.
- **Ne relancer ni runner, Flutter, pub ni Gradle. Ne pas arrêter les processus de campagne.** Vérifier une fois l'identité, rattacher une seule attente OS bornée en arrière-plan au wrapper validé, puis lire les vrais reçus de fin. Pas de polling répété des logs.
- `wait_existing_campaign.ps1` est l'ancienne attente et ses chemins sont ceux de la première tentative ; **ne pas l'exécuter tel quel**. Une copie neuve pour cette campagne peut attendre seulement le wrapper 17684 validé par sa création. PowerShell 5.1 convertit les dates JSON `/Date(...)` en vrais `DateTime` : utiliser `.ToUniversalTime()`, pas une regex sur leur représentation locale. Les anciens refus de ce lecteur et de l'identité ont été conservés et n'ont arrêté aucune campagne.

## Préparation entièrement acquise

Lire intégralement `docs/SUPERVISION-2026-12-10.md`, le présent relais, `evidence/supervision-20261210/ownership.json` et le rapport de livraison. Le relais précédent `RELAIS-CAMPAGNE-ANDROID-2026-12-10.md` reste historique pour les gels et la première tentative.

Les deux gels authentiques et l'addendum CRLF restent intacts, rapprochement de 188 références SHA `8475fb9cd71283171536275dac3ed820567c8c433a5bd094562f319c334cfc92`. La seule adaptation de version demeure **0.11.0+14**, package `dev.coderebuild.code_libre`, ABI `arm64-v8a`. Les trois scripts audités de livraison et leurs 43 tests n'ont pas changé et ne sont pas à rejouer.

Correction autorisée et arrêtée : `evidence/course-completion-20261210/analysis-repair/addendum.json`, SHA **`d69260677b95c1455c8da7f5d17a4629e6ef13460d3f8004e98eb13f2ffb9b2b`**, auteur `ses_d9e5f1e31ffejFDqjlMm28xaY1`. Neuf fichiers, 52 transformations de style, aucune règle ni suite retirée. Analyse directe `dart analyze --fatal-infos app` code 0. Exports complets avant/après identiques, **36 218 986 octets**, SHA **`904f01fc186b8e5dabd23949aa95c278f5dabdbd256983f9cb3950814dffba98`** : 6 796 leçons, 56 programmes, 560 modules, 306 questions de modules. Les 66 fichiers de tests sont conservés, sauf retrait du seul import redondant. L'addendum systèmes séparé `native-handoff-ml-symbol-addendum.json`, SHA **`af6f5158f6bb438e79c6b0f5daa7e8dd96e6717b09096ce5e66d0f4fee6d539a`**, confirme seulement trois usages ML renommés et le raccord Rust intact.

Préflight neuf `delivery-preparation/preflight-0.11.0-20261210-recovery-1/` **passed à 21:29:13 UTC**. Le helper officiel a rétabli le registre release SHA `462f4a19778f3fe486674c6ab64b62f555095bddb6dfb6690a1d63ad92ef0f54`, revenu temporairement en debug pendant le pub de la première tentative. Catalogue frais vérifié SHA **`d8086e139b07ffe3b63cec23dd74550f87ea866ddd2a0f9447f9fa3ef34dc4c9`**. `prebuild-processes-recovery-final.json` passe après le préflight, aucun concurrent/verrou disponible. Un premier relevé trop tôt avait refusé le seul helper officiel encore en cours, aucun arrêt : conserver ce reçu historique.

Contre-revue finale indépendante **passed** : `chat-audit/recovery-review-authorized-relay-20261210-01/final-review.json`, SHA **`7bbd62770cc40e85aa3aeb621968615ee92b85cab3f4ae4e9a3c5fa5e02aab6c`**, 28 références rehachées, portée complète et 29 refus d'entrées réutilisés avec leur véritable auteur. Le helper `prepare_frozen_manifest.py` SHA **`3b54a23e82c13cf9d442b770a49ac317bb09cce029c343613531e3331c4e610b`** est lié au sceau : **ne plus le modifier pendant cette campagne**.

Nouveaux inputs `delivery-preparation/inputs-0.11.0-20261210-recovery-1/`, **sceau terminal passed à 21:41:50 UTC, 4 205 sources** :

| Fichier | SHA-256 |
| --- | --- |
| `seal-result.json` | `c930553ec579af8e6471725cc456410c24dc558d55cc3c74ca9757f773bbd818` |
| `global-freeze.json` | `7d11e73331c19b1d7420a5ed700c446e8480a3ddf8624aaf30298e02d26ab265` |
| `release-manifest.json` | `df438facc30154a6152a12a2ee944bec27ae143ad80789f7daf5149a32180c17` |
| `frozen-sources.json` | `f546a1bb2089dcee0441d92ef0c0b39a31e288c4de00f336cf812ead746fbf74` |

Ces originaux conservent mon auteur de lanceur. Le changement de propriétaire ne justifie aucune nouvelle entrée ou invocation.

## Auditeurs et coordinations : pas de doublon

- **Inspection du vrai APK réservée à `ses_d9e7bf52bffeQu6BE1rzSFcX7B`**, disponible, preuves `release-audit/`. Après runner réellement terminé code 0, `passed` et sources stables, lui confier **une seule exécution** de `inspect_release_delivery.py --manifest .../inputs-0.11.0-20261210-recovery-1/release-manifest.json`. Ses sorties prévues sont dans le dossier de campagne ; ses compléments sous sa réservation. Demander package/version/code/ABI/signature/certificat, égalité figé/avant/après, SHA/taille, index et tous les octets des 14 ZIP, runtime/manuels des vrais journaux, dix APK historiques intacts. Aucun build ou appareil par lui.
- **Revue salon/outillage achevée par le relais authentique `ses_9b1eb94b60c1c913842f35e3c9ad7a9f`**, son ancien auditeur `ses_d9e7c28adffeTEGDZcZol9sXHT` a eu l'erreur explicite 100 model turns. Handoff persistant réel dans `team-chat/runtime/handoff_ses_d9e7c28adffeTEGDZcZol9sXHT.md`, metadata API `teamChatRelayFrom`, parent actuel validé. L'ancien n'est pas à réveiller. Un doublon temporaire créé par ma liste incomplète, **`ses_d9e210976ffeABlDhw2uunLqj7`**, a été immédiatement interrompu ; état `interrupted`, aucun travail applicatif. Ne pas le reprendre. `duplicate-review-child-interrupted.json` conserve la résolution ; seul le relais authentique signe l'avis final.
- **Préparateur `ses_d9e75646fffe4D8BYj5YAFDNkY`**, remise finie ; ne pas rejouer ses 43 tests.
- Coordinations gelées **`ses_d9e5f1e31ffejFDqjlMm28xaY1`** (commun) et **`ses_d9e63cb92ffeIF5UD6XPQiXlUM`** (systèmes) : mêmes auteurs, aucune source à réattribuer. Si vrai échec ultérieur, corriger avec ses propriétaires dans de nouveaux dossiers et repasser les suites complètes, sans retrait de test ni écrasement des tentatives.

`coordinate.py notice --target ... --text-file ... [--resume]` utilise le vrai schéma API et `OpenCodeAPI` : synthetic attribué, steer, idempotent, reçu sous messages/. Texte dans la réservation supervision. Resume false pour agent actif ; true pour la remise utile de l'inspection à l'auditeur disponible. Pas d'outil subagent exposé ; API authentique via `tools/team_chat/server.py` disponible. Les sessions enfants neuves envoient leur fin au parent ; les historiques notifient directement le propriétaire courant.

## Salon à réattribuer sans perdre l'historique

URL **http://127.0.0.1:8770**. Dernier vrai serveur validé Python **15224**, coordinateur `ses_d9e3cbe75ffeeF9PCMtqBD0GHk`, runtime `evidence/supervision-20261210/team-chat/runtime`. Initial transfert passé avec sept contrôles Chromium, preuves intactes `team-chat/browser-campaign-successor-20261210/` ; préservation 41 reçus/9 mappings/8 handoffs alors. **État courant de passation : 41 reçus, 10 mappings, 9 handoffs, cache 2 000** : le seul mapping/handoff supplémentaire est le vrai relais automatique d'auditeur ci-dessus, autorisé et vérifié. Les originaux et l'archive de 3 146 messages demeurent intacts.

Vérifier une fois HTTP/écouteur/commande/heure de création, arrêter seulement ce serveur Python validé, relancer `tools/team_chat/start_local.py` sur même port/runtime avec TONID coordinateur et relais, plus les trois postes actuels **9b1... audit**, **d9e7bf... APK**, **d9e756... préparation**. Le mapping réel de l'ancien auditeur reste conservé ; n'en inventer aucun pour la supervision. Ne pas redémarrer OpenCode. Adapter `verify_chat_browser.mjs` à TONID, au worker 9b1 réel et à un dossier **neuf** (ex. browser-recovery-final-relay-20261210), puis un seul Chromium read-only, sans --send. Le changement de destinataire le justifie. Mettre PID/preuves/état réels dans les deux registres ; ne pas écraser les anciens dossiers.

## Terminer jusqu'à l'APK réellement vérifié

Après vraie fin de campagne, lire entier `result.json`, `-command.json`, le journal brut terminé et son SHA. Un JSON de commande vide/ouvert ne vaut rien. Si passed/code0/stable, mandater l'inspecteur existant ci-dessus puis lire ses reçus et artefact. `verify_completed_delivery.py --manifest ...` est un contrôleur de rapprochement de supervision préparé mais **pas encore exécuté** ; il vérifie les sources, sceau/captures, preuves, SHA APK, 14 ZIP/100 associations, signature debug, dix APK, douze sauvegardes et onze checksums après livraison, puis les compteurs de journaux. Lire son code avant usage et adapter une assertion de parsing seulement si le vrai format le nécessite ; ne jamais fabriquer de succès ou relancer les suites pour ses propres besoins. Il n'invoque pas l'inspecteur natif et ne remplace pas sa revue indépendante.

Préserver les **10 APK historiques**, baseline `historical-apks-campaign-baseline.json`, total 787 407 612 octets ; 0.10 SHA `5778bd1e986ec95670a138a24941f9b9cbddb2c279275992c4436b0852b542fd`. Les **12 sauvegardes originales** et leur reçu sont dans `delivery-backups/20261210T201840731376Z/`, liens `preserved-history-before-release.json`. Contrôler tous leurs octets et les 10 anciennes lignes de `dist/SHA256SUMS.txt` plus la seule nouvelle. Ne pas annoncer une signature éditeur de confiance : la config reste **Android Debug**.

Finaliser **docs/LIVRAISON-ANDROID-0.11.0-2026-12-10.md**, README (encore en tête de 0.10), SUPERVISION et les deux registres, avec chemin cliquable de `dist/code-libre-0.11.0-arm64.apk`, taille/SHA et résultats réels. Les versions avant ont été sauvegardées sous `recovery-before-docs-and-helper/` et les exports sous les 12 sauvegardes initiales. Pas de commit/push ni installation demandé. **0/56 formations entièrement acceptées, 55 in_progress, ASP.NET blocked, 56 décisions pending**. Limites persistantes : C CLI vrais fichiers/NASM non exécutés ; Verilog arrêté après Code Integrity sans relance ; C/C++/Rust succès distants, Solidity EVM locale JS ; Desktop/DAX/PHP/.NET/Next/Angular/Vue non revendiqués ; huit cahiers recherche non intégrés. Rapports en français naturel et espacés ; la technique Android ne vaut pas acceptation pédagogique. Continuer sans demander de confirmation jusqu'au nouvel APK vérifié.
