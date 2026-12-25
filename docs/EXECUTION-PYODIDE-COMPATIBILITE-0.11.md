# Compatibilité des exemples avec Pyodide embarqué — 0.11

`ExampleEnvironment` distingue l'analyse syntaxique d'une exécution possible dans
le moteur embarqué. Un exemple qui exige un processus, un thread réel ou un
service système absent reçoit `allowsLocalExecution: false`,
`executionLanguage: null` et une destination CPython sur ordinateur. Le texte du
programme reste inchangé.

## Moteur et contrats examinés

Le moteur embarqué est Pyodide **0.27.7**, avec CPython **3.12.7**. Les fichiers
`app/assets/runtime/code_runner_android.js` et `code_runner_worker.js` montrent
que seuls les octets des assets locaux sont transmis au Worker. Le Worker
précharge `sqlite3` ; il ne charge pas automatiquement les autres paquets cités
dans `pyodide-lock.json`. Le réseau, les Workers supplémentaires et les accès au
stockage de l'application sont désactivés. Les fichiers Python restent dans un
système virtuel jetable.

Le [contrat officiel de la version 0.27.7](https://pyodide.org/en/0.27.7/usage/wasm-constraints.html)
précise notamment que les processus, les threads et les sockets ne fournissent
pas les services d'un système hôte, et que `ssl` et `lzma` sont optionnels. La
liste des modules retirés comprend `resource`, `fcntl`, `pty` et `tty` ou leurs
dépendances. La simple présence d'un fichier Python dans l'archive standard ne
garantit pas le fonctionnement de ses opérations.

Les copies exactes de huit sources de `python_stdlib.zip`, dont
`concurrent/futures`, `subprocess`, `asyncio/subprocess` et `pyodide/webloop.py`,
sont conservées dans les preuves avec leurs empreintes. La documentation
officielle a été consultée avec l'outil web ; une tentative de récupération par
`urllib` a reçu HTTP 403 et aucune copie téléchargée par cette tentative n'est
revendiquée.

## Finalisation ciblée du classificateur

La classification existante des imports `multiprocessing`, `subprocess`,
`socket`, `threading` et des pools `ThreadPoolExecutor` / `ProcessPoolExecutor`
est conservée. Cette correction ajoute :

- le suivi des noms importés et de leurs alias pour les appels système `os`
  (`fork`, `spawn`, `posix_spawn`, `exec`, `system`, `popen` et variantes) ;
- les créations de sous-processus `asyncio.create_subprocess_exec` et
  `asyncio.create_subprocess_shell`, y compris les imports aliasés ;
- les imports parenthésés sur plusieurs lignes et l'import étoilé de
  `concurrent.futures`, qui expose aussi les pools ;
- la destination externe pour `urllib.request`, `http.client` et `http.server`,
  tout en gardant `urllib.parse` et `http.HTTPStatus` locaux ;
- une destination CPython explicite dans le message des modules non embarqués.

Les règles des autres langages ne sont pas modifiées. Les commentaires et les
chaînes de caractères restent masqués avant l'examen des imports et appels.
Les fichiers virtuels, `math`, `hashlib.sha256`, `decimal`, `sqlite3` et un
`concurrent.futures.Future` sans pool gardent leur exécution locale.

Une particularité vérifiée interdit de traiter tout `asyncio` comme incompatible :
`pyodide/webloop.py`, lignes 387–401, implémente `run_in_executor` en appelant la
fonction **sur le thread courant**. `asyncio.to_thread` peut donc produire son
résultat dans ce moteur, sans créer un thread. Ces appels restent locaux. Ils ne
prouvent ni le parallélisme ni le comportement d'un pool CPython réel. Les appels
qui créent effectivement des pools gardent une destination externe.

## Mesures conservées

Toutes les preuves sont dans
`evidence/course-completion-0.11/pyodide-compatibility/`. Aucun Flutter, Gradle,
`pub get`, installateur ou moteur Python hôte ne sert à prétendre qu'un exemple
s'exécute dans Pyodide.

Le banc Dart utilise la VM directement et les véritables paquets locaux
`test_api` et `matcher`. Il conserve les corps exacts des tests ; seule la ligne
d'import `flutter_test` est remplacée par leurs deux imports de tests sans
Flutter. Le classificateur et le catalogue sont importés depuis les sources
courantes, sans simulation de leur comportement.

- État initial : **8 tests existants réussis**, code `0`.
- Reproduction avant patch : **13 tests, 4 échecs**, code `1`. Ce passage inclut
  une hypothèse initiale sur `to_thread`, corrigée après l'examen du vrai moteur.
- Après correction et ajustement de ce contrat : **13 tests réussis**, code `0`.
- Probes du Worker réel : **16 contrats réussis**, sans requête externe ni erreur
  de page. Les refus observés incluent `can't start new thread`, l'absence de
  `_multiprocessing`, `emscripten does not support processes`, `NotImplementedError`
  pour les sous-processus asyncio et l'absence de `ssl` / `resource`.

Le premier passage exploratoire du Worker a trois attentes démenties par le
moteur, conservées dans `runtime-report.json` : `os.system` retourne un statut
non nul sans lever d'exception, `to_thread` fonctionne sur le thread courant et
la création d'une socket sans connexion peut réussir. Le passage confirmé
contrôle le statut de `os.system`, l'identité du thread et l'échec d'une vraie
connexion. Ses résultats sont dans `runtime-confirmed-report.json`.

Commandes du banc, depuis la racine :

```powershell
python -B -X utf8 evidence/course-completion-0.11/pyodide-compatibility/run_checks.py baseline
python -B -X utf8 evidence/course-completion-0.11/pyodide-compatibility/run_checks.py red
python -B -X utf8 evidence/course-completion-0.11/pyodide-compatibility/run_checks.py runtime-confirmed
python -B -X utf8 evidence/course-completion-0.11/pyodide-compatibility/run_checks.py green
python -B -X utf8 evidence/course-completion-0.11/pyodide-compatibility/run_checks.py checks
```

Les dossiers de chaque phase sont neufs et ne sont pas écrasés. Les rapports
conservent commandes exactes, codes de retour, sorties brutes et empreintes.

Le contrôle Dart direct de format confirme `Formatted 2 files (0 changed)` ;
l'analyse des deux fichiers termine par `No issues found!`. Le formatage initial
a utilisé `dart format` sur ces seuls fichiers. Le contrôle reproductible est :

```powershell
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' format --output=none --set-exit-if-changed app/lib/data/example_environment.dart app/test/example_environment_test.dart
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' analyze app/lib/data/example_environment.dart app/test/example_environment_test.dart
```

Le smoke test existant du moteur, exécuté sans modification, termine avec le
code `0` et la sortie `PASS: 27 real runtime cases; vendored SHA-256 verified;
no external requests.` Il couvre JavaScript, TypeScript, Python et SQLite, les
erreurs réelles, les délais, les limites de sortie et l'isolation :

```powershell
node app/test/code_runner_runtime_smoke.mjs
```

Les deux fichiers finalisés sont restés identiques pendant le banc Dart vert,
l'analyse, le contrôle de format et les 27 cas runtime. Le segment des règles
JS/TS/SQLite et les constantes ont aussi été comparés à la copie initiale et
restent identiques. `summary.json` et `artifact-manifest.json` regroupent les
résultats et les empreintes des preuves.

Les empreintes des fichiers finalisés sont :

| Fichier | SHA-256 |
| --- | --- |
| `app/lib/data/example_environment.dart` | `1b01b5b7733b9d0e1ce1a49d7e77d30c0582513951ca0090cd4e53b2f36e40e7` |
| `app/test/example_environment_test.dart` | `9b30a43a325ab6d6535fa9cf16666493a49075f6db39174f8c95d8e4ff1ef247` |

## Limites

Le classificateur reste statique : il ne résout pas les imports calculés par
`__import__`, `importlib`, `getattr`, les réaffectations arbitraires ni tous les
flux d'un programme Python. Une autorisation locale indique la disponibilité du
moteur pour cet exemple, pas sa correction syntaxique, l'existence de ses données
ou sa réussite pédagogique. Les probes du Worker utilisent Chromium avec les
assets Android réels ; elles ne constituent pas un essai sur appareil Android.
