# Fidélité documentaire et progression depuis zéro — 0.9

Audit ciblé du 6 décembre 2026. **Les cinq PDF sont disponibles page par page ; cela ne démontre pas que les cours en suivent la progression ni que les exercices sont fidèles.** Les fondations commencent avant les autres leçons, avec des rappels locaux utiles. Les écarts les plus nets concernent l’ordre publié des manuels et la perte d’indentation d’un exemple Python dans le reader.

Cette mission ne modifie aucune source de l’application. Les fondations faisaient l’objet de révisions concurrentes : les observations de contenu ci-dessous portent sur un export Dart de **56 cours, 480 étapes**, dont **81 étapes** pour HTML, CSS, JavaScript, TypeScript, PHP, Python et Django. L’export et un relevé des métadonnées Dart concordaient sur leurs 480 étapes au moment du contrôle. Aucune relecture exhaustive des 2 411 pages, correction exhaustive d’exercices ou validation de maîtrise n’est revendiquée.

## Constats prioritaires

| Priorité | Constat reproduit | Conséquence et correction proposée |
| --- | --- | --- |
| Haute | Python, page physique 8 : le PDF indente `somme = somme + i`, le texte exporté ne l’indente plus. Cette page n’a pas de rendu. | Le reader présente une boucle non recopiable telle quelle, puis invite à reprendre le code dans le laboratoire. Donner accès au rendu de cette page, ou à une transcription contrôlée explicitement distincte du texte brut. |
| Haute | Les étapes de lecture CSS, JavaScript, HTML et TypeScript suivent encore des embranchements issus des liens des sites documentaires. Des sujets avancés précèdent leurs prérequis dans ces listes. | Définir l’ordre des pages de formation explicitement ; garder la référence et les guides avancés accessibles après les bases. Les regroupements par mots d’URL ne suffisent pas. |
| Haute | `documentTopics` n’est pas transmis à `Lesson` par `foundationLessonsFor`. Les PDF sont ouverts depuis Documentation, sans relation navigable entre une fondation et ses passages. | Ajouter une correspondance structurée leçon ↔ passage dans les données et l’exposer dans la Documentation regroupée en fin de parcours. Aucun besoin de répéter la provenance dans chaque explication. |
| Moyenne | Des libellés documentaires libres ne sont ni des IDs ni les titres exacts des chapitres indexés. Plusieurs titres existent à plusieurs endroits. | Remplacer les libellés ambigus par un identifiant de chapitre/page/section. Conserver séparément le commentaire expliquant l’adaptation pédagogique. |
| Moyenne | Django conserve bien les tutoriels 01 à 08 dans l’ordre, mais « Pratiquer » commence par le déploiement ASGI/WSGI avant les lectures consacrées aux tests. | Distinguer pratique locale, tests et déploiement ; placer les tests locaux avant les serveurs de production. |
| Moyenne | Les rappels PDF Python/HTML de Django sont décrits dans `supportMappings`, mais `SuppliedDocuments.forCourse('django')` ne sélectionne que les cours directs des documents. | Rendre ces supports de prérequis consultables dans la Documentation Django, avec leur rôle exact. Aucun PDF Django n’a été fourni. |

## Documents présents et portée de leur couverture

Les SHA-256 des **79 parties textuelles**, l’identité de leur document et la séquence de leurs pages physiques ont été relus dans cette mission. Aucune page ne manque dans ces séquences. Les nombres de rendus ci-dessous sont ceux déclarés dans les parties ; leur reproduction graphique intégrale n’a pas été relancée ici.

| Document | Cours directs | Pages physiques présentes | Chapitres/notions indexés | Parties | Rendus déclarés |
| --- | --- | ---: | ---: | ---: | ---: |
| `html-css-2020` | HTML, CSS | 837 | 90 | 27 | 642 |
| `javascript-2020` | JavaScript | 458 | 82 | 15 | 334 |
| `typescript-2021` | TypeScript | 67 | 29 | 3 | 1 |
| `php-mysql-2020` | PHP | 686 | 85 | 22 | 493 |
| `python-2022` | Python | 363 | 25 | 12 | 31 |
| Total | Six cours | **2 411** | **311** | **79** | **1 501** |

