# Exigence pédagogique des parcours

## Directive active du 6 décembre 2026

Chaque cours est autonome pour un débutant absolu. Son introduction présente le sujet, ses usages et son mode d’emploi avant le premier exercice. Les notions d’un autre langage ou outil dont il a besoin sont expliquées à nouveau dans ce cours : HTML dans PHP, Python et HTTP dans Django, terminal dans Git ou Docker, par exemple. Terminer un autre cours ne doit pas être une condition pour comprendre ses premières étapes.

Les documents fournis et les manuels restent la référence du contenu. Les explications pédagogiques, les manipulations et les exercices les rendent abordables sans sauter leurs préliminaires. Les informations de publication et les notices sont regroupées dans la rubrique « Documentation » en fin de parcours ; elles ne doivent pas interrompre chaque explication ou chaque exemple.

Un espace de code doit permettre de modifier, conserver, retrouver et copier son programme. Un bouton d’exécution doit lancer réellement le code et montrer sa sortie ou son erreur. La vérification des constructions demandées reste distincte de cette exécution. Les cours nécessitant un serveur, un moteur de jeu, un compilateur ou du matériel présentent leur environnement et ses commandes ; aucune exécution inexistante n’est simulée.

L’interface conserve des actions hiérarchisées, une zone tactile suffisante et des espaces explicites entre boutons, y compris sur petit écran et avec du texte agrandi.

Le nombre de leçons est déterminé par le contenu, sans minimum ni plafond arbitraire. Les anciens quotas de 100 leçons et de dix modules sont abandonnés. Un parcours peut contenir autant d’étapes distinctes que nécessaire, y compris plusieurs milliers, à condition que chacune corresponde à un apprentissage justifié.

Tous les cours suivent la même démarche : découvrir l’usage et l’environnement, lire des exemples élémentaires, apprendre les constructions dans l’ordre de leurs prérequis, pratiquer et déboguer, construire des projets, puis approfondir le langage, sa bibliothèque standard et ses spécialisations. Un mécanisme avancé ne doit pas être requis avant son explication. Python doit notamment proposer des calculs, variables, affichages, conditions et boucles sans imposer `def` à chaque exercice.

Chaque manuel est identifié par son éditeur, sa version, son adresse, sa table des matières, ses droits et son empreinte de capture. La couverture se contrôle section par section. Les états « référence trouvée », « texte lisible », « intégré hors connexion », « expliqué », « exercé » et « vérifié » sont distincts. Un lien, une copie intégrale ou une lecture enregistrée ne suffisent pas à déclarer une formation exhaustive.

Le périmètre Python comprend séparément : tutoriel, référence du langage, bibliothèque standard, installation et distribution, outils et tests, bibliothèques externes, données, visualisation, calcul scientifique, apprentissage automatique, apprentissage profond et projets concrets. Les bibliothèques externes disposent de leurs propres manuels et versions. Les autres langages suivent cette même exigence de progression, adaptée à leurs concepts et usages.

Les sections suivantes sont l’historique des livraisons précédentes. Elles ne rétablissent aucun quota ni aucune certification. Voir `docs/manuals/sources.json` pour le registre de recherche actuel.

> Exigence remplacée le 5 décembre 2026 : les connaissances, exercices et critères doivent provenir de sources authentiques, avec traçabilité et droits contrôlés. Le quota de cent et les programmes rédigés dans le projet ne servent plus de référence de complétude. Voir [l’audit documentaire](documentary/AUDIT-2026-12-05.md) et [les contrats de publication](documentary/CONTRATS.md). Le texte ci-dessous est conservé comme historique de la demande antérieure, sans approbation documentaire de ses contenus.

La demande est un parcours conduisant à une autonomie très avancée pour **chaque langage**, avec au moins **100 leçons substantielles par langage**. Le minimum de 100 est un plancher de contenu, pas une mesure scientifique de « 99 % de maîtrise ». La progression enregistrée mesure des activités terminées ; elle ne doit jamais être présentée comme un pourcentage de compétence professionnelle.

## Contenu requis pour chaque parcours approfondi

1. Progression du premier programme aux usages avancés, avec prérequis explicites et chapitres ordonnés.
2. Chaque leçon enseigne une notion ou un contrat distinct : objectif, explication, exemple, raisonnement, erreur fréquente, quiz corrigé, atelier de code et variante autonome.
3. Au moins trois cas par atelier, dont des cas limites ou invalides quand le contrat en comporte. Les valeurs attendues doivent être vérifiées par exécution des solutions de référence dans le langage concerné.
4. Travaux autonomes progressifs et projets réunissant plusieurs notions. Le carnet conserve code, essais, erreurs et explications de l’apprenant.
5. Évaluations séparant lecture de code, correction d’un défaut et construction sans modèle. Une bonne réponse isolée ne doit pas valider toute une leçon.
6. Explication honnête de ce que le correcteur vérifie. Un contrôle structurel de source ne prouve ni la compilation ni le comportement du programme.
7. Documentation technique fiable, contrats de version et exemples reproductibles. Les fonctionnalités propres à un environnement sont distinguées du langage lui-même.

