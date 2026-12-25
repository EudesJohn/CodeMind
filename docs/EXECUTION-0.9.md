# Exécution locale et exemples — 0.9

Recontrôle du 6 décembre 2026. Périmètre : transports du runner, panneau de
console, laboratoire des exemples, classifieur d’environnement et tests runtime.
Aucun changement d’identifiant de leçon, de bloc documentaire ou de brouillon.
Aucun build global, aucune installation Android et aucun commit effectués.

## Moteurs réellement présents

Les 19 fichiers de `app/assets/runtime/` représentent 23 662 467 octets. Les
distributions sont déjà présentes ; aucune acquisition ni réécriture du moteur
n’a été nécessaire. Le manifeste fournisseur donne les empreintes SHA-256.

| Langage | Exécution disponible dans le code | Limites effectives |
| --- | --- | --- |
| Python | CPython 3.12.7 / Pyodide 0.27.7 en Worker WebAssembly, Web et Android | Bibliothèque standard compatible et sqlite3 ; pas de saisie interactive, pip, paquets externes, réseau ou documents de l’app. |
| JavaScript | Moteur du navigateur / Android System WebView dans un Worker | Console, langage, promesses et minuteries ; pas de DOM, Node.js, npm, stockage de l’app ou réseau. |
| TypeScript | TypeScript 6.0.3, transpilation puis JavaScript | Diagnostics syntaxiques ; pas de vérification sémantique complète ni de résolution des modules. |
| SQLite | Extension SQLite réelle de CPython/Pyodide | Base mémoire neuve à chaque lancement, plusieurs instructions et triggers ; 200 lignes affichées par requête ; pas de commandes du client sqlite3 comme `.mode`. |
| HTML / CSS | Aperçu navigateur local, sur le Web et Android | Présentation inerte, scripts et ressources distantes désactivés ; ce n’est pas une console JavaScript avec DOM. |
| Autres langages / frameworks / SQL générique | Édition, sauvegarde, copie et instructions pour un environnement réel | Aucun résultat d’exécution simulé. PostgreSQL, MySQL, PHP, Java, C/C++, etc. demandent leurs outils. React demande un projet et un navigateur avec DOM. |

Un programme a une limite de 131 072 caractères, sa sortie une limite totale de
32 768 caractères. Le panneau demande cinq secondes d’exécution ; le chargement
du moteur a une limite distincte de 45 secondes. L’API borne le délai demandé
entre 100 ms et 30 s. Chaque lancement utilise un environnement jetable.

## Corrections

- Le panneau choisit désormais son environnement avec `ExampleEnvironment`
  à partir du texte courant et du `courseId` optionnel. Les imports de paquets
  Python absents, modules JS/TS, API Node.js, DOM et code React/JSX reconnus
  donnent des instructions externes au lieu d’un bouton Exécuter trompeur.
  Dans un éditeur Python, JavaScript ou TypeScript, revenir à un programme console
  autonome rend le bouton disponible immédiatement.
- Le classifieur accepte `import sys` et les génériques TypeScript comme `<T>` ;
  les balises JSX fermantes ou autofermantes restent reconnues. Il distingue aussi
  les déclarations `export` d’une simple propriété telle que `{export: 42}.export`.
  Ce classement lexical est conservateur : il ne valide pas un projet complet,
  ne résout pas les dépendances et ne détecte pas tous les accès dynamiques.
- Le transport Dart Android termine maintenant une requête dont le canal natif
  ne répond jamais. Il demande l’arrêt natif, rend la main à l’éditeur et ignore
  les résultats tardifs du lancement précédent. Une annulation depuis le callback
  initial de chargement empêche aussi le lancement d’un moteur devenu orphelin.
- Le transport Web ignore explicitement les messages d’une génération annulée.
  Le callback Android de disparition du processus WebView vérifie aussi l’id
  et l’instance avant de terminer le lancement courant.
- Le laboratoire des exemples enregistre les modifications après 650 ms sans
  nouvelle frappe, au passage en arrière-plan et avant la fermeture. Une écriture
  en cours n’interdit pas de continuer à saisir ; les révisions suivantes sont
  enregistrées dans l’ordre avant de confirmer la fermeture.
- Une erreur de stockage laisse le code dans l’éditeur et empêche la fermeture
  normale. Le bouton Enregistrer et un nouvel essai de fermeture permettent de
  réessayer. La suppression extérieure de la route tente une dernière écriture,
  qui reste une garantie au mieux et non une sauvegarde confirmée à l’utilisateur.
- Les exemples gardent leurs clés existantes dans `sourceNotes`. Ni l’exécution
  ni l’autosauvegarde ne valident une lecture et ne distribuent d’XP.
- Les langages sans moteur expliquent les outils nécessaires et, lorsque cela
  convient à un programme complet, les commandes réelles de lancement. Un échec
  du presse-papiers est signalé sans perdre le code.
