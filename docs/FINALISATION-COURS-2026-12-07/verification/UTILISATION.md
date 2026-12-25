# Utiliser les contrôles indépendants

Les scripts résident dans la réservation du vérificateur et écrivent uniquement
dans celle-ci. Ils lisent les fichiers des auteurs sans les modifier. Ils
n'exécutent aucune commande provenant d'une matrice. Aucun de ces scripts ne
crée de décision `accepted` ou de cours `completed`.

Depuis la racine du dépôt, avec Python déjà installé :

```powershell
python evidence/course-finish-20261207/verification/check_baseline.py
python evidence/course-finish-20261207/verification/test_verifier.py
python evidence/course-finish-20261207/verification/verify_matrices.py --all
python evidence/course-finish-20261207/verification/audit_existing_evidence.py
```

`check_baseline.py` compare les inventaires et les sources conservées, les
identités, les réservations et le SHA du catalogue attendu. Il signale
séparément les différences des sources courantes, normales pendant le chantier.
Il ne recompile ni n'exporte le catalogue et ne prouve pas la pédagogie.

`test_verifier.py` conserve ses fixtures et chaque résultat sous `test-runs/`.
Le rapport courant est `validator-test-results.json`. Les cas négatifs altèrent
de vrais fichiers de fixture, des références, des graphes et des décisions.
Le premier résultat négatif dû aux CRLF des fixtures est conservé ; la correction
porte sur l'écriture des fixtures, sans normalisation cachée des preuves.
Les reçus synthétiques portent explicitement ce nom et ne servent jamais de
preuves d'exécution d'un cours.

`verify_matrices.py --all` écrit `matrix-scan.json` et un instantané sous `scans/`.
Il contrôle aussi les brouillons pour exposer leurs manques, mais son code de
sortie ne refuse par défaut que les remises incohérentes. Un code 0 avec zéro
remise signifie seulement qu'aucune remise incohérente n'a été trouvée.
`--strict` fait échouer aussi les brouillons incomplets. La clé
`consistencyPassed` de chaque cours reste distincte des états de revue.

Pendant les écritures concurrentes, `reviewSnapshot: {path, sha256}` peut lier
la matrice à un manifeste de copie isolée. Celui-ci précise `snapshotType`
(`isolated_lot` ou `final_global`), `lot` et `sourceFiles`. Chaque chemin logique
de production y pointe sur `{path, sha256, origin}` dans les captures du lot.
Les origines admises sont `baseline`, `author` (fichier réservé à ce lot) et
`shared_integration` avec son `integrationEvidence: {path, sha256}`. La copie
contient toutes les dépendances de la bibliothèque de baseline. Les ajouts
partagés non encore décrits par ce schéma demandent un contrôle explicite de
provenance ; ils ne doivent pas être ignorés pour obtenir un succès.

Le contrôle compare les sources de l'export aux captures, sans exiger que les
autres fichiers d'auteur en cours d'écriture coïncident avec la copie. Le
résultat porte `sourceContext: isolated_lot` et
`finalGlobalSnapshotRequired: true`. Une décision `completed` basée sur cette
copie est refusée par `ISOLATED_SNAPSHOT_CANNOT_COMPLETE`. Un manifeste
`final_global` doit aussi correspondre aux octets de production courants.
Les huit nouveaux cas de snapshot portent le total éprouvé du validateur à
53, dont 47 négatifs ; les anciennes preuves ne sont pas rejouées.

L'option `--initialize-pending-verdicts` crée seulement les dossiers de décision
manquants. Elle ne remplace jamais un verdict existant et ne transforme aucun
compteur en état pédagogique. Elle a déjà été utilisée à l'initialisation.

Le contrôle de décision `validate_acceptance(...)`, importable depuis
`verify_matrices.py`, consomme une décision manuelle déjà existante, avec la
matrice auteur, son inventaire final, la baseline et l'affectation. Il vérifie de
nouveau la cohérence de la remise et les SHA de la décision, des sources, des
productions et des journaux de lecture. Il ne crée pas la signature, ne lit pas
à la place du vérificateur et n'a aucun pouvoir d'acceptation autonome.

`audit_existing_evidence.py` réconcilie les empreintes d'anciens extraits et
reçus ; il ne lance pas les anciennes suites. Ses résultats portent les limites
des preuves d'origine, notamment les fragments seulement exécutés par un banc
partiel et les manipulations non exécutées dans leur environnement natif.

Les noms de champs du [protocole](PROTOCOLE.md) sont une représentation de
contrôle. Une matrice équivalente doit être adaptée explicitement, sans confondre
un problème de format avec une absence réelle d'apprentissage ou de preuve.

Les lectures réelles sont dans `readings/`, leurs instantanés empreintés dans
`review-records/`, et les verdicts courants dans `courses/`. Les lectures de la
baseline restent distinguées des versions finales. `attach_review.py` n'attache
que des constats `in_progress`, `changes_requested` ou `blocked` rédigés par la
session indépendante, et conserve l'ancien verdict. `record_event.py` ajoute
au journal append-only les actions et fichiers de preuve effectivement liés.

`coordinate.py` transmet les constats explicitement autorisés aux sessions déjà
attribuées ; il ne crée aucun agent. Chaque texte transmis et accusé de réception
est conservé dans `coordination.jsonl`.

`probe_report_gate.py` a reproduit une lacune du prédicat de consommation de
décision du rapport global, en compilant seulement sa fonction pure extraite par
AST. Il n'exécute pas le rapport et n'écrit pas ses fichiers. La proposition
`proposals/refresh-progress-acceptance.json` contient ancien/nouveau texte, SHA
initial et justification ; le `.diff` associé est réservé à l'intégrateur.
`prepare_acceptance_proposal.py` a éprouvé ce remplacement sur six cas ciblés.
La proposition ne constitue pas son intégration et n'a accepté aucun vrai cours.
