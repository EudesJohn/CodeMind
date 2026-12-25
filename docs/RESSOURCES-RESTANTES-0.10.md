# Ressources complémentaires Excel, Unity, Pygame et Tailwind — 0.10

Ce lot livre **cinq documents réellement acquis**, soit **91 pages, 876 sections, 11 parties locales et 1 821 096 caractères extraits**. Les consultations sont enregistrées le 6 décembre 2026 UTC. Ce périmètre ferme des lacunes documentaires ; il ne constitue pas une formation exhaustive, une validation des exemples dans les logiciels concernés ou une certification des quatre cours.

Le manifeste d’intégration est [`tools/manuals/remaining_sources.json`](../tools/manuals/remaining_sources.json), au format `{schemaVersion:1,sources:[...]}`. Les cinq IDs sont nouveaux. Les documents distribués se trouvent dans `app/assets/manuals/<id>.json`, en schéma 2, avec leurs blocs de lecture dans `app/assets/manuals/parts/`. Aucun registre, index, bilan de couverture, parcours commun, fondation, script Android ou `pubspec` n’a été modifié par ce lot.

| ID nouveau | Cours | Pages | Sections | Parties | Contenu effectivement livré |
| --- | --- | ---: | ---: | ---: | --- |
| `excel-open-guide` | excel | 15 | 101 | 1 | Huit pages Wikibooks sur cellules, données, formules, références, graphiques, impression, erreurs et tableaux croisés ; six chapitres de modélisation financière ; page Excel VBA |
| `unity-tutorial-open` | unity | 12 | 106 | 1 | Transformations de GameObjects, introduction et dix tutoriels Cg/ShaderLab du pipeline classique ; couleurs, débogage, espace monde, transparence, éclairage, textures et effet image avec C# |
| `pygame-tutorial-open` | pygame | 23 | 193 | 3 | Étapes 001 à 023 de ThePythonGameBook : boucle de jeu, FPS, surfaces, alpha, mouvement, fichiers, animation, tuiles, sons, texte, projet Catch the Thief, sprites, collisions, parallaxe, tirs, ciblage et minimap |
| `tailwind-flowbite` | tailwind | 23 | 404 | 5 | Introduction, NPM/CDN, JavaScript et TypeScript ; dix-neuf pages publiques de composants et formulaires Flowbite utilisant Tailwind v4 |
| `unity-official-original-ncnd` | unity | 18 | 72 | 1 | Pages originales anglaises Unity 6.6 : premiers pas, concepts, environnement, GameObjects, composants, transformations, préfabs, scènes, scripts, .NET, compilation, back ends et tests ; aucune page contenant un bloc de programme |

## Provenance et droits

**Excel et Unity Wikibooks.** La prose est sous **CC BY-SA 4.0**, constatée dans la notice de chaque page. Chaque chapitre est figé avec son propre `oldid`, vérifié contre `wgRevisionId`, et conserve l’URL de son historique pour l’attribution aux contributeurs. Le texte légal intégral de la licence est embarqué. Le découpage et l’extraction technique conservent la même licence. L’introduction et les dix tutoriels Cg déclarent leurs exemples de code dans le domaine public, sauf mention contraire ; cette déclaration n’est ni renommée CC0 ni étendue aux autres pages ou aux médias. Les notices particulières restent dans les passages originaux. Les fichiers `wiki-selection.json` et les réponses originales sont dans `evidence/remaining-0.10/`.

Les pages Unity `Components_Overview` et le projet de classe `Game Creation with the Unity Game Engine` ont été examinés puis exclus : la première confond GameObjects/composants et ECS/DOTS ; le second mélange des sections en chantier et du contenu XNA. Ils ne sont pas transformés en cours Unity par leur seul titre.