- `CodeRunnerPanel.showCopyAction` vaut `true` par défaut ; le laboratoire le
  désactive car sa barre d’actions propose déjà Copier. Masquer ce bouton ne
  masque pas la description du moteur indisponible ni les instructions externes.

## Utilisation de l’éditeur

Ouvrir « Essayer cet exemple », modifier le champ « Mon code », puis choisir
« Exécuter » quand une console locale est proposée. La sortie, les avertissements
et les erreurs apparaissent dans le panneau. « Arrêter » fonctionne aussi pendant
le chargement ; modifier le programme arrête un lancement courant et efface son
ancien résultat. L’exécution ne note pas l’exercice et ne valide pas une lecture.

Les essais s’enregistrent automatiquement après 650 ms sans nouvelle frappe.
« Enregistrer » permet un essai immédiat et confirme le résultat de l’écriture.
La flèche de retour attend cette écriture ; si elle échoue, le laboratoire reste
ouvert avec le code saisi. « Recommencer » demande confirmation avant de remettre
l’exemple initial.

HTML/CSS propose un aperçu inerte. Pour les autres environnements, utiliser
« Copier » et suivre les instructions affichées pour un véritable projet ou
terminal. Un changement de mode ne transforme pas le code, ne change pas sa clé
de brouillon et ne supprime pas les essais enregistrés.

## Vérifications réalisées

`node app/test/code_runner_runtime_smoke.mjs` relancé : **27 cas réels réussis** sous
Chromium, empreintes fournisseur vérifiées et aucune requête externe. Couverture :
Python/SQLite, JavaScript/TypeScript, Unicode, exceptions et syntaxe, minuteries,
promesse rejetée, boucle infinie, sortie avant timeout, limite de sortie, isolation
entre lancements, réseau et stockage bloqués. Les trois ajouts de cette passe
exercent les génériques TypeScript, l’absence d’une table créée au lancement SQLite
précédent et le plafonnement effectif d’une requête de 205 lignes à 200 lignes.

Une sonde Dart pure temporaire a d’abord reproduit trois erreurs de classement :
`sys` refusé, DOM accepté et générique TypeScript pris pour du JSX. Deux autres
cas ont reproduit l’acceptation incorrecte des exports JS et TS. Après correction,
ses **14 cas passent**, y compris les chaînes ordinaires contenant des noms d’API,
les imports Django, Node.js, React/JSX, les commandes du client SQLite et la
distinction entre SQL SQLite et PostgreSQL. La couverture durable correspondante
est ajoutée à `test/code_runner_test.dart`.

Aucun `flutter test`, build Flutter ou build Web n’a été lancé pendant cette passe.
Les **22 tests ciblés actuels** (14 runner, 8 laboratoire) attendent la campagne
unique du coordinateur. Quatre tests ont été ajoutés : classement du source,
changement de mode en saisie avec Copier masqué, choix SQL selon le cours et
conservation d’un brouillon externe avec un seul bouton Copier. Le succès
historique des 18 tests précédents ne vaut pas exécution de ces ajouts. Ces tests
utilisent un canal Android simulé et ne remplacent pas le smoke d’un appareil réel.

Analyse statique Dart ciblée relancée : **aucun problème** dans les cinq fichiers
de transport/platform, `example_environment.dart`, les deux widgets et leurs deux
fichiers de tests.
`dart format --output=none --set-exit-if-changed` sur les cinq fichiers Dart
modifiés : **aucun changement demandé**.

`python tools/verify_runtime_bundle.py --sources-only` relancé : **17 assets
nécessaires, 23 652 200 octets vérifiés**. Aucune correction des assets ou
réacquisition des distributions n’a été nécessaire.

La lecture ADB de la passe précédente identifiait l’appareil `ZY22JR5PLH`,
Motorola edge 2024 ; Android System WebView `com.google.android.webview`
**158.0.8127.46**, installé et activé. Cette
lecture ne constitue pas un essai de l’APK final.

Commande de campagne Flutter unique à lancer par le coordinateur depuis `app/`,
avec l’exception Git limitée au processus :

```powershell
$env:GIT_CONFIG_COUNT = '1'
$env:GIT_CONFIG_KEY_0 = 'safe.directory'
$env:GIT_CONFIG_VALUE_0 = 'D:/tools/flutter'
& 'D:\tools\flutter\bin\flutter.bat' --no-version-check test --no-pub --concurrency=1 --reporter expanded
```

Ne pas lancer plusieurs générations de `build/unit_test_assets` en parallèle dans
le même dossier. `--no-test-assets` ne convient que si les assets de tests à jour
existent déjà ; il n’est pas nécessaire après stabilisation des interventions.

## Points à intégrer et vérifier par le coordinateur

