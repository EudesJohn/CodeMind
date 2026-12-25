# Reconsulter les consignes des projets

Le contrôle initial a trouvé cinq projets publiés avec `accessStatus=unavailable`, sans `accessedAt`, titre ou empreinte. Leur erreur indique « Aucune copie de consultation locale disponible. ». Cet état ne prouve pas une indisponibilité HTTP : aucune nouvelle consultation ne doit être attribuée à ces anciens reçus.

Le nouvel outil [`recheck_project_sources.py`](../tools/manuals/recheck_project_sources.py) consulte les URL publiques des projets existants et produit un lot séparé de reçus. Il ne modifie ni le registre, ni l’index de l’application, ni les carnets, ni les manuels. Les pages consultées restent des preuves dans `evidence/` ; leurs textes ne deviennent pas des ressources distribuées dans l’application.

## Acquisition

Depuis la racine, cette commande reconsulte les projets sans reçu de réussite daté et vérifiable :

```powershell
python -B -X utf8 tools/manuals/recheck_project_sources.py `
  --output evidence/course-completion-0.11/project-consultations
```

Le dossier de sortie doit être nouveau. Un projet précis peut être demandé avec `--project flutter:first-app`, et plusieurs options `--project` peuvent être données. Les identifiants et URL proviennent de l’index publié ; une identité inconnue est refusée avant la création du dossier.

Le téléchargement utilise le proxy configuré, la vérification TLS et une liste d’hôtes explicite. Une redirection vers un autre éditeur reste à examiner séparément. Les erreurs conservent leur date et, pour HTTP, leur code ; les messages internes du proxy ne sont pas copiés dans les reçus. Une réponse vide, une page de connexion, une page de blocage, une erreur 404 servie avec un statut HTTP de réussite ou un contenu non HTML ne sont pas annoncés comme des consignes accessibles.

Un reçu réussi fournit l’URL demandée, l’URL finale, le titre observé, la date et le SHA-256 des octets conservés dans `responses/`. Il prouve la consultation de cette réponse, pas la qualité ou l’actualité pédagogique des consignes. La lecture des instructions et leurs correspondances avec les passages locaux restent nécessaires.

## Raccordement par le coordinateur

La fonction `merge_receipts(index, bundle, evidence_root)` valide les preuves et renvoie une nouvelle structure en mémoire. Elle ne publie aucun fichier. Le coordinateur peut l’appeler après son intégration documentaire, puis enregistrer l’index avec son mécanisme habituel :

```python
import json
from pathlib import Path
from recheck_project_sources import merge_receipts

folder = Path('evidence/course-completion-0.11/project-consultations')
bundle = json.loads((folder / 'consultations.json').read_text(encoding='utf-8'))
updated_index = merge_receipts(index, bundle, folder)
```

Le module se trouve dans `tools/manuals/`, comme l’intégrateur. Seuls cinq champs changent : `accessStatus`, `accessedAt`, `observedTitle`, `sha256` et `error`. L’identité du cours et du projet, l’URL publique, les portées locales `scope` et `until`, les prérequis et les revues de réalisation sont conservés. Les deux emplacements des projets, directement dans le cours et dans l’étape « projets », reçoivent le même reçu. Les notes conservent leur clé `manual-project:<cours>:<projet>`.

La fusion refuse une identité dupliquée ou inconnue, une URL qui a changé, des octets altérés, un chemin de preuve non prévu, une date sans fuseau, un lot marqué non publiable et le remplacement d’un reçu plus récent. L’acquisition recontrôle aussi les identités/URL à sa fin : une modification de la cible pendant le téléchargement rend le lot non publiable. Une lecture réussie ne modifie jamais `executionStatus`.

## Vérifications du nouvel outil

La commande suivante a terminé avec **8 tests réussis**, code 0 :

```powershell
python -B -X utf8 -W error::ResourceWarning -m unittest discover `
  -s tools/manuals -p test_recheck_project_sources.py -v
```