Le reader donne accès à l’ensemble de ces pages. La présence de 311 repères ne signifie pas que toutes les sous-sections ont été indexées ni que 311 chapitres ont été enseignés. Les notions avancées, les exercices et leurs ressources restent à rapprocher des leçons qui les utilisent. Par exemple, les grilles CSS, les classes TypeScript et les chapitres MySQL ne sont pas censés être couverts intégralement par les seuls premiers pas.

Les autres cours du catalogue n’ont pas de PDF fourni directement associé ; ils peuvent posséder un manuel web local. Le ZIP HWiNFO, ses trois exécutables et son INI sont inventoriés à part et ne constituent pas des cours. Aucun de ces programmes n’a été lancé.

## Comment les trois ordres coexistent

1. Le catalogue ajoute `foundationLessonsFor(course.id)` **avant** les autres leçons du cours. C’est le bon point d’entrée pour les prérequis repris localement.
2. Le parcours des manuels affiche ces mêmes fondations, puis les étapes stockées dans `assets/manuals/index.json`. La sélection des sections conserve leur ordre natif d’import : `ManualDocument.select` filtre les sections sans les réordonner.
3. La Documentation de fin de parcours propose les PDF. Leur sommaire et le bouton « Lire depuis la page… » suivent l’ordre physique du document. Ils ne composent pas la progression des leçons.

Cette séparation garde les notices et sources en fin de parcours, conformément à l’exigence utilisateur. Elle laisse cependant une lacune de traçabilité : les fondations ne possèdent pas encore de lien consultable vers leur ancre précise. La métadonnée seule ne permet pas de vérifier quel passage justifie une affirmation, quel exemple a été adapté et quelle correction a été essayée.

## Ordre publié des manuels : passages précis

Les positions ci-dessous sont comptées à partir de 1 dans la **sélection réelle de l’étape** publiée. Elles incluent les entrées techniques du reader ; ce ne sont ni des pages PDF ni des numéros de leçons. Les paragraphes cités ont été lus dans les parties locales, au-delà de leur simple titre.

| Parcours / étape | Ordre observé | Ce que le passage suppose | Suggestion concrète |
| --- | --- | --- | --- |
| HTML / bases | Position 46 : `mdn-html-38e76b2d9ca9dd35b18e`, « Utiliser des images et canevas provenant d’autres origines ». Position 85 : « Titres et paragraphes ». | Le guide CORS traite des origines et du canevas alors que le parcours n’a pas encore repris les titres dans ses lectures. | Garder la syntaxe, document, texte, listes et liens ensemble ; déplacer CORS/canevas après les images et leurs prérequis JavaScript. |
| CSS / démarrage | Position 2 : `mdn-css-0b6524c91532f05a4110`, ancrage du défilement ; position 11 : `mdn-css-e7f0f71ebed9ce8643ba`, formes CSS ; position 94 : `mdn-css-19ebbf007e2090e44adb`, syntaxe. | La page des formes emploie `shape-outside`, `circle(50%)` et les flottants. L’ancrage du défilement traite des compensations de chargement et du viewport. | Commencer les lectures par la syntaxe, le rattachement au HTML, les sélecteurs, la cascade et les boîtes. Les titres « Overview » ne désignent pas automatiquement une introduction à CSS. |
| JavaScript / bases | Position 28 : `mdn-js-guide-a07f3254df4a4c7cb9a7`, événements ; 74 : `mdn-js-guide-dab715869e198de8238a`, requêtes réseau ; 85 : JSON ; 158 : `mdn-js-guide-42807697eb8644966f66`, variables. | Le premier exemple d’événement utilise `querySelector`, une fonction, `Math.random`, une fonction anonyme et `onclick`. La page réseau demande explicitement les bases JavaScript, objets et API côté client. | Reprendre valeurs, variables, calcul, tests, tableaux, boucles et fonctions avant DOM/événements ; placer HTTP, promesses et `fetch` avant le guide réseau. |
| TypeScript / bases | Position 84 : `typescript-handbook-04d3c6af259090f3b312`, types mappés ; 119 : `typescript-handbook-7f44fbc927b9a4331b91`, types conditionnels ; 140 : fonctions détaillées ; 642 : `typescript-handbook-d2a71742b1a5c4db341d`, « TypeScript for the New Programmer ». | Les types mappés emploient génériques, signatures d’index et `keyof`. Les types conditionnels emploient `extends`, surcharges et `infer`. Les fonctions simples existent plus tôt dans « Everyday Types » : l’écart ne signifie donc pas qu’aucune fonction n’a été présentée. | Placer l’orientation débutant avant le Handbook, puis bases, types usuels, réduction, fonctions et objets. Placer ensuite génériques, `keyof`, accès indexés, types mappés et conditionnels. |
| Django / pratique | Position 2 : `django-manual-a207e4fec07eac99b45b`, déploiement ASGI ; position 62 : `django-manual-6ec22476d75ae3c559e2`, tests. | ASGI parle d’applications asynchrones, du module settings et de serveurs Daphne/Hypercorn/Uvicorn. | Faire suivre les tutoriels par les tests et le débogage local, puis proposer le déploiement comme choix ultérieur. Le tutoriel 05 traite déjà des tests : il ne faut pas prétendre que tout test était absent avant ASGI. |

