# Vérification externe des fondations — 0.10

Le banc durable est `tools/check_external_foundations.py`, avec ses régressions
dans `tools/test_external_foundations.py`. Il exporte maintenant le catalogue
actuel avec la VM Dart réelle avant de vérifier les exemples ; son fonctionnement
normal ne dépend plus d'un script ni d'un export placés dans le dossier temporaire.
La campagne des ajouts est conservée dans
`evidence/parallel-0.10/external-final/`. Les campagnes plus anciennes ci-dessous
gardent leurs preuves et leur périmètre d'origine.

## Reproduire depuis le dépôt

Depuis la racine, avec Python 3, la configuration de paquets Dart déjà présente
dans `app/.dart_tool/package_config.json` et les runtimes locaux :

```powershell
python -B -X utf8 -m unittest discover -s tools -p test_external_foundations.py -v
python -B -X utf8 tools/check_external_foundations.py --only-new --variants
$LASTEXITCODE
```

Le second appel crée un dossier neuf daté sous `external-final`. Il fige les
sources et leurs empreintes, puis appelle directement, depuis `app/` :

```powershell
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' `
  --packages=.dart_tool/package_config.json tool/export_foundations.dart <sortie.json>
```

C'est une exécution de la VM Dart, sans lancement Flutter, Gradle ou résolution
de dépendances. Le banc conserve la commande, sa version, stdout, stderr, le code
de sortie et le JSON exporté. Il refuse de certifier un export si ses sources
changent pendant l'opération. Chaque exemple sélectionné doit aussi correspondre
octet pour octet à l'exemple des sources Dart figées.

`--only-new` écarte les 89 identifiants antérieurs des neuf cours, conservés dans
le script lui-même ; il ne nécessite donc pas les preuves historiques ignorées
par Git. Il sélectionne les 21 ajouts connus et tout nouvel ID ultérieur, qui
reste incomplet sans contrat relu. Ce mode par ID **ne compare pas les octets des
anciens exemples**. Pour sélectionner aussi un ancien exemple modifié, fournir
explicitement un ancien export :

```powershell
python -B -X utf8 tools/check_external_foundations.py --only-new --variants `
  --baseline evidence/parallel-0.10/external/inputs/foundations.json
```

Sans `--only-new`, le banc demande tous les exemples des neuf cours. Pour un
sous-ensemble ou un outil absent du PATH :

```powershell
python -B -X utf8 tools/check_external_foundations.py --only-new --variants `
  --courses java kotlin ruby php `
  --tool 'dart=D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' `
  --tool 'java=C:\Program Files\Android\Android Studio\jbr\bin\java.exe' `
  --tool 'javac=C:\Program Files\Android\Android Studio\jbr\bin\javac.exe' `
  --tool 'kotlin=C:\Program Files\Android\Android Studio\plugins\Kotlin\kotlinc\bin\kotlinc.bat'
