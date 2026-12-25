# Import des outils et frameworks — 0.10

Acquisition exécutée le 6 décembre 2026 : **11 documents utilisables hors connexion, 404 pages, 3 352 sections, 31 parties locales et 2 158 640 caractères extraits**. Les pages déclarées ne présentent plus d'échec ni de file d'attente. Il s'agit des périmètres ci-dessous, pas de formations prétendument exhaustives. Les blocs proviennent des originaux ; aucune synthèse rédigée par l'agent n'est attribuée aux éditeurs.

Le registre `docs/manuals/sources.json`, l'index `app/assets/manuals/index.json`, la couverture et les scripts communs n'ont pas été modifiés par cet agent. Aucun lancement Flutter, Gradle, publication centralisée, commit ou sous-agent.

## Documents livrés

Chaque ID correspond à `app/assets/manuals/<id>.json` en schéma 2. Les fichiers référencés dans `parts` contiennent les blocs de lecture. Les pages, dates d'accès, SHA-256, attributions, licences intégrales et limitations sont dans les métadonnées.

| ID existant | Cours | Pages | Sections | Parties | Périmètre réel |
| --- | --- | ---: | ---: | ---: | --- |
| `docker-start` | docker | 10 | 57 | 1 | Atelier officiel historique : application Todo, images, partage, persistance, bind mounts, réseau, Compose et optimisation des constructions |
| `docker-manual` | docker | 19 | 235 | 2 | Guides Dockerfile/contexte, conteneurs, volumes, réseaux/ports, Compose et secrets |
| `aspnet-start` | aspnet-core | 5 | 95 | 1 | Présentation, installation, première page Razor, API minimale Todo et API Todo avec contrôleurs |
| `aspnet-manual` | aspnet-core | 20 | 550 | 5 | Hôte, configuration, injection, middleware, routage, fichiers statiques, journaux, erreurs, API, validation, sécurité, tests et publication |
| `powerbi-start` | power-bi | 8 | 82 | 1 | Découverte et installation Desktop, premier rapport, connexion/transformation de données, rapport Excel et service Power BI |
| `powerbi-manual` | power-bi | 13 | 205 | 2 | Requêtes, relations, schéma en étoile, DAX, mesures, colonnes calculées, visualisations et filtres |
| `arduino-start` | arduino | 18 | 140 | 2 | Outils/IDE, sketches, variables/fonctions, Blink, entrées/sorties, bouton, anti-rebond, temporisation et bibliothèques |
| `arduino-manual` | arduino | 261 | 1 630 | 13 | Tous les fichiers `.adoc` de `Language/` du dépôt anglais `arduino/reference-en` à la révision déclarée |
| `roblox-tutorial` | roblox | 28 | 110 | 1 | Curriculums Studio, Building et Coding, puis Core Curriculum : histoire interactive et jeu de plateformes 3D |
| `roblox-manual` | roblox | 16 | 135 | 2 | Scripts, modules, services, attributs, événements, synchronisation, frontière client-serveur, sécurité et tests Studio |
| `plc-manual` | plc | 6 | 113 | 1 | **Arduino PLC IDE** : installation, cinq langages IEC 61131-3, variables partagées, broches, Modbus, CAN et Cloud |

Les parties obsolètes créées pendant cette acquisition ont été retirées uniquement pour ces IDs. Aucun asset d'un autre agent n'est concerné.

## Droits et versions

