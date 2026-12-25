# Progression des parcours web et frameworks — complément 0.10

Intervention des **6–7 décembre 2026** sur les 19 parcours de `app/lib/data/foundations_frameworks.dart`. Le point de départ est le fichier déjà complété décrit dans `LECONS-FRAMEWORKS-0.10.md` : **191 étapes**, y compris les 13 ajouts de cette passe précédente. Ces 13 étapes ne sont pas recomptées ni réécrites. La présente intervention ajoute **28 étapes distinctes** et porte ce fichier à **219 étapes**. Aucun quota ne détermine ce nombre.

Les préliminaires, explications, exemples, manipulations et quiz des 19 parcours ont été relus. Les bases déjà présentes — terminal, HTML, valeurs et fonctions propres au cours, état local, contrôles de saisie initiaux, migrations et première collecte — ne sont pas présentées comme absentes. Les lacunes retenues concernent les transitions encore manquantes entre ces premiers acquis et une manipulation plus autonome : données invalides, collection modifiable, intégration HTTP ou ORM, diagnostic et premiers tests. Il ne s'agit pas d'une couverture exhaustive des manuels ni d'une certification.

Les écritures sont limitées à `app/lib/data/foundations_frameworks.dart`, au nouveau `app/test/framework_foundations_progression_test.dart`, à ce rapport et à `evidence/progression-0.10/frameworks/`. Aucun index, source documentaire, catalogue partagé, moteur d'exécution, export partagé ou fichier des autres agents n'est modifié. Aucun Flutter, Gradle, pub get, installation de paquet, téléchargement de SDK ou commit n'est lancé.

## Ajouts effectivement intégrés

