# Plan de travail

> Priorité au 5 décembre 2026 : la directive documentaire remplace l’ancien objectif de rédaction et le quota arbitraire de cent leçons. L’audit, les lacunes de provenance et le nouveau plan par lots se trouvent dans [documentary/README.md](documentary/README.md). Les listes ci-dessous conservent l’historique de construction ; leurs cases ne valent ni validation scientifique ni autorisation de publication.

## Jeu hors ligne 0.12

Le [guide de jeu](../README.md) décrit la reprise des spécialités, les jalons, le défi quotidien et les modes [Terminal](CONCEPTION-TERMINAL.md) et [Entretien](CONCEPTION-ENTRETIEN.md). Les sections suivantes retracent les lots précédents.

## Intégration 0.10

La [répartition du travail parallèle](TRAVAIL-PARALLELE-0.10.md) et les rapports associés décrivent la reprise active. Les manuels acquis sont rattachés au catalogue, les 27 propositions de projets complètent les cours qui en manquaient et les ajouts de premiers pas conservent les identifiants antérieurs. L'acquisition et l'intégration ne remplacent pas les essais des projets dans leurs environnements.

Les suites fonctionnelles restent distinctes : corpus manquants ou partiels, illustrations et données nécessaires aux exercices, exécution des autres langages/environnements, évaluations indépendantes, relecture pédagogique avancée, modes terminal/entretien, export/restauration et professeur documentaire. Les anciens quotas cochés ou ouverts ci-dessous restent historiques ; ils ne constituent pas les critères d'achèvement de ces lots.

## 1. Preparer et observer

- [x] Creer un dossier dedie sur le disque D.
- [x] Initialiser le depot Git.
- [x] Verifier la connexion ADB du telephone.
- [x] Identifier le package et la version de Coddy.
- [x] Capturer et relire plusieurs ecrans de l'application.
- [x] Obtenir des arbres d’accessibilité exploitables sur le catalogue et une leçon ; certains écrans animés restent incompatibles avec le dump.
- [ ] Inventorier les onglets, ecrans, composants et etats visibles.
- [ ] Documenter les parcours d'apprentissage et les exercices accessibles.
- [ ] Relever les etats de chargement, les erreurs et le comportement hors connexion.

## 2. Definir notre application

- [ ] Transformer les observations en specifications d'ecrans et d'interactions.
- [x] Rédiger les modules de fondamentaux des 56 cours, dont les 18 « À découvrir » avec exercices guidés.
- [ ] Recueillir et prioriser nos fonctionnalites supplementaires.
- [x] Choisir Flutter et l’identifiant distinct `dev.coderebuild.code_libre` ; nom de travail Code Libre Dev.
- [ ] Arrêter le nom public définitif.
- [x] Implémenter une progression sauvegardée et un fonctionnement gratuit sans paywall.

## 3. Construire progressivement

- [x] Créer la base de l’application avec un identifiant distinct de Coddy.
- [x] Implémenter la navigation, le catalogue filtrable et les 11 parcours métiers.
- [x] Étendre les séquences à 24 parcours de spécialité afin de couvrir chaque cours du catalogue.
- [x] Implémenter les quiz, les exercices guidés, le correcteur HTML et la sauvegarde de progression.
- [ ] Ajouter les fonctionnalites convenues.
- [ ] Completer les contenus et les etats de l'interface.
- [ ] Étendre les modules de fondamentaux en formations complètes et approfondies.
- [x] Intégrer 100 ateliers Python et 100 ateliers JavaScript, avec contenu détaillé, plusieurs questions et pratique autonome par leçon.
- [x] Intégrer 100 ateliers TypeScript avec compilation stricte, cas négatifs de types et cas runtime de référence.
- [x] Ajouter dix modules et 100 activités de pratique aux 53 autres cours avec carnet requis, prérequis, environnement et références.
- [x] Ajouter 168 dossiers de jalons avec preuves, critères de revue, sauvegarde et copie Markdown.
- [x] Compléter les plans des 53 autres cours avec dix modules et 100 démarches de pratique par cours, prérequis, projet et carnet obligatoire ; voir `PARCOURS-PRATIQUE.md` pour les limites.
- [ ] Compléter chaque langage selon les notions et leurs prérequis, avec des exercices et des exemples vérifiés, sans quota de leçons.
- [ ] Compléter l’exécution des programmes, les évaluations indépendantes et la revue pédagogique avant de revendiquer une autonomie professionnelle démontrée.
- [ ] Livrer les modes terminal et entretien avec des comportements vérifiés ; voir la [conception de l’atelier Terminal](CONCEPTION-TERMINAL.md) pour le parcours accompagné et les critères d’un futur moteur réel.
- [ ] Ajouter export/restauration, exécution des langages et services en ligne nécessaires.

## 4. Verifier sur le telephone

- [x] Compiler et vérifier l’APK 0.6.0+6 ARM64, sa signature, ses métadonnées et son empreinte.
- [x] Installer la version 0.6.0+6 sur le téléphone, confirmer son empreinte et observer l’affichage de cours ; Motorola Edge 2024 / Android 16 vérifié le 5 décembre 2026.
- [ ] Tester l’ensemble des parcours de cette version sur le téléphone à côté de Coddy.
- [ ] Comparer les ecrans a resolution identique.
- [ ] Verifier les interactions, les sauvegardes et le mode hors connexion.
- [x] Vérifier les résultats des commandes avant d’annoncer la livraison 0.6 ; voir `LIVRAISON-0.6.md`.

Les cases ne sont cochees que lorsque le resultat a ete constate. Les captures peuvent contenir des informations de compte : elles restent dans `evidence/`, hors du suivi Git.
