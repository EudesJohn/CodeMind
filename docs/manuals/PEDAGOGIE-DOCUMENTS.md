# Documents fournis, départ de zéro et lectures vérifiables

État du 6 décembre 2026, après correction de Python page 8. Les cinq PDF fournis disposent d’un export de lecture de **toutes leurs 2 411 pages physiques**, réparti en **79 parties JSON**. **1 502 rendus de page entière** complètent les pages qui contiennent des images, n’ont pas de texte extractible ou présentent une mise en page sensible explicitement relue. Ils rendent visibles les captures, les figures et l’indentation du code de la page Python signalée. L’index relie les documents aux cours et expose **311 repères de chapitres/notions**, avec des titres retrouvés sur les pages indiquées. Il ne s’agit pas d’une relecture pédagogique intégrale : les textes et rendus restent ceux des documents fournis, et les exemples ne sont pas automatiquement corrigés.

L’index est [course_documents.json](../../app/assets/documentary/course_documents.json). Les parties se trouvent dans [course_documents/](../../app/assets/documentary/course_documents/) et les rendus dans [course_document_pages/](../../app/assets/documentary/course_document_pages/). Le contrôle et l’export utilisent [audit_course_documents.py](../../tools/manuals/audit_course_documents.py), avec PyMuPDF déjà disponible dans l’environnement. L’ancien inventaire `tools/documentary/audit_project.py` relève des métadonnées et des signaux textuels ; il ne conserve pas de texte de lecture réutilisable. Le nouvel outil utilise le même parseur PyMuPDF, sans chaîne OCR ou second moteur d’extraction.

## Couverture exacte livrée au reader

| Identifiant du document | Cours directs | Pages PDF exportées | Repères de chapitre/notion | Parties | Pages sans texte extrait | Pages contenant des images | Rendus complets |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `python-2022` | `python` | 363 | 25 | 12 | 1 | 30 | 32 |
| `html-css-2020` | `html`, `css` | 837 | 90 | 27 | 1 | 642 | 642 |
| `javascript-2020` | `javascript` | 458 | 82 | 15 | 45 | 334 | 334 |
| `php-mysql-2020` | `php` | 686 | 85 | 22 | 0 | 493 | 493 |
| `typescript-2021` | `typescript` | 67 | 29 | 3 | 0 | 1 | 1 |
| Total | 6 cours distincts | 2 411 | 311 | 79 | 47 | 1 500 | 1 502 |

Les parties contiennent **2 668 179 caractères de texte brut**, en plus des copies de ces textes dans leurs blocs positionnés. Les pages sans texte restent présentes avec leur numéro et leur chaîne vide ou composée d’espaces, et disposent aussi de leur rendu. Une page portant seulement un numéro ou un en-tête n’est pas comptée comme une page sans texte ; ce compteur ne mesure pas sa valeur pédagogique.

Les **1 502 fichiers WebP occupent 142 248 640 octets**, soit 135,7 Mio, et les **79 parties JSON occupent 7 979 802 octets**. La correction ajoute un WebP de **160 486 octets** et **188 octets** de métadonnées dans `python-2022-001.json`. Elle conserve les 1 501 images existantes. L’index et la partie modifiée sont remplacés atomiquement, avec le SHA-256 et la taille mis à jour ensemble dans l’index.

L’export relève **2 261 occurrences d’images** sur 1 500 pages. Chaque page concernée est rendue en entier, avec son texte, ses images, marges, éléments vectoriels et annotations. L’union de `extraction.pagesWithImages` et `extraction.pagesWithoutText` contient **1 501 pages distinctes**, car la page PDF 2 de Python est la seule page sans texte qui ne fait pas déjà partie des pages avec images. Les 47 pages sans texte sont donc toutes couvertes. La page physique Python 8, sans image et avec texte, s’ajoute par la règle explicite de mise en page sensible : **1 502 rendus requis** au total.