```

`--snapshot <export.json> --sources <dossier>` relance un export figé. `--output`
demande un dossier inexistant et empêche l'écrasement d'une preuve antérieure.
Les outils portables déjà présents sont recherchés dans les emplacements
documentés ; sur un autre poste, `--tool php=<chemin>` ou `--tool ruby=<chemin>`
permet de désigner l'exécutable existant. Aucun téléchargement ni changement de
PATH n'est effectué par le banc. Les codes gardent leur signification : `0`
pour le périmètre demandé effectivement vérifié, `1` pour un échec et `2` pour
une couverture incomplète. Un périmètre vide ne devient pas une réussite.

Les variantes restent séparées des exemples publiés : leurs remplacements
exacts et leur source dérivée sont enregistrés. Une ancre de remplacement
absente ou ambiguë échoue, afin de ne pas réexécuter silencieusement le programme
normal. Un refus volontaire exige un vrai code non nul et le diagnostic prévu ;
un outil absent ou un timeout ne peut pas en tenir lieu. Les cibles Java et
Kotlin sont explicites (`--release 21`, `-jvm-target 21`) et la version majeure
65 de leurs classes est relue avant toute exécution.

## Campagnes historiques sur le snapshot initial

La campagne historique exécute les exemples complets du snapshot
`evidence/recovery/foundations.json` avec des outils locaux réels. **La couverture
reste partielle : 43 programmes et deux formulaires disposent de preuves réelles.**
`evidence/parallel-0.10/external/campaign-summary.json` relie chaque preuve à la
campagne qui l'a produite et conserve les statuts des tentatives suivantes. Les
rapports `run-initial/report.json` et `run-final/report.json` ont tous deux un
statut `partial` et un code de sortie `2` ; aucun succès global n'est déclaré.
`evidence-integrity-final.json` contrôle la cohérence des sources, sorties et
empreintes retenues ; `artifact-manifest.json` inventorie les fichiers de preuve.

| Cours | Preuves d'exécution obtenues | État et limite |
| --- | ---: | --- |
| Java | 7 programmes | javac/java 25.0.3 ; cible de compilation Java 21 |
| C | 7 programmes | TinyCC 0.9.27, première campagne ; la sonde de la seconde campagne est bloquée par Windows |
| PHP | 12 programmes + 2 formulaires | PHP 8.5.13 ; CLI et 30 requêtes HTTP locales |
| Ruby | 9 programmes | Ruby 3.4.13 ; langage de base sans gems |
| Kotlin | 8 programmes | Kotlin/JVM 2.3.20 ; compilation et exécution des JAR |
| C++ | 0 sur 8 programmes | Clang NDK présent, mais `iostream` hôte introuvable |
| Go | 0 sur 7 programmes | Outil non trouvé |
| Rust | 0 sur 10 programmes | Outil non trouvé |
| Swift | 0 sur 8 programmes | Outil non trouvé |

La dernière campagne complète **du snapshot historique** contient 38 exemples vérifiés, 15 bloqués par une
chaîne de compilation ou par le système, 25 sans outil et 11 instructions de
terminal. Les sept preuves C proviennent de la première campagne ; elles ne sont
pas présentées comme des réussites de la dernière.

## Périmètre exact

Le snapshot figé dans `evidence/parallel-0.10/external/inputs/foundations.json`
contient 269 246 octets et possède le SHA-256 suivant :

```text
940ce4b618ff7ee2a938b63a90783a1c4c9d682aa2e1ce224fa80b56f8595bf3
```

Les neuf cours ciblés contiennent 89 leçons : Java, C, C++, PHP, Ruby, Go, Rust,
Kotlin et Swift. Onze exemples sont des commandes de terminal ou des instructions
d'installation ; ils sont recensés comme tels et ne constituent pas des programmes
exécutés. Les deux formulaires HTML PHP reçoivent un contrôle HTTP distinct.

Les fichiers Dart lus sont aussi conservés avant les modifications concurrentes :

| Source figée | SHA-256 |
| --- | --- |
| `foundations_languages.dart` | `beee8c000e472cf520b154d9109a2c1314ff0861c7fb77ba894c056b6ae2210e` |
| `foundations_frameworks.dart` | `55283af5b859e161c001b9e1f235c179a7e025d6209776f6d4c6617bcb04f000` |
| `course_foundations.dart` | `769602383f53726e0722bf70999e6d108b6587bb5b12d0a1b38634f9082319c9` |

`snapshot-manifest.json` relie chaque copie à son chemin d'origine.
Le vérificateur compare chaque exemple exporté à son exemple Dart figé avant de
l'exécuter. Une divergence, un exemple absent ou un contrat non relu empêche la
validation du périmètre demandé.

`source-drift.json` est une observation séparée des sources en cours d'édition.
Les nouvelles leçons, les consignes et les quiz ajoutés après la copie ne sont pas
couverts par les résultats d'exécution du snapshot. Les fichiers `app/lib` n'ont
pas été modifiés par cette mission.

À l'observation du 6 décembre 2026 à 21:43:36 UTC, les 89 exemples d'origine
étaient inchangés et 21 nouvelles leçons existaient dans les neuf cours : trois
Java, trois C++, deux PHP, deux Ruby, trois Go, trois Rust, deux Kotlin et trois
Swift. Les identifiants exacts figurent dans `source-drift.json`. Cette observation
ne fige pas les éditions ultérieures des autres agents.

## Méthode et statuts des preuves historiques

Les rapports de cette section ont été produits par les versions archivées sous
`evidence/parallel-0.10/external/verifier-source-*.py`, à partir des 89 étapes
figées. Ils ne certifient pas les ajouts. La procédure en tête de document utilise
le banc actuel, dont les contrats comprennent désormais les ajouts 0.10 ; fournir
seulement l'ancien export complet à ce nouveau banc laisse donc des contrats
absents et un résultat partiel. Les campagnes historiques ne sont pas réécrites
pour leur attribuer rétroactivement le nouveau périmètre.

Les codes de sortie sont :

| Code | Signification |
| --- | --- |
| `0` | Les programmes demandés ont été exécutés et leurs contrats contrôlés. Les instructions d'installation gardent un statut distinct. |
| `1` | Échec de compilation, d'exécution, de sortie attendue ou d'intégration HTTP. |
| `2` | Couverture partielle : outil absent, chaîne inutilisable, exemple non relu ou snapshot incompatible. |

Chaque programme est écrit à partir des octets UTF-8 exacts de son champ
`example`, sans ajout d'un `main`, correction, substitution ou réécriture.
Un dossier neuf par exemple évite de réutiliser un ancien exécutable après une
compilation en échec. Le rapport conserve arguments, dossier de travail, codes
de retour, limites de temps, stdout, stderr et empreintes des entrées et sorties.
Les contrats attendus sont écrits explicitement dans le vérificateur après
lecture des exemples et de leurs explications ; ils ne sont pas calculés depuis
la sortie observée. Seuls les retours Windows CRLF sont normalisés pour stdout.
Un stderr pendant l'exécution, même avec un code zéro, entraîne un échec.

Java est compilé avec `javac --release 21 -encoding UTF-8 -Xlint:all` puis lancé
par `java`, avec le JDK 25.0.3 présent. Kotlin utilise le compilateur JVM du
plugin Android Studio, `-include-runtime`, puis `java -jar`. Son `JAVA_HOME`
est défini uniquement dans les processus enfants. Ruby utilise `--disable-gems`
pour ces programmes qui ne chargent aucune gem. PHP est lancé avec `-n`, puis
contrôlé à la fois par lint, exécution CLI et serveur HTTP sur `127.0.0.1`.

## Outils et acquisitions

Java/Javac viennent de
`C:\Program Files\Android\Android Studio\jbr\bin`. Kotlin 2.3.20 est présent sous
`C:\Program Files\Android\Android Studio\plugins\Kotlin\kotlinc`.
PHP 8.5.13 était déjà extrait sous `Temp\opencode\php-runtime-09-m0fnt05r`.
`php-runtime-provenance.json` conserve l'empreinte de son archive existante ; PHP
n'a pas été téléchargé à nouveau.

TinyCC et Ruby ont été téléchargés en archives portables dans
`C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\external-foundations-toolchains`.
Aucun installateur global n'a été lancé et aucun PATH système n'a été modifié.

| Téléchargement | Taille | SHA-256 |
| --- | ---: | --- |
| [TinyCC 0.9.27 win64 ZIP](https://download.savannah.gnu.org/releases/tinycc/tcc-0.9.27-win64-bin.zip) | 489 586 octets | `34a721949a2583fdff725312da092fa0f5f1f284b702e6f811c6954714faabb2` |
| [RubyInstaller 3.4.13-1 x64 7z](https://github.com/oneclick/rubyinstaller2/releases/download/RubyInstaller-3.4.13-1/rubyinstaller-3.4.13-1-x64.7z) | 16 051 693 octets | `228d698c2311dee6207017634faac64a07b7208cdc7a6a50972c4b19d9153a42` |
| [7zr portable](https://www.7-zip.org/a/7zr.exe), 26.04 lors du téléchargement | 602 624 octets | `256feca8e274e5da655e2a284fabafd9f554365eb164862089dacd4e8276d282` |

Ces SHA-256 identifient les archives reçues ; ils ne constituent pas une
vérification indépendante de signature de l'éditeur. L'URL 7zr peut changer de
version. La campagne conserve aussi l'empreinte des exécutables utilisés.

Le ZIP TinyCC s'extrait sans installation avec `Expand-Archive`. Après deux
tentatives d'extraction Ruby infructueuses, l'extraction ciblée réussie est :

```powershell
& "$toolchainRoot\7zr.exe" x `
  "$toolchainRoot\rubyinstaller-3.4.13-1-x64.7z" `
  "-o$toolchainRoot\ruby-minimal" -y '-ir!*\bin\*'
