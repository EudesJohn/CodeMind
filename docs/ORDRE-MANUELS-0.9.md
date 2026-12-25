# Ordre des manuels — refonte 0.9

Correction ciblée du 6 décembre 2026, à partir des défauts reproduits dans [FIDELITE-DOCUMENTS-0.9.md](FIDELITE-DOCUMENTS-0.9.md). L’index distribué pour HTML, CSS, JavaScript, TypeScript et Django suit désormais des séquences explicites de pages. Le reader respecte leur liste `sectionIds` ; auparavant, il la transformait en ensemble et rétablissait l’ordre d’import.

## Corrections et passages relus

| Parcours | Dépendances rétablies | Passages locaux qui motivent la décision |
| --- | --- | --- |
| HTML | Syntaxe et document, métadonnées, titres et paragraphes, emphase, listes, liens, structure, médias, tableaux puis formulaires. Défis et diagnostic après les explications. CORS/canevas dans la référence. | « Syntaxe de base du HTML » expose balises, attributs et structure. « Création d’hyperliens » demande explicitement le texte, les titres, paragraphes et listes. Le guide CORS suppose les origines, le canevas et son traitement JavaScript. |
| CSS | Rôle de CSS, syntaxe, rattachement au HTML, sélecteurs, cascade/héritage, boîtes, valeurs, dimensions et décor, puis mise en page. Formes et ancrage du défilement restent dans la référence. | « Commencer avec le CSS » part d’un fichier HTML et d’une feuille externe. « Gérer les conflits » demande les sélecteurs. « Aperçu des formes CSS » utilise les flottants et `shape-outside` : le mot `Overview` ne définit pas un départ débutant. |
| JavaScript | Variables, calcul et texte, tableaux, conditions, boucles, fonctions, objets, DOM, événements, JSON, erreurs, promesses, puis réseau. Les projets de la source viennent après ces prérequis. | La page variables renvoie à la console du navigateur. Les événements utilisent sélection DOM et fonctions. « Récupérer des données du serveur » demande les bases, les objets et les API côté client ; le guide des promesses explique les callbacks et leur chaînage. |
| TypeScript | « TypeScript for the New Programmer » avant le Handbook ; bases, types usuels, réduction, fonctions et objets ; configuration et modules ; génériques, `keyof`, `typeof`, accès indexés, types conditionnels, types mappés et littéraux de gabarit dans la référence. | Les accès indexés emploient des objets, unions et `keyof`. Les types conditionnels utilisent contraintes, génériques et `infer`. Les types mappés utilisent signatures d’index et `keyof` ; leur approfondissement emploie aussi des types conditionnels. Les introductions destinées aux programmeurs JavaScript/OOP/fonctionnels restent disponibles après le parcours débutant. |
| Django 5.2 | Installation et aperçu, tutoriels 01 à 08, suites du tutoriel ; présentation des tests, écriture/exécution et outils, diagnostic local ; tests avancés dans la référence ; déploiement après les guides d’usage. | Le tutoriel 05 contient déjà des tests. `topics/testing/overview/` explique `TestCase` et l’exécution locale. Le guide ASGI emploie une application asynchrone, un module de réglages et des serveurs applicatifs ; il précise que ce point d’entrée n’est pas utilisé par `runserver`. |

Les pages sont identifiées exactement dans `PAGE_SEQUENCES` de [curriculum_paths.py](../tools/manuals/curriculum_paths.py). Les fragments n’influencent pas le choix d’étape. Tous les passages d’une page restent contigus et dans leur ordre d’origine, y compris ses notices, exemples, liens et entrées techniques. Une page HTML/CSS/JavaScript/TypeScript qui n’appartient pas à la sélection explicite reste accessible dans la référence. Django conserve ses guides thématiques dans les usages et ses HOWTO locaux dans la pratique ; ses pages de déploiement passent après les autres usages.

## Quantités contrôlées

| Manuel | Pages explicitement séquencées | Sections de ces pages | Toutes les sections conservées une fois |
| --- | ---: | ---: | ---: |
| `mdn-html` | 29 | 352 | 4 184 |
| `mdn-css` | 44 | 546 | 19 106 |
| `mdn-js-guide` | 54 | 834 | 15 453 |
| `typescript-handbook` | 25 | 454 | 829 |
| `django-manual` | 35 | 337 | 4 520 |
| **Total** | **187** | **2 523** | **44 092** |

Les 2 523 sections correspondent aux pages dont l’emplacement et l’ordre sont explicitement déclarés. Les autres passages sont conservés dans les regroupements de référence ou d’usage. Ces nombres comptent les entrées réelles de l’import, y compris les notices techniques ; ils ne mesurent ni des leçons, ni des exercices, ni une relecture intégrale. La relecture de prose a porté sur les dépendances et passages critiques exposés ci-dessus.

## Index publié et sélection du reader

Les positions ci-dessous commencent à 1 dans la sélection de l’étape publiée. Elles ne sont pas des pages PDF. Les IDs restent ceux de l’import ; leur texte et leur partie locale n’ont pas été réécrits.

