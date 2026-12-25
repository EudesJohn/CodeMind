# Contrôle indépendant des imports IA, SwiftUI, sciences et cybersécurité — 0.10

Contrôle du **6 décembre 2026**, à partir des fichiers effectivement présents dans le workspace. Les directives de `EXIGENCE-PEDAGOGIQUE.md` et de `docs/manuals/README.md` s'appliquent : un texte intégré, une explication pédagogique, un exercice et une correction exécutée restent des états différents. Le chemin `manuals/README.md` indiqué dans la mission correspond ici à `docs/manuals/README.md`.

Les six manuels contrôlés disposent de leur asset de navigation, de leur capture compilée, de leurs textes en parties locales, de leurs licences et de leurs originaux en cache. Le dernier contrôle des fichiers distribués représente **425 pages ou modules sources, 5 458 sections, 48 parties locales, 55 448 blocs et 8 393 469 caractères**. Aucune page en échec ou en attente ne subsiste dans les périmètres textuels explicitement sélectionnés. Cette constatation ne qualifie aucun des cours d'exhaustif.

| Manuel réellement livré | Pages ou modules | Sections | Parties | Licence du texte | Édition contrôlée |
| --- | ---: | ---: | ---: | --- | --- |
| OpenAI Cookbook, GPT-5 prompting guide | 1 | 25 | 1 | MIT | Commit `dfd760b4de0bd175b51ad05b9b5260c36dfea09c` |
| OpenAI Cookbook, RAG, Structured Outputs et Guardrails | 3 | 35 | 1 | MIT | Même commit OpenAI |
| SwiftUI, sélection Jonathan Rasmusson | 12 | 51 | 1 | MIT | Commit `aefd7fea8d73d2c12ffc4f9e45197f81f7f60307` |
| Chemistry 2e | 149 | 2 064 | 18 | CC BY 4.0 | Instantané du 20 décembre 2024, `9928441ef0badc3ff024c6a1fe2842c0048ea858` |
| University Physics Volume 1 | 124 | 1 684 | 14 | CC BY 4.0 | Instantané du 2 décembre 2024, `9364cbc32511afea3d4695e70a88687ffc1a3696` |
| OWASP Web Security Testing Guide v4.2 | 136 | 1 599 | 13 | CC BY-SA 4.0 | Commit `dd33419e10edb22b78d89325a6c2aad9f184e3a2` |

Les trois manuels IA/SwiftUI étaient absents au premier relevé de ce contrôle. Leurs originaux et licences étaient déjà disponibles dans le cache. Ils ont été publiés avec l'importateur du lot en mode `--offline`, puis vérifiés. Les fichiers centraux sont réservés à l'intégrateur parent. Les deux assets de sciences ont ensuite été réécrits par un travail concurrent, sans réduire le nombre de pages ou de sections. Leurs empreintes actuelles doivent être reprises lors de l'intégration parent. OWASP conserve l'empreinte déjà attachée.

## Livrables pour l'intégration

Le [manifeste harmonisé final](../tools/manuals/verified_remaining_sources.json) contient exactement `schemaVersion: 1` et une liste `sources`. Il est volontairement finalisé sur les **trois ajouts IA/SwiftUI** demandés par le parent : **16 pages, 111 sections, trois parties, 126 blocs de code et 124 327 caractères**. Ses trois fiches comportent `id`, `title`, `url`, `courseIds`, `documentId`, `asset`, `status: accessed`, `offline: true`, ainsi que leurs empreintes, licences, éditions et limites. Cette sélection évite de présenter les empreintes d'un travail sciences concurrent comme des ajouts stables de ce lot. NIST reste absent du manifeste d'ajouts ; son constat de non-acquisition est conservé dans les preuves et dans le manifeste du lot cybersécurité.

L'[audit final IA/SwiftUI](../evidence/control-imports-0.10/audit-ia-swiftui.json) vérifie les octets auxquels ce manifeste renvoie. L'empreinte SHA-256 du manifeste final est `a999cc6891df809621264f25120d1ff68fe42b5d2fd721e7e5f867ef64ab311d`.

Les rattachements IA/SwiftUI sont :

- `openai-prompting` → `ai-prompts` ;
- `openai-cookbook` → `ai-engineering` et `ai-prompts` ;
- `swiftui-manual` → `swiftui`.

