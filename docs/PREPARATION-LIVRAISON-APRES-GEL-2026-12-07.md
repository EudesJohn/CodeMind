# Prochaine livraison après gel des contenus

Ce document conserve les conclusions de l'audit indépendant remis par `ses_dae24504affeaPURoKxPO3CCMa` le 7 décembre 2026. Il ne constitue ni un gel de production ni une autorisation de lancer Flutter, pub ou Gradle avant la remise explicite du coordinateur des contenus `ses_dae25ab37ffeN19gAm0hQFXt7V`.

## État constaté par l'auditeur

L'auditeur a recalculé l'empreinte de l'APK historique `dist/code-libre-0.10.0-arm64.apk` : 272 592 178 octets, SHA-256 `5778bd1e986ec95670a138a24941f9b9cbddb2c279275992c4436b0852b542fd`. Les reçus de la campagne 6 et l'installation antérieure restent conservés. Cette observation ne valide pas les sources des nouvelles corrections.

Son inventaire de comparaison a trouvé vingt fichiers surveillés modifiés et dix fichiers Dart supplémentaires depuis cette campagne. Le catalogue historique ne peut donc pas être utilisé pour annoncer une validation des sources actuelles. La dernière intégration de 69 leçons portait `finalGlobal: false`, sans cours accepté après revue.

## Adaptations réservées à la prochaine livraison

| Élément | Contrainte pour la prochaine campagne |
| --- | --- |
| `app/pubspec.yaml` | Nouvelle identité de version, avec un code supérieur à 13 ; transfert explicite du droit de modifier cette métadonnée après gel. |
| `tools/build_android.ps1` | Le nom actuel du livrable ne contient que la version. Changer uniquement le code écraserait encore le même nom d'APK. Préserver l'APK historique et refuser une destination déjà livrée. |
| Lanceur de campagne | Nouveau dossier, journal et reçu ; conserver les lanceurs historiques. Enregistrer version attendue, catalogue final et SHA du reçu de gel. |
| Inspecteur de livraison | Le précédent impose littéralement 0.10.0 et 13. Utiliser un nouvel inspecteur paramétré par le manifeste de livraison, avec sorties inédites. |
| Précontrôle | Les scripts historiques ont des chemins, compteurs et SHA fixés. Construire le contrôle courant à partir de la baseline de 6 548 identifiants et des nouvelles remises. |
| Registre Android généré | Utiliser le helper release corrigé et vérifier son état avant le snapshot ; ne pas exiger un changement artificiel depuis un état dev. Le registre reste surveillé. |
| Revue indépendante de l'APK | Nouvelle sortie de revue ; l'ancien outil écrit un chemin fixe de la livraison historique. |

Les scripts de livraison, leurs nouveaux dossiers de preuves, le registre généré et la version doivent être inclus dans le transfert de responsabilité. Les contenus et les tests communs nécessitant correction gardent un propriétaire explicite. Les dossiers historiques ne deviennent jamais la destination d'une nouvelle inspection.

## Constats à remettre à l'intégrateur

La lecture statique de `app/test/professional_curriculum_test.dart` relève un total sans les ajouts et une exigence de trois questions par activité, alors que les modules disposent maintenant de questions propres, parfois uniques. Ces points n'ont pas été exécutés par l'audit. Il faut vérifier les attentes en préservant les contrats d'identité, d'ordre, de validité des quiz et de persistance ; réduire arbitrairement les assertions ne suffit pas.

Le soutien a ensuite confirmé par Dart pur, sur la photographie isolée historique de 12:19:09, d'autres attentes périmées : `requiresPractice` inclut les ajouts, ce qui affecte les comptes d'activités, de chapitres, de leçons principales et l'hypothèse de dix éléments par chapitre. Sa remise indique 53 cours examinés, 31 affectés et 134 groupes de comparaisons ; **ce ne sont pas 134 tests Flutter exécutés**. Les chemins transmis sont `evidence/quality-supervision-20261207/support/legacy-test-contracts-process.json` et `evidence/quality-supervision-20261207/support/professional-curriculum-test-review.md`. L'intégrateur a reçu la proposition et garde seul la correction des tests partagés avant gel. La supervision ne les modifie pas.

