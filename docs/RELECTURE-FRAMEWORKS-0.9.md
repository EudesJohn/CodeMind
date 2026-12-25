# Relecture ciblée des fondations des frameworks — 0.9

État du 6 décembre 2026. Cette intervention porte sur `app/lib/data/foundations_frameworks.dart`, le test dédié `app/test/framework_foundations_review_test.dart` et ce rapport. La [seconde relecture](#seconde-relecture-pédagogique--état-courant) en fin de document décrit l'état courant : **178 étapes**, dont **17 PHP** et **21 Django**, et ses vérifications propres. Les sections précédentes conservent l'historique des premières interventions. Aucun commit ni build n'a été effectué ; la seconde relecture n'a lancé aucun test Flutter.

Lors de la première relecture, le fichier partagé contenait **19 cours** : HTML, CSS, PHP et **16 parcours de frameworks, moteurs ou environnements**. Le mandat annonçait 15 ; les 16 entrées réellement présentes ont été lues. HTML et CSS étaient restés identiques au relevé de début de cette première intervention. PHP, d'abord limité aux recommandations, avait été corrigé après l'autorisation explicite du parent. La comparaison de cette première passe conservait **les 156 identifiants initiaux et leur ordre relatif**, sans doublon, avec un passage de **156 à 174 étapes**, soit 18 ajouts justifiés par des prérequis ou une manipulation distincte.

La relecture concerne les introductions et premières manipulations. Elle ne certifie ni les cursus suivants ni une couverture intégrale des manuels. Les étapes déjà présentes fournissaient généralement une introduction, un mode d'emploi, un environnement et un quiz ; les corrections visent les ruptures concrètes qui subsistaient dans cet enchaînement.

## Django : Python, web, puis fonctionnement du site

Le parcours passe de 12 à 19 étapes. Les anciens identifiants restent utilisés.

| Ajout ou correction | Lacune traitée | Résultat enseigné |
| --- | --- | --- |
| `python-conditions-boucles` | Les tests et le parcours de collections n'avaient pas de manipulation locale avant la lecture de données. | `if`/`else`, `for`, indentation, collection vide et instruction après la boucle, dans `bonjour.py`. |
| `python-arguments` | `name="accueil"`, puis `max_length=100` et `titre=...`, utilisaient des arguments nommés sans introduction. | Arguments dans l'ordre, arguments nommés et valeur par défaut, avant les routes et l'ORM. |
| `python-classes` | Les objets et classes apparaissaient directement dans le modèle ORM. | Classe, instance, attribut, méthode, `self`, `__init__`, avec deux objets indépendants exécutables sans Django. |
| Environnement | `py` pouvait sélectionner un autre Python que le 3.12 demandé. | `py -3.12` et `python3.12`, puis utilisation systématique du Python de `.venv`. |
| Application | Exemple contenant une commande, auparavant sans langage, et modification de réglages décrite en commentaire. | Exemple identifié PowerShell ; distinction terminal/commentaire/entrée réelle de `INSTALLED_APPS`, conservation des entrées générées. |
| `modele-orm` | Modèle, migrations et création d'une ligne étaient regroupés dans une seule étape. | Table, ligne, champ, héritage et description du modèle ; création de table et de ligne renvoyées à des étapes distinctes. `create`/`save` ne sont pas présentés comme une validation automatique complète. |
| `migrations` | Les noms de commandes étaient cités sans une séquence complète dans le terminal. | Commandes complètes `makemigrations missions`, `migrate`, `showmigrations missions`, dossier courant et indicateur `[X]`. |
| `donnees-shell` | Entrée dans le shell, sortie, relecture et répétition de `create` insuffisamment distinguées. | Commande complète `manage.py shell`, invite, import, création unique, différence de compte égale à 1, clé primaire, fermeture puis relecture par clé sans créer de doublon. |
| `liste-depuis-base` | La mission enregistrée ne rejoignait pas la page du début. | `order_by`, collection ORM, import relatif et dictionnaire transmis au gabarit, sans écriture à chaque requête GET. |
| `liste-gabarit` | Pas de manipulation séparée pour la boucle du gabarit et son état vide. | Document HTML complet avec `for`, `empty`, `endfor`, titres échappés par défaut ; test du vide avec un contexte `[]`, sans effacer la base. |

Le trajet reste explicite : fichier Python élémentaire → HTML local et requête/réponse → environnement du projet → projet et application → vue et route → gabarit → modèle → migrations → ligne enregistrée → collection visible dans la page. Les quiz ajoutés demandent aussi de prévoir une sortie, d'expliquer une clé absente ou une création répétée, au lieu de seulement reconnaître un mot.

## PHP : rappels locaux avant les formulaires

Le parcours passe de 9 à 15 étapes. Les six ajouts suivent les remarques de l'agent chargé des langages, relayées et autorisées par le parent.

| Ajout ou correction | Manipulation concrète |
| --- | --- |
| `tableaux-associatifs` | Construire un tableau local avec `=>`, lire une clé avec les crochets, distinguer clé textuelle, variable et valeur. |
| `cle-optionnelle` | Lire une entrée optionnelle avec `??` ; comparer clé absente, `null`, chaîne présente et chaîne vide. |
| `verifier-texte` | Essayer `is_string` et son inversion `!` sur une chaîne, un nombre puis un tableau ; garantir le type avant l'utilisation. |
| `echappement-html` | Afficher `Capitaine <Mina>` et `Mina & Léo`, expliquer les arguments de `htmlspecialchars`, distinguer encodage de sortie et validation. Le contexte traité est le texte entre des balises HTML. |
| `formulaire-html` | Fournir le document HTML complet, son nom, son URL et le rôle du destinataire, avant l'envoi GET. |
| `requete-get` | Assembler les opérations déjà étudiées autour de la nouvelle source `$_GET` ; essais d'une valeur normale, d'un paramètre absent et de `pseudo[]=Mina`, plus saisie avec chevrons. |
| `texte-non-vide` | Introduire `trim`, sa valeur renvoyée et le test strict `=== ''` sur des chaînes locales avant POST. Distinguer espaces usuels, chaîne vide et règle de contenu. |
| `formulaire-post` | Créer uniquement `proposition.html`, document complet avec `action="proposition.php"` et `method="post"`. |
| `post-validation` | Créer uniquement `proposition.php`, bloc commençant par `<?php`, sans formulaire concaténé. Vérifier le type, appeler `trim`, choisir refus/confirmation, puis encoder le texte affiché. La condition composée avec `||` a été remplacée par une séquence déjà enseignée. |

L'exemple PHP final n'est plus un bloc représentant deux fichiers. Les trois essais finaux sont une proposition normale, des espaces seuls et l'ouverture directe du récepteur sans valeur POST. Le cours précise que `required` aide dans le navigateur, que le serveur contrôle à nouveau les données, et que POST ne chiffre pas le transport. Ces premiers exemples ne revendiquent aucun stockage d'inscription ni formulaire de production complet.

## Relecture des 16 autres parcours

| Parcours | Nombre avant → après | Constat et correction ciblée |
| --- | --- | --- |
| React | 10 → 10 | HTML, valeurs, fonctions, composants, props et événements précèdent déjà l'état. Le dernier quiz demande maintenant de prévoir le résultat d'une collection vide, après `length`, ternaire et `map`. L'explication des clés reste présente. |
| Next.js | 9 → 9 | Les bases React sont reprises localement. Node 24 LTS est nommé et la création choisit explicitement JavaScript/App Router/sans `src`/sans Tailwind avec les options CLI, afin de correspondre à `app/page.js`. Le terminal et un port de repli sont expliqués. |
| Django | 12 → 19 | Corrections détaillées ci-dessus, du Python élémentaire à une liste issue de SQLite. |
| Angular | 8 → 8 | Node 24 LTS et ouverture du terminal précisés. La classe TypeScript possède maintenant un lieu d'essai concret, le Playground TypeScript, et une sortie attendue de 1. La distinction vérification des types/transformation/exécution est explicitée. |
| Vue | 7 → 7 | L'atelier, les balises, les fonctions et les refs sont déjà locaux au cours. Le quiz final demande de prévoir le message produit pour des espaces seuls, à partir de `trim`, `v-if` et `v-else`. |
| Node.js | 7 → 7 | Le parcours reprend déjà JavaScript, modules, lecture asynchrone, HTTP et HTML. La version de départ est explicitement Node 24 LTS, cohérente avec le manuel local. Le serveur de l'exemple a été exécuté séparément. |
| ASP.NET Core | 8 → 8 | C# et HTTP précèdent les routes. La dernière manipulation rappelle le remplacement de `Program.cs`, le redémarrage et l'observation des statuts dans Réseau ; le quiz compare 200, 400 et 404 pour numéro valide, zéro et segment non entier. |
| Tailwind CSS | 7 → 7 | HTML et CSS sont expliqués avant composition, disposition et variantes. Le style CSS ordinaire est maintenant placé dans `head` et son paragraphe dans `body`, avec emplacements explicites. Le CDN reste un environnement d'essai annoncé. |
| SwiftUI | 8 → 8 | Swift est enseigné avant les vues. La manipulation des valeurs indique comment créer un Playground Xcode séparé et y exécuter le code, sans le coller dans `body`. |
| Flutter | 9 → 10 | `dart-fonctions-callbacks` enseigne fonction transmise, appel, type `void Function()` et fonction anonyme avant les gestionnaires et `setState`. Son exemple console a été exécuté avec Dart. |
| Unity | 8 → 8 | La scène possède désormais une position/rotation de caméra explicite. La distinction position locale/monde est limitée aux objets à la racine. Le réglage de vitesse s'effectue dans Inspector, avec explication de la valeur sérialisée qui peut rester différente du défaut C#. |
| Godot | 8 → 8 | Nœud visible, coordonnées et script précèdent mouvement et signal. La scène de bouton nomme explicitement `compteur.gd`, distinct de `compteur.tscn`. |
| GDScript | 8 → 8 | L'accès `sac[0]` est protégé pour le tableau vide par un test déjà enseigné. Le retour à `explorateur.gd` fixe la position dans Inspector avant de retirer `_ready`, afin que le remplacement du script conserve une icône placée correctement. |
| Pygame | 8 → 10 | `python-conditions` puis `python-boucles` enseignent les blocs, comparaisons, `for`, `while`, arrêt et indentation avant leur imbrication dans la boucle graphique. Le Python 3.12 demandé est sélectionné explicitement. |
| Roblox | 8 → 9 | `conditions` enseigne `if`/`then`/`end`, résultat booléen, `return` anticipé, `not` et absence `nil` avant le script de contact qui les utilisait ensemble. |
| Arduino | 8 → 9 | `conditions` enseigne booléen, comparaison, `if`/`else` et lecture du résultat série avant le bouton. Pour l'Uno R3 retenue, HIGH/LOW/GND sont reliés aux niveaux de tension et à la référence commune avant le câblage. |

## Documents effectivement consultés

Les notices et éléments de provenance restent hors des explications et exemples destinés à l'apprenant. Les ajouts conservent leurs ancres dans `documentTopics` pour la rubrique Documentation. Ce rapport conserve les traces de la relecture.

- Contrats locaux : `course_foundations.dart`, `catalog.dart`, `docs/EXIGENCE-PEDAGOGIQUE.md`, `docs/manuals/PEDAGOGIE-DOCUMENTS.md` et les tests existants des fondations.
- PDF fournis : lecture ciblée des exports des pages physiques Python 45, 50, 62, 111 ; HTML/CSS 31 et 35 ; JavaScript 6 et 14 ; PHP 12 et 661 ; TypeScript 25 et 26. Les repères de chapitres PHP couvrent aussi tableaux associatifs, fusion null et sécurité des formulaires. Il ne s'agit pas d'une relecture des 2 411 pages.
- Manuels embarqués : sections sélectionnées et blocs de contenu de Python, Django 5.2, PHP, React, Next.js, Angular, Vue, Node.js 24, Dart, Flutter, Swift, Godot et Luau. Les **41 occurrences d'ancres précises** ajoutées aux étapes PHP/Django/Flutter/Pygame ont été résolues dans les index réels, sans extrapoler cette vérification aux anciennes ancres libres.
- Documents web complémentaires : [Pygame Quick start](https://www.pygame.org/docs/), [Tailwind Play CDN](https://tailwindcss.com/docs/installation/play-cdn), [gestionnaires ASP.NET Core](https://learn.microsoft.com/fr-fr/aspnet/core/fundamentals/minimal-apis/route-handlers?view=aspnetcore-10.0), [Transforms Unity 6](https://docs.unity3d.com/6000.0/Documentation/Manual/class-Transform.html), données de référence Apple pour `State`, sources officielles Arduino `BlinkWithoutDelay`/`DigitalInputPullup` et description `BasePart.Touched` du dépôt Roblox Creator Docs.

Les récupérations HTML Apple/Arduino ont initialement donné des corps non exploitables et une ancienne URL Roblox a répondu 404. Les données Apple et les sources officielles Arduino/Roblox ont ensuite fourni le contenu utilisé ; ces échecs initiaux ne comptent pas comme lectures validées.

Le PDF TypeScript, page 25, conserve sa phrase erronée sur `this` dans les fonctions fléchées. Aucune nouvelle explication ne reprend cette affirmation ; le document d'origine n'a pas été modifié. L'usage d'une version de langage plus récente dans les manuels ne vaut pas essai d'un SDK de framework absent.

## Vérifications et limites pratiques

Contrôles obtenus sur les sources finales :

- `dart analyze lib/data/foundations_frameworks.dart test/framework_foundations_review_test.dart` : **No issues found** après correction d'une chaîne Dart qui interprétait accidentellement `$_GET`.
- `dart format --output=none --set-exit-if-changed` : les deux fichiers sont au format attendu.
- Compilation de l'export `tool/export_foundations.dart` : **56 cours, 480 étapes** dans un fichier temporaire, sans remplacer les exports du dépôt.
- Comparaison au relevé initial et contrôle de l'export : 156 IDs conservés dans l'ordre, 174 étapes dans ce fichier, aucune collision, ordre des nouveaux prérequis PHP/Django, 41 occurrences d'ancres résolues et séparation HTML/PHP des deux exemples POST.
- Syntaxe de **21 exemples Python**, **10 JavaScript**, **11 React/JSX** et **4 TypeScript** du périmètre des 16 frameworks : pas d'erreur détectée. JavaScript utilise `node --check` ; JSX/TypeScript utilisent la transpilation avec diagnostics TypeScript 6.0.3. Cette dernière ne prouve pas la disponibilité des imports Angular/React, une vérification complète des types ou une construction de projet.
- Exécution et comparaison de la sortie des **5 nouveaux exemples Python purs** : conditions/boucles Django, arguments, classes, conditions Pygame et boucles Pygame. Les sorties correspondent aux explications. Ils ne nécessitent pas l'installation des frameworks.
- Exécution de la classe TypeScript Angular après transformation : sortie `1`. Exécution Dart du nouvel exemple de fonctions transmises : les deux messages attendus.
- Serveur Node réellement lancé avec port temporaire pour le contrôle : GET `/` retourne **200**, `text/html; charset=utf-8` et le contenu attendu. Le programme de contrôle a arrêté le processus ensuite.

Avant la dernière extension PHP, la commande ciblée `flutter test --no-pub --concurrency=1 --reporter expanded test/framework_foundations_review_test.dart test/course_foundations_test.dart` avait réussi : **6 tests**, dont les 3 premiers contrôles de relecture. Le test dédié comporte désormais **4 tests**, avec ajout de PHP et de la séparation POST. **Ils n'ont pas été relancés après ces derniers changements**, conformément à la consigne du parent de réserver les tests Flutter après stabilisation, pour éviter les suppressions concurrentes de `unit_test_assets`. L'analyse Dart et les vérifications de données finales ne remplacent pas cette relance.

Le parent peut utiliser après stabilisation, depuis `app/` :

```powershell
& 'D:\tools\flutter\bin\flutter.bat' --no-version-check test --no-pub --concurrency=1 --reporter expanded test/framework_foundations_review_test.dart test/course_foundations_test.dart
```

À la fin de la première mission, aucun moteur PHP n'avait été trouvé dans les emplacements usuels contrôlés ; cette mission n'avait donc pas linté ou exécuté PHP. Sa première installation temporaire de Django 5.2 et Pygame 2.6.1 avait échoué à cause d'un délai de connexion au serveur de paquets. **La reprise Django ci-dessous fournit désormais une installation et une intégration réussies** ; Pygame n'a pas été repris. Le poste possède la commande `dotnet`, mais `dotnet --list-sdks` ne retourne aucun SDK : les exemples ASP.NET n'ont pas été compilés dans cette intervention. Xcode, les éditeurs Unity/Godot/Roblox et le matériel Arduino n'ont pas été utilisés pour des essais visuels ou physiques.

Les étapes ajoutées n'épuisent pas les sujets : formulaires et CSRF Django, validation de modèles, tests HTTP, déploiement, formulaires PHP de production, restitution d'erreurs, interfaces étroites et grandes polices, comportements multijoueurs et essais matériels restent à contrôler dans leurs environnements. Les ateliers web externes demandent une connexion ; l'application ne les transforme pas en moteurs locaux. Aucune mesure de compétence ou garantie d'exhaustivité ne découle de cette relecture.

## Reprise de la validation Django après gel des sources

La mission suivante garde `app/` gelé et ne lance aucune commande Flutter. Le Python 3.12.15 fourni par uv a permis de créer un venv sous `AppData/Local/Temp/opencode`. L'installation explicite de `Django>=5.2,<5.3` par le proxy choisi avec `urllib.request.getproxies()` a réussi : Django **5.2.20**, asgiref **3.13.0**, sqlparse **0.6.1** et tzdata **2026.6**. Les adresses de proxy, identifiants et secrets ne sont ni affichés ni enregistrés. Le délai d'accès constaté lors de la première mission est donc un constat historique, et non l'état de cette nouvelle installation.

Le vérificateur reproductible `tools/check_django_foundations.py` lit les 19 exemples Django directement dans le fichier Dart. Il exige un venv Python 3.12 avec Django 5.2, crée un projet isolé sous `Temp/opencode`, reprend les commandes des leçons et ne publie que les rapports demandés. Les changements de vue sont essayés dans des processus `manage.py shell` distincts ; le client de test Django exerce le routage, les middlewares, les gabarits et SQLite sans lancer de serveur en écoute. Les empreintes du fichier gelé avant et après contrôle sont comparées.

Le contrôle réel a réussi avec **13 vérifications et 19 commandes terminées avec le code 0**. Les preuves sont [django-integration.json](../evidence/foundations-0.9/django-integration.json) et [django-integration.log](../evidence/foundations-0.9/django-integration.log).

| Cas exécuté | Résultat observé |
| --- | --- |
| `startproject` puis `startapp`, entrée de l'application dans les réglages générés | Projet et application reconnus ; `manage.py check` ne signale pas d'erreur. |
| Vue `HttpResponse` et route nommée `accueil` | GET `/` répond 200, `/inconnue/` répond 404 ; contenu UTF-8 contenant « La forêt t’attend. ». |
| Vue `render` et premier gabarit dans `missions/templates/missions` | Gabarit trouvé par l'application installée ; le titre du contexte remplace les doubles accolades. |
| Modèle et commandes de migration des leçons | `0001_initial.py` généré, migration appliquée `[X]`, champ de longueur 100 et modèle conforme à sa migration. |
| Base initialement vide | Trois GET de la liste affichent le message de remplacement ; compte 0 avant/après, aucune requête SQL d'écriture. |
| Exemple exact `donnees-shell`, puis ouverture d'un nouveau processus | Sorties `1`, `1`, `Explorer le jardin` ; relecture de la clé 1 et compte toujours égal à 1 dans le nouveau shell. |
| Titres `Aube à Québec` et `Énigme 東京 🧭 <script>alert("x")</script> & Léo` | Aller-retour SQLite exact, trois lignes au total ; liste rendue dans l'ordre demandé, caractères Unicode conservés, balisage et esperluette échappés. |
| GET répétés avec données, contexte temporairement `[]`, puis lecture ORM rétablie | Trois GET par état ; compte 3 avant/après et aucune écriture SQL. Le contexte vide affiche le remplacement sans supprimer les lignes. |
| Nouvelle exécution de `migrate`, puis liste et contrôle système | Toujours trois missions, même liste et pas d'erreur système. |

Les cinq groupes de trois consultations de liste totalisent **15 GET répétés sans écriture SQL**. Le fichier gelé possède la même empreinte avant et après : `6dfeb40f30a7232b7faae3112a4c3cdac47bbc614d6ec43c4605c9c593c4d8e9`. Aucun défaut des exemples Django n'a été observé dans ces cas. Le JSON distingue le résultat d'un contrôle (`status: passed`) de son éventuel statut HTTP (`httpStatus`).

Pour reproduire avec le venv temporaire encore disponible, depuis la racine du dépôt :

```powershell
$djangoQaPython = 'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\django-foundations-qa-g2q8g0br\.venv\Scripts\python.exe'
& $djangoQaPython -X utf8 tools/check_django_foundations.py --report evidence/foundations-0.9/django-integration.json --log evidence/foundations-0.9/django-integration.log
```

Un autre venv Python 3.12 contenant Django 5.2 convient aussi ; le script ne réutilise pas le projet ni la base du passage précédent. Il ne télécharge pas de dépendance et ne touche pas à une installation globale. Le contrôle ne couvre toujours pas un navigateur réel, `runserver`, les formulaires/CSRF, l'authentification ou un déploiement. L'ensemble de cette reprise respecte le gel de `app/` et n'a lancé aucune commande Flutter.

## Seconde relecture pédagogique — état courant

Cette reprise a relu les explications, exemples, consignes et quiz des **19 parcours présents**, en donnant priorité au départ indépendant de PHP et Django. Seuls les trois fichiers attribués ont été modifiés dans le dépôt. Les scripts, projets et rapports de contrôle supplémentaires sont dans `C:\Users\Eudes Johnson\AppData\Local\Temp\opencode`, sans installation de dépendance. Le relevé de départ de cette reprise est `framework-foundations-reprise-before.dart` dans ce dossier.

Les **174 identifiants précédents sont tous conservés**, dans leur ordre relatif, sans doublon. Les quatre ajouts portent le total à **178 étapes** ; ils correspondent à deux manipulations distinctes dans chaque cours, et ne fixent aucun quota de formation :

- `php/terminal-fichiers` : créer et enregistrer `index.php`, distinguer éditeur et terminal, reconnaître l'invite, vérifier le dossier courant et son contenu avec PowerShell, retrouver les équivalents `pwd`/`ls` sur macOS/Linux.
- `php/diagnostic` : utiliser `php -l index.php`, provoquer une apostrophe manquante dans le PHP déjà étudié, lire le diagnostic et rétablir le fichier. Le résultat du lint est explicitement distingué du contrôle HTML et de l'essai de comportement.
- `django/terminal-fichiers` : préparer `bonjour.py`, lire les commandes et leurs arguments, retrouver le dossier et les fichiers avant Python, avec un vocabulaire repris localement.
- `django/python-erreurs` : observer la sortie `3`, produire séparément `NameError` et `SyntaxError`, lire le fichier et la ligne signalés, puis restaurer le programme avant conditions, fonctions et classes.

| Parcours relu | Correction ou constat de cette reprise |
| --- | --- |
| HTML | Ancres de syntaxe, document, listes, liens et régions précisées ; références directes au formulaire HTML/CSS ajoutées. Le premier fichier complet, les balises et les consignes de navigateur étaient déjà présents. |
| CSS | L'introduction montre une règle CSS avec son langage correct. Les exemples `classes-cascade` et `flexbox` sont des documents complets avec `style` dans `head`. `boites` demande explicitement le rétablissement du `link` vers `style.css` ; `responsive` précise le bloc à remplacer et garde les règles des paragraphes. Le document Flexbox contient maintenant un lien utilisable pour le test clavier suivant. |
| PHP | Deux ajouts ci-dessus ; sens de PATH, chemin complet PowerShell avec `&`, arrêt du serveur et changement de port explicités. Le terme ambigu « console web » est remplacé par le fichier et son URL. L'étape POST attend la création réelle du récepteur avant l'envoi et prévoit une restitution contenant chevrons et esperluette. |
| React | Le rappel JavaScript explique comment refaire un essai dans une console qui conserve ses déclarations `const`/`let` : rechargement puis bloc entier. Les composants, props, événements et état restent précédés de leurs explications locales. |
| Next.js | Lecture de l'invite, Entrée, dossier courant, commande persistante et reprise d'un projet déjà créé ajoutées. La console JavaScript et ses déclarations conservées sont expliquées. |
| Django | Deux ajouts ci-dessus ; distinction entre génération unique du projet/application et reprise avec `runserver`, port alternatif, erreur de connexion et réponse 404. L'exemple `application` contient uniquement la commande ; la consigne indique précisément l'insertion de la chaîne dans la liste existante `INSTALLED_APPS`. Le gabarit est consulté par son URL, et l'échappement est expliqué avec `<` et `&lt;`. Les valeurs, fonctions, arguments, classes et HTML restent enseignés avant l'installation de Django. |
| Angular | Le terminal explique l'invite, le dossier contenant `package.json` et la reprise par `npm start`. L'atelier de console indique comment relancer le bloc JavaScript sans collision de déclarations. La classe TypeScript possède déjà son essai séparé dans le Playground. |
| Vue | Accès à la console et reprise du bloc JavaScript explicités avant les refs. Les rôles de `ref`, `.value`, événement et saisie restent expliqués dans ce cours. |
| Node.js | Le terminal reprend invite, dossier, extension, `cd` et relance. Le message de `catch` annonce une lecture impossible : une erreur de lecture ne signifie pas toujours que le fichier manque. |
| ASP.NET Core | Présence d'un SDK .NET 10 distinguée d'un simple environnement d'exécution ; dossier de `Carnet.csproj`, invite, attente des commandes et reprise après enregistrement explicités. Les étapes C#, HTML et HTTP ont été relues. |
| Tailwind CSS | Le document complet, la connexion requise par l'atelier, les rôles HTML/CSS, les classes, les seuils et le focus ont été relus ; aucun défaut supplémentaire corrigé dans cette passe. |
| SwiftUI | La conservation du bloc `#Preview` pour le Canvas est rendue explicite lorsque les exemples suivants remplacent la vue. Les valeurs et structures ont déjà un lieu d'essai distinct dans un Playground. Aucun code Swift n'a été ajouté. |
| Flutter | Le terminal précise invite, dossier de `pubspec.yaml`, reprise et usage de `R` après un changement de `main` ou du type racine. Les fonctions transmises restent enseignées avant les boutons et `setState`. Aucune de ces commandes Flutter n'a été exécutée par cette reprise. |
| Unity | Scène, caméra, script attaché, état sérialisé, vitesse, physique et prefab ont été relus ; aucun nouvel essai dans l'éditeur ni correction supplémentaire dans cette passe. |
| Godot | Scène visible, script attaché, temps, entrées et signal de bouton ont été relus ; aucun nouvel essai dans l'éditeur ni correction supplémentaire dans cette passe. |
| GDScript | Retour explicite à `coffre.tscn` avant le travail dans `coffre.gd` : F6 exécute la scène courante, sélectionner le script seul ne change pas cette scène. Les conditions et tableaux gardent un lieu d'exécution identifiable. |
| Pygame | Le terminal reprend invite, dossier courant, `cd` et reprise avec le même Python de `.venv`, sans recréer l'environnement à chaque essai. Boucles, dessin, temps, clavier et collecte unique ont été relus. |
| Roblox | Objets/coordonnées, script parent, fonctions, conditions et événements ont été relus ; la collecte reste limitée au cas de personnage standard annoncé. Aucun nouvel essai Studio ni correction supplémentaire dans cette passe. |
| Arduino | Téléversement, moniteur série, fonctions, conditions, bouton avec résistance interne et temps ont été relus ; aucun montage ni essai matériel supplémentaire dans cette passe. |

Le manuel PHP local précise un comportement à ne pas masquer : depuis PHP 8.4, le serveur intégré peut chercher un fichier d'index quand la destination demandée ressemble à un fichier absent. La consigne POST ne promet donc plus systématiquement une réponse « fichier introuvable » avant création de `proposition.php`. Elle demande de préparer le récepteur avant de vérifier ce trajet. Cette correction vient du passage local `php-manual-99fa2fe02e6f43673a80`, pas d'un essai PHP sur ce poste.

### Documentation regroupée et ancres précises

Le complément du parent réserve la transmission `documentTopics` → `Lesson`, les supports Python/HTML de Django et l'UI Documentation à son intervention. Cette reprise précise seulement les données documentaires de son fichier ; les notices ne sont pas ajoutées aux explications ou exemples.

Pour HTML, CSS, PHP et Django, les libellés certains sont remplacés par les IDs réels des chapitres PDF ou des sections de manuel. Exemples : `html-css-2020/structure`, `/listes`, `/liens`, `/formulaires`, `/ecrire-css`, `/cascade`, `/boites`, `/flexbox`, `/media-queries` ; `php-mysql-2020/conditions`, `/fonctions`, `/retour`, `/superglobales` ; sections Django de création de projet, application, vue, activation des modèles et API. « Projets vs. applications » se trouve dans le contenu de la section de création d'application effectivement relue. La référence PHP « Les fonctions », dont la section locale ne contient qu'un titre, est remplacée par les chapitres PDF lisibles `fonctions` et `retour`.

Les sept occurrences restantes ne sont pas forcées vers un candidat : « Titres et paragraphes » dans trois étapes HTML, « Boîtes flexibles », « Utilisation des requêtes média pour l’accessibilité », « Premiers pas » et « La couche des gabarits ». Chacune des étapes concernées possède aussi au moins une ancre stable. L'audit final compte **163 entrées : 156 exactes, six suggestions normalisées, une non résolue**, sans erreur d'intégrité. Son code de sortie **1** signale ces lacunes de traçabilité conservées. Une correspondance exacte ne constitue toujours pas une preuve de compréhension ou de couverture exhaustive.

Sources consultées pendant cette reprise : exigences pédagogiques, rapports de relecture et `FIDELITE-DOCUMENTS-0.9.md` ; index des PDF et des manuels ; pages physiques HTML/CSS 31, 35, 39, 60, 71, 121, 231, 529, 604, 693, 715 et PHP 65, 107, 113, 122, 478 dans les exports locaux ; blocs des sections PHP de serveur intégré, options CLI, premier fichier, formulaire et vérification de type/encodage déjà reliées ; sections Python d'erreurs de syntaxe, exceptions et environnement virtuel ; sections Django de projet, application, API et gabarits ; sections MDN HTML/CSS retenues. Il s'agit de lectures ciblées, sans revendication de relecture intégrale des documents.

### Commandes et résultats propres à cette reprise

Depuis `app/`, le binaire utilisé directement est `D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe`. Aucun wrapper Flutter n'est lancé.

| Commande ou contrôle | Résultat observé et portée |
| --- | --- |
| `dart format lib/data/foundations_frameworks.dart test/framework_foundations_review_test.dart`, puis `dart format --output=none --set-exit-if-changed` sur les mêmes fichiers | Contrôle final : deux fichiers, zéro changement, code 0. |
| `dart analyze lib/data/foundations_frameworks.dart test/framework_foundations_review_test.dart` | `No issues found!` après les derniers changements de données. |
| Lecture Dart structurée par `parse_foundation_text`, comparaison au relevé initial | 174 IDs précédents conservés dans leur ordre relatif ; 178 étapes, sans doublon. Cette vérification ne dépend pas du comptage des lignes de texte. |
| `ast.parse` sur tous les exemples déclarés Python du fichier | **22 exemples** syntaxiquement lisibles. Cela ne prouve pas leurs imports externes ni leur affichage graphique. |
| Exécution Python des variantes de `python-erreurs` | Programme normal → `3`, nom `place` → `NameError`, parenthèse manquante → `SyntaxError`, programme restauré → `3`. |
| `node …\check-framework-reprise.mjs` | Les **10 exemples JavaScript** passent `node --check`. Le fichier Node est ensuite exécuté avec `mission.txt` présent puis absent ; sorties exactes vérifiées. |
| Même contrôle, Chrome installé **158.0.8127.108**, `playwright-core` existant | Sur les exemples CSS en mémoire : `style` dans `head`, couleurs calculées maroon/navy, retour à la ligne de cinq objets à 360 px, colonne à 360 px et ligne à 900 px, focus clavier du lien avec contour de 3 px. Les requêtes externes sont bloquées. Cela ne lance pas l'application Flutter. |
| Python **3.12.15** du venv existant, `tools/check_django_foundations.py --report <temp> --log <temp>` | **13 vérifications réussies** via le client Django et SQLite, sans nouvelle installation. Les 21 exemples Django sont lus, les étapes web/ORM sont intégrées dans un nouveau projet isolé. Les empreintes des 21 exemples ont ensuite été comparées au fichier final après les dernières corrections d'ancres : identiques. |
| `python -B -X utf8 tools/manuals/audit_foundation_alignment.py --course html --course css --course php --course django --json` | Bilan 156/6/1 ci-dessus, zéro erreur d'intégrité. Le premier lancement avait été invalidé par un formatage concurrent ; il a été relancé après stabilisation. |
| `dart --packages=.dart_tool/package_config.json tool/export_foundations.dart <temp>` | La première tentative avait été bloquée par `echo $?` dans une chaîne non brute de `foundations_languages.dart`, hors périmètre. Après correction par le parent, la relance réussit : **56 cours, 488 étapes**, code 0, export écrit uniquement dans le dossier temporaire. Cet export vérifie la construction des données courantes ; il ne remplace pas les tests Flutter. |

Les preuves locales ont pour préfixe `framework-foundations-reprise-` dans le dossier temporaire : `data.json`, `anchors.json`, `examples.json`, `django.json`, `django.log` et le relevé `before.dart`. Le contrôle navigateur et JavaScript est `check-framework-reprise.mjs` dans le même dossier ; il lit les exemples directement dans le fichier Dart et n'appelle ni Flutter ni installation de paquet. Les projets temporaires Django et Node restent isolés des données du dépôt.

Le test dédié comporte maintenant **cinq tests préparés**, avec extension à tous les IDs précédents des 19 cours, ordre des prérequis, résolution des IDs de section/chapitre/page, séparation des fichiers POST et reprise d'une sauvegarde PHP/Django conservant brouillon Unicode, activités terminées et XP tout en découvrant les nouvelles bases. **Aucun de ces tests Flutter n'a été exécuté pendant cette reprise** : leur exécution reste à la campagne unique du parent. L'analyse statique ne remplace pas leur résultat.

PHP n'est disponible ni dans PATH ni dans les emplacements usuels contrôlés (`C:\xampp`, `C:\php`, `C:\tools\php`, `D:\tools\php`, `D:\xampp`) ; aucun `php.exe` n'a été trouvé sous le dossier temporaire. **Le lint et l'exécution des exemples PHP restent non effectués.** Aucune installation arbitraire n'a été tentée. Les commandes PowerShell de navigation des nouvelles étapes sont exécutables sur ce poste ; l'installation d'un atelier vierge Windows/macOS/Linux n'est pas reproduite.

Les vérifications Django conservent les limites annoncées : client de test, sans `runserver`, navigateur Django, formulaires, CSRF, authentification ou déploiement. Les contrôles CSS observent les propriétés et interactions décrites, sans certifier l'accessibilité de toute une application. Les SDK, éditeurs, ateliers en ligne et matériels des autres parcours n'ont pas été réinstallés ou éprouvés dans cette seconde passe. Cette relecture traite les fondations et les sauts concrets relevés ; elle n'annonce aucune maîtrise totale ni exhaustivité des cursus suivants.

### Résolution des sept derniers libellés par l’intégration

Après stabilisation, les passages MDN « Titres et paragraphes », « Concepts de base pour les boîtes flexibles » et « Utilisation des requêtes média pour l'accessibilité », ainsi que Django `/intro/#s-getting-started` et « Gabarits », ont été ouverts dans leurs parties locales. Les sept libellés restants des quatre cours ont été remplacés par leurs IDs exacts. Le choix « Premiers pas » vise l’introduction au développement, et non les pages homonymes de contribution à Django. Le contrôle intégré des sept cours prioritaires retourne désormais 246 correspondances exactes sur 85 étapes, zéro lacune et zéro erreur d’intégrité ; preuve : `evidence/delivery-0.9/documentary-alignment.json`. Les résultats 156/6/1 ci-dessus décrivent donc l’état antérieur à cette résolution.

### Validation PHP réelle sur les sources gelées

Complément du 6 décembre 2026 : la limite PHP annoncée plus haut a été traitée par une acquisition portable autorisée. **PHP 8.5.13 NTS Windows x64** a été téléchargé uniquement sous `C:\Users\Eudes Johnson\AppData\Local\Temp\opencode`, sans installation globale, ajout au PATH ou changement système. Le catalogue `https://windows.php.net/downloads/releases/releases.json` redirige officiellement vers `https://downloads.php.net/~windows/releases/releases.json` ; l'archive suit le même déplacement. Le premier contrôle avait arrêté cette redirection ; son échec est conservé dans les preuves. Après vérification du domaine officiel, le SHA-256 publié a été comparé avant extraction et lancement : **`4ae6c72bc0ca4f6b8f3e9b107874bae0135699f3aabe6c26a1f6103d040eea97`**, identique pour les 36 399 949 octets téléchargés. Le proxy existant a servi à l'acquisition ; ni son adresse ni ses identifiants ne sont affichés ou conservés dans les rapports.

L'export a été refait avec **Dart direct** et `--packages=.dart_tool/package_config.json` vers le dossier temporaire : 56 cours, 488 étapes. Les 17 exemples PHP/HTML/terminal du cours ont été comparés aux chaînes finales de `foundations_frameworks.dart`. Les fichiers essayés sont leurs octets UTF-8 exacts, sans réécriture du programme pour satisfaire un cas. Les données envoyées par HTTP varient ; les programmes restent fixes.

Résultats réels : **12 programmes PHP lintés et exécutés**, sorties comparées exactement ; **27 cas HTTP** ; **8 contrôles de formulaires dans Chrome 158.0.8127.108**. Le rapport principal consigne **56 vérifications fonctionnelles réussies**, dont une vérification qui regroupe les huit contrôles navigateur, et zéro échec fonctionnel. Les 25 commandes PHP — 12 lints, 12 exécutions et un relevé de configuration — terminent avec le code 0 et sans sortie d'erreur. Aucun `php.ini` n'est chargé (`-n`), tous les diagnostics sont activés et le journal du serveur ne contient aucun diagnostic PHP.

Le site isolé sert les exemples exacts dans `index.php`, `formulaire.html`, `bonjour.php`, `proposition.html` et `proposition.php`. Les essais couvrent GET/POST normaux, clé absente, tableau simple ou imbriqué à la place d'une chaîne, chaîne vide, espaces seuls, tabulations/retours à la ligne, texte entouré d'espaces, chevrons, esperluette, guillemets, balisage reçu comme texte, accents, japonais et emoji. GET conserve intentionnellement la chaîne vide ou les espaces ; POST refuse ces contenus après `trim`. Les refus renvoient ici 200, comme les programmes enseignés. Les vraies soumissions de formulaire ont été effectuées dans le navigateur, avec vérification du libellé, de `required`, de la méthode HTTP et du texte rendu en UTF-8.

Le serveur a écouté uniquement `127.0.0.1` sur le port éphémère **57014**, puis a été interrompu ; le processus a quitté et le port est fermé. Les 17 exemples extraits et les cinq fichiers du site restent identiques, sans nouveau fichier créé par les visites. L'empreinte du fichier des fondations est identique avant/après : **`8d7c120ad1a85d321845a8f8b5db3f1a6c7ec3cf843bd6b7f839d770650c0cf5`**.

Observation distincte pour la campagne parente : le relevé large de 176 fichiers a détecté une variation concurrente de **`app/lib/ui/home.dart`**. Ce contrôle PHP n'écrit aucun fichier dans `app/`, `tools/` ou les index. Le code de sortie initial du vérificateur était 1 à cause de cette observation de gel global, malgré les 56 vérifications fonctionnelles réussies. Le rapport initial est conservé ; le rapport final définit le périmètre PHP dans `statusScope`, indique `runtimeStatus: passed` et conserve `frozenSources.unchanged: false` avec le chemin concerné. Cette preuve ne certifie donc pas le gel de toute l'application pendant la fenêtre de contrôle.

Les rapports, sorties, empreintes et captures sont regroupés dans [evidence/delivery-0.9/php-runtime/RESULTATS.md](../evidence/delivery-0.9/php-runtime/RESULTATS.md), [report.json](../evidence/delivery-0.9/php-runtime/report.json), [acquisition.json](../evidence/delivery-0.9/php-runtime/acquisition.json), [runtime.log](../evidence/delivery-0.9/php-runtime/runtime.log), [server.log](../evidence/delivery-0.9/php-runtime/server.log) et [browser.json](../evidence/delivery-0.9/php-runtime/browser.json). Les scripts et le PHP portable restent uniquement dans le dossier temporaire. Aucun compte ou service tiers n'a été créé, aucune commande Flutter ni build/test Flutter n'a été lancé et aucun commit n'a été effectué. La validation ne couvre pas PHP 8.4, une installation vierge, le stockage, les espaces Unicode particuliers, des octets UTF-8 invalides ou un formulaire de production complet.
