# QA de l’intégration parallèle 0.10

Contrôle du 6 décembre 2026. Périmètre : contrat des livraisons IMPORT/LEÇONS/PROJETS, coordinateur, navigation, lecteur de projets, références et identités de sauvegarde. Écriture limitée à ce rapport et à `tools/manuals/test_parallel_delivery_contract.py`. Aucun Flutter, Gradle, `pub get`, build, installation, commit ou sous-agent lancé.

Les sources communes évoluent pendant cette revue. Les défauts déjà pris en charge par le parent sont séparés des problèmes restant à vérifier. Une lecture de code ou un test de sélection ne constitue pas une réalisation des projets.

## Complément autorisé : corrections des références QA-02/03

Après réception de l’audit, le parent a autorisé une modification limitée à `app/lib/data/foundation_references.dart`, `app/lib/ui/foundation_references_screen.dart` et au nouveau `app/test/foundation_external_references_test.dart`. Ces trois fichiers et ce rapport sont les seuls fichiers du dépôt écrits dans ce complément. Aucun script commun, index, asset, `FoundationTopic`, identifiant de lecture ou format de sauvegarde n’a été modifié par cette correction.

**QA-02 et QA-03 sont implémentés et vérifiés en Dart direct.** Le rendu et les tests applicatifs restent à exécuter dans la campagne Flutter unique du parent.

- `FoundationReferences.originalsFor` reconnaît une URL HTTPS seule ou placée après un libellé séparé par deux-points, tiret ou tiret long. Le libellé et l’URL restent séparés ; le navigateur reçoit uniquement l’URL validée par le contrat `isOriginalUrl` existant. Les locators ambigus, caractères de contrôle, URL avec identifiants, ports non approuvés, adresses locales et ports malformés ne donnent aucune action.
- La résolution locale compare exactement l’URL originale. Avec un fragment, seule cette ancre convient ; sans fragment, seuls les passages de la même page conviennent, avec les mêmes paramètres de version. Aucun rapprochement par sous-chaîne, titre voisin, langue ou version n’est introduit. Les limites de rattachement au cours sont conservées.
- Une table explicite de **42 anciens libellés distincts** désigne les URL vérifiées. Leurs passages Icarus, Solidity et Power BI ont été relus, y compris les corps des exemples et les contextes de DAX. Les versions et commits des sources restent dans les URL. Cette table traite les anciens libellés sans modifier les données pédagogiques.
- Les anciens renvois Docker CLI/concepts et OpenPLC sont des **liens externes**. Leurs pages officielles ont été consultées, avec contrôle des ancres. La référence `docker container run` n’est pas attribuée à la sélection Docker historique ; le renvoi OpenPLC reste distinct de la copie Arduino PLC IDE.
- L’écran préfère les boutons des passages locaux et propose, pour chaque référence non disponible localement, un bouton **« Consulter la source originale en ligne »** accompagné d’une URL sélectionnable. L’ouverture passe par `openOriginal` et `reportAction`. Une erreur de chargement locale laisse aussi l’original explicite accessible lorsqu’il est connu. Les locators inconnus restent sélectionnables sans fausse cible.

**Vérifications réellement exécutées :**

| Commande ou contrôle | Résultat |
| --- | --- |
| `dart analyze lib/data/foundation_references.dart lib/ui/foundation_references_screen.dart test/foundation_external_references_test.dart` depuis `app/` avec le SDK direct | **No issues found!**, code 0 |
| `dart format --output=none --set-exit-if-changed` sur les trois mêmes fichiers | **3 fichiers, 0 changement**, code 0 ; ajustements de format appliqués avec patch |
| `python -B -X utf8 'C:\Users\Eudes Johnson\AppData\Local\Temp\opencode\qa-foundation-references-0.10\check.py' D:\Coddy-Rebuild` | **302 contrôles Dart directs réussis**, code 0 ; chargement de fichiers en remplacement du bundle, code du résolveur et du validateur URL repris sans modification |
| Parcours des références présentes dans les fondations courantes | **106 occurrences d’URL explicites** reconnues ; **52 occurrences héritées** traitées, dont **33 locales exactes** et **19 externes** |
| Corps des correspondances locales de compatibilité | **27 passages distincts dans 5 parties**, SHA-256 et présence de texte/code hors titre vérifiés |
| Flutter, Gradle, `pub get`, compilation ou build | **Aucun lancement dans ce complément** |

