# Recherche ciblée de complétude des projets — 0.11

Les huit projets demandés ont été examinés. **Trois réparations de navigation sont proposées avec des destinations officielles précises : Docker, Arduino et Flutter.** Java possède déjà ses consignes locales. TypeScript DOM et Angular First App nécessitent encore une acquisition réelle. Landmarks reste un projet Apple historique externe ; Chimp dispose d'une autre adresse officielle accessible, sans licence de prose clarifiée.

Ce livrable est limité aux cinq projets `accessStatus: unavailable` et aux trois projets qui sélectionnaient zéro passage. La coordination a demandé d'arrêter la recherche générale sur les 56 cours pour éviter le travail en double. Les premiers constats généraux ont été transmis en cours de mission ; ils ne sont pas transformés ici en un nouvel audit pédagogique des 56 cours.

## État contrôlé et portée des preuves

Ont été lus avant les conclusions : `README.md`, `EXIGENCE-PEDAGOGIQUE.md`, `manuals/README.md`, `manuals/COVERAGE.md`, `LIVRAISON-0.10.md`, les rapports de QA d'intégration, de contrôle des imports, de recherche complémentaire, de progression des frameworks et des applications, ainsi que les bilans des langages et de leurs exécutions externes. Les défauts déjà corrigés dans ces bilans ne sont pas présentés comme encore ouverts.

L'index observé est daté du **6 décembre 2026 à 23:04:28 UTC**, SHA-256 `d73da5c47da975dbfddf1c05af66a0ab5e64b439d5cca5594bea076e770dfc39`. Son empreinte est encore identique au contrôle de 23:42:53 UTC. Les nouvelles consultations retenues sont horodatées du **6 décembre, de 23:36 à 23:42 UTC**, indépendamment des dates antérieures publiées dans l'index. Un même SHA de réponse ne transforme pas un ancien reçu en consultation actuelle.

Le [manifeste de recherche](../tools/manuals/completeness_research_0_11.json) donne les URL exactes, titres, dates, SHA-256, versions, preuves locales et propositions par projet. Ses 35 reçus sélectionnés comprennent une erreur HTTP ; ce nombre ne prétend pas compter toutes les tentatives de la session. Une première campagne a rencontré une panne de transport générale, puis les consultations ciblées ont repris avec succès. Cette panne commune ne démontre aucun lien cassé chez les éditeurs.

Toutes les requêtes ont utilisé `tools/documentary/network.py`, `require_proxy=True`, des hôtes HTTPS autorisés explicitement et la vérification TLS, sans afficher la configuration réseau. Les corps ont été lus et hachés en mémoire. **Ils n'ont pas été conservés dans un nouveau cache d'acquisition ou un dossier de preuves HTTP.** Les extraits et métadonnées servent à cette recherche ; aucun nouveau texte n'est devenu un manuel distribué.

Le manifeste porte donc **`publishable: false` et `mergeReceiptsCompatible: false`**. Il ne satisfait pas le contrat `bodyAsset` de l'outil parent `recheck_project_sources.py` et ne doit pas être envoyé directement à `merge_receipts`. Les huit URL ayant déjà été consultées, cet outil n'a pas été relancé en doublon. Le coordinateur reste propriétaire de la conservation des octets et de la fusion de ses reçus publiables.

La validation locale du livrable a réussi : huit paires cours/projet et clés de carnet contrôlées contre l'index, 35 reçus distincts avec leurs dates et empreintes, correspondance exacte entre chaque URL de remplacement et son propre reçu, quatre parties locales hachées et comptages de sélection reproduits. Les empreintes de l'index, de la couverture et du lecteur sont restées identiques. Le contrôle du titre HTML dans l'outil parent peut encore accepter la coquille Apple ; le présent manifeste la distingue explicitement des consignes DocC. Aucun changement de cet outil, réservé à son propriétaire, n'a été effectué.

## Résultat par projet