Le générateur `curriculum_paths.py` conserve l’ordre des pages d’un groupe, mais classe plusieurs manuels à l’aide de motifs d’URL (`/overview`, `/introduction`, `/modules`, etc.). Il ne connaît pas leurs dépendances pédagogiques. L’index réellement publié, puis la sélection effective du reader, doivent être vérifiés après toute correction du générateur.

## Les PDF fournis et les départs indépendants

### HTML et CSS

Le PDF commence par les rôles HTML/CSS, le travail local et l’éditeur (pages 15, 25, 27), puis les éléments/balises/attributs (31), la structure minimale (35) et l’enregistrement/affichage (39). Les listes arrivent page 60 et les liens page 71. La partie CSS commence par sélecteurs/propriétés (91) et où écrire les styles (94), puis `class`/`id` (112), cascade/héritage (121) et boîtes (231).

Les fondations HTML et CSS relues reprennent un fichier complet, l’éditeur et le navigateur dans chacun des deux cours. CSS explique le HTML dont il a besoin ; cette reprise locale respecte l’indépendance demandée. Avancer un petit exemple Flexbox après les boîtes n’est pas en soi une infidélité : le PDF attend la page 604 pour le traiter, mais un exemple progressif peut être réorganisé si ses prérequis sont expliqués.

Des références restent à préciser : « Le DOCTYPE » et « Les éléments head et body » ne sont pas des IDs du plan indexé ; le chapitre stable correspondant est `html-css-2020/structure`, page 35, avec ses sous-sections à contrôler. « listes HTML » correspond au sujet du chapitre `html-css-2020/listes`, page 60, sans en reprendre le titre. « chemins relatifs et liens internes » demande de pointer les pages réellement utilisées du chapitre `html-css-2020/liens`, qui débute page 71.

Les formulaires sont réellement traités dans le PDF HTML/CSS à partir de la page 529. La fondation HTML cite le rappel du PDF PHP page 661 ; ce support est réel, mais une référence au document HTML/CSS permettrait une provenance plus directe pour ce cours.

### JavaScript

Page 6, le PDF exige « une bonne connaissance du HTML et du CSS ». Page 14, il suppose l’éditeur déjà connu et installé. Page 19, il explique le fichier `.js` séparé et l’attribut `src`. Ces passages ont été vérifiés directement dans le PDF original, et pas seulement dans l’index.

La fondation `javascript-zero-web-files` reprend localement une page complète, le rôle d’HTML/CSS, le fichier JavaScript et la console. Les tableaux précèdent désormais leur parcours ; une fonction numérique précède la fonction renvoyant un objet. Ces étapes constituent des adaptations explicites utiles. Elles ne rendent pas cohérent l’ordre ultérieur des lectures DOM/réseau avant variables décrit plus haut.

