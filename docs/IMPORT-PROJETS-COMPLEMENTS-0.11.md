# Compléments originaux des projets TypeScript DOM et Arduino Blink — 0.11

Deux compléments sont acquis et prêts au raccordement central : **la page officielle TypeScript DOM Manipulation complète** et **le fichier officiel Blink.ino intégral**. Ils possèdent leurs propres sourceIds, manuels en schéma 2, parties locales, notices, originaux éditables et reçus d'acquisition. Les quatre nouveaux fichiers applicatifs ont été signalés stables au parent ; leurs SHA-256 et dates de modification restent identiques après la reconstruction finale hors réseau.

| Nouveau sourceId et documentId | Source originale effectivement acquise | Lecture distribuée | Droits de cette copie |
| --- | --- | --- | --- |
| `typescript-dom-project` | Markdown officiel, **11 219 octets**, 203 lignes ; commit `4d5141c3fdf9c241ee2f1a8cf9042c7334778924` | **11 sections**, 52 blocs : 11 titres, 30 blocs de prose et **11 blocs de code**, une partie | **CC BY 4.0 du document** ; aucune exception de code plus permissive attribuée |
| `arduino-blink-source` | `Blink.ino` officiel, **1 283 octets**, 37 lignes ; commit `50b66a3ce1e4e5e69cd96d3af5ca41a3383b311a` | **Une section et un bloc de code intégral**, une partie | **Domaine public déclaré dans l'en-tête** ; aucune CC BY attribuée au sketch |

Ces deux documents ferment les manques d'acquisition identifiés. Ils ne constituent pas des programmes exécutés, des projets corrigés ou des cours pédagogiquement exhaustifs. Le registre, l'index, la progression et le pubspec restent sous la responsabilité du coordinateur et n'ont pas été modifiés.

## Sources, droits et fidélité

### TypeScript DOM Manipulation