Les 52 occurrences héritées comprennent le titre Icarus déjà exact, en plus des 51 occurrences défectueuses de l’audit initial. Les 19 occurrences externes sont les six renvois Docker concepts, onze renvois Docker CLI et deux renvois OpenPLC. L’empreinte du résolveur vérifié est `c4acc800709d74e033b6bcb20ea9038fe023772aa586fb767174f9a3e9d5b81a`.

Le banc et ses résultats sont conservés dans le dossier temporaire OpenCode approuvé : `qa-foundation-references-0.10/check.py`, `resolver.dart`, `fixtures.json` et `result.json`. Le contrôle direct couvre la logique Dart et les vrais corps documentaires ; il ne prétend pas charger un bundle Flutter ou rendre l’écran.

Le nouveau test `app/test/foundation_external_references_test.dart` prépare **cinq tests de logique et deux tests de widgets** pour le parent : URL avec libellé et version, entrées refusées, sélection exacte d’une page/ancre, compatibilité des anciens locators avec corps intègres, absence de faux rattachement Docker/OpenPLC, ouverture du bon URL via le canal natif avec texte sélectionnable et sauvegarde inchangée, puis ouverture du corps Power BI local sans bouton externe. Ces sept tests sont analysés mais **non exécutés sous Flutter** pendant cette mission.

## Résultats confirmés sur les ancres et les sauvegardes

- **181 IDs exacts distincts** des trois fichiers `foundations_*.dart` existent dans leurs manuels. Le contrôle a suivi ces références dans **28 manuels et 78 parties**, vérifié leurs SHA-256 et trouvé un corps non vide autre qu’un titre pour chaque ID. Aucun ID exact absent ni partie altérée observé.
- `docker-manual-1f88d7b2bda7961dc235`, cité par les nouveaux exercices appliqués, existe dans `docker-manual.json` : titre **Remove volumes**, partie `assets/manuals/parts/docker-manual-80ae393c36fb1739394d.json`. Son URL reste celle du commit `183a94a67c3f632ac8c7ab28efbcd03cccd68c55`. Le début du corps correspond exactement à l’extrait conservé dans `evidence/parallel-0.10/applied/new-references.json`. L’hypothèse d’une disparition de cette ancre est donc écartée sur l’état contrôlé.
- Les notes de projet restent adressées par `manual-project:<courseId>:<projectId>` (`app/lib/ui/manuals_screen.dart`, construction de `ManualNotesScreen`). Corriger `scope` ou le rattachement documentaire en conservant ces deux IDs préserve cette adresse.
- `ProgressData.decode/encode` conserve les cartes de brouillons, notes et lectures ; `ManualDocument.readKey` utilise les `readingSnapshots` lorsqu’ils existent. Les tests de compatibilité ajoutés par les trois agents couvrent déjà les nouvelles leçons, XP et anciens brouillons. Cette QA n’ajoute pas un deuxième jeu des mêmes tests de progression.

## Constats initiaux et corrections minimales

Les lignes ci-dessous conservent les preuves de l’état initial. QA-02/03 sont corrigés par le complément décrit plus haut. Le parent a repris QA-01/05 et l’affichage des projets QA-04 ; leurs corrections et leurs vérifications sont distinguées de la campagne initiale en fin de rapport.

### QA-01 — P1 : la reconstruction des projets efface les preuves de consultation publiées

**Fichiers et cause :** `tools/manuals/integrate_parallel.py:253`, boucle de reconstruction de `course['projects']` puis affectation de `stage['projects']` à la ligne 268. Le projet est reconstruit depuis le manifeste et sa revue 0.10 ; les champs du projet précédemment publié dans l’étape ne sont pas fusionnés. `refresh_navigation.py:31` préserve déjà ces champs avec `old_projects`, mais cette protection ne s’applique pas au coordinateur.

**Preuve :** l’index de départ porte des métadonnées de consultation sur **37 projets** : `accessStatus`, `accessedAt`, `observedTitle`, `sha256`, `error`. Pour reproduire sans réseau, le nouveau test marque `python:sqlite-movies` comme `accessStatus: unavailable` avec un reçu, intègre les vrais imports dans une copie temporaire, puis vérifie la conservation des cinq champs.

**Impact visible :** `ManualProjectScreen` affiche un avertissement uniquement lorsque `project['accessStatus'] == 'unavailable'` (`app/lib/ui/manuals_screen.dart:1193`). Perdre le champ retire l’avertissement sans nouvelle consultation du lien.