Le PDF lui-même est à réorganiser avec discernement : les boucles commencent page 81, les fonctions page 91, les objets page 112, et les tableaux détaillés page 180. Pour un premier `for...of`, présenter d’abord un tableau simple est plus accessible qu’une reproduction rigide de cet ordre.

### TypeScript

La page 3 présente le trajet `.ts` → `.js` → exécution. La page 4 demande `node`, `tsc`, `npm` et l’ouverture d’une console sans les enseigner. La fondation reprend les valeurs JavaScript et les outils dans son propre cours : elle ne demande pas de terminer JavaScript au préalable.

Deux défauts du support original doivent rester contextualisés :

- Page 5 : la ligne `"outDir": "./public,` est tronquée ; ce n’est pas un `tsconfig.json` à recopier.
- Page 25 : « Le mot-clé this est inutilisable dans les fonctions fléchées » est faux. Une fonction fléchée capture le `this` de son contexte ; elle ne possède pas son propre `this`. Le manuel actuel traite ce point dans `typescript-handbook-467c705ca81399abb66a`, « Declaring this in a Function ».

Les fondations relues distinguent compilation, vérification de type et exécution, avec `--noEmitOnError` et un avertissement sur l’ancien JavaScript restant sur disque. Leur exemple de préparation ne reprend pas la ligne `outDir` cassée. Le reader contient maintenant des notes pédagogiques explicites pour les pages 5 et 25, affichées avant la page originale : elles distinguent les corrections du texte source conservé.

### PHP

Le PDF vise explicitement **PHP 7.3.10 page 8**. Il explique client/serveur page 12, environnement page 15, premier fichier page 17 et sortie page 24. Les tableaux sont introduits page 142, les tableaux associatifs page 150 et les superglobales page 191. Le rappel de formulaire est beaucoup plus tardif : page 661, l’auteur écrit « je pars du principe que vous connaissez déjà le HTML et savez donc créer un formulaire ».

Le cours indépendant relu explique serveur local, HTML, valeurs et fonctions avant le formulaire. La révision a ajouté les tableaux et leur parcours avant la lecture de `$_GET`/`$_POST` ; le relevé compte 15 fondations PHP. Les étapes GET/POST contrôlent le type reçu et encodent la sortie HTML. Cette lecture de code ne constitue pas un essai PHP exécuté dans cette mission.

Les pages 666 et 674 portent effectivement sur les données de formulaire et leur validation. Certaines descriptions dans `documentTopics` (« structures de contrôle », « fonctions définies par l’utilisateur ») restent des sujets libres à remplacer par les IDs du plan et, si nécessaire, les pages de sous-section. Le contenu MySQL à partir de la page 497 ne valide aucune formation spécifique PostgreSQL ou SQLite.

### Python

Page physique 5, le PDF propose `pip install teachpyx` avant d’expliquer le terminal. Il présente aussi `print("accentué")` comme pouvant provoquer `SyntaxError: Non-ASCII character...`, puis demande `# coding: utf-8`. Le passage prolonge un contexte Python 2 ; un fichier Python 3 enregistré en UTF-8 n’exige pas cette déclaration pour contenir des accents. La page imprimée 1 est la page physique 5 : les numéros imprimés ne sont pas des adresses PDF.

Page 8, la première explication d’une variable utilise déjà `for i in range(1, n)` et un accumulateur. Les tests et boucles sont expliqués bien plus tard, pages 45 et 50. Les fondations relues enseignent affectation et calcul avant liste/boucle, puis préparent `range` et la somme. Cette réorganisation est nécessaire pour commencer réellement de zéro.

Le reader contient maintenant des notes sur `pip` page 5 et sur le contexte Python 2 des accents page 6. La copie textuelle de la page 8 conserve cependant ceci, sans l’indentation nécessaire :

```text
for i in range(1, n):
# pour tous les indices de 1 à n exclu
somme = somme + i
```

