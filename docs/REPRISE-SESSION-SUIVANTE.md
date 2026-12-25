# Rapport de reprise — état au 21 décembre 2026

Ce document sert de point de départ autonome à la prochaine session. Il décrit
l’état constaté dans ce dossier, les vérifications effectuées pendant la
présente session et un ordre de travail prudent. Il ne constitue ni une
acceptation pédagogique ni une déclaration de fin de projet.

## Conclusion courte

**Le produit n’est pas terminé.** Les sources Flutter sont en version
`0.12.0+15` et comprennent déjà un catalogue de 56 cours, la progression locale,
des parcours guidés, la bibliothèque documentaire, des projets et les modes
Terminal et Entretien. Cela ne signifie pas que les 56 formations sont
complètes, que chaque environnement est exécutable, ou que toutes les fonctions
ont été validées sur appareil.

Le rapport du 13 décembre indique explicitement **0 parcours accepté sur 56**
et 56 décisions pédagogiques encore `pending` (`docs/REMISE-COURS-2026-12-13.md`,
section « Vérifications et limites »). Il conserve des contrôles à faire dans
les environnements propres aux cours, notamment Unity, Power BI Desktop/DAX,
ASP.NET Core et du matériel réel. L’exigence pédagogique est décrite dans
`docs/EXIGENCE-PEDAGOGIQUE.md`.

La dernière livraison Android documentée est l’APK **0.11.0+14 ARM64**,
vérifié le 13 décembre (`docs/LIVRAISON-ANDROID-0.11.0-2026-12-13.md`). Le
`pubspec.yaml` des sources annonce déjà `0.12.0+15` : ne pas présenter les
sources 0.12 comme compilées, livrées ou installées sur téléphone sans une
nouvelle campagne vérifiée.

## Travail de cette session

Le relais local mentionnait la correction ciblée de
`app/test/learning_route_widget_test.dart` et un résultat d’analyse antérieur
`issues found!`. Dans l’état lu ici, les assertions sont présentes : séquence
des lectures TypeScript incluant `typescript-dom-project`, filtres des étapes
inachevées, lecture des sections DOM, correspondance du projet avec les sections
publiées et conservation du carnet sans XP ni validation automatique.

Vérifications réexécutées sans modifier le fichier :

```powershell
cd D:\Coddy-Rebuild\app
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' analyze test/learning_route_widget_test.dart
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' format --output=none --set-exit-if-changed test/learning_route_widget_test.dart
```

Résultats : `No issues found!` et `Formatted 1 file (0 changed)`. **Aucun test
Flutter, Gradle, build Android ou installation n’a été lancé.** Aucun fichier de
production, index, outil ou preuve de campagne n’a été modifié.

## État du dossier Git

`git status --short` présente les dossiers et fichiers du projet comme non
suivis (`??`), et `git log` indique que la branche n’a pas de commit. Ce dépôt
ne fournit donc pas, à lui seul, de diff historique fiable pour attribuer les
modifications préexistantes. Ne pas supprimer ou réinitialiser ces fichiers.
Les entrées `1`, `2`, `release`, `verify--report` et `exit0` sont des messages
de relais exportés, pas des sources de l’application ; les consulter seulement
si leur provenance est utile.

## Écarts et limites à garder explicites

1. **Acceptation des cours** — le dernier bilan détaillé est positif sur des
   tests précis, mais ne fournit aucune acceptation complète des 56 cours.
   Une acceptation doit être étayée par une revue indépendante des notions,
   prérequis, exemples, exercices, sources, droits et environnements de chaque
   parcours.
2. **Exécution** — les moteurs disponibles ne couvrent pas tous les langages et
   environnements. Les références exécutées sur poste ne prouvent pas
   l’exécution du code d’un apprenant sur Android. Ne jamais présenter une
   vérification structurelle, une simulation ou un compte rendu déclaré comme
   exécution réelle.
3. **Terminal** — le mode courant est une chasse au trésor guidée avec commandes
   vérifiées ; ce n’est pas un shell Bash embarqué. Le moteur isolé décrit dans
   `docs/CONCEPTION-TERMINAL.md` est un chantier séparé et ne doit pas exposer le
   shell de l’hôte.