**Correction minimale :** récupérer les projets publiés par paire cours/ID, fusionner leurs métadonnées avant d’appliquer les champs structurels du manifeste, et invalider explicitement un reçu seulement si son URL de consultation change. L’ajout d’un `scope` local ne change pas à lui seul l’URL publique consultée.

### QA-05 — P1 : les portées de dossier restent vides dans le vrai lecteur Dart

**Fichiers et cause :** `app/lib/data/manuals.dart:133`, `:143` et `:155` retirent un fragment avec `Uri.replace(fragment: '').toString()`. Dart conserve alors un fragment vide explicite sous forme de `#` terminal. Le contrôle `prefix.endsWith('/')` à la ligne 157 devient faux, de même que `page.endsWith('index.html')` à la ligne 151. Les portées de dossier ne sélectionnent donc aucune page enfant.

**Reproduction réelle, SDK Dart direct :**

```text
https://example.org/docs/tutorial/ => https://example.org/docs/tutorial/# ; folder=false
https://example.org/docs/tutorial/index.html => https://example.org/docs/tutorial/index.html# ; index=false
```

Le nouveau test appelle la méthode applicative exacte sur les projets intégrés et leurs vraies sections. Résultat : **Docker `workshop` = zéro passage ; Roblox `first-experience` = zéro passage**, malgré les nouvelles portées correctes du coordinateur. Java, Solidity, ASP.NET, Arduino, Power BI et PLC sélectionnent leurs passages : leurs portées sont des pages ou des fragments exacts.

**Impact :** les deux écrans continuent d’annoncer que leur texte reste à intégrer, alors que les chapitres sont présents. Le miroir `local_sections()` de `test_project_extension.py:75` emploie `urldefrag`, dont la normalisation diffère de celle du code Dart ; ses résultats positifs ne protégeaient pas cette régression.

**Correction minimale :** utiliser `Uri.removeFragment().toString()` de façon cohérente pour la cible et les candidats. Relancer le test de sélection Dart sur Docker et Roblox ; ne pas contourner le problème en élargissant ou réécrivant leurs assets.

### QA-02 — P2 : les nouveaux manuels ne résolvent pas les anciens libellés des premiers pas

**Fichiers :** `app/lib/data/foundation_references.dart:55`, recherche par ID exact ou égalité stricte du titre ; `app/lib/ui/foundation_references_screen.dart:154`, affichage par `Text(widget.locator)` quand la résolution est vide.

**Preuve :** après lecture des nouveaux assets, **51 occurrences préfixées** des fondations ne correspondent à aucun titre de leur manuel désigné :

| Manuel | Occurrences sans titre exact | Exemple |
| --- | ---: | --- |
| `iverilog-manual` | 11 | `Getting Started With Icarus Verilog — Hello, World` |
| `solidity-manual` | 11 | `Types — Function Types, state mutability` |
| `powerbi-start` | 5 | `Bien démarrer avec Power BI Desktop / Installer Power BI Desktop` |
| `powerbi-manual` | 5 | `Découvrir les principes fondamentaux de DAX dans Power BI Desktop / Contexte de filtre` |
| `docker-start` | 6 | `What is a container? / What an image is` |
| `docker-manual` | 11 | `docker container run / Description` |
| `plc-manual` | 2 | `Autonomy Edge Documentation / OpenPLC Editor` |

Exemples dans `app/lib/data/foundations_applied.dart:1216`, `:1350`, `:2461`, `:3965` ; libellés Verilog/Solidity dans `foundations_languages.dart`. Les manuels Power BI importés sont anglais, Docker est une sélection historique différente de la référence CLI, et PLC est le guide Arduino distinct d’OpenPLC. Ces libellés hérités étaient déjà approximatifs ; leur présence n’est pas une preuve de disparition d’un ID exact en 0.10.

Un second banc Dart direct a exécuté le code actuel de `FoundationReferences.resolve` avec les métadonnées réellement attachées et un chargement de fichiers local : ID Docker exact → **1** résultat ; ancien titre Power BI → **0** ; ancien titre Docker → **0**. Les types de chargement ont été réduits pour ce banc ; aucun bundle ou rendu Flutter n’a été exécuté.

**Impact :** l’entrée « Retrouver un passage » reste un texte sans ouverture pour ces références malgré les nouveaux manuels disponibles. Certains passages invoqués, notamment la référence complète de `docker container run`, sont réellement hors sélection : un alias de titre ne doit pas prétendre les avoir importés.

