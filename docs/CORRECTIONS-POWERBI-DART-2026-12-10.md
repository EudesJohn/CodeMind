# Corrections Power BI et Dart — 10 décembre 2026

**Les corrections AUD-01/AUD-02/AUD-03 sont raccordées et la nouvelle phase `dart-target-scope` du vrai catalogue passe 640 contrôles sans échec.** Le texte Dart distingue maintenant la VM native de JavaScript, sur le même parseur inchangé. Les preuves natives, SQL et VM/JavaScript de la coordination sont reliées par SHA sans nouvelle exécution de ces programmes. Aucun essai Desktop/DAX n’a été effectué.

La réservation porte sur les modules Power BI 1/3/5/9 de [professional_data.dart](../app/lib/data/curricula/professional_data.dart), le module Dart 6 et sa consolidation de [professional_mobile.dart](../app/lib/data/curricula/professional_mobile.dart). La coordination l’a étendue explicitement aux deux lignes de transmission de `_reviewedDataModule` dans le premier fichier. Les sources avant toute correction sont conservées dans [before/manifest.json](../evidence/course-completion-20261210/data-mobile/before/manifest.json) ; le [snapshot avant raccord](../evidence/course-completion-20261210/data-mobile/final-forwarding/before-manifest.json) conserve aussi le rapport précédent. Aucun catalogue, registre, asset ou fichier système n’a été édité en production. Aucun formatage global, Flutter, pub, Gradle, npm, installation ou autre agent n’a été lancé.

## Contenu corrigé

| Audit | Modification dans les blocs réservés | Vérification et portée |
| --- | --- | --- |
| AUD-01 | Le module 1 annonce la préparation de DimDate au module 3. Celui-ci explique **Nouvelle table**, fournit `DimDate = CALENDAR(DATE(2026,1,1), DATE(2026,12,31))`, les bornes incluses, les 365 jours, le type Date, les contrôles et le marquage pour `TOTALYTD` classique, puis les quatre relations. Le module 5 réutilise cette table et saisit séparément ses mesures. | Les objets de contenu et la section de relations sont chargés par le catalogue réel. La création de table, les filtres 25/5 et le cumul 25/30 restent des **attendus Desktop non exécutés**. |
| AUD-02 | Le motif `{'version': int version, 'centimes': int montant}` avec `when version == 1 && montant >= 0` reste inchangé. Le texte, la consigne, la documentation et la consolidation bornent les refus de `1.0` / `0.0` à la VM native et expliquent la représentation numérique JavaScript. La consigne historique reste conservée puis complétée. Les clés supplémentaires restent autorisées. | Les **15 cas VM** sous Dart 3.10.3 Windows x64 conservent leurs résultats. La preuve de coordination exécute le même exemple compilé par **dart2js 3.10.3 dans Node** : les cas `version: 1.0` et `centimes: 0.0` y sont acceptés. Ce comportement de cible est expliqué ; aucun essai Android ou navigateur n’est déduit. |
| AUD-03 | Le module 9 conserve son explication de performance, son exemple de mesure et sa consigne historique. Six sections ajoutent les préalables SQL, les données complètes, les agrégations séparées, un lanceur Python standard, l’alternative CLI SQLite, les attendus et la documentation. Le jeu SQL recrée les deux ateliers, trois inscriptions et deux offres avec leurs dates avant tout usage. | SQL exact et lanceur exact exécutés sous Python 3.14.8 / SQLite 3.50.4 à l’étape précédente ; les sections et métadonnées atteignent maintenant le catalogue de production, avec les mêmes SHA de code. Aucune performance DAX n’est déduite de SQLite. |

Le SQL utilise des montants entiers en euros pour ce petit jeu. Les CTE `ventes` et `offre` agrègent chaque fait avant la jointure ; joindre les faits bruts répéterait la capacité de Bois. `1.0 * Inscriptions / NULLIF(Places, 0)` produit `0.5`, soit **50 %**, et garde l’absence de ratio si l’offre vaut zéro.

