# Vérification indépendante des champs `example` et `starter` — 0.11

Les contrôleurs Python et web choisissaient `starter` dès que ce champ était
présent. Un starter valide masquait alors un exemple invalide. Un starter composé
uniquement d'espaces masquait aussi le code de `example`, et un exemple vide
empêchait le contrôle d'un starter non vide.

## Correction et compatibilité

`tools/check_foundation_examples.py` et `tools/check_foundation_examples.mjs`
contrôlent désormais chaque champ dont le texte contient au moins un caractère
autre qu'un espace. Le code reste inchangé pendant l'analyse. Un champ absent ou
composé d'espaces est ignoré. Deux textes identiques sont analysés séparément afin
que les deux champs figurent explicitement dans le rapport.

Les clés historiques des rapports et leurs codes de retour sont conservés :
`0` lorsque les contrôles demandés réussissent, `1` lorsqu'une erreur est trouvée.
Les compteurs `pythonSyntaxChecked`, `javascriptSyntaxChecked`,
`typescriptSyntaxChecked` et `reactSyntaxChecked` comptent les sujets dont tous
les champs non vides passent l'analyse syntaxique. Ils ne comptent pas les champs.
`typescriptStandaloneTypeChecked` compte les sujets présentant au moins un champ
TypeScript autonome soumis au contrôle strict des types, comme auparavant même
si ce contrôle révèle une erreur. Aucun compteur historique n'est multiplié par
deux lorsqu'un sujet a deux champs.

Le nouveau tableau `fieldChecks` détaille chaque couple `id`/`field`, son langage
et son résultat `syntax` (`passed` ou `failed`). Pour TypeScript et React,
`typeCheck` précise le résultat du contrôle des types ou sa limite : `passed`,
`failed`, `project_required` ou `not_checked`. Les diagnostics de code ajoutent
`field: example` ou `field: starter` à l'identifiant du sujet.

La détection des dépendances TypeScript est réalisée par champ. Un champ qui
importe un framework reste limité à la syntaxe et figure avec son `field` dans
`frameworkProjectsRequired`. L'autre champ autonome conserve son contrôle strict
des types. Chaque champ autonome dispose de son propre fichier virtuel, afin que
les déclarations des deux programmes ne se mélangent pas.

Ces contrôles analysent la syntaxe Python, JavaScript, TypeScript et JSX/React et
les types TypeScript autonomes. Ils n'exécutent pas les exemples Python, les
composants React ou les projets de framework et ne certifient pas leurs sorties.
Ils utilisent les outils locaux ; aucune installation n'est nécessaire.

## Régressions et reproduction

Depuis la racine du projet :

```powershell
python -B -X utf8 -m unittest discover -s tools -p test_foundation_examples.py -v
node --test tools/test_foundation_examples.mjs
```

Les 10 tests Python et 15 tests web comprennent le cas `starter` valide et
`example` invalide, le cas inverse, les diagnostics par champ, les textes
identiques et distincts, les champs absents ou composés d'espaces, les starters
seuls et le comptage par sujet. Les contrôles web couvrent JavaScript, TypeScript
et React, les erreurs de types TypeScript dans chaque champ et le mélange d'un
champ de framework avec un champ autonome. Les quatre contrôles web historiques
sont conservés. Les tests CLI écrivent de vrais fichiers JSON temporaires puis
appellent les scripts réels.

## Preuves conservées

Le dossier `evidence/course-completion-0.11/example-validation/` contient les
versions des quatre fichiers contrôlés, leurs SHA-256, les commandes exactes,
les codes de retour et les sorties brutes. `run_checks.py` crée un dossier neuf
pour chaque phase et refuse d'écraser une mesure existante.

La phase `red` a été exécutée avant toute modification des deux contrôleurs :

- Python : 10 tests exécutés, 3 échecs d'assertion et 9 erreurs de sous-cas liés aux
  champs non contrôlés ou aux diagnostics encore absents ; code de retour `1`.
- Web : 15 tests exécutés, les 4 contrôles historiques réussis et 11 nouvelles
  régressions en échec ; code de retour `1`.
- Aucun des quatre fichiers n'a changé pendant cette phase.