| Parcours | Avant → après | Nouveaux IDs | Apprentissage et résultat attendu |
| --- | ---: | --- | --- |
| HTML | 7 → 8 | `validation-formulaire` | Document `reservation.html` complet ; champs numériques, `required`, bornes incluses et pas entier. Six essais dont vide et fraction ; le GET local et une URL construite directement sont distingués d'une réservation enregistrée. |
| CSS | 7 → 8 | `diagnostic-debordement` | Document `diagnostic.html` isolé ; long texte insécable, `overflow-wrap`, manipulation de l'inspecteur puis correction du fichier. Le défaut est reproduit avant restauration et le contenu reste entier. |
| PHP | 19 → 21 | `validation-reutilisable`, `tests-validation` | `validation.php` renvoie une donnée sans mélanger HTML et contrôle ; réutilisation HTTP, types erronés, absence et texte `0`. Six cas exécutables dans `tests-validation.php`, code de sortie, attente fausse puis restaurée. |
| React | 13 → 15 | `liste-modifiable`, `chargement-json` | `src/App.jsx` complet pour formulaire, tableau immuable, fonctions de mise à jour, identités distinctes, retrait d'un seul doublon et état vide. Second projet dans le même atelier : vrai fichier `public/trouvailles.json`, attente, statut HTTP, parsing, structure, type, unicité, timeout et reprise ; échec et collection vide séparés. |
| Next.js | 11 → 13 | `route-json`, `tests-api` | `app/api/mission/route.js` : `Request`, URL, entier sûr positif, donnée absente et JSON ; 200/400/404 distincts, méthode non prévue 405. `tests-api.mjs` présente trois scénarios Node utilisant un vrai serveur Next déjà démarré par l'élève. |
| Django | 23 → 27 | `formulaire-validation`, `gabarit-formulaire`, `creation-post`, `tests-creation` | `forms.py`, gabarit complet et `views.py` assemblés : champs, nettoyage, longueur, formulaire lié, erreurs, CSRF, écriture seulement après validation, redirection POST → GET et refus de méthode. Cinq tests dans `test_creation.py`, conservant les trois tests HTTP précédents. |
| Angular | 10 → 11 | `tests-composant` | `src/app/app.spec.ts` sur le vrai `App`/`Resume` précédent : `TestBed`, fixture, DOM, événement `input`, `whenStable`, clics, remise à zéro conservant le nom et espaces. Le projet récent fournit Vitest/jsdom ; le test ne prétend pas lancer un navigateur réel. |
| Vue | 7 → 9 | `environnement-local`, `projet-liste` | Préparation et reprise d'un projet `create-vue` local, terminal et dépendances réexpliqués. `src/App.vue` complet : tableau réactif, refus avant ajout, `@submit.prevent`, IDs, `v-for`, clé, retrait d'une identité, effacement et limites du stockage en mémoire. |
| Node.js | 7 → 10 | `donnees-json`, `serveur-donnees`, `tests-donnees` | `donnees.mjs` sépare syntaxe JSON et contrat de titres ; `serveur-json.mjs` relie fichier voisin, `await`, règle importée et 200/404/405/500. Quatre tests Node du module et de vraies requêtes HTTP, plus essais de panne et reprise. |
| ASP.NET Core | 8 → 9 | `collection-missions` | `Program.cs` complet : `List<string>`, Count et indices zéro, collection JSON, conversion numéro → position après contrôle, collection vide et numéro absent sans exception d'indice. Les numéros de position sont distingués d'IDs durables. |
| Tailwind CSS | 7 → 8 | `construction-locale` | Terminal et npm repris dans le cours ; `entree.css`, CLI Tailwind 4 et document complet lié à `sortie.css`. Surveillance, reconstruction, arrêt, consultation sans réseau et diagnostic d'une feuille absente. |
| SwiftUI | 8 → 9 | `liste-validee` | `ContentView.swift` complet : structure `Mission`, tableau, identité conservée, `List`/`ForEach`, nettoyage, `guard`, message de refus et ajout. Défilement et réinitialisation à la relance explicités. |
| Flutter | 12 → 13 | `tests-widget` | `test/carnet_test.dart` importe le vrai Carnet précédent. Deux scénarios avec `pumpWidget`, `enterText`, `tap`, `pump`, refus, titre nettoyé et liste conservée après refus. La commande reste à lancer dans le projet de l'élève. |
| Unity | 8 → 9 | `reference-cible` | Scène et fichiers précis : Guide, Destination, `VersCible.cs`, référence Transform par Inspector, vitesse positive/nulle, `MoveTowards`, référence absente, diagnostic lié au composant et désactivation sans lecture nulle. |
| Godot | 8 → 9 | `projet-reprise` | `monde.tscn` et `monde.gd` relient l'instance Personnage et un bouton Recommencer ; `@onready`, chemins `$`, copie de position initiale et signal. F6/F5, scène principale et défaut de nom sont explicités. |
| GDScript | 8 → 9 | `tests-indices` | Fonction d'accès au sac dont les bornes sont contrôlées avant les crochets. Cinq assertions de débogage, dont dernier indice, après la fin, négatif refusé par notre règle et sac vide ; les assertions ignorées en release restent distinctes de la vraie validation. |
| Pygame | 10 → 11 | `tests-collision` | `regles.py` fournit une règle réellement importée dans `jeu.py` ; quatre tests unittest avec vrais Rect, recouvrement, simple contact de bord, séparation et collecte déjà faite. Aucun affichage graphique nécessaire pour ces tests. |
| Roblox | 9 → 10 | `attente-bornee` | Script Comportement placé sous Balise ; parent contrôlé avec `IsA`, `WaitForChild` borné, `nil`, type de détecteur et diagnostic distinct. Essais correct, absent, mauvais type et mauvais parent dans Studio. |
| Arduino | 9 → 10 | `appui-stable` | Sketch complet `Balise/Balise.ino`, Uno R3 et montage INPUT_PULLUP déjà expliqué. Lecture brute, état stable, transition vers LOW et durée sans changement avec `millis`, sans `delay` ; un maintien ne recompte pas et le seuil peut ignorer une impulsion courte. |

Chaque nouvel ajout possède une explication en français, un contexte d'atelier, les fichiers et commandes ou actions d'éditeur nécessaires, une observation attendue, une manipulation graduée et un quiz corrigé à trois choix. Aucun `CodeCheck` n'est ajouté pour prétendre exécuter ces environnements. Les projets restent dans les environnements externes indiqués.