Exemple vérifié sur le rendu original : la **page PDF 18 de JavaScript** contient une capture du code HTML/JavaScript ; son texte extrait annonce cet exemple mais ne contient pas les instructions de la capture. Le fichier `javascript-2020-p0018.webp` rend désormais la page complète, donc également cette capture. Le texte brut demeure consultable séparément. Aucune image n’est remplacée par du code reconstitué, du texte OCR ou un résumé.

Les repères couvrent le sommaire principal HTML/CSS, JavaScript et PHP/MySQL ; les chapitres Python avec des sous-sections élémentaires ; et des groupes de diapositives TypeScript, qui n’a pas de sommaire PDF. Ce n’est pas l’indexation de toutes les sous-sections des 2 411 pages. La lecture de ces pages est néanmoins exportée en entier.

Les numéros de page ne sont pas repris aveuglément des sommaires imprimés : l’introduction Python est page PDF 5 alors que son numéro imprimé est 1. Dans HTML/CSS, le sommaire textuel annonce `font-family` page 158, tandis que le titre commence réellement page PDF 159. L’index et ses ancres utilisent les pages physiques vérifiées.

## Contrat d’intégration stable, version 1

L’index garde `schemaVersion: 1` et `documents: [...]`. Les champs supplémentaires de provenance et d’audit peuvent être ignorés par le reader.

| Champ de `documents[]` | Type et usage |
| --- | --- |
| `id` | Identifiant stable, par exemple `python-2022`. |
| `title` | Libellé documentaire ; `titleEvidence` indique le titre retrouvé et sa page PDF. |
| `file` | Chemin du PDF original relatif au dépôt, par exemple `Les cours en pdf/0740-programmation-avec-le-langage-python.pdf`. Ce n’est pas un asset Flutter. |
| `sha256` | Empreinte des octets du PDF original, pas de son export JSON. |
| `pages` | Nombre total de pages physiques, couverture incluse. |
| `courseIds` | Cours directement traités par ce document ; le document HTML/CSS a deux cours. |
| `chapters` | Liste ordonnée `{id, title, page, lastPage, courseIds, topics}`. `page` est à partir de 1. |
| `parts` | Liste ordonnée `{asset, sha256, bytes, firstPage, lastPage, passages}`. Les bornes sont inclusives. |
| `passages` | Nombre de passages de lecture, égal au nombre de pages physiques. Ce n’est pas un nombre de leçons. |
| `extraction` | Parseur/version, méthode, caractères, pages sans texte, pages avec images et occurrences ; `imagesExported` et contrat `page_render` détaillé. |
| `layoutSensitivePages` | Liste facultative `{pdfPage, reason}` de pages relues dont la disposition porte un sens perdu dans le texte brut, par exemple l’indentation du code. Numéros physiques entiers, uniques et dans les bornes du PDF ; motif non vide obligatoire. |

Une partie a exactement le noyau demandé :

```json
{
  "schemaVersion": 1,
  "documentId": "python-2022",
  "pages": [
    {
      "number": 1,
      "text": "Programmation avec le langage Python\nVersion 0.2.360.360\nmai 04, 2022\n"
    }
  ]
}
```

Cet exemple montre uniquement les champs nécessaires au reader. Chaque page exportée porte aussi `id`, `chapterIds`, `width`, `height`, `textBlocks` et `imageBoxes` :

- `id` vaut `documentId + '-p' + numéro sur quatre chiffres`, par exemple `python-2022-p0008`.
- `chapterIds` donne les chapitres dont l’intervalle contient cette page. Une couverture avant le premier chapitre a une liste vide ; elle reste lisible.
- `textBlocks` contient les blocs textuels natifs `{number, bbox: [x0,y0,x1,y1], text}`, dans l’ordre d’extraction. Les coordonnées sont en points PDF. Le texte d’un bloc n’est pas typé comme du code par une heuristique.
- `imageBoxes` donne les rectangles des images présentes. Aucun texte OCR n’est ajouté à `text` ou aux blocs.
- `render`, présent sur les pages sélectionnées, contient `{asset, sha256, width, height}`. Ses dimensions sont des pixels entiers ; `width` et `height` à la racine de la page restent les dimensions PDF en points.