Les résultats après correction et les mesures des exports sont consignés dans
les rapports `green/report.json` et `exports/report.json`. Les copies des exports
réels permettent de répéter l'analyse sans relancer leur génération Dart.

La phase `green` a exécuté les mêmes fichiers de tests que la phase `red` :
10 tests Python réussis (`Ran 10 tests`, `OK`) et 15 tests web réussis
(`tests 15`, `pass 15`, `fail 0`, `skipped 0`). Les deux commandes ont terminé
avec le code `0`, sans modification des quatre fichiers pendant leur exécution.

Les phases ont été lancées avec les commandes suivantes. Les noms de dossiers
de mesure sont réservés et ne sont pas réutilisables :

```powershell
python -B -X utf8 evidence/course-completion-0.11/example-validation/run_checks.py red
# Après correction des contrôleurs :
python -B -X utf8 evidence/course-completion-0.11/example-validation/run_checks.py green
python -B -X utf8 evidence/course-completion-0.11/example-validation/run_checks.py exports
```

Les outils employés sont Python 3.14.8, Node.js 26.13.1 et TypeScript 6.0.3 fourni
par VS Code. Leurs chemins, versions et empreintes sont conservés dans
`tool-inventory.json` à côté des mesures.

## Mesures sur les exports réels

Les deux exports ont été copiés octet pour octet dans `exports/export-1.json` et
`exports/export-2.json` avant leur analyse. Les quatre appels CLI ont terminé avec
le code `0`, sans erreur ni modification des contrôleurs pendant les mesures.
Tous les couples sujet/champ non vides des quatre langages figurent dans
`fieldChecks`.

| Export d'origine | Python : sujets / champs | JavaScript : sujets | TypeScript : sujets / autonomes | React : sujets |
| --- | ---: | ---: | ---: | ---: |
| `evidence/recovery/foundations.json` | 58 / 60 | 21 | 15 / 12 | 11 |
| `evidence/progression-0.10/external/verifier-tests-final-v2/live-export-inputs/foundations.json` | 78 / 80 | 30 | 21 / 15 | 17 |

Les champs Python supplémentaires sont les starters de
`machine-learning-zero-erreur` et `ai-engineering-zero-erreurs`. Les exports
contrôlés ne contiennent pas de starter non vide en JavaScript, TypeScript ou
React ; cette branche est exercée avec les fixtures des régressions CLI.
Trois puis six champs TypeScript qui importent Angular ou son environnement de
tests restent explicitement recensés comme projets requis, avec syntaxe seule.

| Copie figée | SHA-256 |
| --- | --- |
| `exports/export-1.json` | `940ce4b618ff7ee2a938b63a90783a1c4c9d682aa2e1ce224fa80b56f8595bf3` |
| `exports/export-2.json` | `e0090926426e7ca90146bc2d39d6d2a4695285bd2580ca71f7faf905408507aa` |

Pour répéter ces quatre contrôles, depuis la racine, avec les copies conservées :

```powershell
python -B -X utf8 tools/check_foundation_examples.py evidence/course-completion-0.11/example-validation/exports/export-1.json
node tools/check_foundation_examples.mjs evidence/course-completion-0.11/example-validation/exports/export-1.json
python -B -X utf8 tools/check_foundation_examples.py evidence/course-completion-0.11/example-validation/exports/export-2.json
node tools/check_foundation_examples.mjs evidence/course-completion-0.11/example-validation/exports/export-2.json
```

Les empreintes de la version qui a réussi la phase `green` sont :

| Fichier | SHA-256 |
| --- | --- |
| `tools/check_foundation_examples.py` | `17b21bead1dfa307b40543a244ee059ff29570c014ddb8b2dd24fc70e55c6ebb` |
| `tools/check_foundation_examples.mjs` | `49808cea4064f55ce80d260a098c06176cdd15d8c7ed0af633318a9d5a78bfb7` |
| `tools/test_foundation_examples.py` | `0d34411ec6ebcf4f53bb762aa02da50f0c1a30e5d7a30f8b665ae344375c5520` |
| `tools/test_foundation_examples.mjs` | `993e9993af57ff8d6bd3d612587906058663f9cca1d464b8df828aab70f531d1` |