4. **Entretien** — la version livrée permet des séries et l’exécution de cas
   publics pris en charge. Les filtres, date cible, cas cachés et historique
   détaillé restent explicitement ouverts dans
   `docs/CONCEPTION-ENTRETIEN.md`.
5. **Livraison 0.12** — aucune preuve consultée dans cette session ne permet de
   déclarer une campagne complète Android 0.12, une installation 0.12 sur
   téléphone, ni une validation complète des modes sur appareil.
6. **Périmètre observé de la référence** — `docs/FEATURES.md` conserve des
   fonctions observées mais non entièrement explorées. La parité complète ne
   peut pas être déclarée à partir des seuls écrans visibles.

## Ordre recommandé pour poursuivre

1. **Établir un état reproductible des sources 0.12** : vérifier les outils et
   dépendances déjà installés, lire les scripts actuels dans `tools/` et les
   consignes de campagne dans `docs/SUPERVISION-2026-12-13.md`. Ne pas réutiliser
   un dossier de preuves existant ni lancer deux campagnes concurrentes.
2. **Valider les changements de test récents** : après confirmation qu’aucune
   campagne unique réservée n’est active, lancer le test Flutter ciblé
   `app/test/learning_route_widget_test.dart`, puis la suite complète selon la
   procédure officielle. Conserver les commandes, codes de sortie, journaux et
   empreintes dans un nouveau répertoire de preuves.
3. **Rapprocher les preuves avec les sources** : les résultats réutilisés ne
   s’appliquent qu’aux entrées dont les empreintes sont identiques. Les anciens
   reçus et rapports restent attribués à leurs auteurs et à leurs versions.
4. **Faire une matrice des écarts restants** par cours et par fonction : source
   et droits, progression des prérequis, qualité des exercices, exécution
   effective, plateforme disponible, essai observé, approbateur et statut.
   Commencer par les blocages précis du rapport de remise, pas par l’ajout d’un
   quota arbitraire de leçons.
5. **Traiter les lacunes une par une** dans des fichiers réservés, avec essais
   adaptés au vrai environnement. Demander une revue indépendante et un gel
   traçable avant intégration commune.
6. **Ne préparer une nouvelle livraison Android qu’après gel** des sources,
   vérification indépendante, sauvegarde des reçus antérieurs et réservation
   d’une campagne unique. Compiler, inspecter l’APK puis mettre à jour README et
   rapports avec les résultats effectivement obtenus.
7. **Mettre à jour ce rapport** après chaque lot afin que la prochaine session
   reprenne les fichiers, empreintes, propriétaires, commandes et limites
   courants — pas seulement les historiques de décembre 13.

## Documents de référence

- `README.md` — usage de la version source 0.12 et dernière livraison Android
  documentée.
- `docs/REMISE-COURS-2026-12-13.md` — comptes, contrôles, limites et statut
  d’acceptation des cours.
- `docs/SUPERVISION-2026-12-13.md` — chaîne Android 0.11 et historique des
  campagnes ; certaines instructions sont historiques, confirmer l’état avant
  toute relance.
- `docs/EXIGENCE-PEDAGOGIQUE.md` — critères de profondeur et limites de
  validation.
- `docs/COVERAGE.md` — matrice historique de couverture ; plusieurs sections
  décrivent des versions antérieures, lire leurs dates avant de les reprendre.
- `docs/CONCEPTION-TERMINAL.md` et `docs/CONCEPTION-ENTRETIEN.md` — capacités
  livrées et fonctions encore proposées.
- `docs/PLAN.md` — plan global et chantiers fonctionnels ouverts.

## Message à transmettre à la prochaine session

> Reprendre `D:\Coddy-Rebuild` sans réinitialiser ni supprimer les fichiers
> préexistants. Lire `docs/REPRISE-SESSION-SUIVANTE.md`, puis vérifier l’état
> courant des sources et l’absence de campagne réservée avant tout test complet
> ou build. Le test ciblé `app/test/learning_route_widget_test.dart` analyse et
> formate proprement, mais n’a pas encore été exécuté par Flutter dans la
> présente session. Ne pas déclarer les 56 cours acceptés : le dernier bilan
> indique 0/56. Prioriser des lacunes étayées, préserver les identifiants, les
> sauvegardes et les preuves historiques, et enregistrer chaque nouvelle
> vérification dans un dossier neuf. La source est `0.12.0+15`; le dernier APK
> documenté est `0.11.0+14`.