Le texte est la sortie de `TextPage.extractText(sort=False)`, avec `TEXTFLAGS_TEXT` de PyMuPDF **1.28.2**. Il conserve les retours à la ligne, espaces, erreurs de la source, guillemets et ligatures extraites. Il n’y a ni tri par coordonnées, ni réparation de l’indentation, ni traduction. La fidélité concerne cette extraction textuelle ; elle ne garantit pas qu’un copier-coller du texte PDF produise du code exécutable.

Les chemins d’assets ont la forme `assets/documentary/course_documents/python-2022-001.json`. Ils sont directement utilisables avec `rootBundle.load`. Chaque partie possède le SHA-256 de ses octets UTF-8 exacts ; vérifier ce hash avant décodage. Les fichiers contiennent au plus 32 pages par partie, sauf la dernière qui peut être plus courte. C’est une taille technique de chargement, sans quota pédagogique ni coupure du texte d’une page.

L’intégrateur doit enregistrer `assets/documentary/course_documents.json`, `assets/documentary/course_documents/` et **`assets/documentary/course_document_pages/`** dans `pubspec.yaml` pour les distribuer. Le PDF original référencé par `file` n’est pas copié dans les assets de ce lot. Ce travail ne modifie pas `pubspec.yaml`, le loader Dart ou l’UI.

## Contrat du rendu complet des pages

Le format de partie reste en version 1. L’ajout est facultatif au niveau de chaque page :

```text
page.render = {
  asset: "assets/documentary/course_document_pages/javascript-2020-p0018.webp",
  sha256: empreinte SHA-256 des octets du fichier image,
  width: largeur du rendu en pixels,
  height: hauteur du rendu en pixels
}
```

Le renderer de cette livraison est **PyMuPDF 1.28.2**, avec `Matrix(1.8, 1.8)`, espace RGB, fond opaque et annotations incluses. Aucun rectangle de découpe n’est fourni à `get_pixmap` : il rend toute la page affichée du PDF, dans son orientation d’origine. Aucun recadrage sur les seules images ou les logos n’est effectué. Le rendu conserve ainsi le contexte et toutes les captures de code de la page, y compris les tracés vectoriels et le texte hors des images embarquées.

Les images sont encodées par **Pillow 11.3.0 en WebP qualité 92, méthode 4**. C’est une rasterisation à haute qualité avec compression WebP avec perte, pas une nouvelle couche de texte et pas une copie vectorielle du PDF. Si Pillow ou son encodeur WebP manque, l’outil utilise du **PNG sans perte** via PyMuPDF ; le chemin se termine alors par `.png`. Le texte de secours est identique à l’export précédent : `--render-pages` réutilise ses textes et ses blocs positionnés, sans nouvelle transcription.

Le bilan `documents[].extraction.page_render` contient la méthode `page_render`, le renderer et sa version, l’encodeur et sa version, `scale`, `format`, `quality`, `fullPage: true`, `clip: null`, `alpha: false`, `annotations: true`, `selection`, `requiredPages`, `pages` et `missingPages`. Pour la livraison complète, `missingPages` est vide et **`extraction.imagesExported` vaut `true` pour les cinq documents**, car toutes leurs pages avec images disposent d’un rendu. `ocr` reste `false` et `normalization` reste `none`.

La politique `selection` et `readerContract.pageRenderSelection` valent désormais `pages_with_images_or_without_text_or_reviewed_layout`. `requiredPages` est calculé depuis les pages extraites **et** `documents[].layoutSensitivePages`, indépendamment de la liste des rendus déjà présents. La déclaration minimale livrée est :

```json
"layoutSensitivePages": [
  {"pdfPage": 8, "reason": "Code Python : indentation portée par la position des lignes dans le PDF"}
]
```