La [source Markdown officielle figée](https://raw.githubusercontent.com/microsoft/TypeScript-Website/4d5141c3fdf9c241ee2f1a8cf9042c7334778924/packages/documentation/copy/en/tutorials/DOM%20Manipulation.md) et le [LICENSE du même commit](https://raw.githubusercontent.com/microsoft/TypeScript-Website/4d5141c3fdf9c241ee2f1a8cf9042c7334778924/LICENSE) ont été reçus par le proxy le **7 décembre 2026 à 00:02:14 et 00:02:16 UTC**. Ce sont de nouveaux reçus d'acquisition avec leurs octets conservés ; les consultations antérieures de recherche ne sont pas réétiquetées comme acquisitions.

L'URL canonique du manuel et de chacune de ses sections est exactement :

`https://www.typescriptlang.org/docs/handbook/dom-manipulation.html`

Aucune ancre Web calculée n'est présentée comme une ancre vérifiée du site. Les IDs internes restent propres au nouveau manuel, et la sélection de la page entière retourne ses onze sections.

La prose anglaise et les onze exemples sont conservés sans traduction, synthèse ou correction. Les commentaires HTML dans l'exemple de document, les signatures, les ellipses d'extraits, l'indentation, les fins de ligne internes et les informations des fences `html`, `ts` et `tsx` survivent au conditionnement. La source d'origine et son frontmatter sont également conservés intégralement dans `editableSources` et `unalteredOriginals`.

Le découpage classe **chacune des 203 lignes** dans un inventaire ordonné : frontmatter, titre, prose, code, ouverture/fermeture de fence ou ligne vide. Chaque plage conserve son SHA-256 et ses coordonnées. Les blocs de prose et de code sont des tranches originales, et non des paragraphes reconstruits. Les tests comparent les onze vrais blocs de code au fichier acquis, et rapprochent chaque ligne de prose de sa plage originale.

Cette page ne contient **aucun tableau Markdown** : l'inventaire le signale par `tableRows: 0`. Un cas de test distinct vérifie que le parseur conserve littéralement les lignes de tableau, citations, commentaires et fences imbriquées ou échappées ; aucune couverture de tableaux absents n'est inventée.

La licence originale complète, **19 047 octets**, est embarquée avec sa marque BOM éventuelle, ses retours de ligne et son empreinte. Elle est **CC BY 4.0**. Les auteurs restent Microsoft et les contributeurs de TypeScript-Website. Les exemples sont intégrés comme parties de ce document ; aucune MIT ou Apache n'est déduite de la licence du compilateur ou d'un autre dépôt. Les liens MDN, W3C et autres références du fichier restent du texte original, sans téléchargement de leurs cibles.

### Arduino Blink.ino

Le [fichier officiel complet au commit figé](https://raw.githubusercontent.com/arduino/arduino-examples/50b66a3ce1e4e5e69cd96d3af5ca41a3383b311a/examples/01.Basics/Blink/Blink.ino) a été reçu par le proxy le **7 décembre 2026 à 00:02:15 UTC**. Le fichier distribué dans le bloc de code réencode vers **exactement les 1 283 octets acquis** : commentaire initial, noms des auteurs, déclaration de domaine public, `setup`, `loop`, instructions et commentaires de lignes sont tous présents.

L'en-tête nomme **Scott Fitzgerald, Arturo Guadalupi et Colby Newman** et dit :

> This example code is in the public domain.

Cette déclaration et l'en-tête sont repris dans `licenseText`, avec une notice séparée `licenseNotice` expliquant qu'il s'agit de la déclaration de ce fichier. La source originale reste entièrement dans le code et les sources éditables ; la notice ne remplace pas son en-tête. Le chapitre de prose `arduino-start` déjà acquis appartient à `docs-content` sous CC BY-SA 4.0 : ce régime n'est pas transféré au sketch d'`arduino-examples`.

Le nouveau manuel désigne la [page GitHub exacte du fichier](https://github.com/arduino/arduino-examples/blob/50b66a3ce1e4e5e69cd96d3af5ca41a3383b311a/examples/01.Basics/Blink/Blink.ino). Aucun schéma, matériel, IDE ou paquet de bibliothèque supplémentaire n'a été acquis. Compilation, téléversement et observation de la LED restent des essais dans l'environnement réel de l'apprenant.

## Publication et reproductibilité

L'importateur [acquire_project_supplements.py](../tools/manuals/acquire_project_supplements.py) reprend les contrats de `manual_content.sections` et du véritable `publish_manuals.package_manual`. Il utilise un découpage Markdown spécifique pour garder les commentaires et les tranches exactes que le parseur générique pourrait transformer. Le packager travaille dans un répertoire temporaire appartenant à ce lot, puis seuls les nouveaux assets attribués sont copiés vers l'application.

Les téléchargements sont bornés aux **trois URL exactes** nécessaires : Markdown TypeScript, sa licence et Blink.ino. Ils passent par `tools/documentary/network.py`, **`require_proxy=True`**, HTTPS, vérification TLS et une allowlist de destination explicite. Les versions, SHA-256 et tailles attendus sont contrôlés avant l'écriture du cache. Aucun secret de proxy ou texte d'exception réseau n'est enregistré.

Le cache contient les réponses `.body` originales et leurs reçus `.json` : URL demandée/finale, date, type, taille, SHA-256, route et paramètres de transport. Un cache incomplet, altéré, redirigé, non daté ou acquis hors proxy est refusé ; il n'est pas réparé silencieusement par un nouveau téléchargement. Les textes originaux restent récupérables hors réseau. Les sorties déjà présentes sont réutilisées seulement si leurs octets correspondent ; des octets différents bloquent la publication sans remplacer les fichiers existants.

Depuis la racine :

```powershell
python -B -X utf8 tools/manuals/acquire_project_supplements.py
python -B -X utf8 tools/manuals/acquire_project_supplements.py --offline
python -B -X utf8 tools/manuals/acquire_project_supplements.py --verify
python -B -X utf8 -m unittest discover -s tools/manuals -p test_project_supplements.py -v
```

Chaque acquisition est indépendante et peut se reconstruire avec ses seules réponses :

```powershell
python -B -X utf8 tools/manuals/acquire_project_supplements.py --offline --only typescript-dom-project
python -B -X utf8 tools/manuals/acquire_project_supplements.py --offline --only arduino-blink-source
```

Les captures complètes avant mise en parties sont dans `evidence/course-completion-0.11/project-supplements/compiled/`. Les assets distribués sont :

- `app/assets/manuals/typescript-dom-project.json` ; partie `assets/manuals/parts/typescript-dom-project-bd4f234ed22e65c0cb81.json`.
- `app/assets/manuals/arduino-blink-source.json` ; partie `assets/manuals/parts/arduino-blink-source-9e089e16e3fbfa1ba5ff.json`.

| Fichier ou original | SHA-256 |
| --- | --- |
| Source Markdown TypeScript | `92a80601fd133df4c094125910fa6eed574055d79ddc3a50ccbf3281ee95d026` |
| Licence TypeScript | `d6239afa918961b465b07bf7411cbe34ff6685854f58553db7966f4881a0211f` |
| Source Blink.ino | `ed145f605f664abd7705eacd575d365609f50b27617526ac3de2841e4f9a6d90` |
| Asset TypeScript en schéma 2 | `a3dd707346293ef742068b861957ec41bf0642bd5a946eaa5ed85b0e97801614` |
| Partie TypeScript | `bd4f234ed22e65c0cb81574308174cbda16278c63ee7d4c9e8fb156025a394fc` |
| Asset Blink en schéma 2 | `2cbfe7c303c0d2e3ecea9d6f95846ec22865fb2e12cc724218bc72cda3638cff` |
| Partie Blink | `9e089e16e3fbfa1ba5ffea015071f6c6df4e35cd8d36b658c2ca953f8dd03475` |

## Vérifications terminées

La [suite Python](../tools/manuals/test_project_supplements.py) termine avec **18 tests réussis, code 0**. Le [journal final](../evidence/course-completion-0.11/project-supplements/final-checks/python-tests.log) conserve la sortie exacte. Les contrôles portent sur les octets reçus et distribués, les exemples originaux, toutes les plages de source, les déclarations de droits, les URL canoniques, les frontières du cache et les destinations de publication. Les refus de transport et de cache sont testés sans accès réseau.

Les deux reconstructions indépendantes sont réellement testées : TypeScript depuis son Markdown et sa licence, sans cache Blink ; Blink depuis son seul `.ino`, sans cache TypeScript. La reconstruction complète dans une autre arborescence temporaire reproduit aussi les fichiers distribués et compilés octet pour octet.

La [preuve de reconstruction finale](../evidence/course-completion-0.11/project-supplements/final-checks/offline-rebuild.json), datée du **7 décembre 2026 à 00:09:36 UTC**, interdit tout réseau et compare les six fichiers gelés : deux assets, deux parties et deux captures compilées. **SHA-256, tailles et dates de modification sont identiques avant/après**. Le [relevé des fichiers partagés](../evidence/course-completion-0.11/project-supplements/final-checks/shared-files-observed.json) retrouve les empreintes initiales de l'index, du registre, du pubspec et des deux helpers réutilisés.

Le premier appel du script de preuve avait une erreur de chemin vers la racine du dépôt, avant tout test ou écriture d'asset. Son [constat séparé](../evidence/course-completion-0.11/project-supplements/proof-run-initial-error.json) est conservé ; la correction de ce seul nouveau script est incluse dans le passage final réussi. Ce défaut du banc n'est pas attribué aux sources ou aux manuels.

Pour reproduire une nouvelle preuve sans remplacer celle-ci :

```powershell
python -B -X utf8 evidence/course-completion-0.11/project-supplements/verify_delivery.py --output nouvelle-verification
```

## Raccordements proposés au parent

Le [manifeste attribué](../tools/manuals/project_supplements_sources.json) fournit `schemaVersion: 1`, une liste `sources` avec `courseIds`, `documentId`, `asset`, `title`, `url`, les empreintes et les versions. La [sortie d'intégration générée](../evidence/course-completion-0.11/project-supplements/integration.json) ajoute les compteurs vérifiés et les dates des acquisitions. Les deux fichiers portent des `projectMappings` explicites ; ce sont des propositions pour le coordinateur, pas une modification déjà appliquée par l'intégrateur actuel.

| Projet existant, carnet inchangé | Source à rattacher au cours | Sélection exacte proposée | Textes existants à conserver |
| --- | --- | --- | --- |
| `typescript:typed-dom` ; `manual-project:typescript:typed-dom` | `typescript-dom-project` | `source = typescript-dom-project` ; `scope = https://www.typescriptlang.org/docs/handbook/dom-manipulation.html` ; **11 sections** | Garder `typescript-handbook` et les anciens IDs ; l'URL publique du projet reste identique. |
| `arduino:blink` ; `manual-project:arduino:blink` | `arduino-blink-source` | `source = arduino-blink-source` ; `scope = https://github.com/arduino/arduino-examples/blob/50b66a3ce1e4e5e69cd96d3af5ca41a3383b311a/examples/01.Basics/Blink/Blink.ino` ; **une section intégrale** | Garder `arduino-start` et ses six sections de préparation, les vieux IDs et l'URL publique Blink. |

Le coordinateur doit préserver `id`, `requires`, `review`, notes, brouillons et reçus existants, et reporter les seuls changements structurels retenus sur les copies du projet dans le cours et son étape. Les sourceIds antérieurs restent au registre ; un nouvel ID ne remplace pas un ancien manuel. La consultation réussie d'un fichier brut ne réécrit pas le reçu de disponibilité de l'autre URL publique du projet.

La proposition Arduino sélectionne le sketch complet, tandis que la prose de préparation reste dans son manuel d'origine. Ce choix évite d'attribuer une même licence à deux corpus différents. Le raccordement central et l'empaquetage Android restent à faire par le parent ; aucune intégration partagée, modification du pubspec, commande Flutter/Gradle/pub, création de sous-agent ou exécution des programmes importés n'a été effectuée par ce lot.

Le signal de stabilité a été transmis directement à la nouvelle session d'intégration `ses_db230b6d1ffeBzApLJeUOUbw05`, conformément à la demande du parent, par l'API officielle OpenCode `/api/session/.../prompt`. La commande `opencode.exe` a été appelée avec une liste d'arguments `subprocess`, sans interpolation de JSON par PowerShell. L'API a accepté le message `msg_24dd8ae6b001t1fHaC9GKlCDQS` en livraison `steer`, code 0. La [preuve de réception](../evidence/course-completion-0.11/project-supplements/integration-signal.response.json) accompagne le lot ; elle confirme l'acceptation du signal, pas l'exécution de l'intégration.