```

`$toolchainRoot` désigne le dossier temporaire ci-dessus. Les journaux
`acquisition-ruby.json`, `acquisition-7zr.json` et
`acquisition-ruby-minimal.json` conservent aussi les échecs et la commande
réussie. Le périmètre Ruby couvre le langage de base sans installation de gems
ni de Devkit.

Le Clang du NDK Android existe réellement. Le test hôte échoue cependant avec
`'stdio.h' file not found` pour C et `'iostream' file not found` pour C++.
Les diagnostics sont dans `compiler-probe.json` et dans le rapport de campagne.
La seule présence de `clang++.exe` n'est donc pas assimilée à un environnement
C++ fonctionnel. Les chemins standards Visual Studio Build Tools, MinGW/MSYS2,
LLVM, Go, Rust et Swift ont été inspectés ; `tool-search.json` en conserve le
périmètre. Une absence rapportée signifie « non trouvé dans cette recherche »,
pas une preuve d'absence sur tous les disques.

Les sept programmes C ont réellement été compilés puis exécutés avec les sorties
attendues dans `run-initial`. Pendant `run-final`, le lancement du nouvel
exécutable de sonde C a renvoyé `WinError 4551` : « Une stratégie de contrôle
d'application a bloqué ce fichier ». Les sept exemples n'ont alors pas été
relancés ; ils portent `toolchain_blocked` dans ce rapport. Aucun contournement
de cette stratégie n'a été tenté. Le blocage est conservé dans
`run-final/report.json`, sous `tools.c.preflight.run`, à côté des réussites
antérieures référencées par `campaign-summary.json`.

## Contrôles PHP

Le serveur intégré reçoit les douze scripts PHP originaux, les deux pages de
formulaire et leurs deux destinataires. Les réponses HTTP originales sont
comparées intégralement. Les autres requêtes contrôlent notamment :

- GET avec surnom absent, texte vide, `0`, tableau `pseudo[]`, accents,
  guillemets, apostrophes et balisage HTML ;
- POST avec clé absente, espaces et tabulations, tableau `mission[]`,
  texte entouré d'espaces, `0`, accents et balisage ;
- requête sans donnée après d'autres requêtes, pour vérifier le comportement
  local de secours à chaque demande ;
- pages HTML servies à l'identique, correspondance `label/for`, `input/id`,
  `name`, `required`, méthode, destinataire, puis envoi HTTP au destinataire.

Ce sont des requêtes réseau locales réelles. Aucune injection manuelle de
`$_GET` ou `$_POST` n'est utilisée. Le test ne simule pas le rendu d'un navigateur
et ne certifie ni le clic sur le label ni le contrôle `required` du navigateur.
Le processus serveur est arrêté après le contrôle et son journal est conservé.
Chaque campagne PHP réussie contient 30 requêtes HTTP et 28 contrôles regroupés,
dont deux groupes pour les formulaires (page servie puis soumission).

## Contrôles du vérificateur et limites

Les 22 contrôles **de la version historique** de `tools/test_external_foundations.py` ont été exécutés avec
un code de sortie zéro ; `verifier-tests-final-v2.log` et
`verifier-tests-final-v2.json` en conservent la preuve. Ils vérifient le refus des
sorties incorrectes, des espaces supplémentaires, des stderr inattendus, des
codes non nuls, des délais dépassés, des outils absents, des exemples manquants
et des divergences de source. Trois contrôles utilisent réellement javac/java
pour provoquer une erreur de syntaxe, une exception et une sortie incorrecte ;
leurs résultats rejetés sont conservés dans `java-negative-controls-v2.json`.
Ces rejets volontaires ne sont pas comptés comme des exemples de cours réussis.

Un contrôle supplémentaire exécute réellement le premier programme PHP d'un
export volontairement incomplet. Il exige un rapport `partial`, onze exemples
manquants et un code `2`, sans lancer l'intégration HTTP. Il a révélé une erreur
`KeyError: sourceParity` dans la première version du vérificateur ; cette erreur
a été reproduite avec sa copie figée puis corrigée. Les preuves avant/après sont
`missing-php-regression-before.json`, `missing-php-regression-before.log` et
`php-incomplete-snapshot-control.json`.

La campagne complète avait déjà chargé la version de vérificateur identifiée
par `ed9b153058568e18d546204cc38b155696cae1ad44366e6db2387cd366dee3c7`.
Sa copie `verifier-source-check_external_foundations.py` est conservée. La seconde
version historique, `20a106ffc3f271267a60c46c5a404aea20c859d2095af256eb76134d63434ae0`,
ajoute ce garde-fou sur l'export incomplet et consigne explicitement le
`JAVA_HOME` des processus Kotlin. Les contrats et programmes exécutés restent
identiques ; la suite des 22 contrôles a été relancée après la correction. Les copies
`verifier-source-v2-*.py` conservent les sources historiques correspondantes.

Le premier contrôle de timeout utilisait une limite trop courte pour le
démarrage local de Python ; son échec est conservé dans
`verifier-tests-initial.log`. La limite a été ajustée à huit secondes et la
répétition complète des contrôles a réussi.

TinyCC prouve ici l'exécution des exemples C retenus ; il ne prouve ni la
présence de GCC ni une conformité générale au standard ISO C17. Les commandes
d'installation, Cargo, le formatage Go, les quiz, les défis modifiés et les
branches d'erreur non lancées ne reçoivent aucune certification. Aucun fragment
SwiftUI, Android, Unity ou framework dépendant d'un projet n'est présenté comme
un programme exécuté. La mission ne lance ni Flutter ni Gradle.