Les remises web v2, languages v02, operations v2 et les corrections mobiles doivent être rapprochées de leur intégration finale et de leurs preuves. Les limites de projets, de matériels et d'environnements ne deviennent pas des succès par compilation Android.

## Remise d'appui reçue après ouverture du salon

Le reçu `evidence/quality-supervision-20261207/support/coordination/sealed-bundles-20261207T194621184586Z.json`, daté de 19:46:21 UTC, porte `passed: true`, une liste de défauts vide et 57 artefacts scellés. Ses 63 contrôles concernent les empreintes, tailles et nombres de fichiers des lots mobile, données/outils et démarrage PowerShell. Ce reçu ne rejoue ni sondes de versions, ni tests de leçons, ni compilateurs et n'attribue aucune acceptation de cours. Le soutien annonce le code de processus 0 dans sa remise.

Le sous-dossier `mobile-tools/stream-workshop` est explicitement exclu de ce scellement. Les quatre tests exacts de l'atelier Dart sous SDK 3.14 et `test` 1.32 restent réservés à `ses_dae1c82c6ffeUjt2HY8KPiqJ8B` ; aucun résultat n'est ajouté à la livraison avant réception et vérification de son propre reçu. Les commandes ne sont pas dupliquées par la supervision.

PowerShell 7 a atteint le chargement de `coreclr.dll`, puis sa sonde a expiré à vingt secondes sans rendre la version. La localisation du binaire est établie, pas son bon fonctionnement. Cette limite reste transmise à l'auteur opérations et à l'intégrateur. Aucun de ces éléments ne constitue un gel implicite ni une autorisation de compilation.

### Remise suivante : gel partiel sciences et timeout Dart

Le seul lot sciences/sécurité a remis un gel de ses écritures de production à 19:47:32 UTC. Le rapprochement du soutien à 19:50:42 UTC conserve quatre contrôles réussis dans `support/coordination/science-freeze-20261207T195042075835Z.json`. Le reçu d'auteur `evidence/course-finish-20261207/sciences-security/production-freeze-supervision.json` porte le SHA-256 `afcc282d1b9e3b3a449e3641df8208b359539f87914ef6b9a235e93173f1387a` ; `professional_sciences.dart` conserve `990e771f9a7dcfd8a10e6334d4b56aba22a09f4edb4d8599e3bf0e2dbcceea84`, identique à sa baseline. Le contrôle du soutien rapporte la déclaration de l'auteur sur l'absence de campagne native ; ce n'est pas une nouvelle inspection de processus par la supervision. Les prérequis cybersécurité, trente modules, projets, propositions et matrices restent ouverts hors production. Aucun cours n'est accepté et ce gel partiel n'autorise pas le build.

Le reçu exact de l'atelier Dart est `support/mobile-tools/stream-workshop/20261207T194127Z/receipt.json`, sous `evidence/quality-supervision-20261207/`, SHA-256 `44c2911b56ef2510fd47797496f9af53650b8f28d03198b666bb336581613925`. Il identifie SDK 3.14, `test` 1.32, la configuration locale et l'extrait exact ; le runner CLI a expiré sans résultat individuel ni fin de runner. **Zéro des quatre tests est confirmé.** Le cas zéro et les deux mutations n'ont pas été lancés. Les empreintes et l'environnement identifié ne remplacent pas ce résultat manquant.