| Projet et identité conservée | URL actuelle : résultat réellement reçu | Consignes locales exactes | Action précise proposée |
| --- | --- | --- | --- |
| Java `first-application` | 200, **Your first Java code**, sommaire renvoyant aux premières manipulations | **23 sections**, dont 19 avec prose ou code, et 41 blocs de code ; portée existante correcte | Conserver URL/source/portée ; actualiser seulement la consultation lorsque le coordinateur dispose du reçu publiable. Aucun réimport nécessaire pour ces passages. |
| SwiftUI `landmarks` | 200, **Introducing SwiftUI**, mais HTML limité à une coquille JavaScript | **0** sous `swiftui-tutorial` ; le manuel MIT d'un autre auteur n'est pas le projet Apple | Conserver un accès externe et le contexte historique. Le JSON DocC officiel contient les véritables étapes, sans devenir une permission d'import. |
| Pygame `chimp` | **502** sur le site, répété sur cette route | **0** ; le GameBook préparé ailleurs n'est pas le tutoriel Chimp | Remplacer uniquement l'URL externe par le même article dans le dépôt officiel figé. Droits de prose toujours à clarifier avant import. |
| Docker `workshop` | 301 puis 200 vers **Get started with Docker containers**, réponse Markdown de quatre guides | **57 sections**, 72 blocs de code du véritable atelier Todo historique | Pointer vers sa page officielle GitHub au même commit ; conserver la portée locale de répertoire. Ne pas confondre les quatre nouveaux guides avec l'ancien atelier. |
| Arduino `blink` | 200, sans titre ni consignes extraites du HTML hors scripts | **6 sections de prose**, **0 bloc de sketch complet** ; source Markdown exacte reçue | Pointer vers le même chapitre officiel figé ; prévoir séparément le sketch officiel `Blink.ino`, reçu avec sa déclaration de domaine public. |
| TypeScript `typed-dom` | 200, **DOM Manipulation**, texte effectivement lisible | **0**, malgré le manuel TypeScript local | Garder l'URL ; acquérir réellement cette page précise et ses blocs avant de revendiquer des consignes hors connexion. |
| Angular `first-app` | 200, **Your first Angular app** ; la leçon **Hello world!** est également lisible | **0** dans la portée `first-app/` | Garder identité/URL/portée ; importer la vraie séquence Homes. Les pages locales `learn-angular` appartiennent à un autre tutoriel. |
| Flutter `first-app` | 301 puis 200 vers **Flutter learning pathway**, page d'orientation | **0** pour l'ancienne URL ; **10 sections et 6 blocs de code** pour **Create an app** déjà présent | Remplacer URL et portée par la page exacte `create-an-app`, sans réécrire son contenu ni étendre la sélection à plusieurs applications. |

Les nombres de passages ont été calculés depuis les assets réellement distribués et leurs parties. Les SHA-256 de chacune des quatre parties utilisées pour Java, Docker, Arduino et Flutter correspondent aux empreintes déclarées. Le contrôle suit les égalités de pages et préfixes du `forProject` actuellement présent, après lecture de son code ; il ne constitue pas une exécution Dart ou Flutter de ce lecteur.

## Les cinq anciens projets indisponibles

### Java : les consignes existent déjà

L'[URL actuelle](https://dev.java/learn/first-steps/first-java-code/) répond avec un sommaire. Le projet utilise déjà la portée exacte `https://dev.java/learn/getting-started/`, qui sélectionne 23 sections du manuel. Le [Markdown officiel figé](https://raw.githubusercontent.com/java/devjava-content/5bde67032f9c9d8230a3700d2d700da97bd595d2/app/pages/learn/01_tutorial/01_your-first-java-app/01_getting-started-with-java.md) a été reçu de nouveau : son SHA `3f9b46e5903225f1a85df24ea75619e4e7a85e5180433a5d0bc1bdfc24d71b30` égale celui de la page d'origine dans `pageInventory`. Compilation, création de classe, lancement et diagnostic sont réellement présents.

La nouvelle consultation de l'adresse Web correspondant à la portée locale a reçu un petit HTML sans texte exploitable ; elle n'est donc pas utilisée comme preuve de consignes actuelles. Le Markdown figé et les corps locaux fournissent cette preuve, séparément de l'accès au sommaire public.

