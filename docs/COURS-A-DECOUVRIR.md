# Développement des cours « À découvrir »

État du 4 décembre 2026. Les dix-huit intitulés proviennent du relevé local du catalogue. Le contenu pédagogique français est rédigé pour notre application ; aucun cours propriétaire n’a été extrait.

Chaque cours ci-dessous conserve **six leçons de fondamentaux**, leurs **six quiz corrigés**, des exemples lisibles et **trois exercices guidés** à réponse vérifiée. Une leçon avec exercice exige de réussir le quiz et l’exercice avant de valider sa progression. Une erreur alimente la révision ; une réussite la retire. La première validation rapporte 20 XP, sans répétition des gains.

L’extension 0.5 ajoute à chacun de ces cours dix modules et 100 activités de pratique avec carnet enregistré. Les six leçons historiques restent accessibles. Ces activités travaillent dix sujets sous dix angles ; elles ne représentent pas 100 leçons de notions distinctes. Voir `PARCOURS-PRATIQUE.md` pour leur fonctionnement et leurs limites.

| Cours | Notions et mises en pratique |
| --- | --- |
| AI Engineering | Chaîne IA, RAG, évaluation, qualité de recherche, injection documentaire, abstention. |
| Angular | Composants, événements, signaux, listes identifiées, valeurs dérivées, catalogue filtré. |
| Arduino | setup/loop, sorties, temps, entrée pull-up, série, détection de pression et limites de l’anti-rebond. |
| ASP.NET Core | Routes, statuts HTTP, injection, paramètres de route, validation, création de ressource. |
| Chemistry | Atomes, formules, conservation, isotopes, masse molaire, proportions de réaction. |
| COBOL Programming | Divisions, PIC, IF, MOVE, COMPUTE, PERFORM. |
| Cybersecurity | Identité et droits, moindre privilège, paramètres SQL, mots de passe, facteurs, accès aux notes privées. |
| Django | Vues, modèles, templates, QuerySet, formulaires, accès par propriétaire. |
| Flutter | Widgets, contraintes, état, listes, saisie et cycle de vie, confirmation d’une sauvegarde. |
| Node.js | Environnement, fichiers asynchrones, HTTP, JSON, erreurs, mini-route de catalogue. |
| Physics | Unités, vitesse, force, accélération, énergie cinétique, cohérence dimensionnelle. |
| PLC Programming | Cycle, logique ST, fronts, inhibition, comptage, tables de vérité. |
| PostgreSQL | Contraintes, regroupements, transactions, LEFT JOIN, index, unicité d’une validation. |
| Power BI | Power Query, relations, mesures, colonnes calculées, CALCULATE, totaux de référence. |
| PowerShell | Objets, filtres, fonctions, interpolation, erreurs bloquantes, inventaire JSON. |
| PySpark | DataFrames, calcul différé, agrégations, NULL, colonnes dérivées, réduction avant collecte. |
| Tailwind CSS | Utilitaires, breakpoints, focus, grilles, thème sombre, carte adaptable. |
| Vue | Templates, ref, props, clés, computed, filtre v-model. |

## Implémentation

- `app/lib/data/foundation_courses.dart` : trois premières leçons de chacun de ces cours, plus les autres cours du catalogue.
- `app/lib/data/discovery_lessons.dart` : trois leçons de mise en pratique supplémentaires par cours, avec leurs exercices propres.
- `app/lib/ui/lesson_screen.dart` : lecture, quiz, exercice guidé, indice, correction, brouillon et validation.
- `app/lib/ui/course_catalog.dart` : recherche, catégories et filtre « À découvrir ».
- `app/test/catalog_test.dart` : présence exacte des cours, absence d’identifiants dupliqués, contenu et réponses des exercices.
- `app/test/discovery_widget_test.dart` : parcours d’interaction pour les dix-huit sujets, erreur puis réussite et relecture de la sauvegarde.

## Limites explicites

Ces six leçons sont un module de fondamentaux développé et utilisable, et non une formation exhaustive au langage ou au métier. Les exercices guidés vérifient le remplacement demandé ou le résultat du calcul. Ils ne prétendent pas compiler Angular, Flutter ou PySpark sur le téléphone. Les exercices Arduino et PLC ne se connectent à aucun matériel ; ceux de chimie et physique sont théoriques.

Une formation approfondie, des projets complets exécutables par langage et les autres modes font encore partie du travail demandé. Le détail est maintenu dans `COVERAGE.md`.

## Références techniques consultées pendant cette étape

- Parcours officiel Flutter : https://docs.flutter.dev/learn/pathway
- Formulaires Django : https://docs.djangoproject.com/en/6.0/topics/forms/

Les explications et exemples restent propres au projet. La consultation de ces références ne vaut pas certification externe de tous les modules.