Une hypothèse distincte est maintenant réservée au même agent `ses_dae1c82c6ffeUjt2HY8KPiqJ8B`, sous `support/mobile-tools/stream-direct/` : exécuter le fichier de tests exact en mode direct, après lecture du mécanisme Declarer/Engine/reporter de `test_core` 0.6.20, sans CLI ni installation. Aucun résultat de cette nouvelle tentative n'est encore annoncé. Ne pas dupliquer ce processus, rejouer la CLI ou annoncer un succès à partir de ses seuls fichiers préparés. Seul le coordinateur des contenus peut ensuite transmettre le gel global explicite attendu.

### Résultat ultérieur de l'exécution Dart directe

La nouvelle tentative dispose désormais d'une remise finale distincte : `support/mobile-tools/stream-direct/20261207T195008Z/receipt.json`, sous `evidence/quality-supervision-20261207/`, SHA-256 `952936f636e3059e202684600506c65524ab4272cad7dfc11ac252dc3edcf4d1`. Son manifeste porte `c791e0e7d64213e72ef61d88fb3520be3a2c1d87d63c34d2e0ed27aafd82a5f9`. Le moteur natif de `package:test` 1.32.0 a exécuté le fichier exact en mode direct sous Dart 3.14.0, avec `DART_TEST_REPORTER=expanded`.

| Suite séparée | Résultat enregistré | Code | Durée |
| --- | --- | ---: | ---: |
| Quatre tests de base exacts | 4 réussis, aucun échec | 0 | 16,372 s |
| Cas `[0]` distinct | 1 réussi | 0 | 22,294 s |
| Mutation `yield 0` | 3 réussis, un échec attendu sur « erreur puis fin sans valeur ulterieure » | 255 | 12,502 s |
| Mutation sans nettoyage | 3 réussis, un échec attendu sur « annulation apres une valeur et nettoyage » | 255 | 16,049 s |

Les résultats des mutations restent des contrôles négatifs séparés ; leurs réussites partielles ne s'ajoutent pas aux quatre tests de base. Les fichiers de tests des mutations restent identiques à ceux de la base ; seule la bibliothèque reçoit la mutation prévue. Le champ UTF-8 exact `7342c84acb6bff69c481c5cd2bc407dde6c1794aacc2a8017161ee85d87e6090`, les trois fichiers extraits, configurations, versions et codes d'entrée sont liés aux preuves. Une erreur initiale d'attribution des noms par sous-chaîne a été corrigée sur les sorties conservées, sans retester ni modifier les anciens reçus.

Le rapprochement indépendant du soutien est `support/coordination/stream-direct-handoff-20261207T201644886621Z.json` : lecture des sources et sorties, contrôle des artefacts, sans réexécution. Cette remise lève l'absence de preuve d'exécution de ce contenu précis **en mode direct**. **La commande CLI reste en timeout à 60,518 secondes, sans résultat confirmé** ; elle n'est pas présentée comme réparée. L'auteur mobile doit lier cette preuve à son objectif, le vérificateur décide de l'acceptation, et l'intégrateur possède toute adaptation éventuelle de la présentation. Aucun cours accepté ni gel global ne découle de cette remise. Le soutien indique que ses campagnes bornées sont terminées ; aucun de leurs processus n'est à attendre.

## Remise attendue

Le gel doit fournir l'inventaire global et ses SHA, les auteurs et leurs arrêts d'écriture, les propositions intégrées ou exclues, les décisions de revue, les défauts restants et le périmètre demandé pour la livraison. Après ce gel, une seule campagne conserve toute la chaîne : intégrité et tests documentaires, runtime, dépendances hors connexion, analyse, tests Flutter, exports et références Python/JavaScript/TypeScript, Chromium, préparation release puis Gradle hors connexion.

La fin de livraison exige les codes de sortie, `status: passed`, `failure: null`, `stableSources: true`, le catalogue conforme, puis l'inspection des vrais octets de l'APK : identité, version/code, ABI, signature, ressources et SHA-256. Les compteurs sont ceux de cette nouvelle campagne. L'acceptation pédagogique des cours reste une décision séparée, liée aux sources réellement revues.
