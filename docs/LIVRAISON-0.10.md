# Compléments des parcours et ressources — 0.10

La version **`0.10.0+13` est compilée, vérifiée puis installée sur le téléphone à la demande de l'utilisateur**. La campagne complète **`android-final-6`**, initialement limitée à la compilation sans installation, a terminé le 7 décembre 2026 à **09:02:36 UTC**, avec un code de commande **0**, `status: passed`, `stableSources: true` et aucune erreur enregistrée. L'inspection finale a également réussi : **4 132 fichiers sources identiques**, zéro différence. L'installation séparée du **7 décembre à 09:25 UTC** met à jour 0.9.0+12 vers 0.10.0+13 et confirme l'empreinte installée ainsi que le démarrage.

## APK livré et preuves finales

| Élément | Résultat vérifié |
| --- | --- |
| Fichier | [code-libre-0.10.0-arm64.apk](../dist/code-libre-0.10.0-arm64.apk) |
| Taille | **272 592 178 octets**, soit environ 260 Mio |
| Application | `dev.coderebuild.code_libre`, version `0.10.0`, code `13` |
| Plateforme | `arm64-v8a` ; Android API 24 minimum, cible API 36 |
| Signature | APK Signature Scheme v2 valide, un signataire `C=US, O=Android, CN=Android Debug` |
| Stabilité | 4 132 fichiers surveillés, zéro différence ; registre Java release inclus |
| Runtime embarqué | 17 assets, 23 652 200 octets, identiques aux sources vérifiées |
| Manuels embarqués | 2 217 fichiers, 466 028 511 octets décompressés ; 75 manuels et 261 733 sections |

SHA-256 de l'APK, confirmé sur le fichier livré et dans [SHA256SUMS.txt](../dist/SHA256SUMS.txt) :

```text
5778bd1e986ec95670a138a24941f9b9cbddb2c279275992c4436b0852b542fd
```

Le certificat de développement a pour SHA-256 `06df799ecc46a5565eec2d33116887ffa7a8a53baf8b07f20137ea03cd8d4eef`. La signature valide ne constitue pas une signature de publication sur une boutique. Les contrôles téléphone décrits plus bas couvrent l'installation, l'identité de l'APK et son démarrage.

La même campagne complète enregistre **25 tests documentaires**, **306 tests de manuels**, **1 094 tests Flutter** et une analyse sans anomalie. Elle exécute **300 cas Python, 300 JavaScript, 300 TypeScript**, avec 100 solutions TypeScript compilées en mode strict, puis **96 cas des exemples Python de démarrage**. Les fondations ont leurs contrôles séparés : syntaxe de 86 exemples Python, de 30 exemples JavaScript et contrôle de 23 exemples TypeScript. Les **300 références HTML/CSS/React** donnent **400 vérifications Chromium, zéro échec**. Gradle termine par `BUILD SUCCESSFUL in 10m 33s` après préparation release et `assembleRelease` hors connexion.

Preuves conservées dans `evidence/delivery-0.10/` : [résultat final](../evidence/delivery-0.10/android-final-6/result.json), [reçu de commande](../evidence/delivery-0.10/android-final-6-command.json), [journal complet](../evidence/delivery-0.10/android-final-6-command.log), [lecture du journal et intégrité des reçus](../evidence/delivery-0.10/android-final-6/campaign-review.json), [inspection finale](../evidence/delivery-0.10/android-final-6/final-inspection.json), [métadonnées aapt](../evidence/delivery-0.10/android-final-6/artifact-badging.log) et [signature/certificat](../evidence/delivery-0.10/android-final-6/artifact-certificate.log). Le SHA-256 du journal complet est `fa62b734b7e3f16778599b0428a6eb75a5477fb4d29e5931064d4dc9923974c3` ; il concorde avec son reçu. Les campagnes précédentes restent historiques.

