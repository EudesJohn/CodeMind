# Projet Coddy Rebuild

## Jouer à la version 0.12

Dans **Parcours**, choisis un cours ou une spécialité. L’accueil retrouve la première étape guidée manquante. Après la dernière étape d’un cours, tu peux ouvrir les trois jalons de projet, poursuivre la spécialité ou choisir un autre cours. Les activités complémentaires restent facultatives.

**Missions** propose un défi quotidien lié au cours sélectionné. **Entraînement** et **Plus** donnent accès à deux modes indépendants de la progression des cours.

- [Terminal](docs/CONCEPTION-TERMINAL.md) propose une chasse au trésor en dix étapes. Utilise l’indice si tu bloques. La flèche circulaire permet de recommencer après confirmation.
- [Entretien de code](docs/CONCEPTION-ENTRETIEN.md) propose trois problèmes par langage en Python, JavaScript et TypeScript. Chaque problème comporte trois cas publics. Tu peux corriger ton code, consulter un indice ou une solution et reprendre ton brouillon. Le bilan permet de rejouer les problèmes.

Les deux modes utilisent la sauvegarde locale. Leurs résultats restent séparés des XP du cours.

## Coordination et compilation du 13 décembre

Le [salon local](http://127.0.0.1:8770/) réunit les échanges publics. Le responsable peut écrire à la coordination ou choisir un destinataire. Les [instructions de démarrage du salon](tools/team_chat/README.md) et le [suivi des équipes](docs/SUPERVISION-2026-12-13.md) indiquent les attributions et les preuves courantes.

L’[APK Android **0.11.0+14 ARM64**](dist/code-libre-0.11.0-arm64.apk) a été compilé et vérifié le 13 décembre. Les 1 112 tests Flutter et les 400 contrôles Chromium ont réussi. Les 4 214 fichiers surveillés sont identiques avant et après la campagne. Le [rapport de livraison](docs/LIVRAISON-ANDROID-0.11.0-2026-12-13.md) détaille les contrôles, la signature de développement et les empreintes.

Le [bilan des cours du 13 décembre](docs/REMISE-COURS-2026-12-13.md) recense **56 cours et 6 811 activités**, dont 2 311 étapes principales et 4 500 activités complémentaires. Les 16 archives de projets sont reliées aux leçons par 137 associations. Les 56 décisions d’acceptation pédagogique restent en attente.

## Historique des cours et des essais Android des 10 et 11 décembre

Le renfort du 10 décembre raccorde les consignes et projets backend, les corrections des frameworks, les précisions Power BI/Dart et la continuation systèmes. Les archives, leurs associations aux leçons et les références sont réunies dans [la remise commune](docs/REMISE-COURS-2026-12-10.md) et [le bilan systèmes](docs/COMPLEMENTS-SYSTEMES-2026-12-10.md).

Le catalogue vérifié compte **56 cours et 6 796 leçons**, dont **2 296 étapes principales** et **4 500 activités complémentaires** ; les **6 548 identifiants historiques** restent présents. Il distribue **14 archives de projets et 100 associations**. Les 75 manuels locaux, les 715 premiers pas et les 64 projets documentaires sourcés sont détaillés dans [le bilan des cours](docs/ETAT-COURS-0.11.md).

La livraison **0.11.0+14 ARM64** reste ouverte. Après les 12 échecs de la première reprise, les corrections passent les 285 tests Flutter ciblés et le précontrôle. La dernière chaîne complète est ensuite interrompue par le délai de son lanceur pendant les tests Flutter, sans résultat terminal ni nouvel APK. Le 11 décembre, deux équipes reprennent les manques des cours sur des fichiers réservés ; la prochaine compilation attend leurs remises gelées et vérifiées. Le [suivi courant des agents, du chat et de la compilation](docs/SUPERVISION-2026-12-11.md) et le [rapport de livraison](docs/LIVRAISON-ANDROID-0.11.0-2026-12-10.md) relient les états et les preuves. Aucune installation sur téléphone n'est ajoutée par cette livraison.

Le [salon local de l'équipe](http://127.0.0.1:8770/) est remis en service le 11 décembre : sessions réelles, échanges publics et envoi de consignes à la coordination ou à un agent. La connexion OpenCode, l'identité du serveur, la préservation des historiques et le rendu navigateur desktop/mobile sont [vérifiés](evidence/supervision-20261210/coordination-20261211/chat/final-receipt.json).

La réussite technique ne vaut pas acceptation des formations : **0/56 formations entièrement acceptées**, 55 états `in_progress`, ASP.NET Core `blocked` et **56 décisions indépendantes `pending`**. Les exécutions distantes C/C++/Rust, l'EVM locale JavaScript de Solidity et les limites C CLI, NASM, Verilog/Code Integrity, Power BI Desktop/DAX, PHP/.NET et Next/Angular/Vue restent précisées dans les rapports.

## Compléments documentaires et parcours — lot 0.10

La suite de la livraison 0.9 réunit les imports de langages et d'outils, les projets documentaires, les compléments des premiers pas et de nouvelles ressources IA, SwiftUI, sciences, Excel, cybersécurité, Flowbite, Pygame et Unity. Les consignes TypeScript DOM, Angular Homes et le sketch Arduino Blink disposent maintenant de documents propres, raccordés aux projets existants sans changer leurs carnets. La recherche, l'acquisition, les compléments des cours et leurs contrôles ont été répartis entre plusieurs agents ; l'intégration et la validation Android restent centralisées.

Le [suivi du lot 0.10](docs/TRAVAIL-PARALLELE-0.10.md) donne la répartition et la commande d'intégration sans réseau. Le catalogue raccorde **75 manuels et 261 733 sections originales**, avec au moins un texte local pour chacun des 56 cours. Les notices, versions historiques, fichiers manquants et limites d'exécution restent explicites. L'[APK 0.10.0+13 ARM64](dist/code-libre-0.10.0-arm64.apk) est compilé et vérifié par la campagne complète `android-final-6` du 7 décembre 2026 : **25 tests documentaires, 306 tests de manuels, 1 094 tests Flutter, 996 cas Python/JavaScript/TypeScript et 400 contrôles Chromium réussis**, analyse sans anomalie et Gradle `BUILD SUCCESSFUL`. Le résultat et l'inspection finale sont réussis ; les **4 132 fichiers sources surveillés sont identiques** avant et après la campagne. À la demande suivante de l'utilisateur, cet APK a ensuite été **installé sur le Motorola Edge 2024**, en mise à jour de 0.9.0, le **7 décembre à 09:25 UTC** : version, empreinte installée et démarrage confirmés.

L'APK mesure **272 592 178 octets** ; son SHA-256 concorde avec [SHA256SUMS.txt](dist/SHA256SUMS.txt) :

```text
5778bd1e986ec95670a138a24941f9b9cbddb2c279275992c4436b0852b542fd
```

La signature v2 avec la clé de développement locale, l'identité/version, les 17 assets runtime et les 2 217 fichiers de manuels embarqués sont contrôlés. Les résultats exacts, les preuves et la reproduction figurent dans [la livraison 0.10](docs/LIVRAISON-0.10.md) et [le rapport complet](docs/RAPPORT-COMPLET-0.10-2026-12-07.md). L'installation utilise `adb install -r`, sans désinstallation ni commande d'effacement ; son [reçu](evidence/delivery-0.10/phone-install-20261207/installation-verification.json) confirme le même SHA-256 sur l'APK du téléphone et un lancement `Status: ok`. Ce contrôle de démarrage ne valide pas toutes les fonctions ou sauvegardes privées. La signature reste celle de développement locale.

Les variantes répétitives des programmes professionnels deviennent une pratique complémentaire facultative. La progression principale suit une leçon par notion, avec les manipulations réunies dans son carnet ; les anciennes activités, validations, brouillons et XP restent conservés. Le [bilan compilé des 56 cours](docs/ETAT-COURS-0.11.md) compte **2 048 étapes guidées**, dont **715 premiers pas**, et **4 500 activités complémentaires**, ainsi que **64 projets sourcés**. Les 59 nouveaux premiers pas complètent les langages, les jeux et les sciences ; les 6 489 identifiants antérieurs sont conservés dans leur ordre. Le [rapport de progression](docs/PROGRESSION-SANS-QUOTA-0.10.md) distingue les leçons principales du registre historique. Les sections de manuels, tests logiciels et consultations ne servent pas à annoncer que les 56 formations seraient exhaustives.

## Parcours autonomes depuis le début — livraison Android 0.9

Chaque cours reçoit sa propre introduction, un mode d’emploi de son environnement et des notions élémentaires expliquées avant les ateliers. Les préliminaires d’un framework sont repris dans son parcours, même lorsqu’ils appartiennent à un autre langage. Les identifiants et sauvegardes des activités existantes sont conservés. Les références détaillées restent regroupées dans « Documentation ».

Les espaces de code sont étendus aux exemples : édition, enregistrement, copie et reprise du brouillon. L’exécution réelle, l’aperçu HTML/CSS et les contrôles guidés sont des actions distinctes. L’APK **0.9.0+12** est compilé et installé sur le Motorola Edge 2024 : **987 tests Flutter réussis**, empreinte de l’APK installé et démarrage confirmés. Les résultats et limites figurent dans [le bilan de livraison 0.9](docs/LIVRAISON-0.9.md).

## Parcours fondés sur les manuels — travail du 6 décembre 2026

Les cours passent à une progression commune sans quota de leçons : bases, pratique, référence, bibliothèques et projets. Les imports documentaires, leurs limites et leurs commandes de vérification sont décrits dans [docs/manuals/README.md](docs/manuals/README.md). Le bilan généré de couverture distingue les textes réellement intégrés des références et des pages encore manquantes ; il ne constitue pas une validation pédagogique de tous les cours.

## Vérification des éditeurs intégrés

L’[audit des éditeurs](docs/AUDIT-EDITEURS.md) recense les fonctions de chaque cours, les essais effectués et les limites d’exécution. Les sources locales passent 806 tests Flutter, dont 127 scénarios d’éditeurs couvrant les 56 cours. Une perte de saisie pendant la fermeture avec sauvegarde lente a été reproduite puis corrigée. Les essais Android utilisent une application de test séparée.

## Exemples des leçons en français — 0.8.2

Seize blocs des lectures Python disposent désormais d’une adaptation française : commentaires, textes affichés, chaînes de documentation et noms de variables pédagogiques. Les sorties correspondent aux nouvelles entrées et les erreurs natives sont expliquées en français. Chaque adaptation conserve le lien vers son passage original et sa licence. L’APK 0.8.2 est compilé et vérifié : 677 tests Flutter, 25 tests documentaires, 996 essais Python/JavaScript/TypeScript et 400 vérifications Chromium réussis. Voir [la correction des exemples](docs/CORRECTION-CODE-FRANCAIS.md) et [la livraison 0.8.2](docs/LIVRAISON-0.8.2.md).

## Correction du démarrage des cours — 0.8.1

Python et HTML possèdent maintenant un début expliqué dans le parcours : onze lectures pour Python avant le premier atelier sur les fonctions, et six pour HTML avant l’exercice sur `h1`. Les paragraphes et exemples originaux sont lisibles hors connexion, avec leurs sources. La reprise retrouve la première étape manquante, y compris dans une ancienne sauvegarde. Les identifiants, brouillons et points existants sont conservés. Voir [le détail de la correction](docs/CORRECTION-DEBUT-COURS.md). L’[APK 0.8.1](dist/code-libre-0.8.1-arm64.apk) est compilé, vérifié et installé sur le Motorola Edge 2024 : 675 tests Flutter, 25 tests documentaires, 948 cas Python/JavaScript/TypeScript et 400 vérifications Chromium réussis. La mise à jour conserve les données locales et son empreinte a été confirmée sur le téléphone. Voir [la livraison 0.8.1](docs/LIVRAISON-0.8.1.md).

## Directive documentaire du 5 décembre 2026

La nouvelle exigence est une formation fondée exclusivement sur des ressources externes réelles et traçables. Elle remplace les anciennes intentions de rédaction de cours par l’IA et les quotas de contenu mentionnés plus bas. Les cours embarqués sont désormais un héritage à documenter : leurs tests logiciels ne constituent pas une validation de provenance, de licence ou de compétence professionnelle.

L’audit et la conception du moteur sont disponibles dans [docs/documentary/README.md](docs/documentary/README.md). La version locale `0.8.0+8` ajoute une bibliothèque documentaire, les références des 56 cours, 16 documents Python originaux hors connexion, la recherche de passages, les favoris et les notes. Le registre éditorial local et l’acquisition par proxy sont implémentés ; le professeur RAG, la validation pédagogique et les services de production restent ouverts. Voir [le périmètre 0.8](docs/documentary/IMPLEMENTATION-0.8.md) et [le rapport de livraison 0.8](docs/LIVRAISON-0.8.md), avec l’APK, les contrôles et les limites sur appareil. Les éléments de livraison `0.6` ci-dessous sont historiques.

Espace de travail cree le 4 decembre 2026 pour analyser l'application Coddy installee sur le telephone connecte, puis developper une application independante et entierement gratuite avec nos propres fonctionnalites.

## Objectif

Reproduire aussi fidelement que possible les ecrans, les interactions et les parcours observes. Le code, les contenus pedagogiques et les ressources de notre application seront crees pour ce projet. Le nom public et l'identite definitive restent a definir.

## État de l’application

- Dossier du projet : `D:\Coddy-Rebuild`.
- Dépôt Git : [EudesJohn/CodeMind](https://github.com/EudesJohn/CodeMind).
- Téléphone Motorola Edge 2024 sous Android 16 reconnu et autorisé par ADB ; mise à jour vers **0.10.0+13** installée le 7 décembre 2026 à 09:25 UTC, sans désinstallation, empreinte de l'APK installé et démarrage confirmés.
- Application cible : `tech.coddy.coddyapp`, version `2.3.10` (code `163`).
- Application Flutter indépendante dans `app/`, identifiant `dev.coderebuild.code_libre`.
- Le dernier APK compilé et vérifié est la [0.11.0+14 ARM64](dist/code-libre-0.11.0-arm64.apk). La dernière installation vérifiée sur téléphone reste la [0.10.0+13 ARM64](dist/code-libre-0.10.0-arm64.apk).
- Catalogue de **56 cours**, incluant les **18 cours « À découvrir »**, et **24 parcours de spécialité** couvrant tous les cours.
- Les 600 ateliers historiques sont complétés par deux ateliers Python, un JavaScript et un TypeScript.
- La campagne a vérifié **930 cas de référence Python, JavaScript et TypeScript** sur le poste, dont 101 solutions TypeScript compilées en mode strict.
- Le registre courant compte **6 811 activités**, réparties en **2 311 étapes principales** et **4 500 activités complémentaires**. Les 6 807 identifiants précédents conservent leur ordre relatif. Les variantes restent accessibles avec leurs sauvegardes. Voir le [bilan des cours](docs/REMISE-COURS-2026-12-13.md).
- Les 18 cours « À découvrir » conservent leurs six leçons et leurs trois exercices guidés propres au sujet.
- Programme : recherche par notion, filtre par chapitre, étapes à terminer, prérequis, projet et carnet de pratique sauvegardé. Le quiz et un carnet non vide sont requis pour terminer les nouvelles activités. La qualité de leur production reste à vérifier dans l’environnement indiqué.
- **168 dossiers de projets** : prototype, intégration et livraison avec soutenance pour chaque cours. Les critères demandent contrat, production, essais, diagnostic, transfert et exigences propres au domaine. Les preuves et retours de revue sont sauvegardés et copiables en Markdown ; leur présence ne constitue pas une correction ni une certification.
- La progression se complète selon les notions, leurs prérequis et les ressources vérifiées, sans quota de leçons. La relecture pédagogique et les productions exécutées restent nécessaires pour qualifier un parcours de complet ; voir `docs/EXIGENCE-PEDAGOGIQUE.md`.
- Progression locale, reprise des erreurs, missions, série quotidienne, projets HTML/CSS, aperçu Android et personnalisation.
- Aucun compte, abonnement, publicité ou achat intégré dans l’application. Les documents embarqués se lisent hors connexion ; certaines références, ressources de projets et plateformes externes demandent une connexion ou leurs propres outils.
- La parité complète avec les modes de la référence n’est pas atteinte : voir `docs/COVERAGE.md` pour les limites et les vérifications réelles.
- APK local vérifié et installé : `dist/code-libre-0.8.0-arm64.apk` — version `0.8.0+8`, ARM64, Android 7 minimum. Analyse sans anomalie, 663 tests Flutter, 25 tests documentaires et 900 cas Python/JavaScript/TypeScript réussis ; six contrôles de la bibliothèque web ont aussi réussi. Voir [la livraison 0.8](docs/LIVRAISON-0.8.md) pour les preuves et les limites sur appareil.
- APK corrigé installé : `dist/code-libre-0.8.1-arm64.apk` — version `0.8.1+9`, ARM64 ; compilation et contrôles complets réussis, mise à jour sans désinstallation et lancement confirmés sur le téléphone. Voir [la livraison 0.8.1](docs/LIVRAISON-0.8.1.md).

## Organisation

```text
docs/                  Analyse, inventaire et plan de realisation
app/                   Application Flutter Android et tests
evidence/              Captures et releves locaux, exclus de Git
tools/                 Outils de diagnostic et de capture
dist/                  APK locaux et empreintes SHA-256, exclus de Git
```

Le nom de travail est **Code Libre Dev**. Le produit demandé doit être fonctionnel et abouti : une fiche de catalogue ou un écran observé ne compte pas comme une fonction livrée.

## Compiler et installer

Pour reproduire la livraison complète 0.10, utiliser un nom de dossier de preuves encore inexistant ; `android-final-6` et ses reçus restent conservés. Cette commande n'installe pas l'application :

```powershell
python -B -X utf8 evidence/delivery-0.10/run_final_delivery_20261207.py `
  --evidence evidence/delivery-0.10/android-reproduction-1 `
  --catalog evidence/course-completion-0.12/final-catalog.json
python -B -X utf8 evidence/delivery-0.10/inspect_final_delivery_20261207.py `
  --evidence evidence/delivery-0.10/android-reproduction-1
```

La commande réutilise Flutter, Java, Android SDK et Gradle présents sur ce poste. Elle résout les dépendances hors connexion, lance l’analyse et les tests, exporte les programmes, exécute les références Python/JavaScript et compile les références TypeScript avant leurs essais sur le poste, compile l’APK, vérifie sa signature et calcule son empreinte. Le compilateur TypeScript local peut être indiqué par `TYPESCRIPT_COMPILER` ; à défaut, l’outil recherche celui de VS Code.

```powershell
.\tools\build_android.ps1
.\tools\build_android.ps1 -Install
```

Le paramètre `-Install` met à jour notre application sur le téléphone connecté sans désinstaller l’ancienne version. Les identifiants des leçons existantes et le format de sauvegarde sont conservés.

## Observer la référence

Depuis ce dossier, avec le telephone connecte et deverrouille :

```powershell
python tools/coddy_device.py inspect
python tools/coddy_device.py launch
python tools/coddy_device.py capture --label 001-accueil
python tools/coddy_device.py capture --label 002-ecran --image-only
```

L'outil recherche ADB dans le PATH, les variables Android et les emplacements Android identifies sur ce poste. Les options `--adb` et `--serial`, placees avant la commande, permettent de preciser un autre binaire ou telephone. Une capture est refusee si Coddy n'est pas au premier plan.

L'option `--image-only` evite l'extraction de l'arbre UI lorsque l'outil Android n'arrive pas a obtenir un etat inactif.

Voir `docs/EXIGENCE-PEDAGOGIQUE.md` pour les exigences de profondeur, `docs/COVERAGE.md` pour les fonctions et tests de notre application, `docs/COURS-A-DECOUVRIR.md` pour les cours supplémentaires, `docs/PLAN.md` pour la suite et `docs/FEATURES.md` pour l’inventaire de la référence.