**Correction minimale :** associer aux anciens libellés des IDs ou URL exacts relus, via une table de compatibilité séparée si les fichiers pédagogiques restent réservés à leurs agents. Pour les contenus absents, garder la lacune explicite et rendre leur URL officielle accessible. Ne pas fabriquer une correspondance approximative de titre.

### QA-03 — P2 : les URL précises ajoutées en 0.10 restent du texte sans action

**Fichiers :** `app/lib/data/foundation_references.dart:27` à `:67` ne résout que PDF, ID et titre de section. `app/lib/ui/foundation_references_screen.dart:154` à `:158` affiche une référence non résolue avec un simple `Text`.

**Reproduction :** ouvrir les repères de `power-bi-zero-moyenne-par-vente`. Ses références `Microsoft Learn: COUNTROWS — https://learn.microsoft.com/en-us/dax/countrows-function-dax` et `DIVIDE` (`app/lib/data/foundations_applied.dart:1410`) ne correspondent à aucun ID ou titre de section ; le seul rendu prévu est leur texte. Même cas pour les nouvelles URL Oracle/C++ et l’URL officielle Angular explicitement non importée.

**Impact :** l’apprenant dispose d’une URL exacte et consultée par l’agent, mais n’a ni bouton d’ouverture ni texte sélectionnable pour la réutiliser dans cet écran. Le rapport des applications déclare correctement cette limite ; elle reste un manque d’interface à intégrer.

Le banc Dart du résolveur confirme **0** résultat pour les locators COUNTROWS et Oracle Arrays, tandis que l’ID local Docker du même banc donne un résultat.

**Correction minimale :** reconnaître une URL HTTPS explicite sûre, y compris après le séparateur d’un libellé, et proposer une ouverture via le même `openOriginal` que les autres écrans. Conserver la distinction entre référence externe et passage local.

### QA-04 — P2 : les contraintes des projets proposés doivent parvenir à leur écran

**Fichiers :** `tools/manuals/course_projects_extension.json:96` contient les `projectReviews`; `app/lib/ui/manuals_screen.dart:1175` lit maintenant `review`, et la ligne 1205 affiche son `deliverable`. L’écran ne lit toujours ni les `requires` du projet, ni ses limitations, ni sa version dans l’état relu.

**Cas concrets :** `lua:interactive-factorial` utilise un livre Lua 5.0 dans un parcours Lua 5.4 ; `assembly:dos-hello-exe` demande DOS 16 bits dans un cours NASM Linux x86-64 ; `swift:landmarks-first-views` exige SwiftUI/macOS/Xcode ; `tailwindcss:workcation-v1` utilise Tailwind 1 face au parcours Tailwind 4. Les titres signalent certains de ces choix, mais les conditions nécessaires restent dans la revue séparée.

**Impact :** commencer par les premiers pas du cours, comme le demande l’écran, ne suffit pas à satisfaire ces prérequis. Les agents de recherche les ont documentés ; les perdre à la publication ou ne pas les afficher rend ces réalisations trompeuses pour un débutant.

**Correction minimale :** conserver les revues au niveau des projets publiés et afficher les prérequis et limitations utiles avant le bouton des consignes. Une consultation `not_run` ne doit pas devenir une réalisation vérifiée. Le champ `review` et le livrable sont maintenant transmis ; l’affichage des conditions de réalisation reste à compléter ou à recontrôler après les prochaines modifications du parent.

## Blocages initiaux pris en charge par le parent

Ces défauts ont été reproduits dans l’état initial puis signalés ; ils ne doivent pas être comptés comme encore ouverts sans repasser les tests sur le code final.

| Défaut initial | Preuve initiale | Correction annoncée/en cours |
| --- | --- | --- |
| Format imbriqué des projets refusé | `apply_sources(..., extension['sourceAdditions'])` lève `KeyError: 'id'` | Adaptateur `apply_project_extension` pour `{courseId, source:[id,title,url], projects}` |
| Six projets publiés sélectionnent zéro passage nouvellement importé | Java, Solidity, Docker, ASP.NET Core, Arduino, Roblox : résultat vide de la sélection actuelle malgré les assets | Portées précises sur les versions réellement importées, avec IDs de projets conservés ; rattachements Power BI/PLC adaptés |
| Premiers pas mélangés à la référence | Java : réflexion et MethodHandles dans `start`; Arduino : 1 630 sections de référence dans `foundations`; Solidity : internals dans `foundations` | Séquences de pages revues et correspondances explicites des étapes des imports |
| Identité PLC trompeuse | Source publiée intitulée OpenPLC, URL Autonomy Logic, mais copie Arduino PLC IDE sous le même ID | Mise à jour des titres/URL et métadonnées de provenance depuis l’import |