Cette règle impose un rendu pour tout cas relu où le code ou un autre contenu dépend de sa géométrie, même si `imageBoxes` est vide. Elle ne détecte pas automatiquement toutes les pages de code : seule la page Python 8 est déclarée à ce jour. Une relecture peut ajouter d’autres pages avec leur motif. L’audit rejette une déclaration hors bornes, un doublon, un motif absent, un rendu requis supprimé après recalcul du hash de la partie, ainsi que l’absence du contrat de rendu pour ces pages.

Sur la **page physique Python 8** (page imprimée 4), `for i in range(1, n):` commence à **x=72 points** et `somme = somme + i` à **x≈92,921 points**. L’extraction brute ne conserve pas cette indentation. Le rendu [python-2022-p0008.webp](../../app/assets/documentary/course_document_pages/python-2022-p0008.webp), de **1 102 × 1 426 pixels**, conserve le décalage et la page entière. Son SHA-256 est `501f6cc685fe977eb3a9b8507994bafe60495b165fe2b83c6bf6cc0592cfabda`. La partie `python-2022-001.json` fait désormais **169 616 octets**, avec le SHA-256 `46a49614b22515d2b9ac1c98559105bb1a435ebb98f4622500e810911daa401f`. Le texte brut et ses blocs restent inchangés ; ils ne deviennent pas une transcription de code prête à copier.

Le reader peut afficher `Image.asset(page.render.asset)` dans un `InteractiveViewer` et conserver le texte comme accès complémentaire. Il doit utiliser l’image entière, sans `BoxFit.cover` ni découpe qui masquerait les bords. Les SHA des 79 parties ont été recalculés après ajout de `render` ; il faut charger l’index et les parties du même export.

L’audit vérifie la présence de chaque page attendue, le chemin de son rendu, son SHA-256, le décodage complet, les dimensions déclarées et celles du fichier. Il génère aussi de nouveau le rendu depuis le PDF original et compare les octets encodés avec les mêmes paramètres. Cela rejette un recadrage, une image blanche substituée ou une autre page, même après recalcul des empreintes. La reproductibilité binaire utilise les versions de moteur/encodeur indiquées ; un changement de ces dépendances peut nécessiter une régénération. Ce contrôle garantit le lien des rendus aux pages d’origine ; il ne certifie pas le contenu pédagogique des documents ni la qualité de chaque exercice.

Pour ouvrir un chapitre, résoudre `documentId/chapter.id`, par exemple `python-2022/variables`, prendre `chapter.page`, puis la partie où `firstPage <= page <= lastPage`. Dans la partie, sélectionner `pages[].number == page`. Pour ouvrir une page directement, l’API suggérée est `openCourseDocument(documentId, pageNumber)`. Pour un cours, filtrer `documents[].courseIds` puis `chapters[].courseIds`. Cette proposition décrit le contrat ; le reader et ses routes sont à intégrer dans l’application.

L’index conserve aussi `outline` pour l’audit, avec `pdfPage` à la place du champ reader `page`. Les `chapters` sont dérivés de cet `outline` et vérifiés contre lui. `topics` est un index de notions, pas un passage original. `manualEvidence` donne 18 ancres explicites vers des sections existantes des manuels web locaux, avec leur identifiant et leur titre exact. Cette comparaison limitée ne prétend pas relier chaque chapitre PDF à chaque section web.

## Départ de zéro et cours indépendants

Les `FoundationTopic` doivent précéder les lectures et la référence, y compris lorsqu’un cours s’appuie sur un autre langage. Les indications documentaires servent à préparer les rappels nécessaires dans le cours lui-même. La provenance se consulte dans **Documentation** du cours ; elle n’a pas à être répétée sur chaque écran d’explication ou de pratique.

