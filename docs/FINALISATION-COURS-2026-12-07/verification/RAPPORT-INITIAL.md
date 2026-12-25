# Revue indépendante — état initial contrôlé

Vérificateur : `ses_3927c0b6dea84d73ade9dd1af309ed3a`.
Cette revue est en cours. **Aucun cours n'a reçu de décision d'acceptation.**
Le dernier scan disponible relève zéro remise `ready_for_review` ; les lectures
préparatoires ci-dessous portent sur la baseline conservée.

## Intégrité et contrôles réalisés

Le contrôle des octets confirme les 56 inventaires, les 39 sources conservées,
la partition des huit attributions, les identifiants et leur ordre historique.
Le catalogue conservé correspond au SHA demandé :
`1efe881759ffc3ba74f1ef3dfe444df5ad8996abb82a5e886efdfaaab760b0f7`.
Les 6 548 identifiants se répartissent en 2 048 leçons principales et 4 500
compléments. Ces nombres décrivent la baseline et ne mesurent pas l'achèvement.
Le code de sortie inconnu de l'export interrompu reste inconnu ; le reçu de
récupération et les fichiers intègres sont distingués de l'exécution originale.

Les contrôles de cohérence et de consommation d'une décision indépendante sont
éprouvés par **53 cas, dont 47 contre-exemples, sans échec au dernier passage**.
Les fichiers altérés, matrices rompues et résultats observés sont conservés dans
`verification/test-runs/`. Les contre-exemples comprennent extrait modifié,
preuve corrompue, sortie incorrecte derrière `passed: true`, prérequis cyclique,
projet sans lien à ses propres essais et signature portée par l'auteur. Même une
fixture cohérente conserve `manualReviewRequired: true` et `canMarkCompleted: false`.

Un premier passage avait refusé quatre cas positifs parce que l'écriture des
fixtures Windows convertissait LF en CRLF. Le générateur de fixtures a été
corrigé pour préserver les octets ; les anciens résultats sont conservés.
Le vérificateur n'a pas été assoupli pour ignorer ces différences.

Après la consigne d'isolement des lots, huit nouveaux cas vérifient les captures,
leurs origines et la distinction `isolated_lot`/`final_global`. Une analyse
isolée ignore la production concurrente des autres lots mais contrôle les octets
effectivement capturés ; elle ne peut autoriser un achèvement final.

Une contre-épreuve séparée a reproduit une lacune du rapport global courant :
son prédicat accepterait une décision portant le nom de session et des SHA
valides mais sans date de signature, revue manuelle, périmètre relu, conclusions
sur les objectifs ni empreintes des preuves. Aucun cours réel n'a été promu.
Le reçu `report-acceptance-probe.json` conserve cette reproduction. Une proposition
exacte de remplacement avec SHA initial et patch est disponible dans
`verification/proposals/refresh-progress-acceptance.json` ; ses six cas ciblés
passent. Le fichier partagé reste réservé à l'intégrateur, auquel elle a été
transmise ; sa présence ici ne signifie pas qu'elle a été intégrée.

## Traçabilité des contenus et anciennes preuves

La baseline contient 1 333 leçons principales sans `documentTopics`. Leur
inventaire par ID est conservé dans `existing-evidence-audit.json`. Une matrice
externe peut fournir ces liens ; un champ vide ne suffit pas à conclure que la
leçon est fausse ou sans source. Les 1 426 solutions vides incluent aussi des
schémas, procédures et manipulations sans solution exécutable : elles doivent
être examinées selon leur contrat, sans transformer ce compteur en verdict.

Les 18 champs ciblés d'anciennes preuves correspondent exactement aux extraits
de la baseline. Les 77 fichiers de preuve référencés sont intègres. Leurs limites
restent applicables : notamment un fragment éprouvé par un banc natif ne prouve
pas l'exécution d'un atelier complet avec une bibliothèque externe. Aucune
ancienne suite n'a été relancée par cette réconciliation.

Pour PHP, l'importeur JSON publié et ses 18 variantes conservées sont exactement
liés à l'ancien reçu et aux sorties attendues. Les contrats documentaires ont
été relus dans quatre corps HTML locaux, sur les sections consignées. Le défaut
historique objet/liste est corrigé dans la baseline et n'est pas rouvert.
L'importeur n'écrit aucun fichier ; le projet de sauvegarde préservée en cas
d'échec demandé par la leçon reste une production et une preuve distinctes.

Mise à jour après le relais web : cette production séparée existe désormais et
a été relue avec son banc et son reçu. Son SHA correspond au programme testé.
Onze refus de données conservent le même SHA de sauvegarde avant/après, et trois
succès ont les empreintes de résultat attendues. Le constat d'absence de preuve
de projet est donc **partiellement traité**. Les refus d'entrée absente et de
publication ont des limites plus étroites de traçabilité ; ils ne sont pas
assimilés aux onze refus dont les empreintes sont enregistrées. Aucun test PHP
n'a été relancé par cette mise à jour.

Pour ML, les trois programmes Ridge/LogisticRegression/PCA correspondent aux SHA
du compte rendu d'exécution et de la revue d'intégration finale. L'ancien état
« PCA execution pending » est dépassé par cette remise, qui décrit sorties et
refus de dimensions. Il manque dans ses liens les traces brutes datées avec
commandes, flux et codes ; les reçus conservés sont à retrouver si disponibles.
Aucune nouvelle exécution ni lecture intégrale du cours ML n'est revendiquée.