La sortie, les dates et les empreintes des deux fichiers vérifiés sont conservées dans `evidence/course-completion-0.11/project-recheck-tests-2.json`. Les cas couvrent la conservation des carnets et portées, les copies des étapes, les dates anciennes, les cibles modifiées, les preuves altérées ou affectées à un autre projet, les pages de blocage et la confidentialité des erreurs réseau. Ce résultat vérifie l’outil avec un transport contrôlé ; les résultats des consultations Internet restent dans leur propre lot de preuves.

## Lot de réparation préparé pour l’intégration

Huit réponses complètes sont conservées dans `evidence/course-completion-0.11/project-repairs-delivery/`, avec leur fichier `consultations.json`. Quatre projets conservent leur URL : Java, SwiftUI Landmarks, TypeScript DOM et Angular First App. Quatre remplacements sont proposés dans `project-patches.json` : Pygame Chimp, l’atelier Docker et Blink visent leurs mêmes consignes dans les dépôts officiels figés ; Flutter vise le chapitre exact `create-an-app` déjà distribué, avec une portée locale identique à cette URL.

Le contrôle `verification.json` confirme les huit empreintes et la fusion en mémoire après ces quatre corrections de cible, sans modification de l’index publié. L’identité des projets, les carnets et les autres champs pédagogiques sont conservés. L’ancienne campagne des URL initiales reste dans `project-consultations/` : ses échecs ne sont pas effacés ni transférés aux nouvelles URL.

Une réponse Apple accessible fournit ici une coquille HTML pour un navigateur avec JavaScript. La recherche a consulté séparément les vraies étapes DocC, où Apple déclare Landmarks historique. Le reçu de réussite ne signifie donc ni des consignes embarquées, ni un projet SwiftUI actuel validé. Les nouvelles copies des consignes TypeScript DOM, Angular Homes et du sketch Blink sont confiées à des lots d’acquisition distincts ; leurs droits et leur intégrité gardent leurs propres preuves.

## Contrôle des projets après publication

Le contrôle avec la méthode Dart de production `ManualDocument.forProject` a terminé avec **six projets sur six réussis**, code 0, sur l’index publié SHA-256 `b4c5aa1da398b6e1823dfb7239c2a67834593a13cc6a1bbb218e29dd5202b4e2`. L’index et le lecteur sont restés stables pendant cette vérification. Les octets de seize parties locales ont aussi été comparés à leurs empreintes déclarées.

| Projet existant | Sections sélectionnées | Blocs de code présents |
| --- | ---: | ---: |
| Angular `first-app` | 140 | 75 |
| Arduino `blink` | 1, sketch intégral | 1 |
| Docker `workshop` | 57 | 72 |
| Flutter `first-app` | 10 | 6 |
| Java `first-application` | 23 | 41 |
| TypeScript `typed-dom` | 11 | 11 |

Les résultats sont conservés dans `evidence/course-completion-0.11/project-readings-after/verification.json`, avec la commande, sa sortie, les données et la méthode Dart réellement exécutée. La reproduction utilise un nouveau dossier de sortie :

```powershell
python -B -X utf8 evidence/course-completion-0.11/verify_project_readings.py `
  --output evidence/course-completion-0.11/project-readings-after
```

L’état antérieur, où TypeScript, Angular et Flutter ne sélectionnaient aucun passage et où Blink ne fournissait aucun bloc de programme complet, reste dans `project-readings-before/`. Les titres seuls qui accompagnent certains chapitres Java et TypeScript restent des éléments documentaires légitimes ; la réussite exige des passages sélectionnés et du code original présent, sans transformer chaque titre en exercice. Ce banc confirme la sélection et l’intégrité des corps ; il n’exécute aucun projet et ne charge pas le bundle Flutter/Android. Ce dernier contrôle reste dans la campagne centrale.