| Cours / constat vérifié | Conséquence pour les premières étapes |
| --- | --- |
| Python : page PDF 5, `pip install teachpyx` apparaît sans initiation au terminal ; page 8, l’exemple de variable utilise `for` et `range` avant leur présentation. | Expliquer programme/interpréteur, terminal, fichier `.py`, calcul, affectation simple, texte et affichage avant de reprendre ces passages. |
| Python : pages PDF 5–6, l’erreur d’accents et la nécessité générale d’une déclaration d’encodage décrivent un contexte Python 2. | Contextualiser cet extrait historique ; ne pas enseigner cette erreur comme comportement normal de Python 3. |
| HTML/CSS : pages 15, 25, 27, 31, 35 et 39, rôle des langages, travail local, éditeur, balises, document complet et enregistrement précèdent les styles. | Reprendre ces préliminaires dans HTML **et** CSS, avec un fichier et un résultat visibles dans un navigateur. |
| JavaScript : pages 6 et 14, HTML/CSS et un éditeur sont supposés connus. | Inclure localement HTML minimal, fichier `.js`, lien avec la page, navigateur et observation du résultat avant variables et fonctions. |
| TypeScript : pages 3–5, transpilation, `node`, `tsc`, `npm`, console et configuration arrivent immédiatement. | Expliquer le terminal et les fichiers, montrer le trajet `.ts` → `.js` → résultat et distinguer vérification de type et exécution. |
| PHP/MySQL : pages 12–20, client/serveur et exécution locale ; rappel explicite des formulaires HTML seulement page 661. | Expliquer requête, serveur local, `.php`, sortie HTML et formulaire avant les activités qui en ont besoin. |
| Django : aucun PDF Django fourni. Les PDF Python/HTML offrent des rappels partiels. | Reprendre Python, HTML, terminal, dossiers/chemins, environnement `venv`, installation Django et serveur local dans le cours Django ; ne pas exiger de terminer trois autres cours. |
| Terminal : aucun PDF terminal fourni ; la diapositive TypeScript page 4 le suppose utilisable. | Enseigner ouverture, invite, commande, dossier courant, chemins, sorties, erreurs et interruption ; distinguer Bash, PowerShell et cmd. |

`supportMappings` donne des liens ordonnés de prérequis pour Django et terminal, avec `role: prerequisite_only` et les notions manquantes. Ces liens n’ajoutent pas Django/terminal aux `courseIds` directs des PDF. La liste `withoutDirectPdf` de l’audit contient **50 cours** ; cela ne signifie pas qu’ils n’ont aucun manuel web local.

Les fondations en cours d’intégration emploient des `documentTopics` dont les libellés peuvent être des titres de manuels ou des descriptions libres. Les identifiants stables disponibles ici sont ceux des chapitres (`documentId/chapter.id`) et des pages (`documentId-pNNNN`). Une recherche approximative sur `documentTopics` ne prouve pas à elle seule que chaque leçon possède une ancre exacte. L’intégrateur peut conserver ces identifiants dans les données sans afficher les détails techniques dans les leçons.

## Corrections de navigation des manuels

[curriculum_paths.py](../../tools/manuals/curriculum_paths.py) classe désormais les pages des manuels multipages d’après leur URL sans fragment. Une sous-section intitulée introduction ou testing ne peut donc pas déplacer seule une partie de page dans une autre étape. Les manuels à page unique conservent l’usage de leurs ancres. Aucun tri alphabétique ou numérique des sections n’est ajouté : chaque groupe conserve l’ordre natif d’acquisition.

Dans le manuel Django réel, l’ancienne heuristique plaçait des installations GeoDjango et des présentations des tests dans le démarrage ; la plupart des URL `/ref/` n’étaient pas reconnues comme référence. Les guides d’authentification et d’internationalisation précédaient aussi le tutoriel dans les bases. Le classement corrigé donne :

- Démarrage : `/intro/`, `/intro/overview/`, `/intro/install/`.
- Bases : les pages `tutorial01` à `tutorial08`, dans leur ordre natif, puis la suite de `/intro/`.
- Pratique : les guides `/howto/` et les pages consacrées aux tests.
- Référence : `/ref/`, FAQ, glossaire, installation détaillée, index et annexes.
- Usages : autres guides `/topics/`, après les bases.