Trois autres projets anciens (`typescript:typed-dom`, `angular:first-app`, `flutter:first-app`) sélectionnaient aussi zéro passage dans les captures antérieures. Ils sont distincts des six nouveaux rattachements ci-dessus ; cette QA ne les transforme pas en projets locaux par une portée englobant arbitrairement tout un manuel.

## Tests ajoutés et reproduction

Le fichier `tools/manuals/test_parallel_delivery_contract.py` complète les tests unitaires existants par cinq contrats utilisant les vrais fichiers livrés :

1. Fusion de l’extension imbriquée dans une copie des 56 parcours, nouvelle fusion idempotente, conservation des IDs de projets, absence de doublons et empreintes des métadonnées de manuels inchangées.
2. Conservation d’un avertissement de projet indisponible et de son reçu après import documentaire.
3. Résolution de huit projets via la **méthode Dart `ManualDocument.forProject` réellement extraite du code applicatif**, sans réimplémentation Python de sa sélection. Contrôle des pages ciblées Java/Solidity/ASP.NET/Arduino/Power BI/PLC, du périmètre Roblox et des dix chapitres Docker.
4. Ordre de prérequis sémantiques sur les parcours générés réels : bases avant réflexion/MethodHandles Java, internals Solidity et référence Arduino à leur place, création du compte Roblox avant exercice de construction.
5. Conservation des files partielles Java/C++, des licences et du caractère externe des cinq sources dont aucun texte redistribuable n’a été importé.

Exécution depuis la racine, sans Flutter :

```powershell
$env:MANUALS_DART = 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe'
python -B -X utf8 -m unittest discover -s tools/manuals -p test_parallel_delivery_contract.py -v
```

Les copies temporaires sont placées sous le dossier OpenCode approuvé du profil Windows puis nettoyées. Le test Dart est sauté avec une raison explicite si le SDK n’est pas fourni. La campagne Flutter et les tests de progression déjà livrés restent sous le contrôle du parent.

**Résultat réel : 5 tests terminés en 179,998 secondes, code 1 ; 3 réussis et 2 en échec, avec 3 assertions en échec.**

| Contrat | Résultat observé |
| --- | --- |
| Fusion de l’extension réelle, conservation des adresses et seconde fusion idempotente | Réussi |
| Avertissement et reçu d’un projet indisponible | Échec QA-01 : les cinq champs de consultation ont disparu |
| Sélection par le vrai lecteur Dart des huit projets | Six passent ; Docker et Roblox échouent, QA-05 |
| Ordre des prérequis sur les parcours générés | Réussi sur les nouvelles règles du parent |
| Copies partielles, files restantes, licences et sources externes | Réussi |

La campagne a chargé les modifications du parent qui ajoutent l’adaptateur de projets, les portées, les groupes d’étapes et les nouvelles métadonnées. Elle valide donc ces corrections d’intégration et expose les deux défauts résiduels ci-dessus. Les contrôles directs des 181 ancres et de leurs corps sont également terminés ; aucun résultat Flutter n’est revendiqué.

**Recontrôle après corrections du parent :** le code relu conserve désormais les projets publiés par paire cours/ID avant de reconstruire le manifeste, utilise `removeFragment()` dans le lecteur et transmet le livrable, les prérequis et les conditions de réalisation à l’écran des projets.

Les **deux contrats précédemment en échec réussissent maintenant**, **2 tests en 90,008 secondes, code 0** : conservation du reçu et de l’avertissement de projet indisponible ; sélection de leurs passages par les huit projets, y compris Docker et Roblox. Commande réellement exécutée depuis la racine :

```powershell
$env:MANUALS_DART = 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe'
$env:PYTHONPATH = 'D:\Coddy-Rebuild\tools\manuals'
python -B -X utf8 -m unittest test_parallel_delivery_contract.ParallelDeliveryContractTest.test_an_unavailable_project_keeps_its_published_consultation_warning test_parallel_delivery_contract.ParallelDeliveryContractTest.test_existing_and_new_projects_open_the_corresponding_bundled_passages -v
```

Cette reprise n’appelle que Python et le SDK Dart dans une copie temporaire. L’affichage des conditions des projets a été relu dans le code ; aucun résultat de rendu Flutter n’est attribué à cette lecture.