## Références anciennes corrigées séparément

La coordination a autorisé des corrections documentaires après lecture des corps, en gardant les IDs, exemples et quiz. **17 anciennes étapes** ont leurs seuls `documentTopics` corrigés. Le détail avant/après est conservé dans [audit.json](../evidence/progression-0.10/frameworks/audit.json).

| Parcours | Anciennes étapes corrigées | Passage retenu |
| --- | --- | --- |
| React | `introduction`, `props`, `evenements`, `etat`, `listes-conditions` | Sections exactes du démarrage React français : composants, partage de données, événements, état/Hooks, listes et conditions. |
| Vue | `clic`, `saisie-condition` | Sections exactes des méthodes gestionnaires et de `v-model`. |
| Node.js | `fichier-asynchrone`, `serveur` | Sections locales de `fsPromises.readFile`, `http.createServer` et `response.end`. |
| ASP.NET Core | `json-route` | URL originale du tutoriel Microsoft .NET 10, corps « GET endpoints / Return values » lu. |
| Tailwind CSS | `environnement` | URL officielle Play CDN lue, avec le script exact du cours et ses limites. |
| Unity | `mouvement-temps` | URL officielle `Transform.Translate` lue, dont `Space.World`. |
| Godot | `valeurs-fonctions` | Sections locales Variables et Fonctions. |
| GDScript | `valeurs-types`, `fonctions`, `conditions`, `tableaux-boucles` | Sections locales Variables, Fonctions, if/else/elif, Array, tableaux typés et for. |

Aucune conversion approximative de tous les anciens libellés n'est effectuée. Par exemple, l'index Vue présente une section « Déclarer un état réactif » pour l'Options API et une seconde ancre sans corps ; ces passages ne sont pas utilisés pour revendiquer une correction exacte des anciennes refs Composition API. D'autres anciens `documentTopics` libres restent donc présents et constituent du travail documentaire restant.

## Sources lues et limites des supports

Les [passages locaux lus](../evidence/progression-0.10/frameworks/read-passages.json) conservent IDs, URL, chemin de partie, SHA-256 et blocs. Le contrôle [sources.json](../evidence/progression-0.10/frameworks/sources.json) couvre les **45 activités** ajoutées ou corrigées : **94 occurrences** de références, soit **62 occurrences de sections locales** et **32 occurrences de pages externes** ; elles désignent **49 sections locales distinctes** avec un corps et **27 pages officielles externes distinctes** lues. Aucun index ou asset documentaire partagé n'est modifié.

Le registre [web-sources.json](../evidence/progression-0.10/frameworks/web-sources.json) distingue les URL et passages officiels lus. Les pages anglaises servent de source à une rédaction pédagogique française. Les particularités suivantes restent explicites :

- Le tutoriel Apple « Building lists and navigation » se déclare historique. Seuls `List`, `ForEach` et `Identifiable` sont repris ; sa navigation et son organisation d'application ne sont pas réenseignées comme les pratiques actuelles.
- La page Flutter actuellement servie utilise `material_ui` dans son propre exemple. Le test du cours garde les Material widgets du SDK déjà employés par Carnet et a été analysé avec les vrais paquets installés, sans installer `material_ui`.
- Le montage Debounce officiel Arduino est actif à HIGH. Le nouvel atelier conserve volontairement le montage INPUT_PULLUP actif à LOW déjà enseigné ; l'adaptation du comptage est expliquée et n'est pas présentée comme une reproduction matérielle vérifiée.
- La page Creator Roblox rend surtout des signatures ; la description officielle complète de `WaitForChild`, de son délai et du retour `nil` a aussi été lue dans le YAML du dépôt Roblox.

Une lecture et un lien exact n'attestent ni une intégration hors connexion de ces nouvelles pages externes ni une couverture exhaustive du manuel.

## Vérifications effectivement terminées