Les liens Apple déjà présents dans SwiftUI gardent leur statut propre. La MIT de la sélection Rasmusson n'est pas attribuée à la documentation Apple. De même, la source `openai-prompting` doit désigner le notebook Cookbook effectivement intégré ; la MIT ne s'étend pas au guide du site API.

Le contrôle central sans publication a réussi :

```powershell
python -B -X utf8 tools/manuals/integrate_parallel.py --extra-sources tools/manuals/verified_remaining_sources.json --check
```

Résultat observé : `newOfflineSources = [openai-prompting, openai-cookbook, swiftui-manual]`, `offlineManuals = 66`, `courses = 56`, `newProjects = 0`, `published = false`. Le présent lot ne modifie ni le registre central, ni l'index, ni la couverture, ni la navigation pédagogique centrale.

Les deux sélections de projet du Cookbook figurent dans `projectScopeMappings`, dans l'asset et dans le manifeste harmonisé : `topical-prompt-guardrail` et `structured-math-tutor`. Elles donnent les URL du commit, les limites de section et les sections de préparation. Le coordinateur actuel ne consomme pas automatiquement ce champ. Le parent doit reprendre ces correspondances s'il veut relier les projets existants aux passages embarqués ; le contrôle des sources ne revendique pas cette liaison.

## Contrôles effectués

L'[audit JSON indépendant](../evidence/control-imports-0.10/audit.json), produit par [audit_remaining.py](../evidence/control-imports-0.10/audit_remaining.py), lit directement les assets, les parties, les captures compilées et les réponses originales. Il n'appelle pas les parseurs des importateurs pour décider si les fichiers distribués concordent. Ses empreintes sciences représentent les fichiers observés à sa date ; les écritures concurrentes ultérieures restent distinguées du contrôle des sources. Le [dernier relevé des fichiers distribués](../evidence/control-imports-0.10/current-packaging.json) vérifie de nouveau les six captures et les 48 parties actuellement présentes, et donne les empreintes sciences à reprendre.

Les vérifications couvrent :

- les SHA-256 et tailles des originaux, avec URL demandée/finale et route `configured_proxy` ;
- les SHA-256 des 48 parties et des six captures compilées ;
- l'égalité des blocs compilés avec tous les blocs distribués, dans leur ordre ;
- les identifiants uniques et le rattachement de chaque section à sa partie ;
- les textes intégraux de licence, les notices d'attribution, les versions et les limites ;
- le recalcul des six empreintes `snapshot` selon leur méthode de construction ;
- l'ordre XML des deux collections OpenStax, **84 169 fragments de prose** et **14 881 arbres MathML**, avec attributs et ordre conservés.

Les suites ciblées ont été exécutées avec succès :

| Commande depuis la racine | Résultat observé |
| --- | --- |
| `python -B -X utf8 -m unittest discover -s tools/manuals -p test_ia_swiftui.py -v` | 18 tests, aucun échec |
| `python -B -X utf8 evidence/control-imports-0.10/run_science_checks.py` | 27 tests réels, périmètre des livres livrés limité à Chemistry et Physics, aucun échec |
| `python -B -X utf8 -m unittest discover -s tools/manuals -p test_cybersecurity.py -v` | 18 tests, aucun échec |

Ces **63 tests ciblés** contrôlent notamment la fidélité ligne/cellule des textes IA/SwiftUI, les exclusions, les commentaires et exemples OWASP, l'ordre des pages et les formules OpenStax. Ils contrôlent aussi les bornes réseau, l'obligation du proxy, le refus des caches corrompus et les permissions documentaires. Ils n'exécutent aucun exemple publié, aucun notebook ni commande offensive. Le [résultat sciences enregistré](../evidence/control-imports-0.10/science-checks.json) précise le périmètre appliqué sans modifier le manifeste ou le fichier de tests.

Une exécution générale de `test_sciences.py`, après l'ajout concurrent d'`excel-openstax` à son manifeste, a produit trois erreurs de fichier absent pour `app/assets/manuals/excel-openstax.json`. Ce nouveau livre ne fait pas partie des six manuels assignés à ce contrôle. Le runner ciblé conserve les vrais tests et restreint seulement leur jeu de livres livrés aux deux IDs sciences assignés. Le [relevé des commandes](../evidence/control-imports-0.10/checks.json) distingue ces résultats ; l'échec de la suite générale n'est pas présenté comme une réussite.