| Corpus | Licence et preuve | Version effectivement importée |
| --- | --- | --- |
| Atelier Docker | [Apache 2.0](https://raw.githubusercontent.com/docker/getting-started/2fc666a7bcdcf7b80624926413bdc2013849e728/LICENSE), copyright Docker conservé | Dépôt `docker/getting-started`, révision `2fc666a7bcdcf7b80624926413bdc2013849e728` ; atelier historique, ordre vérifié dans `mkdocs.yml` |
| Guides Docker | [Apache 2.0](https://raw.githubusercontent.com/docker/docs/183a94a67c3f632ac8c7ab28efbcd03cccd68c55/LICENSE) et [notice explicite du dépôt documentaire](https://raw.githubusercontent.com/docker/docs/183a94a67c3f632ac8c7ab28efbcd03cccd68c55/README.md) | `docker/docs`, révision du 4 décembre 2026 `183a94a67c3f632ac8c7ab28efbcd03cccd68c55` |
| ASP.NET Core | [Texte CC BY 4.0](https://raw.githubusercontent.com/dotnet/AspNetCore.Docs/9d2de26bc3e31b64f5148c6cccbd760ba78a2ce4/LICENSE), [exemples MIT](https://raw.githubusercontent.com/dotnet/AspNetCore.Docs/9d2de26bc3e31b64f5148c6cccbd760ba78a2ce4/LICENSE-CODE) | Pages publiées avec `view=aspnetcore-10.0`, HTML original en cache. Révision du dépôt indiquée par chaque page dans `pageInventory.repositoryRevision` ; la licence consultée est figée à `9d2de26bc3e31b64f5148c6cccbd760ba78a2ce4` |
| Power BI | [Texte CC BY 4.0](https://raw.githubusercontent.com/RuiRomano/powerbi-docs/033c5c3e3f0e167ff390fad1f94aac0de06e0343/LICENSE), code MIT et [notice explicite Microsoft](https://raw.githubusercontent.com/RuiRomano/powerbi-docs/033c5c3e3f0e167ff390fad1f94aac0de06e0343/ThirdPartyNotices) conservés | **Copie historique** des originaux Microsoft dans le fork `RuiRomano/powerbi-docs`, révision `033c5c3e3f0e167ff390fad1f94aac0de06e0343`. Les articles conservent `ms.date` et leurs auteurs. Ce n'est pas la documentation actuelle de décembre 2026 |
| Arduino démarrage et PLC | [CC BY-SA 4.0](https://raw.githubusercontent.com/arduino/docs-content/733fec5999a248bf674fad9c51ec5376b2fef9b4/LICENSE.md) | `arduino/docs-content`, révision du 3 décembre 2026 `733fec5999a248bf674fad9c51ec5376b2fef9b4` |
| Arduino référence | [CC BY-SA 3.0 Unported](https://raw.githubusercontent.com/arduino/reference-en/b367b025a1eba4c78ec9ebe0f5766349f6d11c1c/LICENSE.md) | `arduino/reference-en`, révision du 11 avril 2025 `b367b025a1eba4c78ec9ebe0f5766349f6d11c1c` |
| Roblox | [Texte CC BY 4.0](https://raw.githubusercontent.com/Roblox/creator-docs/15274606f14d3fdbd5536f1f482ab31ab2318a69/LICENSE), [code MIT](https://raw.githubusercontent.com/Roblox/creator-docs/15274606f14d3fdbd5536f1f482ab31ab2318a69/LICENSE-CODE) | `Roblox/creator-docs`, révision du 5 décembre 2026 `15274606f14d3fdbd5536f1f482ab31ab2318a69` |

Les deux versions CC BY-SA Arduino restent distinctes. Leur attribution, leur notice de modification technique et leur licence sont embarquées. Le texte et son découpage documentaire restent soumis à la licence respective. Les noms et marques n'impliquent aucun parrainage.

## Sources conservées comme liens

**Tailwind : aucun texte distribué.** Le README de la [révision v4 examinée](https://raw.githubusercontent.com/tailwindlabs/tailwindcss.com/7f92c2213315c195dae583d68752da4042da3ade/README.md) dit : « This project is not licensed under an open-source license and is the intellectual property of Tailwind Labs Inc. » La branche v3 porte la même notice. La licence MIT du framework n'autorise pas la copie de ce site documentaire. `tailwind-manual` reste `link_only`, sans asset.

**Pygame : périmètre de licence documentaire non confirmé.** Le [README consulté](https://raw.githubusercontent.com/pygame/pygame/85fda3f719d437cf27106afae8c890e6b88ba5f5/README.rst) indique « This library is distributed under GNU LGPL version 2.1 ». `docs/LGPL.txt` fournit cette licence de bibliothèque. Les textes examinés `PygameIntro`, `MoveIt`, `SpriteIntro`, `ChimpLineByLine` et la référence `display` n'énoncent pas de permission documentaire distincte ; certains identifient leur auteur, et `PygameIntro` cite une publication d'origine PyZine. Ce constat ne démontre pas une interdiction : il ne suffit simplement pas à confirmer les droits de copie demandés. `pygame-start` et `pygame-reference` restent `link_only`, sans assets.

**OpenPLC : droits non confirmés.** Le manuel livré sous `plc-manual` est une alternative Arduino clairement nommée. La source initiale `https://autonomylogic.com/docs/` reste un lien dans `unconfirmedAlternative` ; aucun passage de ce site n'a été attribué à Arduino ou importé sans licence.

Les preuves de consultation et décisions sont conservées dans `evidence/parallel-0.10/tools/research.json`, les relevés `tailwind-manual.json`, `pygame-start.json`, `pygame-reference.json` et le cache des réponses originales.

## Lacunes de contenu déclarées

Tous les textes importés sont en anglais. Les images, vidéos, cartes, comptes, IDE, modèles Studio, classeurs Power BI et projets applicatifs externes ne sont pas embarqués. Lire le texte fonctionne hors connexion ; réaliser certains exercices demande le logiciel ou les fichiers d'origine.

L'atelier Docker historique n'est pas le nouveau parcours Docker Learn vers lequel `/get-started/workshop/` redirige aujourd'hui. Les guides Docker complémentaires sont récents, mais la référence entière CLI, Desktop, Hub et Swarm n'est pas importée. Deux `_index.md` sans prose et marqués `build.render=never` sont consignés comme exclusions techniques.

Power BI utilise une copie historique car les dépôts Microsoft publics indiqués par le site répondent 404. Les interfaces actuelles peuvent différer des procédures conservées. Les milliers d'API Roblox Engine, les API ASP.NET complètes, Blazor/SignalR/gRPC et toute la référence DAX ne sont pas couverts par ces sélections.

## Reproduction et vérification

Depuis la racine du dépôt :

```powershell
python tools/manuals/acquire_missing_tools.py
python tools/manuals/acquire_missing_tools.py --offline
python -m unittest discover -s tools/manuals -p test_missing_tools.py -v
```

`--only <ids...>` limite une acquisition et `--workers` règle le nombre de consultations parallèles. Les requêtes réutilisent `tools/documentary/network.py`, le proxy configuré et la vérification TLS. Les réponses sont bornées, les hôtes autorisés explicitement, et aucune configuration ou valeur d'authentification du proxy n'est affichée. Les exceptions de transport enregistrent uniquement un type d'erreur.

Le cache est `evidence/manuals/missing-tools/<sha256-url>.body` accompagné du JSON de preuve. L'option `--offline` refuse toute page absente. Les licences sont vérifiées avant toute publication ; une acquisition vide n'écrase pas un document. Les inclusions Microsoft et Hugo sont résolues dans le même dépôt approuvé, avec empreintes séparées. Une inclusion extérieure est refusée.

**12 tests ciblés réussis.** Ils vérifient le refus d'un cache altéré, des URL avec identifiants et d'une licence manquante, les inclusions, les vrais paragraphes/exemples, la conservation de chaque bloc pendant l'empaquetage, chaque page originale et chaque empreinte de partie. Aucun fichier non autorisé n'est modifié par les tests.

La reconstruction hors réseau a terminé avec le code 0. Les **42 fichiers distribués** — 11 métadonnées et 31 parties — ont les mêmes SHA-256 avant et après : `evidence/parallel-0.10/tools/offline-rebuild.json` et `offline-rebuild.log`.

## Intégration à effectuer par le parent

1. Lire `tools/manuals/missing_tools_sources.json`, au format demandé `{schemaVersion:1,sources:[...]}`. Les entrées `status=approved` donnent `id`, `title`, `url`, `courseIds`, `asset` et `documentId`. Les 11 IDs correspondent aux IDs déjà prévus dans le registre ; aucun alias supplémentaire n'est nécessaire. Les trois entrées `link_only` n'ont volontairement pas d'asset.
2. Utiliser `evidence/parallel-0.10/tools/integration.json` comme relevé, puis recalculer les SHA-256/compteurs lors de l'unique intégration centrale. Chaque asset est déjà en schéma 2 et possède ses parties. `coverage=snapshot` signifie toutes les pages du périmètre explicitement déclaré, pas toutes les connaissances du cours.
3. Reporter les titres, URL, versions, attributions et limitations. En particulier, remplacer l'intitulé OpenPLC par Arduino PLC IDE pour `plc-manual`, et conserver les avertissements d'ancienneté Docker/Power BI/Arduino référence. Ne pas promouvoir Tailwind ou Pygame en manuel hors connexion.
4. Construire les étapes à partir de l'ordre explicite des pages et de `sections[].stage`. `integration.json` expose les noms des étapes. Éviter que les URL des sources GitHub classent un chapitre de référence ou un projet au mauvais endroit par simple heuristique d'URL.
5. Adapter les correspondances des projets existants : `docker/workshop` doit pointer vers les dix chapitres du snapshot `docker-start` ; `aspnet-core/todo-api` vers la page `first-web-api?view=aspnetcore-10.0` de `aspnet-start` ; `arduino/blink` vers `content/built-in-examples/01.basics/Blink/Blink.md` dans `arduino-start` ; `roblox/first-experience` vers les curriculums réellement livrés. Le chemin Roblox historique `tutorials/first-experience` n'existe pas dans la révision examinée.
6. Laisser les fichiers communs et les assets d'autres agents sous le contrôle du parent. La commande de cet agent ne régénère aucun index, registre ou rapport de couverture central.
