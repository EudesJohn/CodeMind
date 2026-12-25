# Import Angular First App / Homes — 0.11

Les **consignes officielles Homes sont acquises et lisibles hors connexion** : introduction et quatorze leçons, **151 sections, 656 blocs dont 75 blocs de code**, conditionnés au schéma 2 dans deux parties locales. Le périmètre ferme le manque de consignes du projet `angular:first-app`. Il ne revendique ni archive de projet complète, ni compilation Angular, ni compétence complète.

Le [manifeste indépendant](../tools/manuals/angular_homes_sources.json), l’[acquéreur](../tools/manuals/acquire_angular_homes.py), les [tests](../tools/manuals/test_angular_homes.py), l’[asset](../app/assets/manuals/angular-homes-project.json), la [vérification](../evidence/course-completion-0.11/angular-homes/verification.json) et la [proposition d’intégration](../evidence/course-completion-0.11/angular-homes/integration.json) sont livrés sans modification d’index, registre, fondations, ancien asset ou `pubspec`.

## Corpus et ordre officiel

La ressource importée est le **HTML officiel déjà rendu**, effectivement reçu de `angular.dev`, et non une interprétation partielle de README. Toutes les pages annoncent **`22.3.2+sha-9c3bb23`**. Le commit du dépôt **`37fba39d56fd05c71b39eaa5ebb3d1760863f1f9`** sert séparément à corroborer le répertoire des quatorze étapes, la localisation de l’introduction et sa licence. Il n’est pas présenté comme le commit du site déployé.

L’ordre numérique du répertoire `steps` est conservé et comparé, page par page, aux véritables liens « précédent/suivant » du site. Les titres ci-dessous sont les titres visibles des articles ; les titres HTML du navigateur, parfois différents, sont également contrôlés.

