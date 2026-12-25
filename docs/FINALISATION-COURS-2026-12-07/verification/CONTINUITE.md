# Continuité de la vérification indépendante

Responsable actif : `ses_3927c0b6dea84d73ade9dd1af309ed3a`.
Parent actif : `ses_db0618bb1ffe4up4XDK3gk0NaZ`.
Ne créer aucun agent supplémentaire. Les attributions et les huit sessions
d'auteur sont dans `evidence/course-finish-20261207/assignments.json`.

## Périmètre d'écriture et règles

Seuls `evidence/course-finish-20261207/verification/` et
`docs/FINALISATION-COURS-2026-12-07/verification/` appartiennent à cette session.
Production et fichiers des auteurs en lecture seule. Aucun Flutter, pub, Gradle,
build, installation ou téléphone. Lire les consignes déjà chargées et le protocole
sans confondre inventaire, lecture et achèvement. Ne jamais attribuer `completed`
à partir de compteurs, d'un `passed` d'auteur ou de la seule présence d'une matrice.

## Travaux conservés

- Baseline contrôlée : 56 inventaires, 39 sources préservées et catalogue attendu
  intègres ; résultat `baseline-check.json`. L'export initial interrompu n'a pas
  de code de sortie inventé.
- Protocole et mode d'emploi créés. `verify_matrices.py` lit toutes les matrices,
  contrôle SHA/extraits/prérequis/sources/essais/projets, ne lance aucune commande
  d'auteur et ne signe aucune acceptation. `test_verifier.py` : dernier résultat
  53 cas dont 47 négatifs, zéro échec. L'ancien résultat CRLF défectueux est gardé.
  Les huit nouveaux cas portent sur les copies isolées et l'interdiction de les
  utiliser comme acceptation finale. Ne pas rejouer ces essais au redémarrage.
- `existing-evidence-audit.json` : 18 champs exacts de baseline et 77 fichiers de
  preuves précédents intègres ; 18 variantes PHP exactes ; 3 SHA ML conservés.
  Aucun ancien test relancé. 56 inventaires de traçabilité par ID disponibles.
- 56 verdicts initiaux créés sous `courses/`. Tous sont sans accord final. Git,
  PHP, ML, Django et Node ont des constats `in_progress` liés aux instantanés de lectures sous
  `review-records/`. Les versions antérieures des verdicts sont archivées.
- Git : 23 leçons de baseline lues dans leurs champs textuels ; carnet partagé
  lu une fois en entier et identité vérifiée entre les dix modules ; cinq corps
  de sections documentaires DESCRIPTION lus. Constats : remote non préparé,
  bisect demandé sans procédure enseignée, récupération sur un placeholder.
- Nouveau contrôle ciblé Git enregistré dans `git-baseline-probe.json` et
  `targeted-checks/git-origin-20261207T101825539601Z/receipt.json` : Git 2.56,
  dépôt local isolé avec commit, aucun remote, les trois commandes exactes de
  `git-pro-5-1` refusent avec 128 pour origin/origin-main absents. Pas de modification
  du dépôt de travail ni de campagne ancienne rejouée.
- PHP : champs sélectionnés de `php-pro-8-1`, ancien reçu et sections documentaires
  json_decode/property_exists/is_int/stdClass relus. Défaut objet/liste corrigé,
  non rouvert. Projet de sauvegarde demandé non prouvé par le décodeur en mémoire.
- ML : PCA expliqué et code lus, remise écrite ancienne 87-107 relue. Ancien
  finding PCA execution pending dépassé par cette remise. Traces brutes des
  commandes/stdout/stderr/codes non liées dans cette remise : à retrouver, sans
  réexécuter une vieille suite pour réétiqueter l'historique.
- Protocole transmis aux huit auteurs + parent. Constats PHP/ML transmis à
  web/data-ai/parent, constats Git à opérations/parent. Accusés dans
  `coordination.jsonl`. Le lot core a signalé son travail en cours, sans remise.
- Mise à jour `ProfessionalModule` prise en compte : documentTopics/sections/questions
  nommés. Reçu `integration/shared-metadata-2/verification.json`, corps du banc
  1060-1115 et adaptateur 245-368 examinés ; SHA du log et du générateur capturé
  identiques à la production observée (`2c2f55bc...`). Pas de nouvelle exécution.