| Passage audité | Placement corrigé |
| --- | --- |
| `mdn-html-70b9319075fa63c09d4e` — Titres et paragraphes | Bases, position 40 ; après la syntaxe, avant les listes/liens et avant CORS. |
| `mdn-html-38e76b2d9ca9dd35b18e` — Images et canevas d’autres origines | Référence, position 3 499. |
| `mdn-css-19ebbf007e2090e44adb` — Syntaxe | Découverte et préparation, position 19. |
| `mdn-css-0b6524c91532f05a4110` — Ancrage du défilement | Référence, position 16 126. |
| `mdn-css-e7f0f71ebed9ce8643ba` — Formes CSS | Référence, position 16 223. |
| `mdn-js-guide-42807697eb8644966f66` — Variables | Bases, position 2. |
| `mdn-js-guide-a07f3254df4a4c7cb9a7` — Événements | Bases, position 174 ; les valeurs, tableaux, boucles, fonctions, objets et le DOM précèdent cette page. |
| `mdn-js-guide-1ba169547e24c85d820b` — Promesses | Bases, position 245. |
| `mdn-js-guide-dab715869e198de8238a` — Requêtes réseau | Bases, position 257 ; cette page clôt les bases avant la référence détaillée. |
| `typescript-handbook-d2a71742b1a5c4db341d` — New Programmer | Découverte et préparation, position 2. |
| `typescript-handbook-7f44fbc927b9a4331b91` — Conditional Types | Référence, position 30 ; après génériques, `keyof`, `typeof` et accès indexés. |
| `typescript-handbook-04d3c6af259090f3b312` — Mapped Types | Référence, position 37. |
| `django-manual-6ec22476d75ae3c559e2` — Tests Django | Pratique, position 2 ; écriture/exécution des tests en position 4. |
| `django-manual-a207e4fec07eac99b45b` — ASGI | Usages ultérieurs, position 1 013. |

La sélection Dart conserve l’ordre fourni, applique aussi le filtre de parties lorsqu’il existe, ignore les IDs inconnus et ne répète pas un ID dupliqué. Une ouverture sans `sectionIds` garde l’ordre original du manuel. Les clés de lecture basées sur le snapshot et l’ID restent identiques, ce qui conserve les lectures enregistrées.

## Génération sans acquisition ni réécriture des parties

Depuis la racine :

```powershell
python -B -X utf8 tools/manuals/refresh_navigation.py
python -B -X utf8 tools/manuals/verify_manuals.py
```

Résultat de la régénération : 56 cours présents, 45 manuels locaux chargés, **exactement cinq parcours modifiés** : HTML, CSS, JavaScript, TypeScript et Django. Les autres champs de l’index, les sources, licences, empreintes et projets sont conservés. La comparaison SHA-256 avant/après des **1 787 JSON** de `app/assets/manuals/` ne trouve qu’un fichier changé : `index.json`. Une seconde exécution conserve exactement les mêmes octets et déclare zéro parcours à modifier. L’empreinte SHA-256 de l’index contrôlé est `b038c9de4cac5e04efb50763b93da1dc2886ebdafd6b17b11a7f9f618e511d39`. Aucun téléchargement, export PDF ou reconditionnement de parties n’est nécessaire. `build_manuals.py --offline` et `publish_manuals.py` ne sont pas les commandes adaptées à ce seul changement de navigation.

Les ressources et éléments de provenance restent disponibles pour la Documentation regroupée. Ce travail n’ajoute aucune provenance répétée aux explications, ne modifie aucune fondation et ne change aucun écran.

## Vérifications exécutées et limites

```powershell
$env:MANUALS_DART = 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe'
python -B -X utf8 -m unittest discover -s tools/manuals -v
python -B -X utf8 tools/manuals/verify_manuals.py
```

Les tests couvrent les prérequis sur des pages volontairement désordonnées, les cinq défauts dans **l’index réellement distribué**, la concordance index/générateur, l’absence de section manquante ou dupliquée, la continuité de chaque page, la présence des 187 pages explicites, l’intégrité des parties et la conservation des sources/projets pendant la commande de rafraîchissement. Un banc Dart extrait et exécute les deux méthodes réelles `forStages` et `select` sur les cinq séquences publiées et vérifie également les filtres, doublons, IDs inconnus et sélections vides. Ce banc ne charge pas Flutter ni l’interface.

Le résultat de la suite est **88 tests réussis**, sans test sauté lorsque `MANUALS_DART` est défini. La vérification générale des manuels valide **45 manuels, 213 906 sections**, avec leurs parties. L’analyse Dart ciblée de `app/lib/data/manuals.dart` ne rapporte aucun problème. Le contrôle de formatage du fichier signale des blocs préexistants hors de la méthode modifiée ; ces blocs sont laissés en place pour préserver le travail concurrent. Aucun `flutter test`, build ou commit n’a été lancé.

Le snapshot JavaScript ne contient pas de guide HTTP ou Fetch autonome. La page réseau conserve sa propre introduction à HTTP suivie de Fetch et arrive après objets, erreurs et promesses, avant la référence approfondie. Les exemples et aperçus originaux peuvent encore mentionner une notion ultérieure : leur prose n’a pas été réécrite. Les copies partielles signalées à l’import, notamment les sept pages CSS, les huit pages JavaScript et l’exemple Django plusieurs-vers-un en échec, restent des lacunes déclarées. Les 51 autres parcours conservent leurs règles précédentes. Aucune exhaustivité pédagogique, correction de tous les exemples ou validation de maîtrise n’est déduite de ce contrôle d’ordre.
