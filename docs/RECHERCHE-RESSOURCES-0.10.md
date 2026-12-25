# Recherche de ressources documentaires — 0.10

Consultation du **6 décembre 2026**, pour les vingt cours sans manuel hors connexion dans `docs/manuals/coverage.json` généré à 14:20 UTC. Les décisions ci-dessous portent sur les sources et leurs droits, pas sur des imports réalisés ni sur la validation pédagogique des cours.

Le [relevé JSON](manuals/research-0.10.json) contient **20 cours, 30 fiches de sources et 104 constats d'accès**, avec URL, empreintes des corps reçus, versions, formats, droits et limites. Certains constats sont des refus ou de simples requêtes HEAD ; ce nombre ne mesure donc ni des chapitres intégrés ni des pages toutes distinctes.

Seize cours disposent d'au moins une ressource réutilisable identifiée, souvent partielle. Pour **Solidity** et **Pygame**, l'acquisition est techniquement possible mais la portée de la licence du texte mérite une confirmation. Pour **Unity** et **Excel**, les ressources vérifiées restent propriétaires, sans autorisation documentaire établie, ou sous clauses NC/ND. Aucun cours n'est déclaré complet.

## Choix directement utiles aux agents d'import

| Cours | Source à privilégier | Droits du texte vérifiés | Couverture ou réserve principale |
| --- | --- | --- | --- |
| Java | Wikibooks, en repli ; contributions Dev.java à examiner | CC BY-SA 4.0 ; UPL seulement pour le contenu contribué identifié | Livre d'âge variable ; ne pas étendre UPL à tout Oracle |
| C++ | C++ Programming, Wikibooks | CC BY-SA 4.0 | Le livre avertit qu'il décrit surtout C++11 |
| Verilog | FPGA Design Elements, Charles Eric LaForest | MIT explicitement pour le livre entier | Éléments de conception et pratique ; pas initiation exhaustive |
| Solidity | Manuel officiel 0.8.30 figé | GPL du projet constatée ; portée propre au texte encore incertaine | Ne pas attribuer CC BY au manuel à partir d'une icône |
| SwiftUI | Tutoriels originaux de Jonathan Rasmusson | MIT, documentation du dépôt incluse | Exclure les reprises Stanford/WWDC/Apple non justifiées |
| Unity | Manuel officiel 6000.6 comme lien | CC BY-NC-ND 4.0 ; code sous Unity Companion License | Pas de traduction/adaptation distribuée sous ce seul régime |
| Pygame | RST officiels 2.6.1, après clarification documentaire | LGPL annoncée pour la bibliothèque ; inventaire Debian comme preuve secondaire | Domaine public des exemples ≠ domaine public des tutoriels |
| Roblox | Roblox/creator-docs | Prose CC BY 4.0 ; exemples MIT | Markdown enrichi, includes et YAML d'API |
| Excel | Beginning Excel, si contexte compatible avec NC ; sinon liens | CC BY-NC-SA pour ce livre | Édition ancienne ; Microsoft Support sans licence ouverte confirmée |
| AI Prompts | OpenAI Cookbook, guide GPT-5 | MIT sur les fichiers documentaires du dépôt | Guide spécifique à une famille de modèles |
| Docker | docker/docs au commit indiqué | Apache 2.0 explicitement pour le dépôt documentaire | Arborescence actuelle différente de l'ancien atelier |
| AI Engineering | OpenAI Cookbook, notebook Search-Ask/RAG | MIT sur le notebook ; données à examiner séparément | Projet précis, pas formation de production complète |
| Arduino | docs-content + reference-en | CC BY-SA 4.0 et CC BY-SA 3.0 respectivement | Deux corpus et deux versions de licence à conserver |
| ASP.NET Core | dotnet/AspNetCore.Docs | Texte CC BY 4.0 ; code MIT | Filtrer les monikers et les versions futures |
| Chemistry | Chemistry 2e, instantané OpenStax de 2024 | CC BY 4.0 au commit vérifié | Le site actuel est passé à CC BY-NC-SA 4.0 |
| Cybersecurity | OWASP WSTG versionné ; NIST CSF en complément | CC BY-SA 4.0 ; permission NIST des publications techniques | WSTG couvre le web ; PDF CSF non obtenu, HTTP 406 |
| Physics | University Physics, instantané OpenStax de 2024 | CC BY 4.0 au commit vérifié | Volume 1 seulement pour l'échantillon ; volumes 2/3 à traiter séparément |
| PLC | Socratic Instrumentation / Lessons In Industrial Instrumentation | CC BY 4.0 explicitement pour les œuvres de Kuphaldt | Index PLC lu ; gros livre et archive vérifiés seulement par HEAD |
| Power BI | Ateliers officiels MicrosoftLearning PL-300 | MIT incluant la documentation du dépôt | Ateliers, pas manuels MOC commerciaux ni licence de tout Learn |
| Tailwind CSS | Flowbite comme complément ; site Tailwind comme lien | Docs Flowbite CC BY 3.0 ; site Tailwind explicitement propriétaire | Bibliothèque de composants, pas référence complète Tailwind |

