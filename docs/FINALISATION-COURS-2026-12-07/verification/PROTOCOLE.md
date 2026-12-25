# Protocole de revue indépendante des 56 cours

Session responsable : `ses_3927c0b6dea84d73ade9dd1af309ed3a`.
Coordinateur : `ses_db0618bb1ffe4up4XDK3gk0NaZ`.

La revue porte sur la demande complète et la directive active de
`docs/EXIGENCE-PEDAGOGIQUE.md`. Le sujet, les éditions, la bibliothèque standard,
les usages avancés et les projets déterminent le périmètre. Le nombre de leçons,
un import de manuel, un quiz ou un ancien test réussi ne déterminent aucun verdict.
Une limitation technique reste ouverte. Une proposition non intégrée reste une
proposition et ne compte pas comme une leçon disponible dans le cours final.

## Réservations et indépendance

Seuls `evidence/course-finish-20261207/verification/` et ce répertoire de rapports
sont modifiables par le vérificateur. Les auteurs corrigent leurs fichiers ; le
coordinateur intègre les propositions partagées. Aucun Flutter, Gradle, pub,
build, installation, téléphone ou agent supplémentaire n'est utilisé ici.
La coordination des constats et des verdicts vers les neuf sessions déjà
attribuées est autorisée par les consignes et la demande utilisateur.

## Baseline et réception d'une remise

1. Contrôler les octets des 56 inventaires et des sources conservées, la partition
   des attributions, les identifiants, les champs exportés et le catalogue signé
   par son SHA attendu. Signaler séparément les modifications courantes des auteurs.
2. Ne pas transformer l'interruption de l'export initial en un code de succès :
   son reçu de récupération et les fichiers conservés sont la preuve disponible.
3. Réceptionner un cours `ready_for_review`, sa matrice, son rapport, ses preuves,
   son journal et ses SHA. Un cours en chantier peut recevoir des constats
   préparatoires ; cela n'est ni une remise ni une acceptation.
4. Obtenir la photographie finale des leçons réellement intégrées. Une baseline
   inchangée peut être réutilisée si toutes ses dépendances sont identiques.
   Sinon, un export final lié aux sources est requis ; le vérificateur ne lance
   pas la campagne de compilation de l'intégrateur.

Pendant les écritures concurrentes, une analyse de lot porte sur une copie
isolée : sources de baseline, seuls fichiers réservés du lot superposés, et
éventuel adaptateur partagé explicitement fourni par l'intégrateur avec son
reçu et son SHA. Un manifeste lie chaque chemin logique à ses octets capturés
et à son origine. Cette copie ne vaut pas export final global. Un écart dans
le fichier d'un autre auteur en cours d'écriture ne doit pas être imputé au
cours relu dans une copie isolée. L'acceptation finale exige l'export global
stabilisé et le contrôle des octets de production réellement livrés.

L'adaptateur `ProfessionalModule` accepte maintenant `documentTopics`,
`sections` et `questions` nommés. Les questions propres remplacent les questions
génériques ; contrôler leur contenu, les distracteurs plausibles, le feedback
et les sources. Leur présence seule n'établit ni leur qualité ni la couverture.
Le reçu `integration/shared-metadata-2/verification.json` prouve un contrôle
ciblé du vrai générateur et de la conservation des IDs, sans acceptation de
cours ni validation des modifications concurrentes des auteurs.

## Contrôles automatiques et revue de fond

Le vérificateur de matrices est un contrôle de cohérence, jamais un juge de
complétude. Il ne lance pas les commandes d'auteur. Il contrôle notamment :

- identité du cours/lot ; empreintes des fichiers, inventaires, preuves et extraits ;
- maintien des identifiants historiques ; ordre et couverture des leçons principales ;
- objectifs stables, prérequis référencés et acycliques, ordre d'explication ;
- sources exactes avec corps local, sections consultées, édition et état de lecture ;
- exercices, résultats attendus, états séparés de lecture/explication/pratique/vérification ;
- reçus avec commandes ou procédures, versions, dates, sorties et codes attendus/obtenus ;
- identité de chaque programme testé et liaison à sa leçon/champ, y compris pour une preuve ancienne ;
- cas courants, limites et refus pertinents, ou justification de non-applicabilité ;
- cahier des charges et productions des projets de référence, leurs essais et revue ;
- lacunes, limites d'environnement, propositions en attente et décision indépendante.