| Vérification | Résultat constaté et portée |
| --- | --- |
| Conservation du fichier de départ | **191 IDs** et leur ordre relatif conservés, dans les **19 cours** au même ordre. Tous les champs pédagogiques précédents sont identiques hors les **17 listes de références autorisées**. Les 13 ajouts déjà livrés sont inclus dans ces 191. |
| Contrôle documentaire | **94 références résolues**, aucun corps local de référence manquant. Le relevé du nouveau test Dart correspond exactement aux 191 IDs existants et aux 28 nouveaux. |
| Dart direct, application et nouveau test | `dart format --output=none --set-exit-if-changed lib/data/foundations_frameworks.dart test/framework_foundations_progression_test.dart` : **2 fichiers, 0 changement**. `dart analyze` ciblé : **No issues found**. Une interpolation involontaire `$Personnage` dans une réponse de quiz a été corrigée en chaîne brute avant ce résultat final. |
| Script local de preuve | `python -B -X utf8 evidence/progression-0.10/frameworks/check_runtime.py` : **115 contrôles réussis et 28 commandes aux codes attendus**, dont des contrôles structurels ; il ne s'agit pas de 115 tests d'application. [runtime.json](../evidence/progression-0.10/frameworks/runtime.json) conserve commandes et sorties. |
| PHP | Trois fichiers passent le lint. Six cas de la fonction passent, l'attente erronée produit un code **1**, puis la restauration repasse. **5 demandes HTTP** réelles vérifient nettoyage, absence, tableau reçu, texte `0` et chevrons échappés. Serveur lié à 127.0.0.1 et arrêté. |
| Node | Les **5 nouveaux exemples JavaScript** passent `node --check`. Les **4 tests Node** exacts passent ; une attente d'ordre erronée échoue puis la restauration repasse. Le serveur JSON réel traite vide, syntaxe invalide, type invalide, Unicode, fichier absent et reprise sans redémarrage. Le port est remplacé par un port local libre pour isoler cette exécution. |
| Next.js | **9 cas** de la fonction GET exacte exécutés avec les vrais `Request`/`Response` de Node : absence, vide, zéro, négatif, texte, fraction, entier non sûr, numéro absent et numéro présent. **Pas de serveur Next.js** : la convention de routage et le 405 automatique ne sont donc pas déclarés exécutés. Les trois tests HTTP de la leçon sont préparés pour le vrai atelier Next de l'élève. |
| Django | Projet neuf, vrai **Django 5.2.20**, migrations et `check`. Les **8 tests** réunissant les 3 précédents et les 5 nouveaux passent ; une attente de nombre de lignes fausse échoue puis la restauration repasse. La base de travail est identique avant/après ces exécutions. Une sonde supplémentaire constate cinq bornes du formulaire, un **403 sans jeton**, un **302 avec vrai jeton CSRF**, l'échappement et deux GET sans duplication. Pas de `runserver` ni de navigateur Django lancé par cette sonde. |
| Test de widgets de l'atelier Flutter | Le vrai `lib/main.dart` de Carnet et le nouveau `test/carnet_test.dart` sont analysés avec Dart direct et les vrais paquets Flutter déjà installés : **No issues found**. Aucune exécution Flutter n'est lancée. |
| Python | Les **26 exemples Python** du fichier de frameworks passent `ast.parse`. Pygame manque dans l'interpréteur disponible : ses quatre nouveaux tests sont préparés, **non exécutés**. |
| Navigateur réel | `node evidence/progression-0.10/frameworks/check_browser.mjs` : **25 contrôles réussis**, dont **24 contrôles dans Chrome** et un contrôle syntaxique TypeScript Angular. Vrais **React/ReactDOM 18.3.1**, esbuild **0.25.12**, TypeScript **6.0.3**, Chrome **158.0.8127.108**, Node **26.13.1** déjà présents. [browser-runtime.json](../evidence/progression-0.10/frameworks/browser-runtime.json) et [capture de reprise](../evidence/progression-0.10/frameworks/react-json-recovery.png). |

