# Imports OpenAI et SwiftUI — lot 0.10

Acquisition du **6 décembre 2026**. Trois nouveaux manuels ont été produits et mis en parties locales : **16 pages sélectionnées, 111 sections, 442 blocs dont 126 blocs de code, 124 327 caractères de texte/code originaux**. Ces nombres décrivent les fichiers acquis ; ils ne mesurent pas des leçons validées ni l'exhaustivité des trois cours.

Le registre, l'index central et la navigation restent à fusionner par le coordinateur. Aucun asset n'existait sous les trois identifiants réservés au début de cette mission ; `openai-prompting` et `openai-cookbook` existaient comme références sans texte local, `swiftui-manual` est une nouvelle source. Voir `evidence/parallel-0.10/ia-swiftui/publication-baseline.json`.

## Livrables et périmètre

| Asset | Contenu réellement produit | Pages | Sections | Blocs de code | Caractères |
| --- | --- | ---: | ---: | ---: | ---: |
| `app/assets/manuals/openai-prompting.json` | GPT-5 prompting guide, texte et prompts des six cellules Markdown, dont une vide inventoriée | 1 | 25 | 19 | 47 355 |
| `app/assets/manuals/openai-cookbook.json` | Search-Ask/RAG, Structured Outputs, Guardrails | 3 | 35 | 53 | 40 432 |
| `app/assets/manuals/swiftui-manual.json` | Plages relues de douze pages originales de Jonathan Rasmusson | 12 | 51 | 54 | 36 540 |

Chaque manuel utilise `schemaVersion: 2`, avec une partie locale au format déjà utilisé par l'application. Les blocs de code restent entiers. Le packer existant `package_manual` a été réutilisé en dirigeant seulement sa capture complète vers le dossier de preuves réservé à cette mission. Aucun fichier n'a été écrit dans `evidence/manuals/compiled/`.

Les fichiers de travail sont :

- `tools/manuals/acquire_ia_swiftui.py` : acquisition bornée, sélection, packaging et vérification locale ;
- `tools/manuals/ia_swiftui_sources.json` : annexe de fusion, commits, licences, empreintes et sélection explicite ;
- `tools/manuals/test_ia_swiftui.py` : 18 tests ciblés ;
- `evidence/parallel-0.10/ia-swiftui/downloads/` : corps bruts et métadonnées de consultation ;
- `evidence/parallel-0.10/ia-swiftui/compiled/` : manuels complets avant mise en parties ;
- `evidence/parallel-0.10/ia-swiftui/source-inventory.json` : URL, empreinte SHA-256, taille, date, cellules/plages, blocs et sections par page ;
- `evidence/parallel-0.10/ia-swiftui/verification.json` et `tests.json` : résultats et preuves de fidélité.

## Sources, droits et omissions