1. `assets/runtime/` est déclaré dans `app/pubspec.yaml`, mais le bundle Web
   autonome déjà présent ne contient pas ses fichiers. Vérifier les prochains
   bundles avec l’utilitaire ; le seul manifeste source ne prouve pas leur présence.
2. Transmettre le vrai `courseId` à `CodeRunnerPanel` et `ExampleWorkbench` depuis
   les écrans appelants, notamment `lesson_screen.dart` et les lecteurs d’exemples.
   Le paramètre est optionnel pour préserver les appels existants. `SQLite` est
   directement reconnu ; `SQL` ne sélectionne SQLite qu’avec `courseId: 'sqlite'`.
   Un cours PostgreSQL conserve ses instructions externes. Le cours actuellement
   sélectionné par l’utilisateur n’est pas un substitut fiable au cours du document.
3. Construire la version intégrée et exécuter le smoke existant
   `test/code_runner_platform_smoke.dart` sur Android pour vérifier les quatre
   moteurs, l’arrêt et la relance avec les assets de l’APK. Attendre
   `CODE_RUNNER_PLATFORM_SMOKE_PASS` dans les journaux.
4. Vérifier aussi le déploiement Web avec les assets produits, sans mode fixture.
   Le test Chromium ci-dessus couvre le moteur embarqué et son hôte JavaScript,
   mais ne remplace pas un test du transport Dart compilé dans la livraison.

`node app/test/code_runner_flutter_web_smoke.mjs` a été relancé sur le bundle
autonome existant : **échec avant navigateur**, `Missing runtime asset in the real
Flutter bundle: pyodide.js`. Ce résultat confirme qu’un nouveau build est requis ;
il laisse le transport Dart courant à vérifier. Le script ne possède pas de route
de repli vers les assets sources. Il refuse explicitement `--runtime-fixture` et vérifie
les 17 fichiers nécessaires et leurs SHA-256 dans
`app/build/code_runner_web_smoke/assets/assets/runtime` avant de lancer le
navigateur. Ce smoke attend la cible Flutter autonome existante
`test/code_runner_platform_smoke.dart`.

Commandes Web à lancer séquentiellement depuis `app/`, après stabilisation :

```powershell
& 'D:\tools\flutter\bin\flutter.bat' --no-version-check build web --no-pub --target=test/code_runner_platform_smoke.dart --output=build/code_runner_web_smoke --no-web-resources-cdn
node test/code_runner_flutter_web_smoke.mjs
```

Le résultat attendu est `CODE_RUNNER_PLATFORM_SMOKE_PASS`, suivi de la confirmation
du transport Web réel avec quatre moteurs, arrêt et relance, sans requête externe.

Commande Android depuis `app/`, après choix de l’appareil avec `flutter devices` :

```powershell
& 'D:\tools\flutter\bin\flutter.bat' --no-version-check run --no-pub --target=test/code_runner_platform_smoke.dart -d ZY22JR5PLH
```

Attendre `CODE_RUNNER_PLATFORM_SMOKE_PASS` dans les journaux de cette exécution.
Le smoke vérifie le véritable canal natif et les moteurs de l’APK installé.

Le contrôle des assets produits, sans compilation ni installation :

```powershell
python tools/verify_runtime_bundle.py app/build/web
python tools/verify_runtime_bundle.py app/build/code_runner_web_smoke
python tools/verify_runtime_bundle.py app/build/app/outputs/flutter-apk/app-release.apk
```

L’autosauvegarde ne peut pas garantir une écriture si le système tue brutalement
le processus avant le délai ou pendant l’écriture. Les Workers n’ont pas de quota
mémoire fin ; une allocation excessive peut arrêter le navigateur ou la WebView.

## Validation Android intégrée

La campagne `tools/verify_editors_device.ps1 -Runtime`, dans `evidence/delivery-0.9/android-runtime-r2`, a terminé avec `status: passed`. Les six scénarios ont réellement exercé le canal Android et les assets du paquet séparé `dev.coderebuild.code_libre.editor_audit` : Python, JavaScript, TypeScript, SQLite, erreur Python suivie d’une nouvelle exécution, arrêt d’une boucle JavaScript suivi d’une relance.

Le rapport `device-editor-results.json` conserve les sorties Unicode et les résultats des six cas. La requête SQLite insère un jeu puis le relit : le résultat comprend normalement « 1 ligne(s) modifiée(s) », puis l’en-tête et « échecs ». La première attente du banc omettait le message d’insertion ; elle a été corrigée sans modifier le moteur ni son résultat.

Le pilote Flutter récupère les résultats malgré l’avertissement relatif au plugin natif `integration_test` de ce paquet construit directement par Gradle. Il s’agit de tests via `flutter drive`, pas d’une campagne d’instrumentation Android. Les empreintes de l’application utilisateur avant et après sont identiques : `7980152c00ebb299eaf97186132570879e90073bae2009a0357e0909aa42f52c`. Les données de cette application ne servent pas au stockage des essais.
