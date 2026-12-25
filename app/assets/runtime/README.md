# Moteurs locaux de Code Libre

Les fichiers de ce dossier sont embarqués dans l’application. Aucun programme de
l’apprenant n’est transmis à un serveur, et aucun CDN n’est consulté à l’exécution.
Sur le Web, les assets sont des fichiers du déploiement Flutter, chargés depuis
l’origine de l’application. Leur disponibilité hors connexion dépend donc du
cache de ce déploiement. Sur Android, tous les fichiers proviennent de l’APK.

## Intégration

Ajouter une seule entrée aux assets Flutter :

```yaml
flutter:
  assets:
    - assets/runtime/
```

Le panneau ne charge aucun asset et ne crée aucune WebView à sa construction :

```dart
import 'package:code_libre/ui/code_runner_panel.dart';

CodeRunnerPanel(
  controller: editor,
  language: workspaceLanguage,
  enabled: !busy,
  onResult: (result) { /* stdout, stderr, error, status réels */ }, // optionnel
)
```

API sans interface : `createCodeRunner()` dans `lib/platform/code_runner.dart` ;
`supports(language)` renvoie `CodeRunnerCapability` ; `run(source, language,
timeout: ..., onPhase: ...)` renvoie `Future<CodeRunResult>` avec `status`,
`stdout`, `stderr`, `error`. `cancel()` et `dispose()` détruisent l’exécution.
La durée demandée est bornée de 100 ms à 30 s, 5 s par défaut. Le démarrage du
moteur a sa propre limite de 45 s. Chaque exécution utilise un nouvel environnement.
Cette API n’évalue pas la réussite pédagogique d’un exercice.
Le callback optionnel `CodeRunnerPanel.onResult` expose aussi ce résultat (y
compris l’arrêt manuel). Un résultat obsolète après édition, changement de langue
ou fermeture n’est pas transmis comme résultat du programme courant.

`MainActivity.kt` enregistre le canal `dev.coderebuild.code_libre/code_runner`.
Pas de nouveau package Flutter, de permission INTERNET, de serveur HTTP Android
ou de changement à l’aperçu HTML inerte.

## Support et limites affichées

| Langage | Moteur réel | Limites |
| --- | --- | --- |
| Python | CPython 3.12.7 / Pyodide 0.27.7 en WebAssembly | Modules standard embarqués compatibles WebAssembly et sqlite3 ; certains modules natifs tels que ssl ne sont pas inclus. Pas d’input interactif, de pip, de paquets externes ou de réseau. Fichiers uniquement dans le système virtuel jetable, jamais dans les documents de l’app. |
| JavaScript | Moteur du navigateur / Android System WebView | Console, langage moderne, promesses et minuteries. Pas de DOM, Node.js, npm, stockage de l’app ou réseau. |
| TypeScript | Compilateur Microsoft TypeScript 6.0.3 puis moteur JavaScript | `transpileModule`, diagnostics syntaxiques ; pas de contrôle sémantique complet des types, de npm ou de résolution de modules externes. |
| SQLite | Extension SQLite réelle de CPython/Pyodide | Base `:memory:` neuve ; plusieurs instructions, transactions, triggers et SELECT ; 200 lignes affichées par requête. |

PHP, Java, C, C++, React, SQL générique et les autres langages ne sont pas
annoncés comme exécutables. Ils exposent une capacité `supported: false` et un
bouton de copie vers un outil adapté. HTML/CSS continuent d’utiliser leur aperçu
inerte dans l’écran appelant. Les plateformes natives autres qu’Android ne sont
pas prises en charge.

La sortie totale est limitée à 32 768 caractères et le programme à 131 072
caractères. Le temps est borné par le parent du Worker, y compris pour une boucle
infinie. Il n’y a pas de quota mémoire fin : un programme allouant trop de mémoire
peut entraîner l’arrêt du moteur navigateur/WebView. Le premier démarrage de
CPython peut être lent sur un appareil peu puissant. WebAssembly et les Workers
doivent être disponibles dans Android System WebView ; une erreur réelle et
l’arrêt manuel restent possibles si le moteur installé est trop ancien.

## Isolation