La version est celle de `java/devjava-content` au commit `5bde67032f9c9d8230a3700d2d700da97bd595d2`, avec `last_update: 2022-10-29` pour cet article. Le [README de ce commit](https://raw.githubusercontent.com/java/devjava-content/5bde67032f9c9d8230a3700d2d700da97bd595d2/README.md) place le contenu contribué sous **UPL 1.0**, dont le [texte officiel](https://oss.oracle.com/licenses/upl/) a été consulté. Cette permission vise la prose et les exemples identifiés du fichier ; elle ne couvre pas par extension tout Oracle, la spécification Java ou les distributions du JDK.

### SwiftUI : Landmarks est accessible, mais historique et externe

Le HTML de [Introducing SwiftUI](https://developer.apple.com/tutorials/swiftui) requiert JavaScript. Deux ressources officielles DocC ont cependant livré leur vrai contenu : [l'aperçu JSON](https://developer.apple.com/tutorials/data/tutorials/swiftui.json) et [Creating and combining views](https://developer.apple.com/tutorials/data/tutorials/swiftui/creating-and-combining-views.json). Le second contient les étapes de création de Landmarks dans Xcode, la composition des vues, les images et MapKit. Il annonce [un ZIP de projet](https://developer.apple.com/downloads/com.apple.SwiftUI/CreatingAndCombiningViews.zip), **non téléchargé** pendant cette recherche.

Apple avertit explicitement : **« This tutorial no longer demonstrates current SwiftUI or Xcode practices. »** L'ancienneté doit parvenir à l'apprenant. Les instructions mentionnent Xcode 15 ou ultérieur et macOS Sonoma ou ultérieur ; elles ne deviennent pas un parcours actuel complet par une réponse 200.

Les JSON portent les notices Apple, tous droits réservés, et renvoient aux [conditions du site](https://www.apple.com/legal/internet-services/terms/site.html). Aucune permission générale de redistribution ou d'adaptation de cette prose n'est établie. Les fichiers Swift référencés et le ZIP n'ont pas reçu ici une licence distincte confirmée : ne pas leur attribuer Apache du Swift Book ou MIT du manuel Rasmusson. Le projet peut garder son ouverture externe dans un navigateur avec JavaScript ; aucune copie hors connexion n'est proposée sous couvert de cette consultation.

### Pygame : une autre route officielle pour le même Chimp

L'URL publique Chimp reçoit actuellement 502 via le proxy. Le [même article RST dans le dépôt officiel](https://github.com/pygame/pygame/blob/85fda3f719d437cf27106afae8c890e6b88ba5f5/docs/reST/tut/ChimpLineByLine.rst), son [texte brut](https://raw.githubusercontent.com/pygame/pygame/85fda3f719d437cf27106afae8c890e6b88ba5f5/docs/reST/tut/ChimpLineByLine.rst) de 21 482 octets et [examples/chimp.py](https://raw.githubusercontent.com/pygame/pygame/85fda3f719d437cf27106afae8c890e6b88ba5f5/examples/chimp.py) de 5 912 octets ont répondu 200. L'article nomme **Pete Shinners**. Le remplacement proposé vise ce même article au commit `85fda3f719d437cf27106afae8c890e6b88ba5f5` ; il ne remplace pas Chimp par un jeu sans rapport.

Le [README amont figé](https://raw.githubusercontent.com/pygame/pygame/85fda3f719d437cf27106afae8c890e6b88ba5f5/README.rst) distingue **LGPL 2.1 de la bibliothèque** et **domaine public des programmes `examples/`**. Cela donne une base pour le programme Chimp, mais ne confirme pas une permission documentaire pour toute la prose RST. Images et sons nécessaires restent un périmètre distinct. L'action immédiatement proposée est donc une réparation du lien externe ; l'import de prose et la réalisation du jeu restent ouverts.

### Docker : faire correspondre le lien à l'atelier déjà importé

L'[ancienne adresse](https://docs.docker.com/get-started/workshop/) mène désormais à [quatre guides Docker Learn](https://docs.docker.com/learn/paths/get-started-with-docker-containers/). La réponse a un vrai titre Markdown et des liens vers conteneurs, lancement, volumes et Compose ; elle ne contient pas l'atelier Todo complet.

La [page d'entrée de l'atelier historique](https://github.com/docker/getting-started/blob/2fc666a7bcdcf7b80624926413bdc2013849e728/docs/tutorial/index.md) et le [chapitre Our application](https://raw.githubusercontent.com/docker/getting-started/2fc666a7bcdcf7b80624926413bdc2013849e728/docs/tutorial/our-application/index.md) sont accessibles. Leurs textes bruts ont les mêmes empreintes que les originaux décrits par le manuel. La portée existante du répertoire sélectionne déjà les dix chapitres, 57 sections et 72 blocs de code.

La proposition remplace seulement le lien public par la page GitHub d'entrée au commit `2fc666a7bcdcf7b80624926413bdc2013849e728`. **Apache 2.0** du [LICENSE figé](https://raw.githubusercontent.com/docker/getting-started/2fc666a7bcdcf7b80624926413bdc2013849e728/LICENSE) couvre le corpus du dépôt, prose et code, en conservant les notices propres aux dépendances. Cela n'acquiert ni `app.zip`, ni les images, ni une installation Docker. La compatibilité actuelle des anciennes dépendances reste à vérifier dans un vrai moteur.

### Arduino : chapitre présent, sketch encore séparé

Le site Blink a livré un HTML 200 dont le parseur n'extrait pas les consignes hors scripts. La [page GitHub officielle figée](https://github.com/arduino/docs-content/blob/733fec5999a248bf674fad9c51ec5376b2fef9b4/content/built-in-examples/01.basics/Blink/Blink.md) est lisible ; le [Markdown](https://raw.githubusercontent.com/arduino/docs-content/733fec5999a248bf674fad9c51ec5376b2fef9b4/content/built-in-examples/01.basics/Blink/Blink.md) a le SHA `e1bc672d775ee325132ec1285650f65e81ec1b9d047e16cc4bc5b6cafc0ef797`, identique à `pageInventory`. La portée actuelle sélectionne ses six sections.

Le manque concret est plus précis que « aucun texte » : **ces six sections contiennent des explications et appels inline, mais zéro bloc du sketch complet**. Le [véritable Blink.ino officiel](https://raw.githubusercontent.com/arduino/arduino-examples/50b66a3ce1e4e5e69cd96d3af5ca41a3383b311a/examples/01.Basics/Blink/Blink.ino), 1 283 octets, a été reçu au commit distinct `50b66a3ce1e4e5e69cd96d3af5ca41a3383b311a`. Son en-tête nomme notamment Scott Fitzgerald, Arturo Guadalupi et Colby Newman et indique : **« This example code is in the public domain. »**

La prose `docs-content` reste sous **CC BY-SA 4.0** : le [LICENSE](https://raw.githubusercontent.com/arduino/docs-content/733fec5999a248bf674fad9c51ec5376b2fef9b4/LICENSE.md) contient un libellé court incomplet, mais son URL et son texte légal exigent bien ShareAlike. Le code `.ino` possède sa propre déclaration ; elle ne libère pas les schémas. La réparation proposée aligne le lien public sur le chapitre déjà local, puis laisse au lot d'acquisition l'ajout explicite du sketch avec ses crédits. Aucun compilateur, téléversement ou essai matériel n'a eu lieu.

## Les trois sélections locales vides

### TypeScript DOM : une page précise à acquérir

[DOM Manipulation](https://www.typescriptlang.org/docs/handbook/dom-manipulation.html) répond avec de la prose réelle. Le lien d'édition conduit à un [Markdown officiel figé](https://raw.githubusercontent.com/microsoft/TypeScript-Website/4d5141c3fdf9c241ee2f1a8cf9042c7334778924/packages/documentation/copy/en/tutorials/DOM%20Manipulation.md) de **11 219 octets** au commit `4d5141c3fdf9c241ee2f1a8cf9042c7334778924`. Il explique `HTMLElement`, les types DOM, la création et l'ajout d'éléments. La page exacte ne figure pas dans `typescript-handbook.json` ; les chapitres sur les fonctions ou les types ne sont pas ses consignes.

La [licence documentaire de ce commit](https://raw.githubusercontent.com/microsoft/TypeScript-Website/4d5141c3fdf9c241ee2f1a8cf9042c7334778924/LICENSE) est **CC BY 4.0**. Aucune exception de licence de code plus permissive n'a été confirmée pour ses fragments : conserver leur appartenance à ce document, sans déduire MIT ou Apache des outils TypeScript.

L'action est un futur import de cette page, avec ses blocs et URL exactes, puis un contrôle de sélection. Cette référence d'API ne suffit pas à fournir un projet complet avec configuration, compilation, page HTML et tests en navigateur. Ces étapes restent à expliquer et vérifier ; aucune copie locale n'a été créée par cette recherche.

### Angular : importer First App, pas Learn Angular

[Your first Angular app](https://angular.dev/tutorials/first-app) et [Hello world!](https://angular.dev/tutorials/first-app/01-hello-world) sont réellement lisibles. La première page présente une application **Homes**, liste de logements et détails. La seconde donne les manipulations, le téléchargement du point de départ, les fichiers à modifier, `ng serve` et le résultat attendu. Son [README source figé](https://raw.githubusercontent.com/angular/angular/37fba39d56fd05c71b39eaa5ebb3d1760863f1f9/adev/src/content/tutorials/first-app/steps/01-hello-world/README.md) contient **6 202 octets**. Un chemin supposé `first-app/README.md` a répondu 404 : il n'est pas une source prête à importer.

Le site se déclare **v22.3.2+sha-9c3bb23**. Le dépôt `main` a été résolu séparément à `37fba39d56fd05c71b39eaa5ebb3d1760863f1f9` ; ces deux identifiants ne sont pas assimilés. Le pied de page du [site de licence](https://angular.dev/license) distingue **documentation CC BY 4.0** et **code MIT-style**. Le [LICENSE du dépôt figé](https://raw.githubusercontent.com/angular/angular/37fba39d56fd05c71b39eaa5ebb3d1760863f1f9/LICENSE) donne MIT au logiciel et à ses fichiers documentaires associés : conserver la déclaration correspondant à la ressource réellement utilisée.

La portée `https://angular.dev/tutorials/first-app/` est déjà correcte mais ne sélectionne aucune section locale. Les deux pages `learn-angular` présentes appartiennent à un autre tutoriel. Il faut collecter les véritables leçons et fichiers de départ Homes, en traitant les directives `docs-*`. La seule première leçon vérifiée n'est pas l'application complète. Aucun changement d'URL artificiel n'est proposé pour masquer ce manque.

### Flutter : dix sections déjà distribuées peuvent ouvrir les premières consignes

L'ancienne URL `get-started/codelab` mène à l'orientation générale. La page [Create an app](https://docs.flutter.dev/learn/pathway/tutorial/create-an-app) est une destination exacte, consultée, déjà présente dans `flutter-manual.json` : dix sections, six blocs de code, création du projet `birdle --empty`, lecture de `main.dart`, lancement et hot reload. Le manifeste propose **cette URL pour `url` et `scope`**, en conservant `flutter:first-app` et l'alias `flutter-start`.

Cette sélection couvre la création et le lancement du squelette ; elle ne prétend pas livrer tout Birdle. Élargir à `tutorial/` sélectionnerait 175 sections de 15 pages et plusieurs applications, dont un lecteur Wikipedia. Ce serait un autre périmètre que les premières consignes proposées ici.

Le SHA de la réponse actuelle de Create an app diffère de l'ancienne capture décrite dans `pageInventory`. Le changement proposé concerne seulement la navigation vers les textes déjà distribués ; il ne remplace aucun passage par la version en ligne.

Les notices doivent rester attachées à leur provenance : le [LICENSE du dépôt Flutter website](https://raw.githubusercontent.com/flutter/website/main/LICENSE), identique à celui stocké dans le manuel, dit **CC BY 3.0 pour la prose et BSD à trois clauses pour les exemples**. Le [pied de page actuel du site](https://docs.flutter.dev/tos) dit **CC BY 4.0 et BSD à trois clauses**. Ces deux déclarations constatées ne doivent pas être écrasées l'une par l'autre. La proposition de portée n'exige aucune réécriture de la notice locale.

## Transmission au coordinateur

Les clés des carnets restent exactement `manual-project:<courseId>:<projectId>`. Les propositions ne changent aucun ID, brouillon, progression, `requires` ou revue déjà présente. Les changements de portée ou de lien doivent être reportés de façon cohérente sur le projet du cours et sa copie dans l'étape « projets ».

Les reçus d'une ancienne URL restent associés à cette URL. Les trois propositions de remplacement Docker, Arduino et Pygame et celle de Flutter ont chacune un reçu séparé pour leur nouvelle destination. Elles ne peuvent pas recevoir par copie un succès, une date ou un SHA d'une autre page. Le manifeste est une proposition révisable ; le parent conserve la responsabilité de l'intégration et des preuves d'octets exigées par son outil.

Les manques certains restant à fermer dans ce lot sont donc la copie exacte des consignes TypeScript DOM et Angular Homes, le sketch complet du projet Blink dans sa lecture locale, les ressources nécessaires à certaines réalisations, la portée de licence de prose Chimp et le caractère historique/externe de Landmarks. Aucune consultation n'est présentée comme une acquisition, une compilation, une réalisation du projet ou une formation complète. Aucun sous-agent, Flutter, Gradle, pub, achat, appel d'API payant ou intégrateur partagé n'a été lancé par cette mission.