| Population | Revenu | Inscriptions | Places | Taux SQL | Affichage attendu |
| --- | ---: | ---: | ---: | ---: | ---: |
| Bois | 25 | 2 | 4 | 0.5 | 50 % |
| Terre | 5 | 1 | 2 | 0.5 | 50 % |
| Global | 30 | 3 | 6 | 0.5 | 50 % |

Le lanceur fourni ouvre une base mémoire neuve, lit le SQL UTF-8, affiche les résultats puis ferme sa connexion. Il n’emploie que la bibliothèque standard Python. Aucun SQL n’est exécuté dans le PBIX, la console Android, DAX ou Power Query. L’absence de Python/sqlite3 et du client SQLite reste un manque d’environnement à déclarer, sans imposer de terminer un autre cours.

## Raccord final et contrôle des autres cours données

Le helper `_reviewedDataModule` abandonnait `module.sections` et les références supplémentaires lors de la reconstruction d’un `ProfessionalModule`. Après extension explicite de la réservation par la coordination, le [delta exact préparé](../evidence/course-completion-20261210/data-mobile/proposed-data-section-forwarding.patch) a été appliqué par patch en production :

```diff
-    documentTopics: [source],
+    documentTopics: [source, ...module.documentTopics],
+    sections: module.sections,
```

Le [diff de cette étape](../evidence/course-completion-20261210/data-mobile/final-forwarding/forwarding-applied.diff) contient uniquement ces deux lignes. Tous les autres octets du fichier sont identiques au snapshot immédiatement précédent, et `professional_mobile.dart` n’a pas changé pendant cette étape. Les autres champs et les questions du helper restent identiques. Les **quatre échecs initiaux** sont préservés dans [catalog-check-review-candidate.json](../evidence/course-completion-20261210/data-mobile/catalog-check-review-candidate.json), sans réécriture. Le [contrôle final de production](../evidence/course-completion-20261210/data-mobile/catalog-check-after.json) passe désormais **640 vérifications**, sans échec.

Le nouveau catalogue est exporté avec le SDK direct et le `package_config.json` existant de l’application, depuis les vraies sources. Les preuves de [copie privée antérieure](../evidence/course-completion-20261210/data-mobile/catalog-check-forwarding-probe.json) et le premier sceau restent historiques. Les contrôles finaux établissent :

- 56 IDs de cours et 6 795 IDs de leçons conservés dans le même ordre au moment de l’export ; aucun changement d’ID concurrent observé dans ces lectures.
- Les cinq modules affectés sont retrouvés sous les IDs réels `power-bi-pro-1-1`, `power-bi-pro-3-1`, `power-bi-pro-5-1`, `power-bi-pro-9-1` et `dart-pro-6-1`.
- Leurs 50 activités dérivées reçoivent les champs attendus : exemple, début du corps, `objectives[1]`, pratique autonome, section de travail autonome et métadonnées. Les autres modules Power BI/Dart restent identiques.
- Les relations et le SQL atteignent réellement les `LessonSection`. Le SHA du SQL chargé égale celui du SQL exécuté ; le lanceur et le parseur chargés sont rapprochés de leurs sources dans les reçus.

L’[analyse d’impact de cette étape](../evidence/course-completion-20261210/data-mobile/final-forwarding/verification.json) compare également les **9 cours données, leurs 90 modules et leurs 1 077 leçons enregistrées**, exportés avant et après les deux lignes. Dans les modules sources bruts des huit autres cours — SQLite, PostgreSQL, R, Excel, machine-learning, ai-prompts, ai-engineering et PySpark — `sections` et `documentTopics` supplémentaires n’étaient pas déclarés : leurs valeurs par défaut étaient vides. Aucune section antérieure masquée n’est révélée par ce raccord. Leurs programmes et leçons publics restent identiques sur tous les champs exportés.

Au sein de Power BI, seuls les modules 3 et 9 possèdent les nouveaux champs à transmettre. Cette étape modifie donc **20 activités dérivées**, de `power-bi-pro-3-1` à `power-bi-pro-3-10` et de `power-bi-pro-9-1` à `power-bi-pro-9-10`, exclusivement pour `sections` et `documentTopics`. Les 50 activités affectées sur l’ensemble des corrections restent celles des cinq modules réservés ; ce sont deux périmètres de comparaison distincts. Les comptes, l’ordre et les questions ne changent pas.