Le parent de confiance charge uniquement les assets connus puis transmet leurs
octets au bac à sable, avant de transmettre le programme comme donnée. L’iframe
a `sandbox="allow-scripts"` sans `allow-same-origin` : son origine et celle de son
Worker sont opaques. La CSP du bac à sable interdit connexions réseau, scripts
distants, formulaires et sous-documents ; les contrôles JavaScript sont une
défense supplémentaire. Le Worker n’a ni DOM ni pont vers Flutter/Android.

Android utilise une WebView invisible distincte de l’aperçu. Les seuls chargements
autorisés sont une liste fermée d’assets, interceptés par `WebViewClient` à
`https://code-libre-runtime.invalid/`. Ce nom n’est jamais résolu : tous les autres
chargements reçoivent 403, les chargements réseau sont bloqués, les accès fichier
et contenu et le stockage DOM sont désactivés. Aucune `JavascriptInterface`
n’est installée. Le contrôleur Kotlin ne lit que les événements du parent de
confiance avec `evaluateJavascript` ; le programme ne peut pas lui envoyer de
commandes plateforme.

La page appelante Web doit autoriser les iframes `srcdoc` et l’exécution du
contrôleur local. Une politique CSP du déploiement plus stricte que celle requise
par Pyodide (`wasm-unsafe-eval`, Worker `blob:`) peut empêcher le démarrage ; le
programme n’est jamais exécuté dans le document principal comme solution de repli.

## Provenance

`vendor-manifest.json` contient les versions, URLs d’acquisition, tailles et SHA-256.
Les fichiers tiers sont conservés avec leurs licences et notices. SQLite est
distribué dans l’extension `sqlite3` de Pyodide ; SQLite est dans le domaine public
(https://www.sqlite.org/copyright.html). La bibliothèque standard CPython conserve
sa licence dans `CPYTHON-LICENSE`. Les sources locales `code_runner_*` ne sont pas
des interpréteurs de remplacement.

Pour réacquérir les mêmes distributions (Node >= 20, accès réseau de développement) :

```powershell
node app/assets/runtime/acquire_runtime.mjs
```

## Vérifications ciblées

Depuis la racine :

```powershell
node app/test/code_runner_runtime_smoke.mjs
```

Ce test utilise le `playwright-core` déjà présent dans `tools/web_validation`,
vérifie les empreintes des distributions et exécute de vrais programmes :
Unicode, classes, standard library, syntaxe et exceptions, minuteries, promesse
rejetée, boucles infinies, limite de sortie, isolement entre exécutions, blocage
du réseau et du stockage, TypeScript et SQLite avec trigger.

Depuis `app/` :

```powershell
flutter test --no-pub test/code_runner_test.dart --reporter expanded
flutter build web --release --no-pub --no-web-resources-cdn --target=test/code_runner_platform_smoke.dart --output=build/code_runner_web_smoke
node test/code_runner_flutter_web_smoke.mjs
```

Le banc Web exige désormais les assets du bundle produit et vérifie leurs
empreintes avant de démarrer. L’ancien paramètre `--runtime-fixture` est refusé :
une ressource disponible seulement dans les sources ne valide pas une livraison.
`python tools/verify_runtime_bundle.py app/build/web` vérifie aussi le paquet Web ;
le même outil accepte un APK Android. Les résultats de la campagne intégrée sont
consignés dans `docs/LIVRAISON-0.9.md` à la racine du projet.

Les tests du panneau utilisent un canal natif simulé et vérifient uniquement le
transport et l’interface, pas la justesse des moteurs. Les tests Chromium et le
smoke Flutter Web exécutent réellement les moteurs. Le ciblage Android équivalent
est `flutter run --target=test/code_runner_platform_smoke.dart -d <appareil>` :
attendre `CODE_RUNNER_PLATFORM_SMOKE_PASS` dans les journaux. La compilation Kotlin
se vérifie avec `:app:compileDebugKotlin -Ptarget-platform=android-arm64
-Ptarget=test/code_runner_platform_smoke.dart`. Une compilation réussie seule ne
constitue pas une preuve d’exécution sur Android ; il faut aussi ce smoke sur
l’appareil, particulièrement pour vérifier la version de WebView installée.
Depuis la racine, `tools/verify_editors_device.ps1 -Runtime` construit et teste
les quatre moteurs, l’erreur Python, l’arrêt et la reprise dans le paquet séparé
`.editor_audit`, en vérifiant que l’APK de l’apprenant est conservé.