Une réussite de ces contrôles laisse `manualReviewRequired: true`. Le vérificateur
lit ensuite réellement chaque leçon principale, l'explication des prérequis, les
sections sources pertinentes, les solutions et leurs preuves. Les passages lus
et les comparaisons faites sont enregistrés ; un inventaire automatique n'est
jamais appelé lecture intégrale. La revue contrôle la qualité du raisonnement,
l'autonomie débutant, les pièges, la validité des exercices et la couverture du
périmètre demandé, y compris les bibliothèques externes avec leurs éditions.

Les anciennes campagnes ne sont pas rejouées systématiquement. Leurs reçus et
programmes sont relus et liés par empreinte à l'extrait final exact. Si cette
identité n'est pas établie, une ancienne preuve n'est pas transférée. Les
contre-exemples ciblés nécessaires à une incertitude nouvelle restent possibles
avec les outils existants et dans la réservation du vérificateur.

## Format de liaison recommandé

Le noyau de `CONSIGNES-EQUIPE.md` est obligatoire. Les noms ci-dessous facilitent
le contrôle automatique ; un format équivalent peut être adapté sans réécrire
les preuves et sans faire passer un problème de format pour un défaut pédagogique.

Un objectif renseigne `id`, `title`, `prerequisites` (IDs d'objectifs), `lessonIds`,
`sourceReadingIds`, `exercise` (`instructions`, `expectedResult`), `evidenceIds`,
`states` (`read`, `explained`, `practiced`, `verified`) et `gap`. Une notion
requise ailleurs doit être expliquée localement avant usage ; un simple nom
d'autre cours ne ferme pas un prérequis.

Une lecture renseigne `id`, `path`, `sha256`, `locators`, `edition`, `readAt`,
`readExtent` et `status`. Les sections non lues et celles encore non expliquées
restent distinctes. Un lien web seul ne lie pas un corps effectivement consulté.

Une preuve renseigne `id`, `path`, `sha256` et `programBindings`. Chaque liaison
contient `lessonId`, `field` (par exemple `example` ou `solution`), `sha256` des
octets UTF-8 exacts exportés, `testedPath` et `testedSha256`. Un programme emballé
dans un banc doit fournir sa méthode d'extraction et son extrait conservé ; le
SHA global d'un fichier Dart ne remplace pas ce lien. Le reçu conserve les
versions, dates, commandes, attentes, sorties, codes et les catégories de cas.
Une procédure sans runtime reste identifiée comme telle et ne prétend pas avoir
exécuté un programme.

Un projet renseigne `id`, `instructions` ou leur fichier, `objectiveIds`, les
`artifacts` empreintés, les `evidenceIds`, les cas et `reviewStatus`. Les critères
du projet doivent être retrouvés dans les essais et dans la production remise.

## Décision et invalidation

Chaque verdict est conservé sous
`evidence/course-finish-20261207/verification/courses/<courseId>.json`.
Il contient le SHA de la remise auteur, l'inventaire effectivement contrôlé,
les SHA observés, les étapes réellement accomplies, les constats et les tâches
restantes. `finalSourceHashes` reste nul tant que la version finale n'est pas
acceptée. Les instantanés antérieurs sont conservés avant toute mise à jour.

`completed` exige une décision explicite `accepted`, signée par cette session,
avec date, périmètre lu, objectifs contrôlés, projets relus, preuves et
`finalSourceHashes`. Aucun script de cette réservation ne crée une acceptation.
Une signature de session est une attribution traçable, pas une signature
cryptographique. La liaison par SHA est vérifiée de nouveau au moment où
l'intégrateur consomme la décision. Une modification de source, de matrice,
d'inventaire ou de preuve invalide cette décision jusqu'à nouvelle revue.

Les états `not_started`, `in_progress`, `changes_requested` et `blocked`
conservent leurs lacunes. Les tests négatifs du vérificateur couvrent de vrais
fichiers altérés et des matrices rompues ; ils ne certifient aucun cours. La
revue du cours ne certifie pas les productions futures des apprenants.