Dans le PDF original, le début de la boucle est à **x=72 points**, et `somme = somme + i` à **x≈92,921 points**. `imageBoxes` est vide et `render` absent dans `python-2022-001.json`, page 8. Le reader n’affiche une image que si `render` est présent ; il affiche autrement le texte brut. Il faut préserver l’accès à la géométrie originale ou fournir une transcription relue. Une égalité de texte extrait et de hash ne détecte pas ce défaut d’usage.

### Django

Aucun document PDF Django n’a été fourni. Les passages de son manuel local sont ceux de **Django 5.2**, notamment :

- `django-manual-cd39f880be26100463ff`, tutoriel 01 : création du projet.
- `django-manual-59a53d1fceefa3204bcf`, tutoriel 01 : serveur de développement.
- `django-manual-d64013cd23ae50dca5a3`, tutoriel 02 : définition des modèles ; il explique les classes Python et les champs avant l’API.
- `django-manual-73630dd262995ddfc5e4`, activation des modèles et migrations.

Les pages `tutorial01` à `tutorial08` sont bien conservées dans cet ordre dans les bases publiées. Les guides d’authentification et d’internationalisation sont dans les usages ultérieurs ; l’ancien défaut consistant à les placer avant `tutorial01` n’est pas reproduit dans cet index.

Les 19 fondations relues reprennent Python, conditions/boucles, fonctions/imports, arguments nommés, classes, HTML/HTTP, `venv`, projet/application, vue/route, gabarit, modèle, migrations et lecture de données. Cette progression prépare le tutoriel sans exiger trois autres cours. Elle reste une introduction : ni les formulaires Django, ni les tests, ni l’administration ne sont validés intégralement par ces seules étapes.

Les libellés « Projets vs. applications », « La couche des gabarits » et « Jouer avec l’API » demandent une ancre explicite. Les deux derniers apparaissent aussi sous des graphies différentes selon les copies et versions ; un rapprochement normalisé ne doit pas choisir silencieusement une section.

Le manuel Django déclare une page non importée : `https://docs.djangoproject.com/fr/5.2/topics/db/examples/many_to_one/`, erreur de délai réseau. Cette lacune concerne cet exemple de relation plusieurs-vers-un ; elle ne signifie pas que tout le tutoriel ni toute relation de modèles est absent.

## Ancres : ce qui constitue une preuve, et ce qui reste à relire

Une ancre stable telle que `python-2022/variables`, `php-mysql-2020/donnees-formulaire`, `typescript-2021-p0003` ou un ID de section du manuel identifie un emplacement précis. La présence de sa partie locale et de son passage peut être contrôlée. Elle ne démontre pas que l’explication de la leçon découle correctement de ce passage.

Des libellés comme « Titres et paragraphes » et « Object Types » ont plusieurs correspondances. Les différents IDs doivent être conservés comme candidats. Les apostrophes typographiques, accents ou fragments de titre peuvent fournir des suggestions, mais ne doivent pas être appelés des ancres exactes. Un libellé non résolu n’est pas automatiquement un passage inexistant dans le document : il peut désigner une sous-section non indexée, ou employer un autre titre.

Le contrôle de l’export figé sur les sept cours retourne **227 entrées documentaires : 185 correspondances exactes d’ID/titre, 23 suggestions normalisées et 19 non résolues**. **37 étapes** possèdent au moins une entrée à préciser, et les sept cours sont concernés. Beaucoup de ces étapes possèdent aussi des ancres exactes : ces nombres ne représentent ni 37 leçons sans source ni un taux de fidélité. Aucune erreur d’intégrité n’a été rapportée pendant ce contrôle ciblé. Le code de sortie vaut 1 pour signaler les lacunes de traçabilité restantes.

Pour chaque activité retenue, la relecture restante doit porter sur une unité concrète : passage source, explication locale, exemple exécutable, résultat attendu, essai demandé et correction. L’ordre de ses prérequis doit être relu dans le cours qui l’accueille. Le regroupement des preuves dans la Documentation permet de faire ce contrôle sans encombrer les écrans d’apprentissage de provenance répétée.

## Vérifications et provenance regroupées