## Limites réelles et droits

**IA.** Le guide GPT-5 contient six cellules Markdown : cinq sont non vides et intégrées, une est inventoriée vide. La sélection des trois autres notebooks contient 90 cellules : 81 intégrées, huit exclues et une vide. Les cellules RAG d'indices **7 à 14 inclus, comptés à partir de zéro**, restent exclues à cause de la copie de Wikipedia et de ses dépendances. **46 sorties sauvegardées** ne sont pas distribuées. Les codes et prompts sont des documents ; ils n'ont pas été exécutés ou évalués. Les jeux de données, les modèles, les prix et les API historiques demandent leur propre vérification. Les notices MIT OpenAI restent intégrales dans les assets.

**SwiftUI.** Les douze pages sont une sélection de plages de lignes explicites. Elles ne constituent ni le dépôt entier ni le manuel Apple. Les reprises repérées de Stanford, WWDC, Apple, Hacking with Swift et Swift by Sundell restent exclues. **38 lignes de média** sélectionnées sont omises et inventoriées avec coordonnées et empreintes ; aucun fichier image ou vidéo n'est embarqué. La notice MIT porte `Copyright (c) 2021 Jonathan Rasmusson`. Observation moderne, SwiftData, Swift 6, compilation Xcode, ressources d'images et serveurs des exemples ne sont pas vérifiés. La sélection n'offre pas à elle seule une introduction autonome au langage Swift.

**Sciences.** Les droits portent sur les instantanés de **2024 sous CC BY 4.0**, dont les README, licences et collections sont archivés. Les pages et errata OpenStax actuels de 2026 sous CC BY-NC-SA 4.0 ne sont pas importés. La chimie conserve **5 369 expressions MathML**, la physique **9 512**. Leur transcription structurée et leur XML sont conservés ; le rendu typographique d'origine n'est pas reproduit. La chimie référence **1 156 médias non embarqués**, la physique **803**, soit **1 959 références** au total. Légendes, descriptions et crédits ne remplacent pas ces figures pour les exercices qui en dépendent. Physics reste limité au **volume 1** ; les volumes 2 et 3 demeurent hors périmètre. Aucune validation scientifique ou correction exécutée de l'ensemble des exercices n'est déclarée.

**OWASP.** Les 136 pages suivent les premières apparitions du sommaire original v4.2, sans doublonner les ancres. **394 blocs de code** ainsi que les commentaires HTML, avertissements, objectifs et remédiations restent présents. La licence CC BY-SA 4.0 et les crédits sont conservés ; l'adaptation documentaire garde le même régime. Les illustrations, fichiers binaires et services cités restent externes. Cette édition historique couvre les tests web et ne remplace pas les autres domaines de la cybersécurité.

**NIST.** Le PDF CSF 2.0 / CSWP 29 demeure non acquis. Une nouvelle requête unique, bornée à 8 Mio, via `tools/documentary/network.py` avec `require_proxy=True` et vérification TLS, a renvoyé **HTTP 406**. Le [constat brut non sensible](../evidence/control-imports-0.10/nist-probe.json) donne l'URL, la date et le code HTTP, sans texte d'exception ni secret réseau. Aucun PDF ou texte NIST n'a été annoncé comme livré. Sa politique juridique et son portail restent des références de la recherche documentaire initiale.

La reconstruction de ce contrôle utilise les originaux locaux ; aucun téléchargement massif ou doublonné n'a été lancé. Après l'interruption du harnais signalée par le parent (`ECONNRESET`), la finalisation a continué exclusivement hors réseau à partir des preuves conservées. Cette erreur de transport n'est pas une preuve de contenu source manquant ou de corruption. Les importateurs existants ont été conservés après vérification de leurs livraisons. Les travaux encore nécessaires concernent les médias, les périmètres exclus, les explications adaptées aux débutants, les environnements d'exécution et les évaluations. Aucun Flutter, Gradle, `pub get`, build, sous-agent ou commit Git n'a été lancé par ce contrôle.
