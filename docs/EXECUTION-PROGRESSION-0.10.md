# Exécution externe de la progression — 0.10

Cette mission conserve ses preuves dans `evidence/progression-0.10/external/`.
Les résultats concernent exclusivement les octets des snapshots et les programmes
effectivement exécutés. Les 43 programmes de la campagne historique restent
documentés dans `VERIFICATION-LANGAGES-0.10.md` ; une preuve ancienne ne devient
pas une nouvelle exécution.

## Contrats et garde-fous

`tools/check_external_foundations.py` conserve les sorties attendues explicites.
Les 21 compléments initiaux ont été relus avec leurs explications avant leur
exécution. Les 89 anciens exemples sont identiques au snapshot historique lors du
premier export de cette mission. Une table SHA-256 lie désormais chaque contrat
aux octets exacts de son exemple, y compris les formulaires HTML et les commandes
identifiées comme instructions. Une modification du code exige une nouvelle
lecture ; la sortie d’un processus ne sert jamais à construire son résultat attendu.

Un fragment inconnu, même étiqueté HTML ou sans langage, garde un statut partiel.
Des instructions seules ne donnent pas un succès « programmes vérifiés ». Un outil
absent ou une chaîne inutilisable ne compte pas comme une exécution. Le code
Windows 4551 reste enregistré comme blocage de contrôle d’application ; aucun
contournement n’est tenté. Une compilation avec code zéro sans artefact attendu
est un échec. Les variantes d’apprentissage sont séparées des exemples publiés.

Les codes de sortie restent `0` pour le périmètre effectivement vérifié, `1` pour
un contrôle en échec et `2` pour une couverture partielle.

## Entrées et export

Le premier appel à l’export Dart a reçu un chemin relatif et a écrit son résultat
sous `app/evidence/`. Le code de retour Dart était zéro mais le vérificateur n’a
pas trouvé le fichier à l’emplacement attendu, donc a conservé un statut partiel.
Le seul fichier généré par cet essai a été déplacé vers
`inputs-early/inputs/foundations.misplaced.json`, sans modifier les données Dart.
Les répertoires créés par cet essai ont été retirés lorsqu’ils étaient vides.
Le vérificateur résout désormais son dossier de sortie avant l’appel à Dart.

Ce premier snapshot contient 110 étapes dans les neuf cours externes : 89 étapes
historiques inchangées et 21 ajouts. Sa comparaison aux copies Dart figées est
effectuée avant toute exécution. Le rapport de l’essai initial et les copies
correspondantes restent dans `inputs-early/inputs/`.

L’export suivant, dans `inputs-reviewed/inputs/`, a échoué avec le code Dart 254 :
trois interpolations non valides dans `foundations_applied.dart` pendant les
éditions concurrentes (`$?` Bash et `$score` R). Le diagnostic original est dans
`export-report.json`. La mission QA n’a pas modifié ce fichier applicatif.

## Reproduction

Depuis la racine du dépôt, sans Flutter, Gradle ou résolution de dépendances :

```powershell
python -B -X utf8 -m unittest discover -s tools -p test_external_foundations.py -v
python -B -X utf8 tools/check_external_foundations.py `
  --snapshot evidence/progression-0.10/external/inputs-early/inputs/foundations.misplaced.json `
  --sources evidence/progression-0.10/external/inputs-early/inputs `
  --output evidence/progression-0.10/external/run-priority-reproduction `
  --courses ruby php java kotlin --only-new `
  --baseline evidence/parallel-0.10/external/inputs/foundations.json --variants