## Preuves d’autonomie à obtenir en fin de parcours

L’apprenant doit pouvoir :

- construire un projet depuis un cahier des charges sans suivre une solution ligne par ligne ;
- expliquer les types, portées, références, structures de données et choix d’algorithmes utilisés ;
- diagnostiquer un défaut inédit, réduire sa reproduction et vérifier sa correction ;
- écrire des tests couvrant chemins normaux, frontières, entrées invalides et erreurs extérieures ;
- traiter les fichiers, sauvegardes, formats et erreurs sans perte silencieuse ;
- comprendre les garanties et les limites de la concurrence de son environnement ;
- installer et exécuter le projet dans un environnement propre et documenté ;
- lire la documentation, évaluer une alternative et défendre ses compromis pendant une revue.

L’évaluation finale doit porter sur des productions exécutées et relues. Une auto-évaluation ou un compteur de XP ne remplace pas ces preuves. Une validation de 99 % ne sera pas inventée dans l’interface.

## État concret de l’extension

| Parcours | Leçons approfondies intégrées | Quiz | Ateliers | Pratique autonome |
| --- | ---: | ---: | ---: | ---: |
| Python | 100, en 10 chapitres | 300 questions | 100, 300 cas de référence | 100 consignes, dont 10 projets de synthèse |
| JavaScript | 100, en 10 chapitres | 300 questions | 100, 300 cas de référence | 100 consignes, dont 10 projets de synthèse |
| TypeScript | 100, en 10 chapitres | 300 questions | 100, compilation stricte et 300 cas de référence | 100 consignes, dont 10 projets de synthèse |
| 53 autres cours du catalogue | Dix modules par cours, repères historiques conservés | Trois questions par activité, avec réutilisation au sein d’un module | 100 activités sur dix sujets, sans correcteur général | Carnet enregistré requis après le quiz ; qualité de la production à relire |

Les cours du catalogue incluent aussi des frameworks, outils et sciences ; ils ne sont pas tous des langages de programmation. Les activités des 53 plans sont décrites dans `PARCOURS-PRATIQUE.md`. Elles donnent une trame de travail sur dix sujets ; elles ne satisfont pas encore l’exigence de 100 leçons substantielles, distinctes et vérifiées par langage. Cette exigence reste ouverte.

La version 0.6 ajoute **trois dossiers progressifs par cours**, soit 168 dossiers. Les jalons couvrent prototype après trois modules, intégration après sept modules et livraison/soutenance après dix modules. Chaque dossier demande contrat, production reproductible, cas courant/limite/échec, diagnostic avant/après, explication autonome et exigences du domaine. Les preuves et retours de revue sont enregistrés localement et copiables pour une revue. Ils restent déclarés par l’apprenant : aucun correcteur indépendant, relecteur vérifié ou verdict professionnel n’est inventé.

Les **24 parcours de spécialité** couvrent les 56 cours. L’inventaire `PROGRAMMES.md` est généré depuis les données embarquées, avec les modules, environnements, prérequis, exigences et références.

## Lacunes à fermer avant de qualifier un parcours d’exhaustif

Les parcours de 100 leçons sont des parcours approfondis. Leur couverture ne constitue pas encore une formation exhaustive ni une certification :

- la pratique Python/JavaScript/TypeScript dans Android reste à correction structurelle ; l’exécution des cas de référence et la vérification stricte des types ont lieu sur le poste de développement ;
- les exemples DOM utilisent parfois un objet minimal pour isoler le comportement ; les consignes demandent ensuite la réalisation dans un vrai navigateur ;
- les travaux ouverts et les projets demandent une exécution et une revue ; aucune correction automatique complète n’est revendiquée ;
- la couverture spécialisée des bibliothèques, protocoles et outils doit continuer selon le métier visé ;
- des évaluations indépendantes, un moteur d’exécution adapté et une relecture pédagogique approfondie restent nécessaires.

## Vérifier les contenus de référence

Depuis `app/`, exporter les contenus :

```powershell
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' run tool/export_python_examples.dart ../evidence/recovery/python-curriculum.json
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' run tool/export_curriculum.dart ../evidence/recovery/curricula.json
```

Depuis la racine, exécuter uniquement nos solutions de référence :

```powershell
python tools/check_python_examples.py evidence/recovery/python-curriculum.json
node tools/check_javascript_examples.mjs evidence/recovery/curricula.json
node tools/check_typescript_examples.mjs evidence/recovery/curricula.json
```

Ces outils ne lancent pas le code saisi par un utilisateur Android. Les tests Flutter vérifient les identifiants, les contrats des quiz, les critères guidés, les brouillons et les interactions ; ils ne prouvent pas à eux seuls une maîtrise du langage.

Le vérificateur TypeScript utilise le compilateur installé localement, avec `strict`, `noUncheckedIndexedAccess` et `exactOptionalPropertyTypes`. Les cas de compilation négatifs emploient `@ts-expect-error` pour confirmer qu’une opération interdite reste refusée. Les solutions sont ensuite transpilées et leurs cas runtime exécutés avec Node. Cela évite de présenter une simple suppression des annotations comme une vérification de types.
