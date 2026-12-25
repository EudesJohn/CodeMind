# Intégrations effectives du deuxième coordinateur

Ce journal distingue les objets disponibles dans les sources, leurs contrôles
techniques et la revue pédagogique indépendante. **Aucun cours accepté.**
Les sources modifiées ne sont pas dans l'APK 0.10.0+13 déjà installé.

## Responsabilités et continuité

Coordination exclusive : `ses_27ae94177fd747cbbdce614ee20ff82e`.
Vérification indépendante : `ses_49002a583a4cc6770a0398519e06515a`.
Les signataires et décisions historiques du premier vérificateur restent intacts.
Les successeurs web, languages, operations et mobile ont été démarrés après les
arrêts explicites des propriétaires précédents et contrôle des SHA. Les reçus
sont `coordination-state-2.json`, les manifestes de lots et `assignments.json`.
Les notifications manquantes du relais principal ont été terminées avec leurs
IDs persistants ; le vérificateur saturé a été explicitement écarté de la reprise.

## Implémentation intégrée et vérifiée

| Lot intégré | Ajouts | Contrôle de la photographie | Résultat observé |
| --- | ---: | --- | --- |
| Web + languages | 6 + 14 | `integration/first-integrated-20261207T113856621893Z/verification.json` | code 0, 219 contrôles, 6 568 IDs |
| Operations retenu | +17 | `integration/first-integrated-20261207T115057824724Z/verification.json` | code 0, 304 contrôles, 6 585 IDs |
| Python + TypeScript | +7 +6 | `integration/first-integrated-20261207T120144952876Z/verification.json` | code 0, 373 contrôles, 6 598 IDs |
| Data-ai retenu | +19 | `integration/first-integrated-20261207T121909757001Z/verification.json` | code 0, 474 contrôles, 6 617 IDs |

Chaque chemin relatif de cette table part de
`evidence/course-finish-20261207/`. Les quatre photographies sont immuables.
Elles superposent à la baseline uniquement les remises auteur identifiées et
les fichiers partagés capturés avec leurs origines et SHA. Ce sont des contrôles
d'intégration isolée, **pas un export final global** des auteurs en écriture.
Les 6 548 IDs initiaux et leur ordre relatif sont conservés ; les 69 nouveaux
IDs sont principaux et insérés aux ancres vérifiées. Les textes/exemples sont
comparés aux propositions, avec liaisons des programmes exactement identiques.

Les objets vivent dans `app/lib/data/completions/` et les registres
`course_additions*.dart`, raccordés au catalogue. L'insertion refuse collisions,
ancres absentes, cycles et prérequis déclarés après usage. Le contrôle des IDs
n'est pas une preuve que tous les prérequis conceptuels ont été expliqués.

## Corrections partagées réalisées

Les vingt-deux premières corrections comprennent axes Flexbox, contexte `ref`
Vue, consignes browser `fill`/`select` lisibles, quatorze exemples complets
Java/Go/Kotlin/COBOL et quatre corrections Terminal/Git/Pod/Docker. Les exemples
natifs nouvellement changés ont été remis à l'auteur languages pour essais
ciblés ; leur intégration seule ne crée aucun reçu d'exécution.

La deuxième étape retire la dépendance obligatoire JavaScript du cours TypeScript,
qui possède déjà ses préliminaires locaux, et retire le quota de cent du test
JavaScript, sans retirer ses vrais contrôles d'exécution. Les trois corrections
mobiles partagées sont appliquées : Future Dart autonome sans `lireFichier`
indéfini, question Swift limitée à la plateforme décrite, installation Pygame
alignée sur 2.6.1. Aucune installation n'a été faite par ces substitutions.

La troisième étape lie deux premières leçons de prompts aux locateurs réellement
conservés et corrige quatre locateurs Docker/Kubernetes après lecture du paquet
disjoint `evidence/relay-resume-1bbcb26c/docker-locators/`. Le nombre exact restant
était quatre, et non cinq ; une constante homonyme d'un autre fichier était hors
cible et n'a pas été modifiée. Les champs et leurs autres références sont préservés.

## Revue indépendante et défauts traités

Le vérificateur a lu les vingt premiers objets intégrés, l'algorithme et les
registres, rapproché les 56 inventaires et constaté les liaisons de programmes
conservées : `verification/first-integration-review.json`. Sa portée reste celle
indiquée dans ce reçu, sans lecture finale de tous les cours ni des PDF.

Son contre-exemple cosinus sur les magnitudes `1e200` et `1e-200` a empêché
l'intégration de l'ancien programme. La version stable
`968b4b988b3c3dec6cb0934a1d73f4946da8e28a75842a51b00781e9ae055de5`
est maintenant intégrée ; les 21 cas auteur et cinq nouveaux cas indépendants
sur ce programme sont conservés. Aucun test historique n'a été rejoué pour
réétiqueter les résultats. Ce calcul local ne produit aucun embedding distant.

Le prédicat du rapport global est resté strict. Après changement du vérificateur,
sept fixtures de la fonction installée passent, dont refus de l'ancienne signature :
`integration/report-acceptance-20261207T113857065384Z/verification.json`.
Aucun vrai verdict n'a été créé ou accepté par ce contrôle.

## Objets encore retenus avant intégration

- Operations : remoting PowerShell sans préliminaires/configuration complète,
  StatefulSet/DaemonSet incomplets et atelier réseau dépendant de ces fixtures.
  Demande de version v2 transmise au même successeur, v1 conservée.
- Mobile : quinze objets v1 relus ; borne de score Roblox dépassée à 999999,
  plusieurs locateurs documentaires absents et ordre des préliminaires Observation
  à préciser. Version v2 demandée, aucune ancienne proposition réécrite.
- Data-ai : une leçon Power Query M attend la lecture du corps de spécification
  `try`, distincte de l'index d'erreurs ; la correction d'installation ML attend
  également une liaison au corps exact de `venv` effectivement lu.

Les runtimes absents, éditions différentes, projets incomplets, sources non lues,
pratiques autonomes non éprouvées et graphes conceptuels incomplets restent dans
les matrices et les verdicts. Ils ne sont pas fermés par le nombre d'ajouts.

## Travail à poursuivre

Continuer les ajouts et corrections v2 dans les réservations, terminer les projets
et bibliothèques selon les sources, examiner les 17 objets operations et 13 core
puis les 19 data réellement intégrés. Stabiliser ensuite les remises pour un
export central final lié à tous les octets de production. Une acceptation se fait
par cours après revue indépendante complète, jamais depuis cette table.