```

Le dossier donné à `--output` doit être inexistant. Sans `--snapshot`, le
vérificateur exporte le catalogue courant par le vrai exécutable Dart et refuse
une modification de ses sources pendant cet export. `--tool NOM=CHEMIN` permet de
choisir un outil portable sans changer le PATH du système ou du profil.

## Acquisitions portables

`acquire-portable.py` télécharge uniquement des archives dans
`Temp/opencode/progression-foundations-toolchains`. Les métadonnées officielles,
URL publiques, tailles, empreintes publiées et calculées, étapes d’extraction et
éventuels échecs sont conservés dans les fichiers `tool-metadata-*` et
`acquisition-*.json`. Aucun installateur, rustup, Cargo, service, profil ou droit
système n’est modifié. Le script ne journalise pas les URL de proxy ni les URL
signées de redirection.

Les premières requêtes Go et GitHub ont reçu un échec TLS `SSLEOFError` ; les
requêtes suivantes aux métadonnées des mêmes éditeurs ont répondu. Ces deux
observations restent distinctes dans les journaux de récupération. Une archive
acquise et contrôlée par SHA-256 ne prouve pas que sa chaîne peut compiler et
exécuter les exemples : la campagne conserve une sonde distincte.

Les archives suivantes ont été reçues avec une empreinte identique à celle des
métadonnées de l’éditeur :

| Archive portable | Octets | SHA-256 publié et calculé |
| --- | ---: | --- |
| Go 1.27.4 Windows amd64 ZIP | 79 077 744 | `178ab98950ac69ab25069307dc6ade79f3816e414cce95b4da166a115cde1e7e` |
| LLVM-MinGW 20261202 UCRT x86_64 ZIP | 190 692 164 | `89853ceeae5863c9e69b13576d0da910b586aff5b250a3a4c2951cd71b497158` |
| rustc 1.100.1 Windows GNU x86_64 tar.xz | 104 204 148 | `d22d212fae56034ed225dc690816add8c5c66e79ef9b1bf2099487abec7a7e35` |
| rust-std 1.100.1 Windows GNU x86_64 tar.xz | 28 129 876 | `3a0f58898d137dd68c8cfc3533989914420d7f4135cde62fbefec2d9a83058d6` |
| rust-mingw 1.100.1 Windows GNU x86_64 tar.xz | 5 486 912 | `57952de9d26e918229a67875aac81729e18932592af6c21a2de1224594da63a6` |

L’extraction initiale Rust a rencontré le fichier de métadonnées `manifest.in`
commun aux composants. La reprise conserve cet échec, réutilise les archives
après nouveau contrôle SHA-256 et extrait uniquement les répertoires du sysroot.
Les fichiers déjà présents doivent correspondre exactement à leur archive.
Aucun script d’installation Rust n’a été exécuté.

La première sonde Go a dépassé 90 secondes sans diagnostic. La même sonde, avec
le même compilateur et une limite portée à 240 secondes, a compilé en 203,435
secondes puis produit `CODDY_COMPILER_READY`. Ce succès de sonde ne compte pas
comme un exemple de cours. Les deux tentatives sont conservées séparément.

C++ utilise les en-têtes et bibliothèques du paquet LLVM-MinGW, le standard C++20
et une liaison statique pour que l’exécutable isolé ne dépende pas des DLL du
dossier du compilateur. La première sonde `--version` a dépassé son délai après
avoir annoncé Clang 23.1.7 ; ce dépassement reste visible. La sonde compilée et
les programmes réellement exécutés fournissent la preuve d’usage de la chaîne.

## Programmes déjà mesurés

| Campagne achevée | Programmes de cours exécutés | Autres mesures | Statut du rapport |
| --- | ---: | --- | --- |
| `run-priority-early` | 8 | 1 page PHP ; 24 requêtes HTTP ; 22 variantes dont 5 rejets intentionnels | Code 0 |
| `run-go-cpp-early` | 11 C++ | Go : sonde à 90 s dépassée, aucun programme Go lancé | Partiel, code 2 |
| `run-rust-early` | 13 Rust | Aucune invocation de Cargo | Partiel, code 2 |
| `run-historical-php-compat` | 12 PHP déjà couverts par l’ancien snapshot | 2 formulaires, 3 instructions distinctes | Code 0 |

Les deux rapports natifs initiaux contiennent aussi des entrées
`missing_snapshot_example` pour des contrats ajoutés après le premier snapshot.
Ces entrées n’annulent pas les commandes réussies, mais empêchent un succès
global de ces rapports. Le vérificateur livré déduit maintenant le périmètre
requis des fichiers Dart figés ; de nouveaux contrats ne rendent plus un ancien
snapshot complet artificiellement incomplet. La reprise PHP historique contrôle
ce comportement sans supprimer les contrôles d’export incomplet.

La reprise d’exécution des nouveaux sujets utilise un mode explicite
`--literal-inputs` lorsque le catalogue Dart ne compile pas. Ce mode copie les
fichiers Dart et lit seulement leurs exemples littéraux ; il ne lance pas Dart
et ne prétend pas avoir exporté un catalogue compilable. Le rapport porte
`export.mode = literal_source_extraction`. Les contrats liés aux empreintes et
la comparaison à la source figée restent obligatoires avant les sous-processus.

`tools/check_progression_examples.py` traite séparément les ateliers de tests.
Pour Go, les deux fichiers nommés sont des segments dont la concaténation doit
reconstituer exactement l’exemple publié. Le programme vérifie les événements
JSON de `go test -json -count=1` et exige l’exécution unique de `TestPrix` ; un
package sans test ou un test ignoré est refusé. Pour Rust, il vérifie le programme,
la liste exacte des trois tests et leur résultat avec `rustc --test`. Un contrôle
intentionnel fausse une seule attente pour exiger un vrai échec d’assertion. Ces
mutations sont séparées des sources publiées.

## État des mesures

Les campagnes complémentaires sont en cours. Seuls les rapports achevés portant
un code de sortie, les commandes et leurs sorties originales peuvent établir un
résultat. Les totaux définitifs et la dérive du catalogue seront ajoutés après
lecture des rapports ; les étapes absentes d’un snapshot ne sont pas couvertes
par lui. Le premier passage complet des tests a 41 contrôles réussis et quatre
échecs liés à l’export Dart courant. Un passage ciblé ultérieur a réussi 45
contrôles sans exclusion silencieuse : les quatre contrôles d’export courant sont
nommés dans `verifier-tests-focused-v2/report.json` comme hors de ce passage.