Les essais Chrome couvrent les six valeurs HTML, le long mot à 320 pixels CSS, la reproduction du dépassement puis sa restauration, les saisies React au clavier, les titres identiques, le retrait d'une seule identité, l'effacement, les chevrons/Unicode, la liste vide, le chargement HTTP en cours et le bouton désactivé, un objet au lieu d'une liste, une entrée numérique, un JSON tronqué, les doublons refusés, un vrai HTTP 404, le timeout réel et la reprise. Aucune exception JavaScript n'est constatée. Le montage utilise les composants exacts avec esbuild ; il ne reproduit pas la création Vite et ne constitue pas une validation sous Node 24.

L'empreinte finale de `foundations_frameworks.dart`, après la correction QA ci-dessous, est **`9404de3b18d7fe35bf6d23814ae6cb8572f41fe1adce7de230828c3a5a10aeaa`**. Les entrées extraites et sorties de commandes sont conservées dans `evidence/progression-0.10/frameworks/run-20261207-000436/` ; elles portent sur le programme identique avant ce dernier rappel textuel, à l'empreinte `51c63f61fd933c853925b2ce1d04e45fa928f2ddb7ea0b7e2e89def9e6ea8256`. La première tentative de contrôle s'arrêtait sur le format de bilan Node malgré quatre tests réussis : le script choisit désormais explicitement le reporter TAP. Les échecs volontairement provoqués restent conservés comme tels.

La **correction QA ciblée du 7 décembre** complète le préliminaire local de `nextjs/route-json`, avant le programme : syntaxe `if (test) { instructions }`, booléens vrais/faux, comparaison, bloc exécuté ou sauté, distinction comparaison/affectation et `return` qui termine l'appel avant les branches suivantes. Elle utilise la page MDN de contrôle de flux déjà lue et répertoriée, ajoutée comme URL documentaire de cette étape. Aucun ID, programme, quiz ni ordre ne change et le total reste **28 ajouts / 219 étapes / 17 anciennes références corrigées**. Le nouveau test Dart vérifie aussi que le corps publié reprend l'explication du topic. Après cette correction, la comparaison structurelle et documentaire est relancée, `dart format` donne **2 fichiers / 0 changement** et l'analyse ciblée donne **No issues found**. Les essais navigateur et Django ne sont pas répétés, car leurs programmes restent identiques.

## Test applicatif à lancer par l'intégrateur

`app/test/framework_foundations_progression_test.dart` prépare **quatre tests** : conservation des 191 adresses et de leur ordre, ordre des prérequis, références précises et contrat des nouvelles leçons, puis lecture de sauvegardes des 19 cours avec brouillons Unicode, activités terminées, XP et découverte des nouvelles étapes. Le test vérifie aussi l'absence de challenge prétendant exécuter un SDK externe.

L'analyse statique de ce test est terminée. **Sa suite Flutter n'a pas été exécutée**, conformément au périmètre. Le parent pourra l'inclure dans sa campagne ciblée avec les tests de fondations déjà présents après stabilisation des fichiers partagés.

## Ce qui reste ouvert

Les ateliers Vue, Angular, Tailwind, SwiftUI, Unity, Godot/GDScript, Roblox et Arduino n'ont pas été exécutés ici. Le fichier TypeScript Angular passe une transformation syntaxique, qui ne prouve ni les imports de framework ni le rendu du template. Le poste expose un hôte `dotnet`, mais aucun SDK dans `dotnet --list-sdks` : l'exemple ASP.NET n'est pas compilé. Les créations vierges de projets, les tests Next sur un serveur Next réel et le test de widgets Flutter restent à exécuter dans leurs environnements.

Les ajouts augmentent la progression de débutant vers des manipulations plus robustes, sans fermer les cursus avancés : stockage durable des interfaces, tests Vue/SwiftUI, authentification et permissions du formulaire Django, contraintes de production et transactions, déploiement, données distantes avec mises à jour concurrentes, accessibilité complète, architecture des jeux, collisions continues, réplication et inventaires personnels Roblox, capteurs et caractéristiques réelles des boutons Arduino restent des étapes spécialisées à poursuivre. Un compteur d'activités terminées ne mesure pas cette couverture ni une compétence professionnelle.
