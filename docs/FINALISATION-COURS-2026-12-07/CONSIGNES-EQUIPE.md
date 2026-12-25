# Finalisation des 56 cours — consignes de travail

## Demande et responsabilité

Nouvelle demande explicite de l'utilisateur après installation de 0.10.0+13 : lancer plusieurs agents pour terminer chaque cours, un autre pour vérifier, et tenir un rapport du parcours minutieux du travail afin d'identifier les cours réellement finis. Cette phase ne doit pas être confondue avec la compilation Android déjà livrée.

Coordinateur actif initial de cette phase : `ses_db0618bb1ffe4up4XDK3gk0NaZ`. Le manifeste `evidence/course-finish-20261207/assignments.json` et le rapport `docs/SUIVI-FINALISATION-COURS-2026-12-07.md` donnent les propriétaires et leurs relais. Un seul intégrateur possède les fichiers partagés et les commandes Flutter/Gradle. Aucun autre agent ne compile Android, ne lance Flutter/pub, ne réinstalle l'application ou ne modifie le téléphone.

Lire la directive ACTIVE au début de `docs/EXIGENCE-PEDAGOGIQUE.md`, puis `docs/PROGRESSION-SANS-QUOTA-0.10.md`. Les sections historiques des anciens rapports ne rétablissent ni quota de 100 leçons, ni obligation de dix modules, ni revendication de maîtrise.

## Ce qu'il faut effectivement réaliser

Cette mission comprend des modifications et des vérifications, pas seulement un plan ou une liste d'audit. Pour chacun de vos cours :

1. Lire toutes les leçons principales et les modules du parcours attribué dans l'inventaire de départ et les sources. Examiner les exemples, explications, prérequis, quiz, carnets, lectures et projets. Ne pas appeler « relu » un titre seulement inventorié.
2. Définir le périmètre du cours et l'édition des sources : départ de zéro, prérequis expliqués dans le cours, bases, pratique, diagnostic, projets, référence/bibliothèque standard et approfondissements propres au sujet. Ne pas réduire artificiellement le périmètre déjà demandé pour pouvoir annoncer une fin.
3. Construire la matrice des objectifs et de couverture : objectif stable, prérequis, source exacte effectivement lue, leçon(s), manipulation/exercice, résultat attendu, preuve d'exécution/relecture, état et manque concret. Les sections du manuel pertinentes pour ce périmètre sont parcourues et liées ; les sections non lues restent distinctes.
4. Corriger les défauts et compléter les apprentissages manquants. Une notion doit être expliquée avant d'être utilisée. Les références et les exemples sont fondés sur les corps réellement consultés ; les originaux documentaires ne sont pas réécrits. Les adaptations pédagogiques restent identifiées comme telles.
5. Vérifier les programmes/exercices exacts avec les outils déjà présents, les entrées normales, limites et refus pertinents. Conserver commandes, versions, attentes, sorties, codes, dates et empreintes. Réutiliser une preuve antérieure seulement lorsque le programme exact est identique ; consigner cette liaison au niveau de l'extrait, pas seulement du fichier global.
6. Préparer et éprouver le projet de référence depuis ses consignes, puis transmettre ses productions et essais à la revue indépendante. Cela ne certifie pas les productions futures des apprenants.
7. Relire après correction et transmettre le lot au vérificateur indépendant. Répondre aux défauts qu'il confirme ; persister sur les tâches réalisables. Une limite d'environnement non résolue doit rester visible avec la procédure précise, sans inventer un succès.

Un simple lien, un import de manuel, un quiz, des tests Flutter ou un nombre de leçons ne constituent jamais une preuve d'achèvement pédagogique. Le nombre d'objectifs vient du contenu, sans minimum artificiel. Les variantes répétitives ne deviennent pas de nouvelles notions obligatoires.

## Répartition des fichiers

Huit lots couvrent exactement les 56 cours, une fois chacun. Leurs fichiers `curricula/*.dart` sont réservés à un seul lot. Ils sont listés dans `assignments.json`. Ne pas formater ou réécrire un fichier possédé par un autre lot.

Le coordinateur possède exclusivement : `catalog.dart`, `course_foundations.dart`, `professional_curriculum.dart`, les trois fichiers `foundations_languages.dart`, `foundations_frameworks.dart`, `foundations_applied.dart`, l'extension systèmes existante, `foundation_courses.dart`, les index/assets documentaires, les outils communs, les tests communs, README et le rapport global. Les agents ne les modifient pas directement.

Pour une correction dans un fichier partagé, écrire dans votre propre dossier `proposals/` une proposition exacte : chemin, SHA initial, cours/ID/champ, ancien texte, nouveau texte, justification et sources/preuves. Pour de nouvelles leçons, fournir des objets Dart `Lesson` ou `FoundationTopic` complets dans `proposals/`, hors `app/lib`, avec leur emplacement d'intégration et leurs prérequis. L'intégrateur les raccorde dans le bon ordre. Ne pas déplacer une notion avancée dans les premiers pas uniquement parce que le modèle FoundationTopic est commode.

Chaque agent possède son dossier `evidence/course-finish-20261207/<lot>/` et ses propres rapports `docs/FINALISATION-COURS-2026-12-07/<lot>/`. Il peut y écrire bancs, exemples de projets, journaux, matrices et propositions. Les scripts Dart de preuve hors package utilisent explicitement le package_config de `app/.dart_tool` et le SDK déjà installé ; pas de `pub get` implicite.

