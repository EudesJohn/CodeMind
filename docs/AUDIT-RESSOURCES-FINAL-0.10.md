# Audit indépendant des cinq ressources restantes — 0.10

Audit achevé le 7 décembre 2026, sur les fichiers livrés dans `tools/manuals/remaining_sources.json` et décrits dans `docs/RESSOURCES-RESTANTES-0.10.md`. Les vérifications réseau détaillées ci-dessous sont horodatées le **6 décembre 2026 entre 23:33 et 23:36 UTC**. Ce rapport distingue la provenance, les droits de redistribution, la lisibilité des assets et leur contribution aux objectifs des cours.

**Décision : conserver les quatre apports Excel, Unity Wikibooks, Pygame et Unity officiel, avec les réserves précises ci-dessous ; exclure `tailwind-flowbite` de l'intégration en l'état.** Ce dernier possède une source authentique et une licence documentaire établie, mais deux défauts concrets empêchent sa livraison actuelle : propriétaire de cours inconnu et bloc texte vide incompatible avec le lecteur. Aucun de ces cinq imports ne justifie de déclarer les quatre cours exhaustifs.

## Périmètre et méthode

- Instructions locales consultées : instructions globales `CLAUDE.md`/`RTK.md` ; aucun `AGENTS.md` ou `CLAUDE.md` trouvé dans le dépôt, ni instruction parente supplémentaire trouvée dans `D:\`. Compétence `verification-before-completion` appliquée.
- Lecture du manifeste, de l'importateur, des tests, des cinq métadonnées, des onze parties, des originaux compilés et des preuves de licence. Comparaison avec les objectifs existants dans `app/lib/data/curricula/professional_data.dart`, `professional_mobile.dart` et `professional_web.dart`.
- Consultation réelle par outil web de pages Unity, Wikibooks, ThePythonGameBook, Flowbite, Pygame, Tailwind et Microsoft. Après des erreurs initiales des outils web, lectures supplémentaires avec `tools/documentary/network.py::fetch`, **sans le cache d'acquisition**, via le proxy configuré et avec vérification TLS. Aucun identifiant, secret, cookie ou paramètre d'authentification n'est reproduit ici.
- **91/91 pages du manifeste relues sur Internet**, ainsi que les douze références de licence et les treize références de gabarits déclarées. Les marqueurs de licence attendus sont présents dans toutes ces références. Les originaux distants ne sont pas réécrits dans les assets ou dans les preuves du lot.
- Exécution fraîche : `python -B -m unittest discover -s tools/manuals -p test_remaining.py -v` — **14 tests réussis, 0 échec**, en 1,632 s. Ce résultat ne vérifie ni le rendu Flutter ni l'exécution des exemples dans les logiciels concernés.
- Contrôle indépendant en mémoire des empreintes des seize fichiers distribués, des identifiants de sections, du `snapshot` et du prédicat de validité des blocs utilisé par le lecteur Dart. Les empreintes correspondent à la livraison ; ce dernier contrôle révèle un défaut Flowbite que les quatorze tests ne détectent pas.
- Aucune acquisition publiée, intégration centrale, modification de registre/index, modification de README, modification d'asset, exécution Flutter/Gradle, délégation ou recherche d'un nouveau corpus 0.11 effectuée. Le présent rapport est le seul fichier du projet écrit par cet audit.

La coordination a désigné `ses_db29c508cffeiKovR74zEzag5t` pour l'intégration, les index et le build. Aucun processus observé ne ciblait `acquire_remaining`, `remaining_sources`, `RESSOURCES-RESTANTES` ou `test_remaining` au premier relevé. Les empreintes et dates de modification du manifeste, de l'importateur et du rapport de livraison sont restées identiques entre deux relevés. Cela constate la stabilité des fichiers pendant l'audit ; cela ne prouve pas l'absence d'une autre session ouverte. Aucun autre agent n'a été interrompu. La correction concurrente de la reprise de cache de `manuals.dart` reste hors périmètre.

## État matériel vérifié

| Import | Pages | Sections | Parties | Blocs de code | Caractères extraits | Résultat de la relecture réseau |
| --- | ---: | ---: | ---: | ---: | ---: | --- |
| `excel-open-guide` | 15 | 101 | 1 | 69 | 96 140 | 15/15 réponses identiques en SHA-256 ; révisions et licence vérifiées |
| `unity-tutorial-open` | 12 | 106 | 1 | 55 | 136 408 | 11/12 réponses identiques ; la douzième conserve la même révision et le même article |
| `pygame-tutorial-open` | 23 | 193 | 3 | 125 | 481 105 | 23/23 sources identiques au commit déclaré |
| `tailwind-flowbite` | 23 | 404 | 5 | 363 | 1 027 007 | 23/23 sources identiques au commit déclaré |
| `unity-official-original-ncnd` | 18 | 72 | 1 | 0 | 80 436 | 18/18 réponses Markdown identiques, corps de prose identiques |
| **Total** | **91** | **876** | **11** | **612** | **1 821 096** | **91 réponses obtenues ; 90 identiques en octets** |

L'écart HTML de `Unity/Transforms_and_hierarchies`, révision **4473266**, porte sur des données techniques MediaWiki : `wgRequestId`, serveur et temps de réponse. La comparaison des blocs extraits de l'ancien et du nouveau HTML est identique. Il n'indique pas une modification du chapitre ou une preuve locale altérée.

Empreintes SHA-256 des cinq métadonnées effectivement examinées :

| Asset dans `app/assets/manuals/` | SHA-256 |
| --- | --- |
| `excel-open-guide.json` | `61b837605b4a3130baa314221a7a9fa1a9839d5c7a934f5eaf38db4d8c23c76a` |
| `unity-tutorial-open.json` | `ec30f002255379527251023da655953ddb645f7674cd499535edb0352416ba9f` |
| `pygame-tutorial-open.json` | `c1350e4a3bed05a83cfaecd8c1eee5f43717928e606d09dd6c2f6ce8109c6ac6` |
| `tailwind-flowbite.json` | `79a188f5b69218f3716d855bda49297fb52733857e681a8ed91f548215ca6a72` |
| `unity-official-original-ncnd.json` | `e1655e69a9b9cbdd48b32eab3208676f44b65b5b1f52b411ee80c1bd37fe873d` |

Les cinq métadonnées sont en schéma 2 ; les parties portent les bons `manualId`, identifiants et empreintes. Les sources GPL modifiables et les originaux Unity NC/ND sont effectivement embarqués, pas seulement annoncés. Aucun média binaire, logiciel, pack Pro ou répertoire de ressources Pygame n'est embarqué par ces seize fichiers JSON. Des noms de fichiers, SVG littéraux d'exemples HTML et liens vers des médias externes restent présents dans les textes.

## Décision pour chaque import

| Import | Recommandation à la coordination | Condition et portée |
| --- | --- | --- |
| `excel-open-guide` | **Intégrer comme complément historique ; corriger le parcours proposé.** | Références de cellules, modélisation et audit utiles. Écarter les procédures de réinitialisation Windows XP/Excel 2002 du parcours actuel ; ne pas en faire le support principal Microsoft 365. |
| `unity-tutorial-open` | **Intégrer dans l'approfondissement Built-in ; corriger la description des droits du code.** | Prose CC BY-SA 4.0 ; les onze pages Cg déclarent leurs exemples de code dans le domaine public, sauf indication contraire. Ne pas présenter ces shaders comme des exemples URP/HDRP. |
| `pygame-tutorial-open` | **Intégrer comme tutoriel historique ; corriger la description des licences particulières.** | Conserver GPL et source modifiable, mais signaler aussi les trois variantes WTFPL et leurs auteurs. Les programmes ne sont pas validés pour Python/Pygame actuels et demandent parfois des médias absents. |
| `tailwind-flowbite` | **Exclure de l'intégration en l'état ; corriger avant toute réintroduction de cet ID.** | `courseIds=["tailwind"]` ne correspond pas à `tailwindcss` ; un bloc vide invalide toute la première partie de 128 sections dans le lecteur actuel. La source et sa licence ne sont pas en cause. |
| `unity-official-original-ncnd` | **Intégrer seulement comme originaux anglais autonomes dans l'usage non commercial déclaré.** | Conserver NC/ND, attribution, originaux, liens, version 6000.6 et absence de blocs de programme. Aucune autorisation générale d'adapter, traduire ou exploiter commercialement n'est établie par cette livraison. |

### Excel : sélection utile, interface et recettes anciennes

La provenance Wikibooks est confirmée individuellement pour les quinze `oldid`, avec une notice CC BY-SA 4.0 sur chaque page, le texte légal complet et les historiques conservés. Cette acquisition n'usurpe ni Microsoft Support ni *Beginning Excel*. Les liens permanents et historiques rendent l'attribution aux contributeurs traçable.

Le périmètre réel contient huit pages de bureautique, six pages de modélisation financière et **une seule grande page de recettes Excel VBA**, qui représente **42 229 caractères et 41 des 101 sections**. La présence de VBA dans le titre est donc justifiée ; elle ne signifie pas qu'une progression complète d'apprentissage de VBA est livrée.

La [page TCD figée à la révision 1940330](https://en.wikibooks.org/w/index.php?title=Microsoft_Office/Create_a_Pivot_Table&oldid=1940330), relue par outil web, décrit **Data > Pivot Table wizard** ; son édition affichée date du 28 septembre 2010. Les recettes VBA indiquent notamment « Microsoft Excel 2002 SP-2 », « Excel 2003 » et Windows XP. La section [Nuking Retained State](https://en.wikibooks.org/wiki/Excel_VBA#Nuking_Retained_State) recommande de vider des dossiers et de supprimer des clés de démarrage ou fichiers `.xlb`. Sa conservation documentaire n'en fait pas une procédure de maintenance actuelle à recommander aux débutants. La rubrique `Command Output` traite aussi l'exécution de commandes système ; elle ne remplace pas une explication moderne des autorisations et des limites de VBA.

**Action précise :** garder le document avec ses avertissements d'ancienneté ; placer modélisation, contrôles et tests du classeur en complément ; retirer `Nuking Retained State` et les recettes Windows XP du chemin d'apprentissage recommandé, ou les isoler explicitement comme archives. Pour toute adaptation distribuée de la prose, conserver l'attribution et le partage sous CC BY-SA 4.0. Aucun changement d'asset n'est réalisé ici.

**Lacunes au regard du projet de classeur de réservations existant :** tableaux structurés, recherches exactes avec clés absentes/dupliquées, RECHERCHEX, déversement et tableaux dynamiques, dates/locales françaises, agrégations conditionnelles, Power Query, actualisation contrôlée, segments et rapprochement des TCD, jeux d'essai et classeur final reproductible. La [documentation Microsoft de XLOOKUP](https://support.microsoft.com/en-us/office/xlookup-function-b7fd680e-6d10-43e6-84f9-88eae8bf5929), consultée comme comparaison extérieure, confirme notamment l'indisponibilité dans Excel 2016 et 2019. Sa prose n'est pas importée. L'apport `excel-openstax` mentionné par la livraison est hors des cinq imports audités : sa seule existence ne prouve pas que ces lacunes sont toutes résolues.

### Unity Wikibooks : shaders Built-in, droits du code à préciser

Les douze révisions et leurs notices CC BY-SA 4.0 sont confirmées. La [page d'introduction Cg](https://en.wikibooks.org/w/index.php?title=Cg_Programming/Unity&oldid=3651167) annonce expressément le **standard 3D built-in pipeline**, suppose une certaine familiarité avec Unity et distingue son objet des Surface Shaders et de Shader Graph. Les exemples `CGPROGRAM`, `ShaderLab` et `OnRenderImage` présents dans l'asset correspondent à ce périmètre historique.

**Correction de licence documentaire :** l'introduction et les dix tutoriels Cg sélectionnés contiennent la notice : « **Unless stated otherwise, all example source code on this page is granted to the public domain.** » Cette notice est bien conservée dans les parties locales. L'attribution générale « Textes et exemples […] sous CC BY-SA 4.0 » et l'étiquette unique `CC BY-SA 4.0` ne décrivent donc pas précisément les droits particuliers de ces exemples. Conserver CC BY-SA 4.0 pour la prose et la sélection ; indiquer séparément la déclaration de domaine public des exemples Cg, sans la transformer en affirmation de CC0 ni l'étendre aux autres pages.

**Action précise :** intégrer ce document dans la spécialisation graphique après les bases Unity/C#. Corriger la notice de droits lors d'une prochaine révision des métadonnées. Préserver les notices particulières déjà présentes. Les formules MathML sont aplaties en texte, avec perte de la structure typographique des indices et autres constructions ; les figures ne sont pas livrées. Cette lecture ne remplace pas une consultation des originaux pour les explications mathématiques et visuelles.

**Lacunes au regard du jeu Unity existant :** cycle de vie complet, système d'entrées et remappage, caméra, physique 2D/3D et pas de simulation, états/IA, UI/audio accessibles, sauvegarde versionnée, transitions de scènes, profiler, allocations/pooling, tests edit/play mode et build sur une cible. URP, HDRP et Shader Graph demandent un parcours distinct. L'introduction conserve une liste de tutoriels absents et un lien marqué `[stub:]` : ces mentions sont des références, pas des chapitres acquis.

### Pygame : provenance établie, exemples et licences hétérogènes

Le commit **`70fcebd38d308127c733ee945026dfacbd4b2fec`** est confirmé par les vingt-trois sources distantes identiques aux empreintes de la livraison. La [déclaration d'Horst Jens](https://raw.githubusercontent.com/horstjens/ThePythonGameBook/70fcebd38d308127c733ee945026dfacbd4b2fec/en/about.txt), relue par outil web et par transport du projet, applique CC BY-SA 4.0 aux textes et GPL aux exemples de code. Le texte de GPL version 3 livré par le dépôt est réellement embarqué. Les sources DokuWiki sont présentes dans `editableSources` et leurs 125 blocs de code restent littéraux. Les crédits Claudio Canepa et Leonard Michlmayr sont conservés.

**Correction de granularité :** trois variantes portent une licence spécifique WTFPL, également conservée dans les programmes :

| Étape | Programme | Auteur indiqué |
| --- | --- | --- |
| 002 | `002_display_fps_pretty.py` | `yipyip` |
| 004 | `004_per-pixel-alphademo.py` | Dirk Ketturkat |
| 009 | `009_02_tile_based_graphic_(improved).py` | `yipyip` |

L'étiquette « code GPL, version 3 retenue pour cette copie » résume la règle générale du livre et le choix de redistribution, mais doit mentionner ces notices particulières. Les conserver évite de donner l'impression que les droits d'origine plus permissifs ont disparu. Aucun constat ne permet de rebaptiser tout l'amont « GPL-3.0-only ». Le choix d'une version pour des exemples dont la notice ne précise pas de version doit rester distingué d'une version imposée par l'auteur.

L'ancienneté est concrète : textes annonçant Python 2.7/3.4 et Pygame 1.9, variantes avec `xrange`, `map` et différences de division entre générations de Python. Dans l'étape 004, l'original demande expressément de remplacer deux `xrange()` pour Python 3. L'étape 023 dit **« This page is under construction! »**. L'exclusion des étapes 000 et 024 évite d'ajouter respectivement une recommandation Python 2 et un chapitre EasyGUI inachevé ; elle ne modernise pas les vingt-trois autres pages.

**Action précise :** intégrer comme tutoriel historique, avec la séparation prose/code et les notices individuelles ; conserver la source modifiable avec toute redistribution des exemples GPL. Ne pas exiger la licence GPL pour toute l'application Flutter par la seule présence de sources indépendantes dans une collection documentaire. Pour un futur portage des exemples, traiter explicitement leurs licences et dépendances, puis exécuter les essais avant d'en annoncer la compatibilité. Les images Ari Feldman, polices et sons n'ont pas été acquis ; la déclaration générale du livre ne doit pas être étendue automatiquement à ces fichiers tiers.

**Lacunes au regard du jeu d'arcade existant :** installation versionnée et reproductible, variantes Python 3/Pygame 2 effectivement testées, médias autorisés ou remplacements procéduraux, politique face aux retards de simulation, menus et focus, sauvegarde/niveaux validés, tests des collisions rapides et des transitions, profilage, chemins indépendants du dossier courant, paquet installable et essai sur machine propre. La [documentation officielle Pygame](https://www.pygame.org/docs/), consultée en comparaison, fournit une boucle actuelle avec `Clock`, événements et `Vector2` ; cela ne confère pas rétroactivement sa licence à toute la prose d'un autre manuel.

### Tailwind/Flowbite : source licite, import actuellement bloquant

Le dépôt Themesberg est confirmé au commit **`86ac513fc4a7d11926692f13cad82dc68d4b90b9`**. Le `package.json` relu indique **Flowbite 5.0.0** et `tailwindcss: ^4.1.12` ; c'est une plage de dépendance, pas la preuve d'une installation exécutée avec exactement 4.1.12. Le [quickstart public](https://flowbite.com/docs/getting-started/quickstart/) affirme viser Tailwind v4 et montre le thème Flowbite, `@plugin "flowbite/plugin"` et `@source "../node_modules/flowbite"`.

La [page de licence](https://flowbite.com/docs/getting-started/license/), la [notice figée du dépôt](https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/content/getting-started/license.md) et le pied de page public concordent : documentation **CC BY 3.0**, code publié **MIT**, version Pro sous **EULA**. Le texte CC complet, la notice MIT et l'attribution Bootstrap/auteurs Bootstrap/Twitter Inc. sont embarqués. Aucun pack Pro n'est présent ; des liens publicitaires ou descriptifs vers Pro subsistent dans l'introduction publique. Leur présence ne constitue pas une acquisition de Pro.

Deux défauts imposent d'exclure cet ID en l'état :

1. **Propriétaire de cours invalide.** `remaining_sources.json` déclare `courseIds: ["tailwind"]`. Le catalogue existant utilise **`tailwindcss`**. `integrate_parallel.py::apply_sources` vérifie le propriétaire exact et lève `Unknown source owner: tailwind` pour cet ajout. Le contrat local de `acquire_remaining.py` accepte explicitement le mauvais nom ; les tests du lot ne peuvent donc pas démontrer sa compatibilité avec le catalogue central.
2. **Partie illisible au regard du contrat Dart.** Dans `assets/manuals/parts/tailwind-flowbite-f8dbad812e2799df336c.json`, la section **`tailwind-flowbite-c0b52364a34b041dced6`**, intitulée **Introduction**, possède à l'indice de bloc **4** le contenu `{"kind":"text","text":"","anchor":"introduction"}`. Le lecteur `_decodeManualPart` rejette tout bloc dont `text.trim().isEmpty`. Il décode la partie entière avant de retourner une section : les **128 sections de cette partie** échouent donc à ce contrôle, pas seulement l'introduction. Cette partie contient notamment introduction, quickstart, JavaScript, TypeScript, boutons, alertes, fil d'Ariane et le début de navbar. Les quatre autres parties passent le même prédicat de blocs. Il s'agit d'une reproduction statique de l'entrée et de la règle du lecteur, **sans lancement Flutter**.

La cause du bloc vide est visible dans `flowbite_blocks` : des blocs de prose sont créés avant suppression des balises HTML, puis un bloc ne contenant plus que ces balises devient vide ; il n'est pas filtré après cette conversion. Les tests prouvent la fidélité de l'empaquetage à cette sortie, mais ne prouvent pas que le lecteur accepte celle-ci.

**Correction ciblée si cet ID est conservé :** rattacher au propriétaire `tailwindcss` et aligner le contrat d'acquisition ; éliminer les blocs de prose devenus vides après nettoyage HTML, sans toucher aux exemples littéraux ; reconstruire métadonnées, partie concernée et empreintes avec l'outil propriétaire ; vérifier ensuite que tous les blocs distribués passent le même contrat que le lecteur. Cette correction n'est pas un problème de reprise de cache et ne doit pas être masquée par cette autre correction.

Le manifeste `tools/manuals/remaining_delivery_sources.json` observé pendant l'audit contient déjà **quatre entrées**, sans `tailwind-flowbite`, tandis que la coordination possède un lot Flowbite distinct. **Conserver cette exclusion ; ne pas réinjecter les cinq entrées brutes de `remaining_sources.json` par la commande proposée dans le rapport initial.** Cet audit ne valide ni ne remplace l'autre import Flowbite et ne modifie aucun index.

**Lacunes pédagogiques :** Flowbite fournit des recettes de composants, pas la référence des utilitaires ni toute une formation Tailwind. Il reste à assurer la cascade et Preflight, les utilitaires fondamentaux, le modèle de boîte, Flex/Grid, les variantes et conteneurs, les variables de thème, les valeurs arbitraires, la détection des classes, les outils de build et la migration, puis clavier, contrastes, zoom et essais visuels. La [page officielle de détection des classes](https://tailwindcss.com/docs/detecting-classes-in-source-files), réellement consultée, explique pourquoi concaténer `bg-` et une couleur au runtime ne suffit pas et comment enregistrer les sources externes. La page actuelle se présente en v4.3 : ne pas confondre cette comparaison avec la plage `^4.1.12` du snapshot Flowbite. Aucune licence de redistribution de toute la prose `tailwindcss.com` n'est déduite de la licence MIT du framework.

### Unity officiel : partage NC/ND des originaux, portée limitée

Les [Documentation Terms of Use](https://unity.com/legal/docs-terms), la [notice versionnée 6000.6](https://docs.unity.com/en-us/engine/6000.6/manual/terms-of-use.md) et le [texte CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/legalcode.en) ont été relus par outil web. Ils établissent effectivement **CC BY-NC-ND 4.0 pour la prose** et **Unity Companion License pour les programmes**. L'autorisation particulière relative aux outils d'IA figurant sur le site Unity n'est pas utilisée ici comme autorisation de distribuer un cours adapté.

La sélection comporte dix-huit originaux anglais complets, zéro bloc de code, et trois pages contenant des programmes sont exclues entièrement. Les dix-huit champs `unalteredOriginals` correspondent octet pour octet aux réponses source. Le test de fidélité confirme également que la prose et les liens restent dans l'ordre, avec seulement le frontmatter technique et la représentation des titres retirés de la vue en blocs. La section **2(a)(4)** de la licence autorise les modifications techniques nécessaires au changement de support ; elle ne donne pas une autorisation générale d'adaptation. La section **2(a)(1)** permet le partage non commercial du matériel original, y compris en partie.

**Action précise :** intégrer comme ensemble autonome d'originaux, dans le cadre non commercial déclaré par la livraison, en conservant `rightsRestrictions`, attribution, licence, version, originaux et liens. Ne pas traduire ou réécrire la prose distribuée sous cette seule permission, et ne pas amalgamer les exemples Unity Companion à des exemples de l'application. Une distribution gratuite n'établit pas à elle seule tous les critères de non-commercialité ; le rapport ne remplace pas l'examen d'un futur usage commercial. Les termes NC ne justifient pas d'exclure automatiquement le document dans l'usage non commercial déclaré.

La version examinée est bien **6000.6 / Unity 6.6**. Le frontmatter distant annonce `latest_version: 7000.0` : 6000.6 n'est pas présentée ici comme la dernière version. Une URL versionnée reste susceptible d'évoluer ; les empreintes et dates identifient le snapshot effectivement livré. Il ne faut pas en déduire une version LTS ni une validation sur la version de l'éditeur installée chez l'apprenant.

La portée réelle est surtout introductive et documentaire. Par exemple, `Install the Unity Editor`, `Transforms`, `Prefabs`, `Environment setup`, `.NET implementation`, `Scripting back ends` et `Script compilation` sont largement des pages d'entrée contenant des tableaux ou liens vers les explications détaillées non acquises. Les noms d'API, liens `ScriptRef:` et images référencées restent littéraux ; leur présence n'en fait pas des destinations disponibles hors connexion. Les dix-huit pages ajoutent donc des repères actuels, sans fournir un jeu complet exécuté ou toute la référence C#.

**Lacunes :** les objectifs du cours Unity énumérés plus haut subsistent au-delà de ces survols, notamment la progression C# complète, le cycle de vie mis en pratique, le système d'entrées choisi, la physique, sauvegardes/états, UI/audio, essais edit/play mode, profilage et build. Les shaders Built-in de l'autre import ne comblent pas ces besoins.

## Présentation des droits aux apprenants

Les assets conservent les champs utiles à la conformité : `attribution`, `modifications`, `version`, inventaires, historiques et restrictions Unity. En revanche, la vue `ManualInfoScreen` examinée dans `app/lib/ui/manuals_screen.dart` affiche éditeur, URL, périmètre, limites et `licenseText`, mais **ne lit pas explicitement `attribution`, `modifications`, `version` ou `pageInventory.historyUrl`**. Pour Wikibooks, l'URL générale et le HTML de preuve d'une seule page ne rendent pas les quinze ou douze historiques facilement consultables.

**Recommandation commune avant diffusion :** rendre l'attribution et les liens de provenance de chaque page raisonnablement accessibles depuis « Source et licence », avec la version et l'indication des transformations. Préserver les restrictions NC/ND au fil de l'intégration et de toute réutilisation. Les données nécessaires existent déjà dans les fichiers ; ce constat porte sur leur accès dans l'interface et ne signifie pas que toutes les notices seraient absentes du paquet. Aucun écran partagé n'est modifié par cet audit.

## Limite de la conclusion

La conformité des empreintes, l'authenticité des sources et la présence d'une permission documentaire ne constituent ni une exécution des exemples, ni une validation pédagogique, ni une certification d'exhaustivité. Les cours internes possèdent déjà des introductions et des objectifs ; cet audit mesure uniquement ce que les cinq imports ajoutent effectivement à ces objectifs. Il ne conclut pas à l'absence d'un sujet dans toute l'application parce qu'il manque dans cette sélection.

Les corrections prioritaires sont **l'exclusion maintenue de `tailwind-flowbite` tant que ses deux défauts persistent**, la précision des notices particulières Cg/WTFPL, l'accès aux attributions et le maintien des contraintes Unity NC/ND. Les compléments pédagogiques et essais de logiciels restent à traiter par leurs propriétaires ; aucune recherche concurrente 0.11 n'est engagée par ce rapport.