OpenAI est figé à **`dfd760b4de0bd175b51ad05b9b5260c36dfea09c`**. La notice [MIT à cette révision](https://raw.githubusercontent.com/openai/openai-cookbook/dfd760b4de0bd175b51ad05b9b5260c36dfea09c/LICENSE), comprenant « software and associated documentation files », est conservée intégralement avec **Copyright (c) 2025 OpenAI** dans les deux manuels. Empreinte : `13df7812ca53ecaae1cb4a868844bb598373047ae1d580e4debfbef1dd5b6915`.

| Notebook au même commit | SHA-256 du fichier brut | Cellules effectivement retenues, indices à partir de zéro |
| --- | --- | --- |
| `examples/gpt-5/gpt-5_prompting_guide.ipynb` | `020cc2723d0ef16a1cb1451eae655e340e277bedc3c591f416ae24d8b2ae88ec` | 5 cellules Markdown non vides ; la sixième, vide, est inventoriée |
| `examples/Question_answering_using_embeddings.ipynb` | `3f0d2292123352829a99406edbbad34a074eee13e00d9e817bdd04ba7d343fb7` | 0–6 puis 15–43, soit 36 cellules ; 7–14 explicitement exclues |
| `examples/Structured_Outputs_Intro.ipynb` | `05731b657039904eec7d55c5a69532a6227fe8b9747a54a19934d993e6d50dde` | 31 cellules, texte et code complets |
| `examples/How_to_use_guardrails.ipynb` | `feb61a4e97da2493759c89b6cc9860f91b03b7a63d145cfa459592214559322b` | 14 cellules non vides ; la dernière cellule Markdown vide est inventoriée |

Les cellules 7–14 du notebook RAG forment la démonstration d'insertion manuelle de connaissances, contenant une longue copie de Wikipedia sans révision propre documentée. Cette démonstration et ses cellules dépendantes restent dans les preuves, sans republication. L'introduction, les imports, les prérequis, les coûts historiques et toute la procédure automatisée Search-Ask sont conservés, avec les exemples et le diagnostic. Les **46 sorties sauvegardées** des trois notebooks pratiques restent exclues ; aucune sortie de modèle n'est assimilée à un résultat exécuté ici. Le CSV Wikipedia et les articles externes ne sont pas acquis.

SwiftUI est figé à **`aefd7fea8d73d2c12ffc4f9e45197f81f7f60307`**. La notice [MIT à cette révision](https://raw.githubusercontent.com/jrasmusson/swiftui/aefd7fea8d73d2c12ffc4f9e45197f81f7f60307/LICENSE) est conservée intégralement avec **Copyright (c) 2021 Jonathan Rasmusson**. Empreinte : `97814b32f2ea81c705fc2dccceadfe68560b67da754b9842f8f8f9c2269da2a7`.

Les pages ont été relues avant sélection. Le dépôt contient des reprises tierces jusque dans des dossiers ordinaires : une exclusion des seuls dossiers Stanford/WWDC aurait été insuffisante. Les textes suivants sont retenus par plages inclusives de lignes du Markdown original ; URL figée, taille et empreinte de **chaque page entière** figurent dans `pageInventory`, dans l'annexe et dans l'inventaire de preuves.

| Page SwiftUI | Plages retenues | Contenu |
| --- | --- | --- |
| `Controls/Stacks/README.md` | 1–79 | Introduction, VStack, alignement, espacement, HStack et début de ZStack ; arrêt avant Stanford |
| `Controls/Text/README.md` | 1 ; 43–60 | Titre et fragment submitLabel ; exemples Hamlet écartés |
| `Dataflow/HowItWorks/README.md` | 1–163 ; 175–247 ; 266–418 ; 488–559 | État, bindings, modèles Book, ObservedObject, StateObject et injection d'EnvironmentObject |
| `Controls/Button/README.md` | 1–84 | Actions, styles et étiquettes ; astuce finale tierce écartée |
| `Controls/Picker/README.md` | 1 ; 107–157 | Modèle personnel Pool/Player et équipes ; WeSplit écarté |
| `Controls/Lists/README.md` | 1–88 | Fragments TripDetails/Account, en-têtes et listes |
| `Controls/NavigationStack/README.md` | 1 ; 30–60 | Navigation avec Company/ModelData |
| `Controls/Sheet/README.md` | 1–41 ; 128–136 | Itineraries et fullScreenCover |
| `Controls/Toolbar/README.md` | 1–42 ; 72–158 | Boutons et présentation Itinerary |
| `Controls/ProgressView/README.md` | 1–97 | Posts, Save et LoadingView ; exemple Linear Apple écarté |
| `Networking/Simple/README.md` | 1–299 | Company/Employee, Task/Result, décodage, erreurs et état |
| `UIKitIntegration/UIHostingController/README.md` | 1–255 | GameView/GameViewDelegate, communication Combine et code complet signé jrasmusson |

Les déclarations d'interfaces Apple recopiées dans Dataflow sont exclues. Les dossiers Stanford, WWDC, SampleApps et les pages dérivées de Swift by Sundell, de Landmarks, de WeSplit ou de Hacking with Swift repérées sont exclus ; leurs motifs sont dans `excludedScopes` et `excludedPages`. Les médias ne sont pas téléchargés ; chaque ligne d'illustration retirée dans les passages sélectionnés reste identifiée par son numéro et son empreinte. La sélection d'exemples courts ne constitue pas une recherche exhaustive d'antériorité.

Toutes les consultations ont utilisé `tools/documentary/network.py`, avec **`require_proxy=True` et vérification TLS**. Aucun proxy ni identifiant réseau n'a été publié. L'inventaire récursif GitHub de SwiftUI a répondu **HTTP 403** ; aucun inventaire exhaustif du dépôt n'est prétendu. Les fichiers bruts au commit restent accessibles. Les téléchargements de cette mission sont distincts de ceux de la recherche précédente ; les empreintes des sources communes concordent.

## Navigation explicite fournie au coordinateur

Les **111 sections** possèdent un `navigationStage` conservé dans les métadonnées par `package_manual`. `stage` garde aussi les regroupements lisibles propres à chaque manuel. Les transitions sont définies à partir des titres réellement relus, dans l'annexe ; aucune classification par l'URL GitHub n'est nécessaire.

| Manuel | start | foundations | practice | reference | libraries | projects |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `openai-prompting` | 1 | 8 | 12 | 4 | 0 | 0 |
| `openai-cookbook` | 4 | 10 | 12 | 1 | 0 | 8 |
| `swiftui-manual` | 0 | 19 | 27 | 0 | 5 | 0 |

Le guide GPT-5 distingue introduction, principes, pratique d'agent/programming et annexes. Le Cookbook distingue installation, principes, procédure RAG, projets tuteur/filtre, contrôles de sortie et conclusion. SwiftUI commence par composition/état, poursuit par les exemples d'application et classe le pont UIKit dans `libraries`. Aucun texte d'installation Xcode n'a été inventé pour remplir artificiellement `start`.

## Correspondance des projets OpenAI

Les URL des sections restent celles des **notebooks réellement importés**, avec leur commit. Les anciennes URL du site Cookbook restent des références publiques, mais ne correspondent pas directement aux sections GitHub. Le champ `projectScopeMappings` de `openai-cookbook.json`, également dans `verification.json`, fournit les scopes, bornes, identifiants et sections de préparation.

- `ai-prompts / topical-prompt-guardrail` : `examples/How_to_use_guardrails.ipynb#1-input-guardrails`, jusqu'à `#2-output-guardrails` exclu ; **5 sections**, dont code `topical_guardrail` et `execute_chat_with_guardrail`. Préparation : cellules 0–1, section `openai-cookbook-d558423c2ec773ba97f3`.
- `ai-engineering / structured-math-tutor` : `examples/Structured_Outputs_Intro.ipynb#example-1-math-tutor`, jusqu'à `#example-2-text-summarization` exclu ; **3 sections**, incluant le helper Pydantic et le traitement du refus. Préparation : cellules 1–4, section `openai-cookbook-263613ed32c606a164af`.

Préfixe exact à utiliser pour `scope` et `until` :

```text
https://github.com/openai/openai-cookbook/blob/dfd760b4de0bd175b51ad05b9b5260c36dfea09c/
```

Conserver le champ `url` des projets sur le site Cookbook pour leur lien public est possible ; **mettre `scope` et `until` aux valeurs GitHub complètes de `projectScopeMappings`** est nécessaire pour que `ManualDocument.forProject` retrouve la copie locale. Ne pas fabriquer des URL du site dans les sections. Les imports et initialisations précédant le début du projet sont indiqués séparément comme prérequis de lecture.

## Instructions précises de fusion

Ces actions concernent les fichiers partagés et sont réservées au coordinateur ; elles n'ont pas été exécutées par cette mission.

1. Ajouter cette annexe à la fusion centrale :

   ```powershell
   python -B -X utf8 tools/manuals/integrate_parallel.py --extra-sources tools/manuals/ia_swiftui_sources.json
   ```

   Lors d'une fusion avec les autres lots, répéter `--extra-sources` pour chaque annexe dans la même commande et ajouter l'extension des projets selon le plan du coordinateur. L'annexe rattache `openai-cookbook` aux cours `ai-engineering` **et** `ai-prompts`, ce qui est nécessaire au projet de filtre.

2. Corriger les **titres et URL des deux sources OpenAI déjà présentes**, dans les entrées de cours de `docs/manuals/sources.json` et dans les sources de `app/assets/manuals/index.json`, à partir des champs `title`/`url` de cette annexe. `apply_sources` conserve les entrées déjà existantes : son appel seul laisserait l'ancien libellé « Guide de conception des instructions » pointant vers un autre guide API, ou laisserait croire à un Cookbook complet. Le champ `registryUpdate` documente cette substitution. Les ID restent inchangés ; la MIT couvre ces notebooks et non tout le site API.

3. Pour les deux projets ci-dessus, remplacer seulement `scope`/`until` par les valeurs exactes de `projectScopeMappings`. Conserver leurs ID, exigences, titres et URL publiques. Le parent peut reprendre les `sectionIds` fournis pour vérifier le résultat du reader ; l'asset ne réécrit pas l'extension de projets.

4. Utiliser `navigationStage` pour répartir les sections dans les six étapes, puis régénérer navigation/empreintes/couverture via les outils centraux. Conserver les notices, les exclusions, `corpusCoverage: partial_selection` et les limites de périmètre. `coverage: snapshot` signifie que **la sélection définie a été acquise**, pas que le dépôt ou le cours entier est couvert.

5. Vérifier l'index intégré et les scénarios de projets avec les commandes de contrôle du coordinateur. Si un outil doit retrouver le document avant packaging, sa localisation exacte est `fullDocumentEvidence` dans chaque asset, sous `evidence/parallel-0.10/ia-swiftui/compiled/`, et non sous le cache général.

## Contrôles effectués et commandes reproductibles

```powershell
python -B -X utf8 tools/manuals/acquire_ia_swiftui.py --offline
python -B -X utf8 tools/manuals/acquire_ia_swiftui.py --verify
python -B -X utf8 -m unittest discover -s tools/manuals -p test_ia_swiftui.py -v
```

L'import et sa vérification réussissent. Les **18 tests passent**, sans tests sautés. Ils vérifient les notices exactes et leurs empreintes, la route proxy et les bornes d'acquisition, les corruptions de cache/parties, les destinations refusées, le respect des cellules et lignes originales, l'absence de perte d'une ligne non vide sélectionnée, les exclusions, la navigation explicite et les deux scopes de projets. La vérification reconstruit les sélections en mémoire depuis les octets bruts ; elle compare les documents compilés et **tous les blocs des parties distribuées**, sans réseau ni index central.

| Asset | SHA-256 |
| --- | --- |
| `openai-prompting.json` | `f1cd73b40c2769f402c2a5759036ed66f9dedefa0eba2b3975cc9c324fa51feb` |
| `openai-cookbook.json` | `164b10787017d7e256780b44b1a96ee71a36bb01080991871befcc7ffa28f8f6` |
| `swiftui-manual.json` | `86a5a121761d96a5858e258a9e799157f30eafbfbec77f5ddaad5175c50dc5c3` |

Les trois parties sont `openai-prompting-b3962957802bb058d31d.json`, `openai-cookbook-4257d2bac7c0601a6e38.json` et `swiftui-manual-559359701fade5f0e2be.json` dans `app/assets/manuals/parts/`. Leur empreinte intégrale figure dans leur asset et dans le contrôle de fidélité.

## Limites restantes

Les textes gardent leurs modèles, versions, erreurs et tarifs historiques. Le notebook Guardrails contient des appels SDK synchrones dans des fonctions `async` : sa prose ne démontre pas une concurrence réseau effective. SwiftUI contient des fragments non autonomes et des affirmations historiques ou imprécises, notamment sur `body` et `ObservedObject` ; ils n'ont pas été corrigés silencieusement. L'import de textes authentiques ne prouve pas qu'ils constituent aujourd'hui une progression exhaustive ou techniquement validée.

Aucun notebook, appel API payant, code SwiftUI, Flutter, Gradle, pub-get, build, installation ou commit n'a été exécuté. Les scripts partagés, fondations Dart, sources/index centraux et bilans de couverture n'ont pas été modifiés. La campagne d'intégration et la validation pédagogique restent au coordinateur.