## Commandes exécutées et preuves

Première étape, depuis la racine du dépôt, avec SDK appelé directement :

```powershell
python -B evidence/course-completion-20261210/data-mobile/capture_before.py
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' --packages='D:\Coddy-Rebuild\app\.dart_tool\package_config.json' 'D:\Coddy-Rebuild\evidence\course-completion-20261210\data-mobile\export_catalog.dart' before
python -B evidence/course-completion-20261210/data-mobile/verify_delta.py runtime
python -B evidence/course-completion-20261210/data-mobile/verify_delta.py scope
```

`capture_before.py` refuse d’écraser ses snapshots. `export_catalog.dart` refuse d’écraser une phase déjà enregistrée ; les phases intermédiaires restent conservées. Le [reçu runtime](../evidence/course-completion-20261210/data-mobile/runtime.json) contient les commandes exactes des trois processus Dart et du lanceur Python, leurs codes, sorties, les cas attendus/obtenus et les SHA. Le script `verify_delta.py` extrait le parseur et les deux blocs SQL/Python des modules sources ; aucune réécriture du parseur dans le banc n’est substituée à l’exemple.

Étape finale : snapshot puis export des neuf cours avant patch ; après patch, nouvel export de production en phase `after` et second export d’impact. Les [commandes intégrales](../evidence/course-completion-20261210/data-mobile/final-forwarding/COMMANDES.md) et reçus sont conservés. Leurs contrôles sont :

```powershell
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' --packages='D:\Coddy-Rebuild\app\.dart_tool\package_config.json' 'D:\Coddy-Rebuild\evidence\course-completion-20261210\data-mobile\export_catalog.dart' after
python -B evidence/course-completion-20261210/data-mobile/verify_delta.py catalog --phase after
python -B evidence/course-completion-20261210/data-mobile/finalize_forwarding.py verify
python -B evidence/course-completion-20261210/data-mobile/finalize_forwarding.py seal
```

Les 15 cas Dart, le SQL et ses variantes n’ont **pas été relancés** lors de cette étape : les empreintes exactes ont été rapprochées de celles du reçu runtime. Le parseur porte `d40cd9b8d6df584da3641334247031b2b6c53c17b5be998e0e89d085b0b4608a`, le SQL `ce6d379a91c05ca80d2436799651035882b749cd5bf30278d7d00f9bffc77de2`, et le lanceur Python `357d623649e13460d5b2570755f3cc0657421b3cc0c9f01cca50a96ecd69a2d7`. Les champs réellement chargés sont égaux à ces versions exécutées.

Les **cas Dart VM native** sont : zéro et positif acceptés ; version double, booléenne, chaîne ou 2 refusées ; centimes double, booléen ou négatif refusés ; version manquante, centimes manquants ou deux champs manquants refusés ; champ supplémentaire accepté ; racine liste et syntaxe JSON incorrecte refusées. Cette liste ne vaut pas pour toutes les cibles Dart. Les variantes SQL enseignées sont également vérifiées : montant 10 remplacé par 20 → Bois 35 et global 40 ; offre Bois zéro → ratio absent.

## Dernière précision pédagogique : VM native et JavaScript

Le [reçu exécuté par la coordination](../evidence/course-completion-20261210/dart-web-contract/run-20261210T202215181771Z/receipt.json), daté du 10 décembre à 20:22:24 UTC, conserve les commandes VM, `dart compile js -O1` et l’exécution du JavaScript dans Node, toutes terminées avec code 0. Le SHA de l’exemple exact est toujours `9fd01037e4907367d0e1503f5d5a7be51580b506676cb9b7cfadbc0914b8bc9d`. Le `probe.dart` du parent appelle `lesson.lireMontant` et le fichier généré `probe.js` identifie le compilateur **dart2js 3.10.3**. Le patch Node n’est pas consigné dans ce reçu ; il n’est pas reconstitué après coup.

| JSON soumis au même parseur | VM native exécutée | JavaScript compilé, exécuté dans Node |
| --- | --- | --- |
| `{"version":1,"centimes":0}` | Accepte 0 | Accepte 0 |
| `{"version":1.0,"centimes":0}` | Refuse | Accepte 0 |
| `{"version":1,"centimes":0.0}` | Refuse | Accepte 0 |