L’ordre réel `tutorial01` → `tutorial08` était déjà conservé à l’intérieur de la sélection native. La régression « un fragment de tutoriel déplacé après un autre tutoriel » est couverte par un cas synthétique ; elle n’est pas présentée comme une inversion constatée de tous les tutoriels du corpus.

Pour Bash, seul le chapitre 1 est une introduction au shell. Les chapitres 2 à 7 conservent leurs bases dans l’ordre ; les chapitres 8 à 10, dont « Introduction to Line Editing » et la compilation/installation de Bash, restent dans la référence. Un guide de lancement du terminal reste à fournir dans les fondations.

Les modifications de `curriculum_paths.py` concernent le générateur. **L’index `assets/manuals/index.json` doit être reconstruit par l’intégrateur** pour publier ces groupes. L’audit affiche les étapes publiées encore différentes. Ce travail n’a pas modifié cet index, les autres assets de manuels, le catalogue, l’UI ou `pubspec.yaml`.

## Lacunes qui restent utiles à l’intégration

Les huit lacunes pédagogiques structurées dans `gaps` restent distinctes des garanties techniques de l’export. Elles couvrent la liaison effective aux leçons, les préliminaires Python et web, l’absence de PDF Django/terminal, les corrections TypeScript, les versions PHP/SQL, et les exercices/illustrations.

Deux erreurs concrètes du support TypeScript demandent une explication séparée avant réutilisation pédagogique : page 25, « Le mot-clé this est inutilisable dans les fonctions fléchées » est faux ; `this` est capturé lexicalement. Page 5, la ligne `outDir` est tronquée. Le reader conserve le texte original de ces pages, sans correction silencieuse.

Le support PHP indique **PHP 7.3.10 page 8**. Les exemples sélectionnés doivent être essayés avec la version utilisée dans l’application. Les chapitres MySQL ne sont pas présentés comme un manuel propre à PostgreSQL ou SQLite. Les exercices repérés n’ont pas été exécutés et leurs corrections n’ont pas fait l’objet d’une relecture humaine dans ce travail.

Le dossier `Les cours en pdf/hwi_861_6135` contient trois exécutables HWiNFO et un INI. Le ZIP voisin contient les mêmes trois exécutables. L’audit vérifie existence, taille, SHA-256, signature `MZ` des exécutables et empreintes des membres du ZIP, sans extraction ni lancement des programmes. Aucun de ces cinq fichiers n’est rattaché à un cours.

## Vérifications reproductibles

Depuis la racine du dépôt, contrôle en lecture seule :

```powershell
python -X utf8 tools/manuals/audit_course_documents.py
python -X utf8 tools/manuals/audit_course_documents.py --json
python -X utf8 -m unittest discover -s tools/manuals -p test_curriculum_paths.py -v
python -X utf8 -m unittest discover -s tools/manuals -p test_course_documents.py -v
```

Ajout ou reproduction des rendus à partir des textes existants, sans altérer le texte de secours :

```powershell
python -u -X utf8 tools/manuals/audit_course_documents.py --render-pages
```

Reproduction complète des textes, rendus et index documentaire :

```powershell
python -X utf8 tools/manuals/audit_course_documents.py --export
```

Le contrôle complet vérifie les dix fichiers fournis, les titres/pages du plan, l’ordre des chapitres, les cours et prérequis connus, les 18 liens de manuels, les SHA-256 des parties, les intervalles sans page omise ou dupliquée, puis **compare chaque page exportée et ses blocs à une nouvelle extraction du PDF original**. Il contrôle aussi les **1 502 rendus** contre de nouveaux rendus des PDF, sans recadrage et sans OCR. Il échoue également si un fichier nouveau du dossier fourni n’est pas inventorié. `--export` et `--render-pages` valident d’abord les références PDF, publient leurs seuls assets locaux, puis exécutent le contrôle complet.