Les fichiers étudiés sont les index et parties locales des PDF/manuels, les fondations en lecture seule et les loaders/écrans qui les ordonnent. Les extraits critiques Python 5/8, JavaScript 6/14, PHP 8/661 et TypeScript 5/25 ont été relus par une extraction fraîche des PDF originaux avec PyMuPDF. La position horizontale des lignes Python page 8 a été contrôlée dans les blocs positionnés du PDF. Aucune OCR ni reconstruction silencieuse n’a été appliquée.

L’export utilisé pour le relevé de 480 étapes a pour SHA-256 `d0ad71c1acb7b41a7ea01935cb01263d39395ac49ab11b2faa4ad4ebab4d9d05`. Les sources étant modifiées en parallèle, les nombres de fondations peuvent évoluer après ce relevé. Aucun build Flutter, suite globale ou commit n’a été exécuté dans cette mission.

Références locales permettant de reproduire les constats :

- [Index des documents fournis](../app/assets/documentary/course_documents.json), [parties textuelles](../app/assets/documentary/course_documents/), [rendus](../app/assets/documentary/course_document_pages/), [PDF originaux](../Les%20cours%20en%20pdf/).
- [Index des parcours de manuels](../app/assets/manuals/index.json), [manuels locaux](../app/assets/manuals/), [parties des manuels](../app/assets/manuals/parts/), [générateur de regroupements](../tools/manuals/curriculum_paths.py).
- [Insertion des fondations](../app/lib/data/catalog.dart), [construction des leçons](../app/lib/data/course_foundations.dart), [sélection des sections du manuel](../app/lib/data/manuals.dart).
- [Parcours de lecture et Documentation](../app/lib/ui/manuals_screen.dart), [reader des PDF](../app/lib/ui/supplied_documents_screen.dart), [filtrage des PDF par cours](../app/lib/data/supplied_documents.dart).
- [Export Dart des fondations](../app/tool/export_foundations.dart), [audit ciblé des ancres](../tools/manuals/audit_foundation_alignment.py), [tests de cet audit](../tools/manuals/test_foundation_alignment.py).
- [Contrat documentaire et limites de l’export PDF](manuals/PEDAGOGIE-DOCUMENTS.md), [audit de l’intégrité des PDF](../tools/manuals/audit_course_documents.py).

Commande ciblée pour les tests de l’outil :

```powershell
python -B -X utf8 -m unittest discover -s tools/manuals -p test_foundation_alignment.py -v
```

Résultat observé : **17 tests ciblés passent**, dont les cinq tests antérieurs conservés. Les nouveaux cas couvrent les titres ambigus et leurs IDs, chaînes Dart brutes/adjacentes et commentaires, listes calculées refusées, références composées dont une page invalide, passage local absent, hash altéré, mode export et codes de sortie. L’audit relit les empreintes des sources et assets consultés avant de terminer pour signaler une modification concurrente.

Audit courant des sept cours, depuis la racine :

```powershell
python -B -X utf8 tools/manuals/audit_foundation_alignment.py --course html --course css --course javascript --course typescript --course php --course python --course django
```

L’option `--json` affiche les preuves détaillées. `--export CHEMIN` permet de lire un export récent de `app/tool/export_foundations.dart`, utile lorsque les sources sont en révision. Le mode sans `--export` relit directement les fondations. L’outil n’exécute aucun code Dart/PHP/Python des exemples. Son code de sortie vaut 2 en cas d’erreur d’entrée ou d’intégrité, 1 pour les lacunes de traçabilité, et 0 uniquement lorsque les locateurs contrôlés n’ont pas de lacune détectée.

Les statuts de rapprochement d’un outil sont un inventaire de traçabilité. Ils ne certifient ni l’exactitude pédagogique des leçons, ni la fidélité de tous les exercices, ni un enseignement exhaustif des documents.

## Résultat du correctif PDF — Python page 8

Ajout du 6 décembre 2026, postérieur au relevé initial ci-dessus. **L’accès documentaire au code indenté de Python page physique 8 est corrigé** : la page possède maintenant un rendu pleine page lié à sa partie JSON. Le texte brut extrait, les blocs et le PDF original ne sont pas réécrits. Les constats d’absence de rendu et les 1 501 rendus du tableau initial décrivent l’état antérieur à ce correctif.