## Projets Django et Node remis pour examen préparatoire

Le relais web indique explicitement que les onze cours restent en chantier.
Les sources de ses projets, les bancs et les nouveaux reçus ont été examinés
dans ce cadre. Les versions observées sont capturées sous
`verification/incoming/web-20261207T105833065931Z/`.

Pour Django, l'extrait de réservation et le service matérialisé correspondent
exactement aux SHA du reçu, avec le wrapper annoncé. Le code et les tests lus
traitent formulaire vide lié, CSRF, autorisation, stock conditionnel, transaction
et rollback. Les journaux enregistrent treize tests réussis, une observation de
dernière place sur deux connexions et une restauration UTF-8 relue. La liaison
historique ne couvre toutefois pas les SHA du reste du projet et du banc ; la
capture faite maintenant ne prouve pas rétroactivement ces octets exécutés.
L'échec de notification après commit demandé par la leçon reste distinct du
rollback testé après échec de création en base et n'est pas encore démontré.

Pour Node, le service et les tests correspondent aux SHA enregistrés. Le code
du banc vérifie réellement HTTP local, SQL, propriétaires, refus, idempotence,
rollback, tâches locales et deux workers. L'arrêt est appelé après la fin des
requêtes : le scénario ne prouve pas l'arrêt pendant une requête ni sa branche
de délai maximal. Le runtime enregistré est Node 26.13.1 pour une référence
documentaire 24 ; aucune réussite sous 24 n'est attribuée. Les autres objectifs
du cours et de livraison restent à lier dans la matrice complète.

Les 39 captures de sources du snapshot web du 7 décembre à 10:49 sont intègres,
avec les quatre réservations web et l'adaptateur partagé autorisé. Le reçu ne
conserve pas les SHA des JSON produits et son export réécrit `final-inventory/` ;
les sorties doivent être conservées et liées par export pour une remise finale.
Les constats et limites précis sont dans `web-project-evidence-review.json` et
dans les trois verdicts concernés. Aucun nouveau processus PHP/Django/Node n'a
été lancé par cette revue.

## Première lecture pédagogique : Git

Les champs textuels des **23 leçons principales de la baseline Git** ont été
lus, y compris leurs questions et les variantes de consigne du carnet. Le carnet
commun a été lu en entier une fois et son identité entre les dix modules
contrôlée. Cinq sections documentaires précises ont été lues dans leurs corps
locaux ; le reste du manuel demeure non lu par cette revue.

Trois points demandent une correction ou une production pédagogique concrète :

- `git-pro-5-1` utilise `origin` et `origin/main` avant d'enseigner leur création.
  Un contrôle nouveau dans un dépôt jetable isolé, avec Git 2.56.0.windows.1,
  reproduit les trois refus avec code 128 après création d'un commit local.
  Les préconditions, commandes, dates, sorties, codes et SHA sont conservés.
- `git-pro-8-1` demande une bissection sans enseigner son cycle et sans fournir
  les fichiers de test cités. Un commentaire demandant de préparer un test ne
  fournit pas cet apprentissage préalable.
- `git-pro-7-1` utilise `identifiant` sans scénario concret de récupération ni
  explication de sa substitution ; `revert` est nommé sans exemple travaillé.

Le projet collaboratif complet, sa matrice et ses essais restent à recevoir.
Ces constats sont liés à la baseline et ne préjugent pas des corrections en cours
chez l'auteur. Ils ont été transmis à l'auteur opérations et au parent.

## Décisions et travail restant

Les 56 fichiers `verification/courses/<courseId>.json` existent. Ceux de Git,
PHP, ML, Django et Node lient des lectures préparatoires avec SHA et constats précis ; leurs
étapes finales restent ouvertes. Tous conservent `finalSourceHashes: null` et
`canMarkCompleted: false`. Les états des auteurs et ceux de la revue sont distincts.

À réception : contrôler la matrice complète, lire chaque leçon finale intégrée,
les sources pertinentes, les prérequis, les exercices et programmes exacts,
les productions des projets, leurs essais et les SHA finaux. Les propositions
partagées non intégrées restent ouvertes. Le générateur partagé a déjà évolué
depuis la baseline : un export final central lié à ses sources stabilisées sera
nécessaire pour la décision finale, avec réutilisation des seules preuves
d'extraits effectivement identiques.

Le reçu `integration/shared-metadata-2/verification.json`, le code du vrai banc
et l'adaptateur capturé ont été examinés ; le SHA de l'adaptateur capturé et
celui de la production observée concordent, ainsi que le SHA du log. Le banc
éprouve notamment la transmission des sources, sections et questions propres,
la question unique, les compléments et les IDs des 56 cours. Il n'a pas été
relancé par cette revue et ne prouve pas la qualité des nouvelles questions
des auteurs.

Aucun fichier de production n'a été corrigé par cette session. Aucun Flutter,
Gradle, pub, build, installation ou nouvel agent n'a été utilisé. Le contrôle Git
nouveau reproduit une lacune de prérequis ; il ne remplace ni les anciennes
campagnes ni le projet final du cours.

Le [protocole](PROTOCOLE.md) et le [mode d'emploi](UTILISATION.md) décrivent les
critères, les outils et leurs limites. Les commandes et conclusions observées
figurent dans `verification/worklog.jsonl`, avec les SHA des preuves.