**ThePythonGameBook.** Le dépôt d’[Horst Jens](https://github.com/horstjens/ThePythonGameBook) est figé au commit **`70fcebd38d308127c733ee945026dfacbd4b2fec`**. Sa déclaration d’auteur [en/about.txt](https://raw.githubusercontent.com/horstjens/ThePythonGameBook/70fcebd38d308127c733ee945026dfacbd4b2fec/en/about.txt) applique explicitement **CC BY-SA 4.0 au texte** et **GPL aux exemples de code**. La GPL version 3 fournie par ce dépôt est conservée intégralement et retenue pour cette redistribution ; l’amont n’est pas rebaptisé « GPL-3.0-only ». Les en-têtes individuels, dont les crédits Claudio Canepa et Leonard Michlmayr, sont conservés dans les programmes. Les 23 sources DokuWiki originales sont aussi embarquées dans `editableSources`, avec leurs empreintes : les programmes restent disponibles en texte source.

Trois variantes conservent une notice **WTFPL** spécifique : `002_display_fps_pretty.py` de **yipyip**, `004_per-pixel-alphademo.py` de **Dirk Ketturkat** et `009_02_tile_based_graphic_(improved).py` de **yipyip**. La règle générale GPL du livre ne remplace pas ces notices individuelles plus permissives. Les champs de licence, d’attribution et de limites les présentent également depuis la clarification centrale du 7 décembre.

L’étape 000 est exclue parce qu’elle recommande encore Python 2 et présente Python 3 comme expérimental. L’étape 024, consacrée aux menus EasyGUI, reste hors sélection : elle se déclare en construction et utilise du code Python 2. L’étape 023, courte et elle aussi en construction, reste identifiée comme telle dans le texte et les limites. Les images, spritesheets d’Ari Feldman, polices, sons et autres fichiers `data/` ne sont pas copiés.

Cette acquisition indépendante ne tranche pas la licence de toute la prose du manuel officiel Pygame. Les anciennes références officielles ne reçoivent pas rétroactivement la licence du livre d’Horst Jens.

**Flowbite.** Le dépôt `themesberg/flowbite` est figé au commit **`86ac513fc4a7d11926692f13cad82dc68d4b90b9`**. La [notice documentaire de ce commit](https://raw.githubusercontent.com/themesberg/flowbite/86ac513fc4a7d11926692f13cad82dc68d4b90b9/content/getting-started/license.md) distingue **documentation CC BY 3.0**, **code publié MIT** et **produit Pro sous EULA**. La licence CC BY 3.0, la notice MIT complète et l’attribution initiale à Bootstrap, ses auteurs et Twitter Inc. sont conservées. Aucun pack Pro n’a été acquis.

Le `package.json` indique **Flowbite 5.0.0** et la dépendance **Tailwind `^4.1.12`** ; le guide d’installation dit expressément viser Tailwind v4. Les shortcodes Hugo d’exemples et de code deviennent des blocs littéraux. Les valeurs de version, les liens `ref` et les badges « Requires … » sont résolus d’après les fichiers originaux du même commit ; leurs preuves sont conservées dans `templateEvidence`. Toute directive inconnue bloque la publication au lieu de devenir un extrait manquant. Les classes `bg-brand` et `rounded-base`, par exemple, dépendent du thème Flowbite : cette documentation n’est pas la référence générale des utilitaires Tailwind.

Le site propriétaire `tailwindcss.com` reste une référence extérieure. La licence MIT du framework n’a pas été étendue à sa prose.

## Unity officiel : original non commercial, sans adaptation

Le cinquième document est distinct des ressources librement adaptables. Les [Documentation Terms of Use](https://unity.com/legal/docs-terms) et la [notice du manuel 6000.6](https://docs.unity.com/en-us/engine/6000.6/manual/terms-of-use.md) donnent **CC BY-NC-ND 4.0 au texte**, avec une licence **Unity Companion** distincte pour les programmes. Les trois textes de preuve et la licence CC complète sont embarqués.

Dans le contexte non commercial explicitement déclaré pour ce projet gratuit sans publicité, abonnement ou achat intégré, les dix-huit pages retenues sont partagées en anglais, sans traduction, résumé, réécriture ou suppression de paragraphes. La section **2(a)(4)** de CC BY-NC-ND 4.0 autorise les modifications techniques nécessaires à l’exercice des droits ; elle précise qu’elles ne constituent pas à elles seules une adaptation.

Le serveur fournit lui-même une représentation Markdown. Les réponses acquises sont conservées **octet pour octet dans `unalteredOriginals`**, avec leur SHA-256, version et URL canonique. L’affichage retire seulement le frontmatter technique et les marqueurs de titres pour les représenter en blocs JSON. Un test vérifie que chaque caractère de prose et chaque lien original sont conservés dans le même ordre ; seuls les espaces de séparation et les marqueurs Markdown des titres changent de représentation.

Pour garder le périmètre des licences explicite, les pages *Script file names and namespaces*, *Scripts in the Inspector window* et *Creating, loading, and saving scenes* sont exclues **entièrement**, car elles contiennent des blocs de programme. Ces pages ne sont pas abrégées puis présentées comme des originaux complets. Les noms d’API, liens et légendes textuelles présents dans les pages retenues restent tels que publiés. Les médias externes ne sont pas téléchargés.

`rightsRestrictions` conserve notamment `nonCommercialOnly=true`, `distributedAdaptationsAllowed=false`, `distributedTranslationsAllowed=false`, `codeBlocksRedistributed=false` et l’exigence d’une permission distincte pour un futur usage commercial. Ces restrictions doivent accompagner toute réutilisation future. La licence de ce document ne doit pas devenir MIT ou CC BY lors de l’intégration. Le snapshot vise **6000.6** ; le site annonce aussi **7000.0**, sans que ce lot prétende fournir la dernière édition.

## Limites pédagogiques restantes

Les textes sont en anglais. La lecture hors connexion ne fournit ni les logiciels, ni les médias, ni les jeux, ni les classeurs nécessaires à certaines manipulations. Aucun programme Pygame, shader ou script Unity n’a été exécuté et aucune formule n’a été vérifiée dans Excel par ce lot.

Les pages Excel Wikibooks utilisent des interfaces et menus anciens. Elles ne couvrent pas toutes les fonctions Microsoft 365, les tableaux dynamiques, RECHERCHEX, Power Query ou Power Pivot. Le nouvel apport **`excel-openstax`**, signalé par la coordination dans `tools/manuals/sciences_sources.json`, reste sous la responsabilité de l’autre lot et n’a pas été réimporté ici. *Beginning Excel* a été consulté comme piste NC ; ce lot ne le publie pas, la couverture Excel introductive étant maintenant prise en charge par cet apport distinct. La clause NC n’a pas été traitée comme une interdiction générale du projet non commercial.

La sélection Unity Wikibooks vise le **Built-in Render Pipeline** historique et ne remplace ni URP/HDRP ni Shader Graph. Le corpus officiel ajoute des pages de prise en main et d’environnement, mais ne constitue pas à lui seul une initiation complète au langage C# ou un jeu construit, exécuté et revu. ThePythonGameBook conserve des exemples notamment Python 2.7/3.4 et Pygame 1.9 : leur compatibilité générale avec les versions actuelles n’est pas affirmée. La sélection Flowbite suppose encore les bases HTML, CSS et des outils Node.js.

## Reproduction et vérification

Depuis la racine :

```powershell
python tools/manuals/acquire_remaining.py
python tools/manuals/acquire_remaining.py --offline
python -m unittest discover -s tools/manuals -p test_remaining.py -v
```

`--only <ids...>` limite l’acquisition à des documents de ce lot ; `--workers` règle le nombre de lectures parallèles. Les requêtes utilisent `tools/documentary/network.py` avec `require_proxy=True`, vérification TLS et hôtes HTTPS explicitement autorisés. Aucune valeur de configuration ou d’authentification du proxy n’est enregistrée dans les sorties. Le cache est `evidence/remaining-0.10/responses/<sha256-url>.body`, accompagné de ses métadonnées. Un cache altéré est refusé ; `--offline` refuse une réponse absente. Toutes les pages déclarées et leurs droits doivent être vérifiés avant le remplacement d’un asset.

**14 tests ciblés réussissent.** Ils vérifient les frontières d’écriture et d’URL, les licences manquantes, les révisions individuelles Wikibooks, les exemples HTML et DokuWiki littéraux, les directives Hugo, chaque réponse originale, les sources GPL embarquées, la fidélité des originaux Unity NC/ND et l’absence de blocs perdus pendant l’empaquetage.

La reconstruction hors réseau et les empreintes comparées des **16 fichiers distribués** — cinq métadonnées et onze parties — sont consignées dans `evidence/remaining-0.10/offline-rebuild.json` et `offline-rebuild.log`. Les originaux compilés avant empaquetage se trouvent dans `evidence/remaining-0.10/compiled/`. Les inventaires et totaux exploitables pour l’intégration sont dans `evidence/remaining-0.10/integration.json`.

## Intégration par le parent

Le manifeste fournit cinq entrées `approved` avec `id`, `title`, `url`, `courseIds`, `documentId` et `asset`. Les sections ont toutes un `navigationStage` explicite ; les pages graphiques avancées de Unity Wikibooks ne deviennent donc pas des premières étapes par une heuristique d’URL. Les anciennes sources et sauvegardes ne doivent pas être renommées pour leur substituer ces documents.

Commande de contrôle central proposée au parent, non exécutée par ce lot :

```powershell
python tools/manuals/integrate_parallel.py --extra-sources tools/manuals/remaining_sources.json --check
```

Le parent peut ensuite réaliser l’unique intégration centrale et recalculer les compteurs et empreintes. `coverage=snapshot` signifie uniquement que toutes les pages sélectionnées ont été acquises et empaquetées ; ce statut ne transforme pas ces sélections en cours complets. Les conditions NC/ND de `unity-official-original-ncnd`, l’ancienneté des autres textes et leurs limites doivent rester associées aux documents.

L’intégration centrale retient les **quatre** entrées de `remaining_delivery_sources.json`, sans `tailwind-flowbite`. Cet autre import recoupe `flowbite-manual` et présente les défauts de propriétaire et de bloc vide décrits par l’[audit indépendant](AUDIT-RESSOURCES-FINAL-0.10.md). La commande de publication centrale est donc `integrate_parallel.py --all-deliveries`, précédée de `--check`, plutôt que l’injection des cinq sources brutes ci-dessus.

La clarification Cg/WTFPL a reconstruit seulement `unity-tutorial-open` et `pygame-tutorial-open` avec `--offline --only`. Les **14 tests** du lot ont été réexécutés avec succès. Le contrôle avant/après a vérifié les IDs, les empreintes de lecture, les textes, les originaux éditables, les preuves de licence et les quatre parties inchangés ; seuls `license`, `attribution` et `limitations` ont changé. La preuve actuelle est `evidence/course-completion-0.11/integration/remaining-rights/verification.json` ; les anciennes empreintes de métadonnées restent des preuves de la livraison initiale.
