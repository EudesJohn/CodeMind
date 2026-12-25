# Revue indépendante — successeur, Web v3 et `angular-pro-6-1`

Date de contrôle : 2026-12-08T21:16:26.7219842Z  
Session de revue : `ses_da88b9f0bffeT2TDbOCLd1QZZO`

## Résultat

La revue indépendante confirme deux blocages distincts, sans modifier la
production, les propositions ou les verdicts existants :

1. `integration-v3.json` courant contient 15 entrées pour 9 IDs uniques. Les
   trois IDs Angular v3 sont chacun répétés trois fois. La copie dédoublonnée
   contrôlée séparément reste préparatoire et ne constitue pas une intégration.
2. Le contenu corrigé de `angular-pro-6-1` est présent dans la source courante,
   mais les trois leçons prérequises ne sont pas présentes dans le cours Angular
   généré. Le contrôle auteur enregistré retourne donc exit 2 : le contenu est
   exact, la séquence n’est pas intégrée.

Le paquet v3 reste une photographie préparatoire isolée. Aucun cours n’est
accepté ou complété par cette revue.

## Web v3

Empreintes relues :

- paquet gelé : `7761201fa85a34df3ab8e4d2d753ee615ba74abdd9044569b838fb508364a12e` ;
- manifeste courant :
  `cb48c45ad7d2d6b01cbc88415205ae07c2b07a0e48120ea486ca2afdb4a9dbee` ;
- capture indépendante précédente :
  `08b324d7ad2d380566d494a26c1edbd2874abd7dc7588ccba75cd19ddc939a65` ;
- rapport v3 précédent :
  `e43c3f42773a383f44032f7e45f2e55361ab3762a0d6ab2e05f6c14ea76cec69`.

Le chargeur des neuf objets et les reçus HTML/atelier sont réutilisés par
empreinte, sans rejeu. Ils ne rendent pas valide le manifeste courant : celui-ci
reste à 15 entrées. Il faut intégrer une version unique de 9 IDs, produire un
nouveau reçu d’intégration et obtenir ensuite l’export global final correspondant
aux octets effectivement livrés.

## `angular-pro-6-1`

La correction auteur est liée aux preuves suivantes :

- source courante :
  `ce916619d5f8aa25e7f25893e2ba19881703a5f70d767617619ae0a363089ec8` ;
- copie avant correction :
  `a75295f509a20514d2a030195ed92bb0df159a9ad645855b2d531685a36ab6a8` ;
- diff :
  `e27a4d40c9b753f6be90023c4b324d1fcd5c31d9c40a6deb9fd06ce461c7f8b7` ;
- reçu auteur :
  `e92a1a73ab4c561da2dc81f40f8b33cf250451d84c0f2b0d0ec78f6acd7c58e9` ;
- proposition v3 :
  `6a153aac126b0eb61196f461eff1d606b7c547f35a9c7cdd938a3e0b5047fdeb`.

La lecture statique confirme que le corps, l’exemple et la section correspondent
à la proposition. En revanche, les IDs
`angular-deep-v3-subject-pipe-distinct`,
`angular-deep-v3-debounce-silence` et
`angular-deep-v3-switchmap-inner-error` sont absents du cours généré et ne
précèdent pas l’usage à l’index 68. L’intégration de ces leçons et leur ordre
doivent être effectués par les chemins d’insertion autorisés, puis contrôlés sur
un nouvel export. La source courante diffère aussi de la source du paquet gelé,
ce qui impose une nouvelle liaison globale des SHA.

## Décision de revue

Les deux propres records de cette reprise sont :

- `evidence/course-finish-20261207/verification/review-records/web-v3-succession5-20261208T211626721984Z/web.json` ;
- `evidence/course-finish-20261207/verification/review-records/web-v3-succession5-20261208T211626721984Z/angular.json`.

Rapport structuré :
`evidence/course-finish-20261207/verification/web-v3-succession5-review.json`.

Les décisions restent `pending`, `finalSourceHashes` reste nul et
`canMarkCompleted` reste faux. Aucun export global final, SHA final, lecture
complète, contrôle de tous les objectifs, projets et exécutions n’a été inventé
ou déduit de la photographie v3.