Le vérificateur possède uniquement `evidence/course-finish-20261207/verification/` et `docs/FINALISATION-COURS-2026-12-07/verification/`. Il ne corrige pas la production ni ne lance une seconde compilation. Les auteurs corrigent ses constats dans leurs réservations.

## Sources et environnement

Le départ est l'APK 0.10.0+13 installé et ses sources : 56 cours, 715 premiers pas, 2 048 étapes guidées, 4 500 compléments, 75 manuels, 64 projets sourcés. Le catalogue de départ est `evidence/course-completion-0.12/final-catalog.json`, SHA-256 `1efe881759ffc3ba74f1ef3dfe444df5ad8996abb82a5e886efdfaaab760b0f7`. Les 6 548 activités et leurs identifiants restent préservés ; aucun reset, nettoyage global ou suppression de brouillons.

`evidence/course-finish-20261207/baseline/` contient les inventaires complets et leurs empreintes. `evidence/quality-execution-0.12/`, `evidence/quality-review-0.12/`, `docs/FINALISATION-COURS-0.11.md` et les rapports de progression contiennent des essais réutilisables : ne pas rejouer systématiquement les campagnes déjà établies. Les défauts PHP/ML signalés dans les anciens audits sont corrigés dans la baseline ; vérifier leur état avant de les annoncer ouverts.

Les textes et index locaux sont dans `app/assets/manuals/`, les PDF fournis et leurs lectures dans `app/assets/documentary/`. Consulter les corps, pas seulement les métadonnées. Pour de nouvelles pages externes, utiliser les outils réseau existants et leurs limites : `tools/documentary/network.py`, HTTPS/TLS, proxy configuré si requis. Conserver les octets, la date, l'URL exacte et le SHA. Ne pas acquérir des milliers de pages sans besoin d'apprentissage identifié ni droit établi.

Outils déjà présents : Flutter/Dart `D:\tools\flutter` (Dart 3.10.3), Java Android Studio `C:\Program Files\Android\Android Studio\jbr`, Kotlin dans Android Studio, Python 3.14, Node/TypeScript et Chromium locaux, outils natifs portables et environnement ML isolé décrits dans les preuves existantes. PHP et Clang ont déjà leurs chemins dans les reçus. Chercher ces chemins existants avant de déclarer un outil absent. Aucune installation globale de runtime, mise à jour de SDK, appel payant de modèle, déploiement, action en production ou matériel réel sans coordination. Les bibliothèques externes ont leur propre version et leur propre manuel.

## Journal minutieux et états

Chaque lot tient `worklog.jsonl`, journal append-only : date, courseId, action précise, fichiers/sections/IDs parcourus, constat, correction, commande ou preuve et résultat. Une lecture par échantillon doit être marquée comme telle. Ne pas annoncer la lecture intégrale de 261 733 sections à partir d'un inventaire automatique.

Pour chaque cours, fournir `courses/<courseId>.json` et un rapport Markdown lisible. Le noyau attendu est :

```json
{
  "courseId": "identifiant",
  "lot": "identifiant-du-lot",
  "status": "in_progress",
  "scope": {"description": "perimetre explicite", "sourceEditions": []},
  "reviewedLessonIds": [],
  "objectives": [],
  "sourceReadings": [],
  "changes": [],
  "executionEvidence": [],
  "referenceProjects": [],
  "openItems": [],
  "sourceHashes": {},
  "readyForIndependentReview": false
}
```

États autorisés : `not_started`, `in_progress`, `ready_for_review`, `changes_requested`, `blocked`, `completed`. Un auteur peut remettre `ready_for_review`, jamais s'attribuer seul `completed`. Chaque objectif précise au minimum ID/titre, prérequis, locateurs des sources, IDs des leçons, exercice et vérification, états séparés de lecture/explication/pratique/vérification et lacune éventuelle. Ajouter tous les détails utiles, sans inventer une précision non observée.

`completed` exige une décision signée par la session du vérificateur, liée aux SHA finaux, avec le périmètre effectivement couvert, tous les objectifs obligatoires expliqués/exercés/vérifiés, un ordre de prérequis cohérent et les projets de référence relus. Les exclusions doivent être justifiées par le sujet/version, jamais par la seule difficulté du travail. La revue complète du cours n'équivaut pas à une certification professionnelle des apprenants.

Une limite matérielle ou un programme non exécuté reste `openItems`/`blocked` selon son effet ; aucune conversion automatique en « terminé ». Les outils de rapport ne doivent pas fabriquer un statut completed depuis les compteurs historiques.

## Coordination et continuité

Ne pas créer d'autres agents sans répartition approuvée par le coordinateur ; les huit auteurs et le vérificateur sont déjà lancés. Signaler rapidement les modifications nécessaires dans les fichiers partagés, les collisions possibles et les vrais blocages. Envoyer les remises au coordinateur actif, avec la matrice, les SHA, commandes, preuves, limites et propositions. L'API synthetic peut servir à cette coordination explicitement autorisée.

À l'approche de 85 réponses, préparer un relais détaillé avant la limite 100 : travaux terminés, lignes/IDs réellement relus, écritures réservées, tâches suivantes et processus actifs. Ne pas attendre l'échec. Le coordinateur prépare le successeur et transfère explicitement les propriétaires ; aucun ancien parent saturé n'est requis.

Après stabilisation des lots, l'intégrateur contrôle les identités/sauvegardes, raccorde les ajouts, exécute les tests appropriés et régénère l'inventaire. Il réserve seul toute éventuelle compilation ultérieure. Cette phase ne doit pas remplacer ni réétiqueter les preuves de l'APK 0.10 installé.