La [référence officielle Numbers in Dart](https://dart.dev/resources/language/number-representation#types-and-type-checking), réellement consultée le 10 décembre, est datée du **18 novembre 2026** et reflète **Dart 3.14**. Son tableau indique `1.0 is int` faux sur cible native et vrai sur JavaScript. Ces différences d’implémentation ne sont ni un défaut de Dart ni une erreur du motif typé. La version documentaire 3.14 et les versions exécutées VM/dart2js 3.10.3 restent distinctes ; les observations natives Windows ne sont pas présentées comme une campagne Android.

La leçon explique désormais que le test `int` valide le type tel que l’implémente la cible, sans garantir l’écriture lexicale du nombre dans le JSON d’origine. Après décodage sur JavaScript, distinguer le texte `1` de `1.0` n’est pas garanti. Un protocole qui impose cette forme doit définir un contrat explicite et analyser les lexèmes JSON avec une méthode structurée avant conversion, ou choisir un autre format convenu. Aucune regex universelle ni exclusion par `is double` n’est proposée : sur JavaScript, celle-ci pourrait aussi rejeter les entiers valides.

Le [snapshot de ce dernier delta](../evidence/course-completion-20261210/data-mobile/dart-target-scope/before-manifest.json) et le [diff de texte](../evidence/course-completion-20261210/data-mobile/dart-target-scope/mobile-text-only.diff) bornent les changements au module Dart 6 et à son support. Le parseur, sa démonstration et les 15 cas natifs restent identiques par SHA. `professional_data.dart`, dont le raccord a déjà été vérifié, est inchangé. Les sections et la nouvelle URL atteignent bien le catalogue réel ; aucune section supplémentaire n’a été ajoutée, et ses **640 contrôles** sont conservés dans [catalog-check-dart-target-scope.json](../evidence/course-completion-20261210/data-mobile/catalog-check-dart-target-scope.json).

Le nouvel export global observe **56 cours et 6 796 leçons**, contre 6 795 à l’étape précédente. L’écart extérieur à cette réservation est l’ajout indépendant `rust-native-poison-repair` au parcours Rust, sans suppression. Les IDs et l’ordre des parcours Dart et Power BI restent identiques ; le [reçu de vérification](../evidence/course-completion-20261210/data-mobile/dart-target-scope/verification.json) conserve cet écart explicitement. Les dix seules activités dont les champs textuels changent dans les parcours exportés sont `dart-pro-6-1` à `dart-pro-6-10`.

Commandes du dernier delta, sans relancer le parseur, SQLite ou la compilation JavaScript :

```powershell
python -B evidence/course-completion-20261210/data-mobile/finalize_target_scope.py capture
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' --packages='D:\Coddy-Rebuild\app\.dart_tool\package_config.json' 'D:\Coddy-Rebuild\evidence\course-completion-20261210\data-mobile\export_target_scope.dart'
python -B evidence/course-completion-20261210/data-mobile/finalize_target_scope.py verify
python -B evidence/course-completion-20261210/data-mobile/finalize_target_scope.py seal
```

Le [premier contrôle d’octets](../evidence/course-completion-20261210/data-mobile/scope.json) reste conservé. Le contrôle final applique la normalisation inverse des **deux lignes exactes autorisées**, puis masque exclusivement les quatre modules Power BI, le module Dart et son support associé. Tous les autres octets restent identiques aux snapshots initiaux. Le contrôle séparé du delta entre le snapshot de cette étape et la production empêche de masquer un autre changement du helper. Les **105 artefacts de preuve antérieurs** inventoriés avant raccord sont inchangés, dont les anciens reçus et `seal.json`.

Empreintes des sources actuelles de cette remise :

| Source | SHA-256 |
| --- | --- |
| `professional_data.dart` | `7518c633e97ea6214593114d21b26fda74287672a6d6ac5fa73087c559edd49f` |
| `professional_mobile.dart` | `a580948a4a0eb2c1d7f544e926ca3e2de0ba02045eded78af4bfc10255284671` |

Le nouveau [seal-target-scope.json](../evidence/course-completion-20261210/data-mobile/dart-target-scope/seal-target-scope.json) lie les sources actuelles, le dernier contrôle de catalogue, les preuves VM/JavaScript et ce rapport. Les précédents [seal-final.json](../evidence/course-completion-20261210/data-mobile/final-forwarding/seal-final.json) et [seal.json](../evidence/course-completion-20261210/data-mobile/seal.json) restent conservés comme états historiques. Cette remise finale est destinée exclusivement au successeur de coordination `ses_d9e5f1e31ffejFDqjlMm28xaY1` pour contre-revue indépendante puis gel des deux fichiers ; aucun autre chantier n’est ouvert. Aucun gel global ni acceptation de cours n’est déduit de cette remise.

## Sources consultées et limites documentaires

Le [registre propre à ce delta](../evidence/course-completion-20261210/data-mobile/sources.json) conserve URL, sections lues, dates, éditions et droits. Les références et courtes citations sont regroupées dans des sections « Documentation » et `documentTopics`, à l’écart des explications. Aucun manuel n’a été réimporté.

| Source officielle consultée | Ce qu’elle fonde | Édition et droits constatés |
| --- | --- | --- |
| [Microsoft — Design guidance for date tables](https://learn.microsoft.com/en-us/power-bi/guidance/model-date-tables), [CALENDAR](https://learn.microsoft.com/en-us/dax/calendar-function-dax), [New table](https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-calculated-tables), [Mark as date table](https://learn.microsoft.com/en-us/power-bi/transform-model/desktop-date-tables) | Date continue, unique, complète ; table calculée avant relation ; bornes incluses et marquage pour le calcul classique utilisé. | Pages courantes consultées le 10 décembre, dates de modification enregistrées. [Conditions Microsoft Learn](https://learn.microsoft.com/en-us/legal/termsofuse) consultées ; **licence particulière de republication de ces pages Power BI non établie**. Les 404 des chemins LICENSE ne sont pas convertis en autorisation CC BY. |
| [Dart — Pattern types](https://dart.dev/language/pattern-types#variable) | Différence motif constant/variable typée et clés supplémentaires. | Page du 15 mai 2026 reflétant Dart 3.14 ; exécution séparée en 3.10.3. Documentation CC BY 4.0, exemples BSD-3-Clause selon le pied de page. |
| [Dart — Numbers in Dart](https://dart.dev/resources/language/number-representation#types-and-type-checking) | Représentation numérique native/JavaScript et `1.0 is int`. | Page du 18 novembre 2026 reflétant Dart 3.14 ; VM/dart2js 3.10.3 dans les preuves conservées. Documentation CC BY 4.0, exemples BSD-3-Clause ; registre de consultation et de provenance parent dans [source-and-parent.json](../evidence/course-completion-20261210/data-mobile/dart-target-scope/source-and-parent.json). |
| [SQLite SELECT](https://www.sqlite.org/lang_select.html), [agrégats](https://www.sqlite.org/lang_aggfunc.html), [NULLIF](https://www.sqlite.org/lang_corefunc.html#nullif) | Grain de jointure, regroupement, somme, compte et dénominateur nul. | Documentation courante ; moteur observé 3.50.4. [Domaine public](https://www.sqlite.org/copyright.html) explicite pour code et documentation SQLite. |
| [Python sqlite3](https://docs.python.org/3/library/sqlite3.html#sqlite3.complete_statement) | Base mémoire, instructions complètes, exécution et fermeture du lanceur. | Documentation 3.15.3, Python exécuté 3.14.8 ; APIs employées disponibles sans dépendance ajoutée. PSF License v2, exemples aussi 0BSD selon la [notice consultée](https://docs.python.org/3/license.html). |

AUD-01 reste une préparation Desktop/DAX non exécutée. Le rapprochement SQL ne vérifie ni modèle sémantique, RLS, actualisation, service ni performances. Le parseur ne démontre pas le package de tests Dart nécessitant un SDK supérieur, Flutter ou une application Android. Aucun verdict de cours terminé ou accepté n’est produit.