- Lacune reproduite dans le prédicat pur du rapport global, en l'extrayant par
  AST sans exécuter le script ni ses écritures : il accepterait une fixture avec
  le bon nom de session mais aucune revue manuelle/date/scope/preuves. Reçu
  `report-acceptance-probe.json`. Aucun vrai cours accepté. Proposition exacte
  à intégrer par le parent : `proposals/refresh-progress-acceptance.json`, `.diff`
  et fonction `valid_acceptance.py` ; six cas ciblés passent. SHA du fichier
  partagé initial : `50110dc3cfafd0729b7d9cc541f5ea088b87d8d62567ea48e364b0177f264e43`.
  Proposition transmise et accusée ; ne pas supposer son intégration.
- Relais web reçu et lu entièrement. Nouvelles preuves PHP/Django/Node examinées
  sans exécuter leurs suites ; capturées sous
  `incoming/web-20261207T105833065931Z/`. Rapport
  `web-project-evidence-review.json`, nouveau script `audit_web_handoff.py` déjà
  exécuté avec exit 0. Quatre extraits exacts/testés, projet PHP et deux fichiers
  Node aux SHA reçus ; 39 sources isolées intègres et autorisées. Ne pas rejouer.
- PHP : ancien constat du projet de sauvegarde **partiellement traité** par le
  nouvel importeur de fichier, 11 refus avec SHA avant/après inchangés et 3 succès
  aux SHA de résultat attendus. Limites sur refus de fichier absent (assertion du
  banc seulement), publication essayée sur dossier et diagnostics non assertés.
- Django : service transactionnel/extrait exactement liés. 13 tests/concurrence/
  restauration UTF-8 dans le reçu, sans nouveau run. Manque de liaison historique
  pour tests/modèles/vues/settings/templates/migrations/probe ; la capture actuelle
  ne crée pas cette preuve rétroactivement. Exercice d'échec de notification après
  commit absent ; le rollback DB testé est distinct.
- Node : code/banc relus intégralement et leurs SHA liés. L'arrêt du test intervient
  après les requêtes ; arrêt pendant requête et délai forcé restent non démontrés.
  Runtime réellement 26.13.1, pas 24. Matrice complète et livrables encore attendus.
- Le reçu d'export web 104931 lie les sources mais pas les SHA des sorties JSON,
  et `final-inventory/` est écrasé à chaque export. Préserver les sorties par export
  et leur empreinte. Ces constats sont consignés dans messages/06-web-preuves-projets.txt
  et transmis à web + parent ; vérifier le dernier accusé dans coordination.jsonl.

## Ce qui reste à faire

Le dernier scan des matrices indique **zéro remise prête** (49 `not_started`,
7 `in_progress` au moment de ce relevé ; ce sont des champs de suivi auteur,
pas un jugement sur leur activité réelle). Aucune revue finale ne doit être
inventée. Ne pas répéter les contrôles déjà faits simplement après un redémarrage.

Lorsqu'un auteur notifie un cours prêt, lire sa matrice et son rapport exacts,
adapter explicitement un schéma équivalent si nécessaire, inspecter les programmes
et sources réellement intégrés, prérequis/exercices et projet de référence.
Relire les corrections des constats confirmés. Demander au coordinateur l'export
final central après stabilisation : `professional_curriculum.dart` a déjà changé
depuis la baseline et les exports initiaux ne décrivent plus son état courant.
  Les SHA de preuves anciennes peuvent être réutilisés seulement par extrait exact.

Pour un lot encore en chantier, utiliser le manifeste `reviewSnapshot` de sa copie
isolée (baseline + seules réservations auteur + adaptateur intégré avec reçu),
selon le protocole et UTILISATION. Le validateur compare les captures, pas les
autres sources concurrentes. `isolated_lot` ne peut jamais autoriser completed.
Le schéma équivalent d'un auteur peut être adapté sans lui imposer une réécriture.

Les corps et leçons non lus restent non lus. Pas de réduction des bibliothèques
externes Python ni de validation limitée au tronc langage. Les projets matériels
ou environnements non exécutés restent bloqués selon leur effet. Une acceptation
finale doit être explicitement rédigée par la session indépendante et liée aux
SHA finaux, à la matrice, aux lectures et aux preuves. La fonction
`validate_acceptance` contrôle une décision déjà existante ; elle ne remplace pas
la revue ni une signature. Aucun `accepted` n'existe actuellement.

## Processus

Le contrôle Git et les trois envois de coordination initiaux sont terminés avec
accusés. Aucun build, installation, serveur, suite ancienne ou autre processus
de vérification n'est laissé en cours par cette session à la rédaction de ce
relais. Les futures notifications d'auteur doivent reprendre cette même mission.