Les tests dédiés utilisent de vrais PDF miniatures et couvrent les empreintes altérées, faux titres, mauvaises pages, réordonnancement, liens de cours étrangers, fichier absent, chemin sortant du dépôt, fichier non inventorié et membre ZIP modifié. Pour le reader, ils vérifient le contrat, les pages blanches, les images signalées, l’export déterministe, les parties absentes et les textes/blocs modifiés même après recalcul du SHA-256. Les tests de rendu contrôlent les marques aux deux coins de la page, le rendu d’une page sans texte, une image absente, une page recadrée, une image blanche substituée et le maintien du texte de secours. Ils couvrent aussi la réutilisation de l’export textuel et le repli PNG sans perte. Le contrôle du corpus réel a également vérifié les **45 manuels** : sections toutes présentes une seule fois et ordre natif conservé dans chaque groupe. Aucune suite Flutter n’a été lancée dans cette mission.

La suite stable des outils de manuels passe avec **48 tests Python**, dont 34 tests dédiés à la correspondance documentaire et à la navigation. Elle comprend la régression où un export pourrait annoncer la présence de rendus dans son contrat puis supprimer silencieusement leur méthode et leurs fichiers de référence.

Après la correction de Python page 8, seule la suite documentaire dédiée a été relancée : **33 tests réussis**, dont six nouveaux tests. Ils couvrent une page de code sans image dont l’indentation est géométrique, les déclarations invalides, la suppression du rendu malgré des hashes et un bilan recalculés, la suppression du contrat et l’ajout à un export textuel existant. Le test sur le PDF Python fourni vérifie les positions des deux lignes, le texte brut exact, le hash de la partie, la liaison du rendu et sa reproduction binaire depuis le PDF. L’image a aussi été ouverte pour une lecture visuelle de son indentation. La commande est :

```powershell
python -B -X utf8 -m unittest discover -s tools/manuals -p test_course_documents.py -v
```

Le contrôle ponctuel après publication confirme les hashes, tailles et nombres de pages des **cinq PDF**, les hashes/tailles et séquences des **79 parties**, ainsi que les hashes et la couverture des **1 502 rendus**. Toutes les images ont été décodées ; leurs dimensions correspondent aux métadonnées et aux bornes des pages PDF à l’échelle 1,8. Le registre ne présente ni rendu requis absent ni image non référencée. Le fichier `.gitkeep`, constitué d’un retour à la ligne et inchangé, est conservé comme fichier de maintien du dossier, hors registre des images ; son inclusion erronée dans le premier contrôle ponctuel a été corrigée dans ce contrôle. Les **2 411 pages conservent exactement tous leurs champs antérieurs hors `render`**, par comparaison à un instantané pris avant correction. Les 1 501 images précédentes conservent leurs octets.

Les chiffres de la suite générale de manuels ci-dessus décrivent son contrôle antérieur. La reproduction graphique de l’ensemble des 1 502 rendus n’a pas été relancée : seule Python page 8 a été reproduite depuis le PDF pour cette correction. Aucun test/build Flutter, téléchargement ou lancement de HWiNFO n’a été effectué. L’ouverture de Python page 8 et JavaScript page 18 dans l’application reste à la session d’intégration ; les vérifications générales reçues ensuite sont précisées ci-dessous.

Le long audit en lecture seule lancé avant l’ajout de Python page 8 a depuis terminé avec succès : **2 411 pages et leurs blocs comparés aux PDF, 79 parties vérifiées, 1 501 rendus de page entière reproduits depuis les PDF originaux**, ainsi que les 18 liens vers les manuels. Aucune erreur d’intégrité n’a été signalée. Ce résultat porte sur le lot précédent ; le rendu supplémentaire de Python page 8 est couvert par sa vérification distincte décrite ci-dessus.

La suite générale a également été relancée après stabilisation avec `python -B -X utf8 -m unittest discover -s tools/manuals -v` : **88 tests exécutés, 87 réussis, 1 ignoré, aucun échec ni erreur**. Le test ignoré demande `MANUALS_DART` pour exécuter le vrai lecteur Dart ; aucun test Flutter n’a été lancé. Les tests d’alignement et de navigation publiés présents dans le workspace passent dans ce contrôle.