| Ordre | Page canonique et titre visible | Sections | Blocs de code |
| --- | --- | ---: | ---: |
| 00 | [Build your first Angular app](https://angular.dev/tutorials/first-app) | 11 | 0 |
| 01 | [Hello world](https://angular.dev/tutorials/first-app/01-hello-world) | 9 | 5 |
| 02 | [Create Home component](https://angular.dev/tutorials/first-app/02-Home) | 11 | 8 |
| 03 | [Create the application’s HousingLocation component](https://angular.dev/tutorials/first-app/03-HousingLocation) | 9 | 6 |
| 04 | [Creating an interface](https://angular.dev/tutorials/first-app/04-interfaces) | 10 | 5 |
| 05 | [Add an input parameter to the component](https://angular.dev/tutorials/first-app/05-inputs) | 9 | 3 |
| 06 | [Add a property binding to a component’s template](https://angular.dev/tutorials/first-app/06-property-binding) | 6 | 1 |
| 07 | [Add an interpolation to a component’s template](https://angular.dev/tutorials/first-app/07-dynamic-template-values) | 6 | 1 |
| 08 | [Use @for to list objects in component](https://angular.dev/tutorials/first-app/08-ngFor) | 7 | 2 |
| 09 | [Angular services](https://angular.dev/tutorials/first-app/09-services) | 13 | 6 |
| 10 | [Add routes to the application](https://angular.dev/tutorials/first-app/10-routing) | 13 | 8 |
| 11 | [Integrate details page into application](https://angular.dev/tutorials/first-app/11-details-page) | 13 | 9 |
| 12 | [Adding a form to your Angular app](https://angular.dev/tutorials/first-app/12-forms) | 12 | 6 |
| 13 | [Add the search feature to your app](https://angular.dev/tutorials/first-app/13-search) | 11 | 6 |
| 14 | [Add HTTP communication to your app](https://angular.dev/tutorials/first-app/14-http) | 11 | 9 |

Aucune de ces quinze pages n’est en échec ou en attente. Les consignes conservent notamment installation, `ng serve`, composants, interface, entrées, liaison de propriétés, interpolation, `@for`, service, routage, détails, formulaires, filtre et serveur JSON/HTTP. Les URL historiques `02-Home`, `03-HousingLocation` et `08-ngFor` gardent exactement leur casse et leur nom officiels.

## Fidélité et directives documentaires

Le traitement utilise `manual_content.extract_page`, `manual_content.sections` et `publish_manuals.package_manual`. Il expose au parseur les enveloppes `header` et `nav` internes de l’article pour conserver le titre et les références documentaires que son filtre de navigation ignorerait autrement. Les espaces de prose sont normalisés selon l’extracteur commun ; aucun mot de la prose ni titre n’est supprimé. Les 75 contenus `<pre>` sont conservés exactement après décodage des entités HTML, avec leur indentation, leurs sauts de ligne et leurs commentaires.

Un parseur de test indépendant lit directement le HTML original : il compare tous les mots de prose et titres dans l’ordre, puis chaque bloc `<pre>` littéralement. Le contenu des blocs, les sections et leur ordre sont encore comparés après conditionnement dans les parties. Les liens relatifs documentaires sont résolus à la racine du routeur Angular ; leur `href` d’origine est conservé dans `sourceLinks`.

Les directives de code et leurs inclusions ont été rendues par l’éditeur du site. L’acquéreur n’interprète pas un fichier source pour les masquer : tout élément `docs-*` restant dans l’article, sauf les enveloppes décoratives `docs-icon` et `docs-breadcrumb`, **fait échouer l’import**. Un exemple de code contenant le texte littéral `<docs-code>` reste du code. Les cas de directive non résolue, coquille JavaScript, titre absent, URL canonique différente et version différente sont exercés par les tests et rejetés.

## Droits et notices

Les droits sont ceux de la ressource réellement importée, le site publié : **prose sous CC BY 4.0, code sous MIT**, selon le pied de page de la page de licence effectivement acquise. Ces deux déclarations restent séparées dans `rights` et `licenseEvidence`.

Le manuel conserve dans `licenseText`, et dans ses preuves d’origine : la déclaration du pied de page avec la version, la notice MIT complète publiée par Angular avec copyright Google LLC 2010–2026, conditions et exclusion de garantie, ainsi que le texte légal intégral CC BY 4.0. Le `LICENSE` MIT intégral du commit figé est conservé comme corroboration distincte. Sa mention des fichiers documentaires associés n’est pas utilisée pour remplacer la déclaration CC BY du site.

L’attribution nomme Angular, Google LLC et ses contributeurs, renvoie à la source et décrit les modifications de présentation. Aucune licence n’est déduite pour les photographies de logements, les vidéos ou les dépendances : ces fichiers ne sont pas distribués par ce lot.

## Acquisition et reproduction hors connexion

Les **22 réponses réussies** sont conservées intégralement dans `evidence/course-completion-0.11/angular-homes/downloads/` : quinze pages de consignes, trois ressources de licence, quatre preuves de structure et de métadonnées du dépôt. Chaque paire `.body` / `.json` conserve les octets, URL exacte, date réelle de consultation, taille, SHA-256, type, route proxy, contrôle TLS et en-têtes documentaires limités. Le cache totalise **3 297 432 octets de corps**. Aucune configuration proxy, aucun cookie, secret ou en-tête d’authentification n’est écrit.

Les requêtes passent par `tools/documentary/network.py:fetch`, avec `require_proxy=True`, vérification TLS et liste d’hôtes HTTPS explicite. Les URL et empreintes attendues sont fixées dans le manifeste. Un cache absent, incomplet, altéré ou privé de preuve de transport provoque un échec explicite en mode hors connexion. Une reconstruction ne réattribue pas une date récente à une ancienne réponse.

Depuis la racine du dépôt :

```powershell
python tools/manuals/acquire_angular_homes.py --offline
python tools/manuals/acquire_angular_homes.py --offline --verify
python -m unittest discover -s tools/manuals -p test_angular_homes.py -v
```

La première commande reconstruit seulement le nouvel asset, ses parties et les preuves de ce lot. La seconde vérifie les originaux, le document compilé, les métadonnées et les parties sans réécrire les assets. Les tests créent leurs fichiers temporaires dans le dossier de preuves possédé, bloquent tout appel réseau pendant la reconstruction et comparent les octets reconstruits aux octets distribués.

Résultat exécuté : **12 tests, 0 échec**, dont fidélité de tous les blocs et de la prose, ordre complet, droits séparés, sélection des vraies URL, bornes réseau, cache altéré, reconstruction identique et détection d’une partie ou d’une métadonnée corrompue. La vérification ne lance pas le lecteur Dart : le contrôle de publication avec la méthode Dart réelle `forProject` reste au banc du coordinateur.

| Élément figé | SHA-256 |
| --- | --- |
| Asset `angular-homes-project.json` | `ddd9f561bbc00d866def283a4888065689036a66c65bfbeb579d96a85c6aa4a3` |
| Snapshot documentaire | `89738585b0b9e03d9a03033878e224ea9a513a6a57083a544d6050c0a53ee954` |
| Document complet compilé | `3a775a756ee6fc880cca9070846b41e50acfafba3a206e70f1909436f298bff2` |
| Partie `angular-homes-project-4aa9ffb3065fbf0310cd.json` — 128 sections | `4aa9ffb3065fbf0310cd941fbcfd936051a59c045d3828e4b871e76be54b3304` |
| Partie `angular-homes-project-a68d24f0b0b2674c42fb.json` — 23 sections | `a68d24f0b0b2674c42fb441ede8bbf0f41f4f63d0d138e403421796c042208b4` |

## Raccordement remis au coordinateur

Le manifeste est au format `schemaVersion: 1`, `sources`, avec `id`, `courseIds`, `documentId`, `asset`, `title`, `url` et limitations explicites. La nouvelle source est `angular-homes-project`. Le parent conserve l’identité **`angular:first-app`** et la clé **`manual-project:angular:first-app`** ; aucun brouillon ni carnet ne change d’adresse.

La proposition située dans `integration.json` indique `source: angular-homes-project`, `url: https://angular.dev/tutorials/first-app` et `scope: https://angular.dev/tutorials/first-app/`. Ce préfixe sélectionne **140 sections de quatorze vraies leçons**, sans pages `learn-angular`. L’introduction reste canonique sans barre finale, avec **11 sections de préparation** identifiées dans `setupSectionIds` ; elle n’est pas artificiellement déplacée sous le préfixe pour grossir sa sélection. Le parent peut conserver ces lectures de préparation séparément et vérifier la sélection publiée avec son lecteur Dart réel.

Les reçus d’acquisition de ce lot ne sont pas présentés comme un bundle directement compatible avec `merge_receipts` du coordinateur. Les octets et leur provenance restent disponibles pour son contrôle ; aucun reçu d’une URL n’est copié sur une autre URL.

## Ressources qui restent externes

Le ZIP téléchargé depuis l’éditeur officiel, les fichiers complets du projet, Node.js, Angular CLI, les dépendances npm, l’éditeur et le serveur JSON restent à obtenir et à exécuter séparément. Les captures d’écran, images, vidéos, polices et destinations des lectures complémentaires restent externes ; leur référence n’équivaut pas à leur intégration. Les textes alternatifs et URL des images sont conservés dans `mediaReferences`, avec `embedded: false`.

Aucune consigne Homes de la séquence ci-dessus ne reste à acquérir. La limite ouverte concerne les ressources d’exécution, les médias et la réalisation effective du projet. Aucun Flutter, Gradle, pub, npm, Angular, commit ou sous-agent n’a été lancé par ce lot.