La [revue indépendante des reçus et des octets de l'APK](../evidence/team-chat-20261207/delivery-verification.json), enregistrée à **09:06:18 UTC**, confirme la même taille, le même SHA-256, la cohérence résultat/reçu/journal et les entrées Android, Flutter, runtime et manuels dans le ZIP de **3 925 entrées**. Elle ne lance aucune seconde compilation ni campagne de tests.

## Installation sur le téléphone à la demande de l'utilisateur

Après la clôture de la livraison sans installation, l'utilisateur a explicitement demandé d'installer l'APK terminé sur le téléphone branché. Le **Motorola Edge 2024** (`ZY22JR5PLH`), sous **Android 16**, est identifié par ADB. Le **7 décembre 2026 à 09:25 UTC**, `adb -s ZY22JR5PLH install -r dist/code-libre-0.10.0-arm64.apk` termine avec le code **0** et **`Success`**, en mise à jour de **0.9.0+12 vers 0.10.0+13**. Aucune désinstallation ni commande d'effacement des données n'est utilisée.

Le gestionnaire de paquets confirme `versionName=0.10.0`, `versionCode=13` et `primaryCpuAbi=arm64-v8a`. Le SHA-256 du `base.apk` réellement installé sur le téléphone est **`5778bd1e986ec95670a138a24941f9b9cbddb2c279275992c4436b0852b542fd`**, identique à l'APK validé. `MainActivity` démarre à froid avec **`Status: ok`**, un temps annoncé de **1 056 ms**, et reste l'activité reprise au premier plan lors du contrôle.

Les commandes, sorties, dates et empreintes sont conservées dans [installation-verification.json](../evidence/delivery-0.10/phone-install-20261207/installation-verification.json), avec [le succès d'installation](../evidence/delivery-0.10/phone-install-20261207/install-update.log), [le SHA installé](../evidence/delivery-0.10/phone-install-20261207/installed-apk-sha256.log) et [le lancement](../evidence/delivery-0.10/phone-install-20261207/launch.log). Aucune recompilation n'est effectuée. Cette vérification ne constitue pas un essai exhaustif de toutes les fonctions, une inspection de chaque sauvegarde privée ni une validation pédagogique des cours. Les quatre documents antérieurs à cette nouvelle demande sont archivés dans `evidence/delivery-0.10/post-install-docs-20261207/before/` ; les reçus de compilation et de revue restent historiques et inchangés.

La [capture après installation](../evidence/prototype/20261207-102641-701045-livraison-0-10-installee.png) et son [arbre XML](../evidence/prototype/20261207-102641-701045-livraison-0-10-installee.xml), à **09:26 UTC**, montrent Code Libre ouvert sur « Tous les apprentissages », avec les parcours JavaScript, TypeScript, React et Next.js visibles.

## Ce qui est intégré

Les 56 cours possèdent un parcours documentaire et au moins un projet sourcé : **64 projets**, dont les 27 propositions apportées aux cours qui en manquaient. Leurs carnets gardent les identifiants `manual-project:<cours>:<projet>`. Le résultat attendu, les notions utiles et les conditions concrètes de réalisation apparaissent avant le carnet pour les projets concernés. Une proposition consultée reste distincte d'un projet exécuté ou corrigé.

Le catalogue raccorde **75 manuels locaux distincts et 261 733 sections originales**. Les **56 cours** disposent d'au moins un texte local, avec **2 141 parties** vérifiées. Le compteur final est généré dans [la couverture documentaire](manuals/COVERAGE.md), après le raccordement des sept nouveaux documents et de la référence C++ étendue à 6 011 pages. Les ressources sont dans leur langue d'origine. Ces volumes décrivent des passages documentaires et ne mesurent pas des compétences acquises.

Les nouveaux corpus de la reprise comprennent le Cookbook OpenAI, une sélection d'auteur SwiftUI, Chemistry 2e, University Physics Volume 1, des chapitres Excel d'OpenStax, OWASP WSTG v4.2 et un complément Flowbite pour Tailwind 4. Ils rejoignent les imports Java, C++, Icarus Verilog, Solidity, Docker, ASP.NET, Arduino, Roblox, Power BI et PLC déjà préparés. Chaque import garde son périmètre, ses notices, ses URL, sa version, ses empreintes et ses limites. Les rapports d'acquisition sont reliés depuis [le suivi du travail parallèle](TRAVAIL-PARALLELE-0.10.md).

Les compléments de la reprise finale ajoutent les sélections Excel Wikibooks, ThePythonGameBook, Unity Wikibooks et les originaux Unity 6000.6, puis les véritables consignes TypeScript DOM, le sketch complet Arduino Blink et le tutoriel Angular Homes. Le second import `tailwind-flowbite` reste exclu de l'index. Les notices Cg et les trois variantes WTFPL du GameBook sont précisées dans les métadonnées ; la reconstruction hors réseau a conservé les identifiants, empreintes de lecture, textes et parties. Les restrictions Unity NC/ND restent attachées aux originaux.

## Corrections de fonctionnement

Le coordinateur accepte le format imbriqué des propositions de projets, rattache les sources réutilisées à chaque cours et actualise leurs titres et URL selon les documents réellement présents. Les étapes importées sont classées explicitement ; les bases Java précèdent réflexion et MethodHandles, les détails internes Solidity restent dans la référence et la référence Arduino n'est plus une introduction obligatoire.

Les portées de projets visent les pages et éditions réellement intégrées. Le lecteur Dart retire entièrement les fragments d'URL : les portées de répertoire Docker et Roblox ouvrent maintenant leurs chapitres. Les projets OpenAI sélectionnent les passages du notebook figé avec leur borne de fin exclusive. Modifier ces portées ne change pas l'identité de leur carnet.

Les repères des premiers pas reconnaissent les URL précises, seules ou après un libellé. Une correspondance locale demande une URL ou une ancre exacte ; les autres URL peuvent être ouvertes explicitement et copiées. La table de compatibilité des anciens libellés distingue les passages locaux relus des pages externes, notamment Docker CLI et OpenPLC.

L'intégration conserve les reçus de disponibilité des projets lorsque leur URL publique n'a pas changé. Importer un manuel n'est pas interprété comme une nouvelle consultation de toutes les consignes de projets.

Les liens Docker, Arduino, Chimp et Flutter sont réparés avec des destinations exactes et leurs propres nouveaux reçus. Huit consultations récentes possèdent des octets conservés et vérifiés avant publication ; une réponse HTML Apple ne devient pas une copie de Landmarks. TypeScript DOM et Angular utilisent leurs nouveaux manuels ; le projet Blink ouvre son sketch intégral, avec le chapitre explicatif conservé dans le parcours. Angular présente les onze sections d'introduction comme préparation puis les quatorze leçons de Homes. La sélection Flutter couvre la création et le lancement du squelette Birdle.

Le cache du lecteur libère les requêtes en échec pour permettre un nouvel essai, sans conserver une erreur comme résultat définitif. La page « Source et licence » présente aussi attribution, version, transformations, liens de provenance et restrictions présentes dans le document. Les 8 tests de reprise et 6 tests de provenance ont réussi dans le ciblage de 40 tests décrit plus bas ; la suite centrale complète de 1 094 tests est également réussie.

La progression principale utilise `learningLessons` ; les variantes répétitives deviennent des activités complémentaires facultatives. Les manipulations restent regroupées dans le carnet principal. Les IDs, brouillons, validations et XP historiques sont conservés. Le [rapport de progression](PROGRESSION-SANS-QUOTA-0.10.md) et le [bilan par cours](ETAT-COURS-0.11.md) distinguent ce changement des manuels et des projets.

Le [lot initial des langages](PROGRESSION-LANGAGES-0.10.md) comptait 253 étapes pour 19 parcours ; les lots frameworks et appliqués en comptaient 219 et 184. La reprise finale ajoute **59 premiers pas** : 16 langages principaux, 11 jeux, 7 sciences et 25 compléments systèmes dans 14 langages. Le catalogue final compte donc **294 premiers pas de langages**, **230 de frameworks et jeux**, **191 de domaines appliqués**, soit **715**. Les 656 adresses de fondations précédentes, leurs titres, exemples et modèles restent conservés dans leur ordre. Les propositions core et games qui répétaient les ajouts restent archivées hors catalogue avec leurs octets.

Le bilan final régénéré depuis le catalogue Dart compilé a terminé avec le code **0** : **2 048 étapes guidées**, **4 500 activités complémentaires**, **715 premiers pas** et **64 projets sourcés**. Les premiers pas font partie des étapes guidées. L'export `evidence/course-completion-0.12/final-catalog.json` a pour SHA-256 `1efe881759ffc3ba74f1ef3dfe444df5ad8996abb82a5e886efdfaaab760b0f7` ; commandes, sorties et empreintes sont dans `evidence/delivery-0.10/final-preflight-5/commands.json`. Le contrôle final conserve les **6 489 identifiants de leçons antérieurs**, leur ordre relatif et les activités facultatives ; il vérifie les raccordements, les originaux inchangés et la liaison des preuves aux champs de code dans `evidence/course-completion-0.12/final-integration/review.json`. Les anciens exports et rapports sont conservés. Le rapport maintient `completionStatus: not_established` pour les 56 cours : ces compteurs ne prouvent pas leur exhaustivité.

Le module PHP JSON distingue désormais objet et liste puis vérifie le champ entier positif ; son exemple autonome passe **18 cas** avec PHP 8.5.13, après reproduction de trois anciens faux positifs. Les exemples ML Ridge, LogisticRegression et PCA sont autonomes et mesurés dans l'environnement isolé CPython 3.14.8 / scikit-learn 1.9.1 déjà préparé : prévisions `[3.4, 6.6]`, classe positive en colonne 0, puis projection PCA `(8, 2)` et deux refus de dimensions. Les programmes exacts, sorties et limites figurent dans [la finalisation](FINALISATION-COURS-0.11.md) et [le suivi qualité](SUIVI-QUALITE-COURS-0.12.md). Aucun score de généralisation ou de calibration n'est déduit des données fictives.

Le lot d'[exécution ciblée](EXECUTION-CIBLEE-COURS-0.12.md) remet **89 contrôles supplémentaires** Python, navigateur/TypeScript, Dart et SQLite, avec **20 résultats antérieurs réutilisés**. Les trois remises et leurs 18 champs de code sur 15 leçons sont liés aux empreintes finales sans répéter les exécutions. Les quatre tests de l'atelier `package:test 1.32.0`, qui demande Dart >=3.11, restent non exécutés avec le SDK 3.10.3 du poste ; le générateur et les contrats du lanceur natif sont contrôlés séparément. Les tests Flutter de l'application restent une autre suite.

Le [contrôle de compatibilité Pyodide](EXECUTION-PYODIDE-COMPATIBILITE-0.11.md) oriente vers CPython sur ordinateur les exemples qui créent des processus, des threads réels ou utilisent des services réseau absents. Les alias d'imports et les appels système examinés gardent ce contrat. `asyncio.to_thread` reste disponible dans le WebLoop embarqué parce qu'il exécute la fonction sur le thread courant ; cela ne fournit pas du parallélisme. Les preuves distinctes comprennent 13 tests Dart du classificateur, 16 contrats du Worker réel et 27 cas du moteur, sans requête extérieure. Ces essais Chromium ne sont pas présentés comme des essais sur téléphone.

La récupération depuis l'APK 0.9 a restauré **37 reçus datés**, dont cinq sources de projets indisponibles lors de leur consultation d'origine. L'identité et l'URL publiques doivent correspondre ; une entrée plus récente déjà présente n'est pas remplacée. La source de récupération et ses empreintes restent consignées dans `evidence/parallel-0.10/coordinator/project-receipts-from-0.9.json`.

## Vérification et reproduction

La reconstruction de l'index réutilise les fichiers acquis sans réseau :

```powershell
python -B -X utf8 tools/manuals/integrate_parallel.py --all-deliveries --check
python -B -X utf8 tools/manuals/integrate_parallel.py --all-deliveries
python -B -X utf8 tools/manuals/verify_manuals.py --report
```

Le contrôle final d'intégrité des sources a terminé avec **75 manuels et 261 733 sections**, code 0. La campagne enregistrée dans `evidence/course-completion-0.11/integration/published-index/verification.json` conserve les identités des 64 projets, les sources antérieures, les copies des projets dans leurs étapes et les restrictions Unity. L'index a pour SHA-256 `b4c5aa1da398b6e1823dfb7239c2a67834593a13cc6a1bbb218e29dd5202b4e2`.

L'extension C++ remplace la sélection de 230 pages par les 6 011 pages de l'archive : ses 36 958 sections et 192 362 blocs originaux sont vérifiés contre la compilation et leurs 289 parties. Les contrôles ciblés précédents des imports OWASP, IA/SwiftUI, OpenStax et Flowbite restent dans leurs rapports. À la reprise finale, les **14 tests de l'intégrateur** et les **14 tests des ressources restantes**, après précision des notices, ont réussi. Les nouveaux raccordements de projets et les tests Flutter font l'objet des contrôles de publication suivants ; ces nombres ne se substituent pas à la campagne finale.

Le banc du **lecteur Dart de production** a réussi sur six projets après publication, avec index et lecteur stables pendant le contrôle et **16 parties** vérifiées par SHA-256 :

| Projet | Sections sélectionnées | Blocs de code |
| --- | ---: | ---: |
| TypeScript DOM | 11 | 11 |
| Angular Homes, quatorze leçons | 140 | 75 |
| Arduino Blink, sketch complet | 1 | 1 |
| Flutter, création et lancement | 10 | 6 |
| Java, première application | 23 | 41 |
| Docker, atelier historique | 57 | 72 |

Les **242 sections et 206 blocs de code** sont des consignes sélectionnées, sans revendication d'exécution des projets. Les onze sections de préparation Angular restent affichées séparément. La preuve `evidence/course-completion-0.11/project-readings-after/verification.json` conserve ce résultat ; `project-readings-before/` reproduit les quatre défauts initiaux : sélections TypeScript, Angular et Flutter vides, et chapitre Blink sans sketch complet.

La première campagne sur les sources gelées, `android-final-3`, a terminé avec **25 tests documentaires et 306 tests de manuels réussis**, une analyse Flutter sans anomalie, puis **1 082 tests Flutter réussis et quatre échecs**. Elle s'est arrêtée avant la compilation. Les erreurs provenaient de deux listes de test restées sur l'ancien raccordement : manuel Godot absent des références chargées, et nouvelle lecture TypeScript DOM absente des compteurs, de l'ordre attendu et du préchargement du test de projet. La correction ne change que ces deux fichiers de tests ; la comparaison des sources de production, du registre et de l'index reste identique.

Le ciblage après correction du parcours TypeScript a réussi : **40 tests, zéro échec**, dont les **8 tests cache**, les **6 tests de provenance**, les **5 tests des langages**, les **13 tests du classificateur** et les **8 tests du parcours**. Les assertions vérifient aussi les onze sections DOM sélectionnées et le carnet persistant, sans attribuer de validation de leçon ou de XP. Les résultats sont conservés dans `evidence/delivery-0.10/flutter-regressions-1/`. La reprise complète dispose de son propre dossier `android-final-4` et d'une sortie de commandes persistante.

Avant cette reprise, les **4 tests frameworks corrigés** ont réussi et le bilan a été recontrôlé avec l'export final inchangé, code **0**. Les deux fichiers de tests sont formatés sans changement restant. Ces trois contrôles sont consignés dans `evidence/delivery-0.10/final-preflight-4/verification.json`.

Le complément C du parent a vérifié **cinq programmes actuels** et **six variantes distinctes** avec le Clang portable déjà présent, en mode C17 avec `-Wall -Wextra -Werror`. Les sorties, statuts d'erreur attendus et octets des exemples correspondent aux contrats conservés dans `evidence/course-completion-0.11/c-execution/measurement.json`. La liaison sans définition de `prix` doit échouer ; les cas de fichier absent et d'allocation refusée ont leurs propres résultats attendus. Ces essais natifs sur ordinateur n'exécutent pas GCC ni Android et ne certifient pas tous les comportements du langage. Les autres campagnes externes restent liées à leurs snapshots et périmètres respectifs.

La campagne `android-final-5` échoue avant Gradle : **25 tests documentaires**, **306 tests de manuels**, analyse sans anomalie, puis **1 089 tests Flutter réussis et cinq échecs**. Les trois assertions appliquées restaient sur l'ancien inventaire, un test de provenance refusait les URL externes déjà consultées et un test de clic Kubernetes n'attendait pas le défilement. Trois fichiers de tests sont corrigés, avec conservation des assertions historiques et des reçus ; les **17 tests ciblés passent** dans `evidence/delivery-0.10/flutter-regressions-2/`. Les 4 131 empreintes de la campagne échouée sont identiques après exécution. Aucun APK n'est attribué à cette campagne.

La campagne réussie est enregistrée dans `android-final-6`. Pour reproduire la livraison complète, choisir un **nouveau dossier inexistant** et conserver tous les précédents ; l'exemple ci-dessous utilise `android-reproduction-1` :

```powershell
python -B -X utf8 evidence/delivery-0.10/run_final_delivery_20261207.py `
  --evidence evidence/delivery-0.10/android-reproduction-1 `
  --catalog evidence/course-completion-0.12/final-catalog.json
python -B -X utf8 evidence/delivery-0.10/inspect_final_delivery_20261207.py `
  --evidence evidence/delivery-0.10/android-reproduction-1
```

La chaîne vérifie les imports, recontrôle la correspondance du bilan des cours avec les sources, analyse l'application, lance les tests Flutter, exporte les programmes, contrôle les exemples et compile Android. Elle définit `MANUALS_DART` pour inclure les bancs indépendants du lecteur. Un verrou évite deux campagnes simultanées ; les sources applicatives, les outils et le registre sont hachés avant et après. Le contrôle `verify_manuals.py --apk <fichier.apk>` compare l'index, chaque manuel publié et toutes ses parties à leurs octets effectivement présents dans l'APK. Il refuse un fichier manquant, dupliqué ou différent. Le moteur d'exécution embarqué garde son contrôle séparé. La configuration release utilise toujours la clé de développement locale ; la vérification de signature n'en fait pas une signature de publication sur une boutique.

La préparation conserve `--no-pub` et génère explicitement le registre Android release avec `tools/prepare_android_release.dart`, en utilisant les classes du SDK Flutter installé. Ce SDK saute cette génération avec `--no-pub`, ce qui laissait le plugin de tests de développement dans le registre alors que Gradle l'exclut du mode release. L'appel explicite retire ce plugin sans nouvelle résolution de dépendances ; son exécution et les empreintes du registre sont dans `evidence/delivery-0.10/release-registration-6b/verification.json`. Ce petit adaptateur dépend de l'API du SDK local et doit être revérifié lors d'une mise à jour Flutter.

Le journal réussi conserve aussi les avertissements des outils présents : version XML du SDK Android plus récente que celle comprise par un outil, fonctions Gradle dépréciées avant Gradle 10 et avertissement Java d'accès natif d'apksigner. Les commandes terminent avec le code 0. Ces avertissements ne sont pas effacés des preuves et aucun runtime supplémentaire n'est installé pour cette livraison.

Le chat d'équipe développé séparément peut continuer ses écritures pendant cette campagne. Après vérification de son indépendance des sources/configurations Flutter et des outils de livraison, **seul `tools/team_chat/` est exclu explicitement du contrôle de stabilité**, avec déclaration `sourceSnapshotExclusions` dans le résultat. Les autres sources surveillées, le catalogue et l'intégralité des contrôles Android restent inclus. Les données et journaux du chat sont dans son propre dossier de preuves.

## Limites restantes

Les files partielles et pages non intégrées restent déclarées, notamment pour Java. C++ couvre le texte de son archive fixée, sans être présenté comme une copie de la norme ISO ou de tout le site actuel. Les figures, vidéos, simulations, classeurs et ressources externes dont les manuels ont besoin ne sont pas tous embarqués. Les transcriptions des formules scientifiques préservent leur structure ; elles ne reproduisent pas la typographie bidimensionnelle des livres.

Les instantanés historiques restent nommés : manuels Power BI et atelier Docker, ressources SwiftUI, modèles/API des notebooks, livres OpenStax de 2024, GameBook Python 2.7/3.4/Pygame 1.9, shaders Unity Built-in et série de projet Tailwind 1. Les sélections ne deviennent pas des documentations actuelles exhaustives par leur intégration. Unity 6000.6 est une édition identifiée, sans revendication de dernière version. Landmarks reste un tutoriel Apple historique externe. Le texte Chimp n'est pas redistribué sous une licence de prose non établie ; son lien officiel figé reste accessible séparément du GameBook.

Les moteurs intégrés restent Python standard, JavaScript, TypeScript et SQLite ; HTML/CSS utilisent l'aperçu. Les autres compilateurs, frameworks, logiciels métier et matériels demandent leur environnement réel. Les appels de modèles payants, les projets expérimentaux ou matériels et les productions ouvertes ne reçoivent aucune validation inventée. La relecture approfondie, l'évaluation indépendante, les services en ligne, le professeur documentaire et les autres lots fonctionnels restent ouverts.

La [recherche de finalisation](RECHERCHE-FINALISATION-COURS-0.11.md) documente les pistes des dix-neuf langages, de Pygame et de Unity pour les prochains lots. Ses 74 URL citées, 79 preuves sélectionnées et 69 correspondances avec des documents déjà intégrés distinguent les acquis documentaires des branches futures. Cette recherche n'ajoute aucun contenu pédagogique, import ou environnement d'exécution. Une source trouvée ne vaut pas une leçon expliquée, exercée et vérifiée.