Le défaut a été reproduit avant la correction : `imageBoxes` était vide, aucun `render` n’était déclaré et la sélection automatique images/absence de texte excluait la page. Dans le PDF, `for i in range(1, n):` commence à x=72 points et `somme = somme + i` à x≈92,921 points. Le texte brut perd ce décalage. Le rendu [python-2022-p0008.webp](../app/assets/documentary/course_document_pages/python-2022-p0008.webp), ouvert pour relecture visuelle, montre l’instruction dans la boucle et conserve la page entière : **1 102 × 1 426 pixels**, SHA-256 `501f6cc685fe977eb3a9b8507994bafe60495b165fe2b83c6bf6cc0592cfabda`.

L’index déclare désormais `documents[].layoutSensitivePages`, liste de `{pdfPage, reason}` pour les pages relues où la géométrie porte un sens perdu à l’extraction. Python page 8 est la première déclaration. L’export et l’audit utilisent l’union des pages avec images, sans texte et de cette liste, sous la politique `pages_with_images_or_without_text_or_reviewed_layout`. La règle ne prétend pas détecter toutes les pages de code ; elle permet d’imposer un rendu sur les cas relus sans réparer silencieusement leur texte.

Le total courant est **1 502 rendus requis et liés** : Python 32, HTML/CSS 642, JavaScript 334, PHP/MySQL 493 et TypeScript 1. Les 79 parties et les 2 411 pages physiques sont conservées. Au début de cette correction, les hashes et tailles des 79 parties correspondaient déjà à l’index : les écarts relevés pendant la génération dans `RELECTURE-APPLICATIONS-0.9.md` n’étaient plus présents. Le correctif n’ajoute qu’une image et la métadonnée `render` de Python page 8. La partie `python-2022-001.json` passe à **169 616 octets**, SHA-256 `46a49614b22515d2b9ac1c98559105bb1a435ebb98f4622500e810911daa401f` ; son index est publié par remplacement atomique.

Commande de vérification exécutée après correction :

```powershell
python -B -X utf8 -m unittest discover -s tools/manuals -p test_course_documents.py -v
```

Résultat : **33 tests réussis**, dont six nouvelles régressions. Les nouveaux tests échouaient avant correction. Ils vérifient une page textuelle dont le code est indenté par ses positions, les déclarations invalides, le refus de supprimer le rendu requis malgré le recalcul du hash et du bilan, l’obligation du contrat de rendu et la réutilisation du texte existant. Le test sur le PDF Python réel contrôle les coordonnées citées, l’égalité du texte/blocs, le hash de la partie, la présence du rendu et ses octets reproduits avec PyMuPDF 1.28.2/Pillow 11.3.0.

Le contrôle ponctuel d’intégrité après publication confirme les SHA-256, tailles et nombres de pages des **cinq PDF**, les SHA-256/tailles et séquences des **79 parties**, les SHA-256 des **1 502 rendus**, leur décodage et leurs dimensions conformes aux bornes des pages originales à l’échelle 1,8. Aucun rendu requis ne manque et aucune image n’est hors registre. Les **2 411 pages sont identiques à l’instantané avant correction pour tous leurs champs hors `render`** ; les 1 501 images existantes sont inchangées. Le lot atteint **142 248 640 octets d’images** et **7 979 802 octets de parties JSON**. Le contrôle ponctuel a d’abord pris `.gitkeep` pour une image hors registre ; cette fausse alerte a été levée en conservant ce fichier de maintien du dossier, inchangé, hors registre des rendus.

La vérification graphique complète n’a pas été dupliquée : deux audits antérieurs en lecture seule étaient déjà actifs et restent laissés à leur notification. Aucun test/build Flutter, réacquisition réseau, lancement de HWiNFO ou commit n’est réalisé par cette correction. L’ouverture dans l’application des pages Python 8 et JavaScript 18, la vérification documentaire globale après stabilisation et la relecture d’autres pages de code restent à l’intégration. Ce correctif ne valide pas la fidélité de l’ensemble des exercices ni l’exhaustivité de la progression pédagogique.