Les statuts et licences sont à conserver au niveau de chaque source. Une ressource partielle libre ne rend pas libres les autres documents du même cours.

## Résultats par cours

### 1. Java

Le [livre Java Programming](https://en.wikibooks.org/wiki/Java_Programming) et sa page [Getting started](https://en.wikibooks.org/wiki/Java_Programming/Getting_started) ont répondu 200 avec du texte réel. Le pied de page donne **CC BY-SA 4.0 pour le texte**. Les révisions relevées sont `4621916` pour le sommaire et `4449467` pour cette page. Le livre annonce bases, objets, collections, exceptions et concurrence, mais contient aussi des sujets anciens comme applets, RMI et EJB.

Route exploitable : HTML MediaWiki, chaque sous-page figée par son propre `oldid`, avec attribution et historique. **Figer le sommaire ne fige pas les chapitres.** Images et illustrations demandent leurs propres crédits.

Le [README Dev.java au commit `5bde67032f9c9d8230a3700d2d700da97bd595d2`](https://raw.githubusercontent.com/java/devjava-content/5bde67032f9c9d8230a3700d2d700da97bd595d2/README.md) dit exactement : « Contributed content is made available under the UPL license ». La [licence UPL 1.0 consultée](https://oss.oracle.com/licenses/upl/) couvre aussi la documentation. Un [article Markdown réel sur le premier programme](https://raw.githubusercontent.com/java/devjava-content/5bde67032f9c9d8230a3700d2d700da97bd595d2/app/pages/learn/01_tutorial/01_your-first-java-app/01_getting-started-with-java.md) est accessible, avec compilation, JDK et diagnostic. Cette déclaration reste limitée au **contenu contribué identifié** : elle ne suffit pas à copier indistinctement [dev.java/learn](https://dev.java/learn/), dont le pied de page affiche « All rights reserved », ni les [spécifications Java SE Oracle](https://docs.oracle.com/javase/specs/). Ces dernières restent des liens tant que leurs permissions propres ne sont pas établies.

### 2. C++

[C++ Programming](https://en.wikibooks.org/wiki/C%2B%2B_Programming) est accessible sous CC BY-SA 4.0 pour le texte. Le [sommaire à la révision `4672366`](https://en.wikibooks.org/w/index.php?title=C%2B%2B_Programming&oldid=4672366) a été ouvert ; une [page substantielle sur le code](https://en.wikibooks.org/wiki/C%2B%2B_Programming/Programming_Languages/C%2B%2B/Code) a été lue. Le livre avertit lui-même qu'il décrit surtout **C++11**, alors que C++14/17/20/23 et les travaux suivants existent. Il convient à un repli introductif attribué, avec relecture des pratiques anciennes, pas à une promesse de référence moderne exhaustive. Acquisition par sous-pages HTML et révisions individuelles.

Le [draft sur eel.is](https://eel.is/c++draft/) est lisible, mais la licence du générateur HTML ne vaut pas permission de republier le texte normatif. La [licence C++ Core Guidelines réellement lue](https://raw.githubusercontent.com/isocpp/CppCoreGuidelines/master/LICENSE) limite copie, usage et dérivés à « personal or internal business use only » : ne pas la présenter comme une licence générale de redistribution. La [page de droits cppreference](https://en.cppreference.com/w/Cppreference:Copyright) a répondu 403 ; ses droits n'ont donc pas été validés ici.

### 3. Verilog

[FPGA Design Elements](https://fpgacpu.ca/fpga/) de Charles Eric LaForest fournit une preuve documentaire particulièrement claire : [legal.html](https://fpgacpu.ca/fpga/legal.html) applique MIT à « the entire contents of this book », sauf exception explicite. L'[outline](https://fpgacpu.ca/fpga/outline.html) donne le dépôt de l'auteur et explique comment ouvrir une copie locale.

Le commit retenu est **`2450a548eeee2a4dc1c06878b7c00617dd94e2a8`** de `laforest/FPGADesignElements`. [Index HTML](https://raw.githubusercontent.com/laforest/FPGADesignElements/2450a548eeee2a4dc1c06878b7c00617dd94e2a8/index.html), [licence](https://raw.githubusercontent.com/laforest/FPGADesignElements/2450a548eeee2a4dc1c06878b7c00617dd94e2a8/legal.html) et [Verilog Coding Standard](https://raw.githubusercontent.com/laforest/FPGADesignElements/2450a548eeee2a4dc1c06878b7c00617dd94e2a8/verilog.html) ont tous répondu 200. Le dépôt contient directement HTML et sources `.v` commentées ; une archive ou un clone du commit peut fournir la copie locale, sans reconstruire le site. Conserver notice MIT et copyright de cette édition.

Ce livre explique éléments de logique, conception, règles Verilog-2001 et handshakes. Son standard de codage suppose déjà la connaissance du langage. L'auteur précise que les paramètres par défaut des modules sont volontairement inutilisables : les exemples doivent être instanciés et paramétrés. Il ne couvre pas une méthodologie exhaustive de vérification.

Le [manuel Icarus](https://steveicarus.github.io/iverilog/usage/) et son [Getting Started en RST](https://raw.githubusercontent.com/steveicarus/iverilog/master/Documentation/usage/getting_started.rst) sont accessibles, avec compteur et testbench. La GPL du simulateur et l'inventaire Debian du paquet ne suffisent pas ici à attribuer avec certitude une licence propre à toute la prose RST. Le [stub Wikibooks Verilog](https://en.wikibooks.org/wiki/Programmable_Logic/Verilog), bien que sous CC BY-SA, se déclare incomplet et ne remplace pas un manuel.

### 4. Solidity

Le [manuel officiel 0.8.30](https://docs.soliditylang.org/en/v0.8.30/) et son [index source RST](https://raw.githubusercontent.com/ethereum/solidity/v0.8.30/docs/index.rst) ont été lus. Le tag résout vers **`73712a01b2de56d9ad91e3b6936f85c90cb7de36`** ; l'ancien dépôt `ethereum/solidity` redirige vers `argotorg/solidity`. Les toctree donnent une acquisition exploitable : introduction, exemples de vote et d'enchères, types, contrats, compilateur, ABI, stockage, sécurité, Yul et SMT. Le manuel annonce aussi des exports HTML/PDF/EPUB via Read the Docs, non téléchargés ici.

La preuve juridique reste **conditionnelle pour le texte** : le [README](https://raw.githubusercontent.com/ethereum/solidity/v0.8.30/README.md) et [LICENSE.txt](https://raw.githubusercontent.com/ethereum/solidity/v0.8.30/LICENSE.txt) annoncent GPL-3.0 pour Solidity, mais `docs/LICENSE` est absent et aucune déclaration documentaire séparée n'a été trouvée dans les pages lues. Les [Credits and Attribution](https://raw.githubusercontent.com/ethereum/solidity/v0.8.30/docs/credits-and-attribution.rst) donnent CC BY 4.0 **à une icône Font Awesome**, ce qui n'autorise pas à placer le manuel entier sous CC BY. Conserver ce point ouvert avant publication. L'édition figée n'est pas une recommandation de compilateur de production en décembre 2026.

### 5. SwiftUI

Le dépôt d'auteur [jrasmusson/swiftui](https://github.com/jrasmusson/swiftui), figé à **`aefd7fea8d73d2c12ffc4f9e45197f81f7f60307`**, possède une [MIT incluant expressément les fichiers documentaires](https://raw.githubusercontent.com/jrasmusson/swiftui/aefd7fea8d73d2c12ffc4f9e45197f81f7f60307/LICENSE). Les pages originales [Text](https://raw.githubusercontent.com/jrasmusson/swiftui/aefd7fea8d73d2c12ffc4f9e45197f81f7f60307/Controls/Text/README.md) et [Data Flow in SwiftUI](https://raw.githubusercontent.com/jrasmusson/swiftui/aefd7fea8d73d2c12ffc4f9e45197f81f7f60307/Dataflow/HowItWorks/README.md) sont réelles et lisibles. Route : Markdown et Swift au commit, sélection des contrôles, mise en page, état, navigation et réseau ; attribution et notice MIT.

Ne pas importer aveuglément les répertoires `Stanford/`, `WWDC/`, les copies de documents Apple, vidéos et médias de tiers. La MIT générale du dépôt ne démontre pas que l'auteur peut concéder tous les contenus repris. La collection comporte aussi des pratiques historiques ; Observation moderne et SwiftData n'ont pas été validés.

Les [tutoriels Apple](https://developer.apple.com/tutorials/swiftui) et la [référence SwiftUI](https://developer.apple.com/documentation/swiftui) ont répondu 200 avec leurs titres, mais le corps reçu est une coquille de rendu JavaScript. Aucune licence ouverte de leurs explications n'a été établie. Les [conditions Apple](https://www.apple.com/legal/internet-services/terms/site.html) restreignent la republication hors permissions explicites. Garder ces liens ; la licence ouverte du livre Swift et celle des exemples de code ne s'étendent pas automatiquement au tutoriel SwiftUI.

### 6. Unity

Le [manuel Unity 6.6 / 6000.6](https://docs.unity.com/en-us/engine/6000.6/manual) est réellement accessible. La [page de droits versionnée](https://docs.unity.com/en-us/engine/6000.6/manual/terms-of-use) et les [Documentation Terms of Use](https://unity.com/legal/docs-terms) concordent : **texte sous CC BY-NC-ND 4.0**, extraits de code sous **Unity Companion License pour les projets dépendants de Unity**.

Ce régime permet certains partages inchangés non commerciaux, avec attribution ; il ne permet pas une traduction ou adaptation distribuée sous cette seule licence, ni une redistribution pour tous usages. La permission supplémentaire concernant l'usage d'outils IA a une portée spécifique et ne constitue pas un droit général de republier un manuel adapté. Le site expose des variantes Markdown, mais un format téléchargeable ne modifie pas les droits. Conserver le lien officiel, sans faire passer le manuel pour un texte librement adaptable. Aucune alternative exhaustive vérifiée dans cette mission.

### 7. Pygame

Les sources officielles **2.6.1**, commit **`b92c0da9d1b5eba6c813138790fc1ab6cea0252c`**, sont disponibles : [index RST](https://raw.githubusercontent.com/pygame/pygame/2.6.1/docs/reST/index.rst), [tutoriel Chimp](https://raw.githubusercontent.com/pygame/pygame/2.6.1/docs/reST/tut/ChimpLineByLine.rst) et [procédure documentaire locale](https://raw.githubusercontent.com/pygame/pygame/2.6.1/docs/README.md). L'index et Chimp fournissent de vrais textes sur la boucle de jeu, l'affichage, les événements, les images, sons et sprites. L'acquisition peut suivre `docs/reST/`, ses toctree et ses inclusions ; la génération Sphinx n'a pas été exécutée.

Le [README amont](https://raw.githubusercontent.com/pygame/pygame/2.6.1/README.rst) annonce LGPL 2.1 pour **la bibliothèque** et domaine public pour **les programmes `examples/`**. Il ne donne pas une déclaration distincte couvrant sans ambiguïté toute la prose. L'[inventaire Debian de Pygame 2.6.1](https://sources.debian.org/data/main/p/pygame/2.6.1-1/debian/copyright) classe `Files: *` sous LGPL-2+ et nomme une exception BSD pour `docs/reST/ref/camera.rst` : c'est une preuve secondaire intéressante concernant des fichiers documentaires, mais elle ne doit pas être présentée comme une déclaration directe des auteurs de chaque tutoriel. Statut conservé **à clarifier avant redistribution massive**, avec exceptions de médias et polices à traiter séparément.

### 8. Roblox

[Roblox/creator-docs](https://github.com/Roblox/creator-docs), commit **`15274606f14d3fdbd5536f1f482ab31ab2318a69`**, est un candidat prioritaire. Le [README du commit](https://raw.githubusercontent.com/Roblox/creator-docs/15274606f14d3fdbd5536f1f482ab31ab2318a69/README.md) distingue explicitement **prose CC BY 4.0** et **exemples MIT**. Ce n'est pas une inférence depuis la licence du moteur.

L'ancienne URL [first-experience](https://create.roblox.com/docs/tutorials/first-experience) redirige vers [Core curriculum](https://create.roblox.com/docs/tutorials/curriculums/core). Le [sommaire source des tutoriels](https://raw.githubusercontent.com/Roblox/creator-docs/15274606f14d3fdbd5536f1f482ab31ab2318a69/content/en-us/tutorials/index.md) et les dossiers réels `tutorials/fundamentals/coding-1` à `coding-6` ont été vérifiés. Route : `content/en-us/` au commit, Markdown avec JSX, includes, références `Class.`/`Enum.` et YAML d'API. Préserver les consignes et le code ; traiter les médias et assets hors dépôt séparément. Un manuel hors connexion ne fournit ni Studio ni les services de publication Roblox.

### 9. Excel

Le portail [Excel help & learning](https://support.microsoft.com/en-us/excel/) de Microsoft a répondu 200. Aucune licence ouverte de sa prose n'a été confirmée ; la CC de certains dépôts Microsoft Learn ne s'applique pas automatiquement à Microsoft Support. Conserver le lien français du catalogue et l'aide officielle comme références.

Le [miroir Beginning Excel](https://workforce.libretexts.org/Bookshelves/Information_Technology/Computer_Applications/Beginning_Excel_(Brown_et_al.)) contient un vrai livre avec bases, calculs, fonctions logiques/de recherche, graphiques, tableaux et classeurs à plusieurs feuilles. La [fiche structurée de l'Open Textbook Library](https://open.umn.edu/opentextbooks/textbooks/beginning-excel.json) confirme auteurs, édition 2019 et **CC BY-NC-SA**. La CC BY du site de catalogue concerne le catalogue, pas le livre. La version précise de la licence doit être relevée sur les pages effectivement copiées.

L'[original Open Oregon](https://openoregon.pressbooks.pub/beginningexcel19/) a renvoyé 403. Le miroir HTML est une route exploitable, avec empreintes et droits par page ; aucun PDF n'a été téléchargé. Le régime NC reste une restriction de réutilisation. Les interfaces sont anciennes et la couverture des nouveautés Microsoft 365 n'est pas démontrée. Aucun manuel Excel moderne, exhaustif et sans restriction commerciale n'a été confirmé ici.

### 10. AI Prompts

Le [GPT-5 prompting guide](https://raw.githubusercontent.com/openai/openai-cookbook/dfd760b4de0bd175b51ad05b9b5260c36dfea09c/examples/gpt-5/gpt-5_prompting_guide.ipynb) du dépôt officiel OpenAI Cookbook a été téléchargé et parsé : **six cellules Markdown, aucune cellule code**. Le commit est **`dfd760b4de0bd175b51ad05b9b5260c36dfea09c`**. La [MIT de ce même commit](https://raw.githubusercontent.com/openai/openai-cookbook/dfd760b4de0bd175b51ad05b9b5260c36dfea09c/LICENSE) couvre explicitement les fichiers documentaires associés.

Route : lire le JSON `.ipynb`, conserver l'ordre et les blocs des cellules Markdown, les exemples et la notice MIT. Le guide traite instructions, contrôle d'agents, raisonnement, verbosité, formats et programmation, mais reste lié à une famille de modèles. Le [guide API de prompt engineering](https://developers.openai.com/api/docs/guides/prompt-engineering) est accessible et utile comme lien ; ne pas étendre automatiquement la MIT du Cookbook à tout le site API.

### 11. Docker

Le [README documentaire Docker](https://raw.githubusercontent.com/docker/docs/183a94a67c3f632ac8c7ab28efbcd03cccd68c55/README.md) annonce explicitement la source du site et **Apache 2.0 pour les docs**, avec [LICENSE](https://raw.githubusercontent.com/docker/docs/183a94a67c3f632ac8c7ab28efbcd03cccd68c55/LICENSE). Commit : **`183a94a67c3f632ac8c7ab28efbcd03cccd68c55`**, daté du 4 décembre 2026. Il ne faut pas confondre ces droits documentaires avec les conditions du moteur ou de Docker Desktop.

La route vérifiée est notamment [content/manuals/engine/_index.md](https://raw.githubusercontent.com/docker/docs/183a94a67c3f632ac8c7ab28efbcd03cccd68c55/content/manuals/engine/_index.md), puis `content/manuals/` et `content/reference/`. Résoudre les shortcodes Hugo, includes, liens et frontmatter. Les répertoires vendus doivent garder leurs licences propres.

Le chemin supposé `content/get-started/workshop/_index.md` est **404 à ce commit**. L'URL vivante [get-started](https://docs.docker.com/get-started/) redirige vers `/learn/` et a fourni une vraie réponse `text/markdown` avec parcours containers/sandboxes. Ne pas coder en dur l'ancien atelier ni substituer ce nouveau portail sans vérifier sa progression. Conserver LICENSE, notices et modifications pour les futures copies.

### 12. AI Engineering

Le [notebook Question answering using embeddings-based search](https://raw.githubusercontent.com/openai/openai-cookbook/dfd760b4de0bd175b51ad05b9b5260c36dfea09c/examples/Question_answering_using_embeddings.ipynb), même commit OpenAI Cookbook, a été parsé : **vingt cellules Markdown et vingt-quatre cellules code**. Il présente une procédure Search-Ask, embeddings, sélection des passages, requête, coûts et diagnostic. La MIT du dépôt couvre son texte et son code documentaire ; le corpus Wikipedia et les autres données doivent garder leurs droits propres.

C'est une base concrète pour un projet RAG, pas une formation complète à l'évaluation, aux opérations, à la sécurité et au déploiement. Les notebooks n'ont pas été exécutés et aucune API payante n'a été appelée. Une URL supposée de notebook d'évaluation a répondu 404 : elle n'est pas comptée comme source acquise. Le [quickstart API officiel](https://developers.openai.com/api/docs/quickstart) a été lu comme référence ; sa licence de site ne découle pas de la MIT du Cookbook.

### 13. Arduino

Le dépôt officiel `arduino/docs-content`, commit **`733fec5999a248bf674fad9c51ec5376b2fef9b4`**, contient le [guide réel Getting Started with Arduino](https://raw.githubusercontent.com/arduino/docs-content/733fec5999a248bf674fad9c51ec5376b2fef9b4/content/learn/01.starting-guide/00.getting-started-arduino/getting-started-arduino.md), de Karl Söderby : matériel, signaux, API, GPIO et outils. Sa [licence](https://raw.githubusercontent.com/arduino/docs-content/733fec5999a248bf674fad9c51ec5376b2fef9b4/LICENSE.md) contient un libellé court incomplet « Attribution 4.0 », mais l'URL, le titre et le texte légal complet sont **CC BY-SA 4.0**. Retenir l'obligation SA et conserver cette incohérence dans la provenance.

Route : Markdown/MDX, dossiers numérotés et `content/order.json`, avec snippets et ressources locales. Attention : `content/learn/learn.md` ne contient que **vingt octets de frontmatter**, sans texte pédagogique ; il ne doit pas devenir un faux manuel intégré.

Le dépôt distinct `arduino/reference-en`, commit **`b367b025a1eba4c78ec9ebe0f5766349f6d11c1c`**, possède un [README](https://raw.githubusercontent.com/arduino/reference-en/b367b025a1eba4c78ec9ebe0f5766349f6d11c1c/README.adoc) appliquant explicitement **CC BY-SA 3.0** au travail documentaire. La page [digitalWrite en AsciiDoc](https://raw.githubusercontent.com/arduino/reference-en/b367b025a1eba4c78ec9ebe0f5766349f6d11c1c/Language/Functions/Digital%20IO/digitalWrite.adoc) a été lue. Importer `Language/` séparément, sans remplacer sa licence par la 4.0 de docs-content. Les bibliothèques, cartes et médias ont des périmètres distincts.

### 14. ASP.NET Core

Le dépôt documentaire officiel `dotnet/AspNetCore.Docs`, commit **`9d2de26bc3e31b64f5148c6cccbd760ba78a2ce4`**, possède [LICENSE CC BY 4.0](https://raw.githubusercontent.com/dotnet/AspNetCore.Docs/9d2de26bc3e31b64f5148c6cccbd760ba78a2ce4/LICENSE) et [LICENSE-CODE MIT](https://raw.githubusercontent.com/dotnet/AspNetCore.Docs/9d2de26bc3e31b64f5148c6cccbd760ba78a2ce4/LICENSE-CODE). Les droits sont donc bien établis au niveau du dépôt de documentation.

Le [tutoriel first-web-api.md](https://raw.githubusercontent.com/dotnet/AspNetCore.Docs/9d2de26bc3e31b64f5148c6cccbd760ba78a2ce4/aspnetcore/tutorials/first-web-api.md) et [toc.yml](https://raw.githubusercontent.com/dotnet/AspNetCore.Docs/9d2de26bc3e31b64f5148c6cccbd760ba78a2ce4/aspnetcore/toc.yml) sont réellement accessibles. Le tutoriel traite API CRUD, modèle, contrôleur et DbContext ; il porte `monikerRange: >= aspnetcore-10.0`. Le sommaire contient aussi des sections 11/12 en développement : sélectionner **`aspnetcore-10.0`**, résoudre les branches conditionnelles, includes et snippets au même commit. Un simple `?view=` ne fige pas la publication. Le HTML consulté annonce d'ailleurs un autre commit de publication, conservé dans le JSON.

### 15. Chemistry

Découverte importante : le [site actuel Chemistry 2e](https://openstax.org/books/chemistry-2e/pages/preface) affiche désormais **CC BY-NC-SA 4.0**, avec copyright de juillet 2026. Le `main` actuel du dépôt annonce aussi NC-SA. Il serait incorrect de qualifier sans réserve ces textes actuels de CC BY.

Une édition d'auteur antérieure reste accessible à **`9928441ef0badc3ff024c6a1fe2842c0048ea858`**, commit du 20 décembre 2024. Son [README](https://raw.githubusercontent.com/openstax/osbooks-chemistry-bundle/9928441ef0badc3ff024c6a1fe2842c0048ea858/README.md), sa [licence](https://raw.githubusercontent.com/openstax/osbooks-chemistry-bundle/9928441ef0badc3ff024c6a1fe2842c0048ea858/LICENSE) et sa [collection Chemistry 2e](https://raw.githubusercontent.com/openstax/osbooks-chemistry-bundle/9928441ef0badc3ff024c6a1fe2842c0048ea858/collections/chemistry-2e.collection.xml) confirment tous **CC BY 4.0 pour cette édition**. Un [module CNXML](https://raw.githubusercontent.com/openstax/osbooks-chemistry-bundle/9928441ef0badc3ff024c6a1fe2842c0048ea858/modules/m68663/index.cnxml) a été lu, avec texte et crédits de figures.

Route : collection XML ordonnée → `col:module document="ID"` → `modules/ID/index.cnxml`, au même commit, avec MathML et médias. Le bundle contient aussi Atoms First : ne pas importer les deux livres comme doublons du même programme. Citer l'édition et ses auteurs, conserver les crédits et exceptions des images. Les errata récents du site ne doivent pas être mélangés sous l'ancienne licence sans examen de leurs droits. Cette recherche ne valide pas scientifiquement chaque exercice.

### 16. Cybersecurity

Le dépôt officiel [OWASP WSTG](https://github.com/OWASP/wstg), tag `v4.2`, résout vers **`dd33419e10edb22b78d89325a6c2aad9f184e3a2`**. Le [README](https://raw.githubusercontent.com/OWASP/wstg/dd33419e10edb22b78d89325a6c2aad9f184e3a2/README.md) et [LICENSE](https://raw.githubusercontent.com/OWASP/wstg/dd33419e10edb22b78d89325a6c2aad9f184e3a2/LICENSE) donnent explicitement **CC BY-SA 4.0** au guide. Une [page WSTG-INFO-01 réelle](https://raw.githubusercontent.com/OWASP/wstg/dd33419e10edb22b78d89325a6c2aad9f184e3a2/document/4-Web_Application_Security_Testing/01-Information_Gathering/01-Conduct_Search_Engine_Discovery_Reconnaissance_for_Information_Leakage.md) contient objectifs, méthode et remédiation.

Route : `document/` en Markdown au commit, sommaires et médias locaux, avec identifiants WSTG versionnés, attribution et SA. Le README du tag contient encore une ancienne mention de stable 4.1 : publier la révision effectivement retenue, sans la prétendre dernière version. WSTG porte sur les applications web, pas sur tout le champ de la cybersécurité.

Le [portail NIST CSF](https://www.nist.gov/cyberframework) et la [politique juridique NIST](https://www.nist.gov/open/license) ont été lus. La section **NIST Technical Series Publications** accorde expressément un droit mondial de réimpression, éditions et dérivés pour les œuvres concernées, malgré la réserve de droits étrangers, avec citation et « Republished courtesy of the National Institute of Standards and Technology. » Il faut distinguer ces œuvres d'employés des œuvres de tiers. Le [PDF CSF 2.0 / CSWP 29](https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf) a répondu **406** et n'a pas été lu ; il reste un lien et une acquisition à réaliser, pas un manuel vérifié intégralement.

### 17. Physics

Même distinction que pour la chimie : la [préface actuelle University Physics Volume 1](https://openstax.org/books/university-physics-volume-1/pages/preface) annonce **CC BY-NC-SA 4.0** en juin 2026. L'instantané historique **`9364cbc32511afea3d4695e70a88687ffc1a3696`**, du 2 décembre 2024, possède un [README](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/README.md), une [licence](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/LICENSE) et une [collection volume 1](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/collections/university-physics-volume-1.collection.xml) sous **CC BY 4.0**.

Le [module The Scope and Scale of Physics](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/modules/m58269/index.cnxml) a été lu. La route CNXML est la même qu'en chimie. [META-INF/books.xml](https://raw.githubusercontent.com/openstax/osbooks-university-physics-bundle/9364cbc32511afea3d4695e70a88687ffc1a3696/META-INF/books.xml) identifie aussi les volumes 2 et 3 dans ce commit ; leurs contenus n'ont pas été échantillonnés ici. Le seul volume 1 couvre essentiellement mécanique, fluides, oscillations et ondes, et ne doit pas être présenté comme toute la physique universitaire. Conserver formules, unités, figures et attributions de l'édition historique.

### 18. PLC

La page d'auteur [Socratic Instrumentation](https://www.ibiblio.org/kuphaldt/socratic/sinst/) applique explicitement **CC BY 4.0** aux worksheets, au textbook *Lessons In Industrial Instrumentation* et aux fichiers du site créés par **Tony R. Kuphaldt**. L'[index PDF](https://www.ibiblio.org/kuphaldt/socratic/sinst/output/INST_index.pdf) de 52 pages a été reçu et lu avec PyMuPDF : il identifie **INST231 — PLC Programming**, **INST232 — PLC Systems**, les entrées/sorties sourcing/sinking, ladder/RLL et des diagnostics. Il fournit donc un socle authentique de cours PLC attribuable.

Le [gros PDF du livre](https://www.ibiblio.org/kuphaldt/socratic/sinst/book/liii.pdf) a répondu 200 en **HEAD**, annoncé à **103 240 098 octets**, modifié le 9 octobre 2024. L'[archive source](https://www.ibiblio.org/kuphaldt/socratic/sinst/book/liii.tar.gz) a aussi répondu 200 en HEAD, annoncée à **306 863 538 octets**, modifiée le 4 janvier 2019. **Ces deux gros fichiers n'ont pas été téléchargés ni lus intégralement.** L'archive est plus ancienne : on ne peut pas supposer qu'elle reproduit exactement l'édition du PDF. Leur acquisition future devra figer et hacher le document reçu, vérifier son sommaire et conserver sa licence. Les cinq langages IEC 61131-3 et toutes les versions OpenPLC ne sont pas déclarés couverts.

L'URL du catalogue `autonomylogic.com/docs/` redirige désormais vers [Autonomy Edge Documentation](https://edge.autonomylogic.com/docs/), une documentation de plateforme, comptes, vPLC et éditeur en navigateur. Cette page a été lue. La GPL du runtime OpenPLC ne prouve pas la licence de sa prose. Conserver un lien ; aucune connexion, souscription ni récupération de contenu réservé n'a été effectuée.

### 19. Power BI

Le dépôt officiel [MicrosoftLearning/PL-300-Microsoft-Power-BI-Data-Analyst](https://github.com/MicrosoftLearning/PL-300-Microsoft-Power-BI-Data-Analyst) est figé à **`0c3da20a7b5b276c02a63cff62b02c36fa955dd8`**. Sa [licence MIT](https://raw.githubusercontent.com/MicrosoftLearning/PL-300-Microsoft-Power-BI-Data-Analyst/0c3da20a7b5b276c02a63cff62b02c36fa955dd8/LICENSE) couvre les fichiers documentaires et porte « Copyright (c) 2019 Sidney Andrews » ; conserver cette notice telle que publiée.

Les [treize fichiers de labs 00 à 12](https://github.com/MicrosoftLearning/PL-300-Microsoft-Power-BI-Data-Analyst/tree/0c3da20a7b5b276c02a63cff62b02c36fa955dd8/Instructions/Labs) sont réels : import, Power Query, modèles, DAX, filtres, temps, calculs visuels, rapports, analyse, accès et dashboard. Le [lab d'import](https://raw.githubusercontent.com/MicrosoftLearning/PL-300-Microsoft-Power-BI-Data-Analyst/0c3da20a7b5b276c02a63cff62b02c36fa955dd8/Instructions/Labs/01-get-data-in-power-bi.md) a été lu ; il est niveau 300 et utilise SQL Server/CSV. Route : Markdown numéroté et images au même commit, contrôle séparé des données `Allfiles`. Le [README](https://raw.githubusercontent.com/MicrosoftLearning/PL-300-Microsoft-Power-BI-Data-Analyst/0c3da20a7b5b276c02a63cff62b02c36fa955dd8/readme.md) distingue les labs publics des manuels étudiant/instructeur et PowerPoints MOC : ne pas étendre la MIT à ces supports absents.

La [page officielle Learn de démarrage Desktop](https://learn.microsoft.com/en-us/power-bi/fundamentals/desktop-getting-started) est accessible, mais annonce un dépôt privé `powerbi-docs-pr` comme source. `MicrosoftDocs/powerbi-docs` et ses fichiers LICENSE ont répondu 404 pendant la recherche. Les [conditions Learn](https://learn.microsoft.com/en-us/legal/termsofuse) font primer les licences explicites, avec un régime général restrictif lorsqu'elles ne sont pas établies. Garder cette page comme lien ; ne pas lui attribuer CC BY à partir d'un autre dépôt Microsoft.

### 20. Tailwind CSS

Le [README du dépôt du site Tailwind](https://raw.githubusercontent.com/tailwindlabs/tailwindcss.com/7f92c2213315c195dae583d68752da4042da3ade/README.md), commit **`7f92c2213315c195dae583d68752da4042da3ade`**, est explicite : le projet **n'est pas sous licence open source**, appartient à Tailwind Labs et est disponible comme ressource éducative et pour corriger des erreurs mineures. La MIT du paquet `tailwindcss` ne permet donc pas de republier le manuel. La [page officielle d'installation Vite](https://tailwindcss.com/docs/installation/using-vite) a été lue et reste un lien utile.

L'alternative partielle [Flowbite](https://flowbite.com/docs/getting-started/license/) distingue **docs CC BY 3.0**, **code publié MIT** et **Pro sous EULA** ; le pied de page confirme « Code licensed MIT, docs CC BY 3.0 ». Le commit est **`86ac513fc4a7d11926692f13cad82dc68d4b90b9`**. [Source de la licence](https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/content/getting-started/license.md) et [introduction Markdown](https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/content/getting-started/introduction.md) ont été lues. Le texte légal demande aussi attribution de la documentation initialement dérivée de Bootstrap/Twitter.

Route : `content/` en Markdown/Hugo à ce commit, shortcodes résolus, contenus Pro et médias externes exclus s'ils n'ont pas de droits établis. Cette documentation apprend à construire des composants avec les classes Tailwind ; elle ne remplace pas la référence du framework. Identifier la version Tailwind utilisée par les pages sélectionnées avant publication.

## Limites des vérifications et suite exploitable

Toutes les consultations réseau ont utilisé le mécanisme configuré du dépôt, en HTTPS avec vérification TLS et `require_proxy=True`, sans publier d'adresse ou d'identifiant réseau. Le moteur de recherche web intégré a répondu HTTP 402 ; l'API GitHub anonyme a ensuite atteint sa limite 403. Les recherches ont continué sur les sites et dépôts publics des auteurs, sans connexion à un espace réservé ni contournement d'accès.

Les versions Git ont été résolues par l'API ou par `currentOid` de la page du dépôt. Les fichiers bruts cités dans le JSON ont été lus ; les routes d'archives proposées comme variante ne sont pas réputées téléchargées. Les empreintes sont celles des corps effectivement reçus, pas la preuve qu'une copie a été distribuée dans l'application.

Pour concrétiser les imports déjà pris en charge par les autres agents, les priorités sont Roblox, Docker, ASP.NET Core, les deux corpus Arduino, les notebooks OpenAI et les instantanés OpenStax de 2024. Les sources d'auteur Verilog/SwiftUI et les labs Power BI complètent utilement ces choix, avec les limites indiquées. Java/C++ demandent une relecture de modernité ; PLC demande une acquisition plus volumineuse et une vérification de l'édition reçue. Unity, Excel, les pages Apple/Tailwind propriétaires et les licences documentaires encore incertaines restent identifiés comme tels.

Le contrôle final a relu les **55 URL brutes distinctes** réussies du relevé : **55 tailles et empreintes SHA-256 concordent**, sans divergence. Le JSON a été analysé, les vingt identifiants attendus sont présents sans doublon, les commits et empreintes ont le bon format, et les vingt sections du rapport sont présentes. Les contrôles HEAD restent dépourvus d'empreinte de contenu.

Les futurs imports doivent conserver attributions, licences, versions, sources éditables, formules et exemples, distinguer texte/code/médias/données, puis vérifier des passages réels dans les fichiers publiés. Copier une table des matières, un frontmatter ou une coquille JavaScript ne constitue pas un manuel hors connexion. Aucun Flutter, Gradle, build ni commit Git n'a été lancé par cette mission ; seuls les deux livrables de recherche ont été écrits.
