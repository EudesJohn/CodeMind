# Programme intégré — 0.9

Le programme principal affiche maintenant les lectures et projets du catalogue à leur place dans l’apprentissage. Ils ne sont plus accessibles uniquement depuis la carte Documentation. L’intégration est limitée à `app/lib/ui/course_outline.dart`, au nouveau fichier `app/test/learning_route_widget_test.dart` et à cette note.

## Ordre et destinations

`CourseOutlineScreen` charge `ManualCatalog` et utilise `buildLearningRoute`. Il présente les fondations appartenant au cours, les lectures d’introduction, les lectures de base, tous les ateliers existants, puis la pratique, la référence, les bibliothèques et les projets selon les étapes déclarées. Les titres et descriptions des étapes du moteur sont visibles dans le programme. La numérotation des cartes suit ce parcours intégré et reste la même lorsqu’un filtre masque des étapes.

Les ateliers gardent leurs identifiants et les clés `outline-{lesson.id}`. Les cartes de lecture ont une clé `outline-{ReadingRouteNode.id}` et les projets une clé `outline-{ProjectRouteNode.id}`. Le programme utilise les objets leçons du cours pour ses fondations, ce qui conserve les données et destinations existantes sans créer une seconde série d’ateliers.

| Carte | Destination | Sélection transmise |
| --- | --- | --- |
| Leçon ou atelier guidé | `LessonScreen` | Leçon existante et contrôleur courant. |
| Lecture locale | `ManualOutlineScreen` | Source, catalogue, contrôleur, cours, titre, `manualStages` et `sectionIds` du nœud. |
| Lecture externe | `ManualReferenceScreen` | Source déclarée dans le catalogue. |
| Projet | `ManualProjectScreen` | Projet du catalogue, cours et contrôleur courants. |

L’écran ne transforme pas `sectionIds` en ensemble et ne les trie pas. Le lecteur existant reçoit la liste dans l’ordre déclaré et utilise `ManualDocument.select`. Une lecture sans `sectionIds` conserve son filtre `manualStages`, notamment pour le tutoriel Python. Une source manquante laisse une carte explicitement indisponible, sans action qui ouvrirait un autre contenu.

La carte Documentation reste après toutes les étapes, y compris les projets et les lectures avancées. Elle conserve `outline-documentation`, `outline-manual-path`, les références du programme et l’ouverture de `CourseDocumentationScreen`. Les liens vers les notices et licences sont regroupés dans cette destination ; les cartes d’apprentissage n’ajoutent aucun bouton de provenance. Chaque carte d’étape possède une seule action sur sa surface.

## Reprise, recherche et progression

Le bouton `outline-continue` conserve la reprise de la première leçon guidée manquante. Son libellé, le compteur et le nom accessible de la barre de progression désignent explicitement les **leçons guidées**. Leur achèvement affiche « Leçons guidées terminées » ; il ne déclare pas que les lectures ou projets sont terminés.

L’action `outline-introduction` est conservée. Au départ, elle désigne le bouton principal, sans bouton jumeau. Quand la reprise vise une autre leçon, une action séparée permet de revenir à l’introduction. Une fois les leçons guidées terminées, l’action principale permet de les revoir en repartant de l’introduction.

La recherche couvre les titres des étapes et des cartes, les titres et corps des leçons, ainsi que les noms et identifiants des manuels. Elle n’entraîne pas le chargement de tous les livres. Le filtre Chapitre conserve les chapitres des leçons et propose aussi les étapes documentaires. La recherche et le chapitre s’appliquent ensemble aux lectures, projets et ateliers.

« À terminer seulement » conserve son périmètre de leçons guidées : les leçons présentes dans `completed` sont masquées. Une explication visible précise que les lectures et les projets restent accessibles et que les sections lues se retrouvent dans chaque manuel. Leurs cartes ne revendiquent aucun achèvement documentaire déduit d’une visite, d’un carnet ou d’une leçon terminée.

Le suivi des sections demeure dans `documentReads`, via le lecteur et les clés de snapshot existants. Le programme n’écrit ni dans `completed`, ni dans `documentReads`, ni dans les XP. Le carnet des projets conserve lui aussi sa destination et sa clé de sauvegarde existantes.

## Présentation et chargement

Le défilement unique et les clés de recherche, chapitre, filtre et liste sont conservés. Les cartes passent en disposition verticale quand leur largeur disponible ou la taille du texte le demande. Les titres et détails peuvent revenir à la ligne ; aucune hauteur fixe n’est ajoutée aux cartes. Le contenu reste centré sur les grandes largeurs.

Le catalogue est chargé une fois par écran. Pendant son chargement, les leçons guidées restent accessibles. Une erreur affiche une explication et une action pour recharger les lectures. Les livres et leurs parties sont toujours chargés à l’ouverture de leur lecteur, pas lors de l’affichage du programme.

## Couverture ajoutée et vérification

Huit tests de widgets sont ajoutés dans `learning_route_widget_test.dart`, avec le catalogue et les documents réellement distribués :

1. Parcours TypeScript à 320 px avec texte ×2 : chaque leçon et atelier une seule fois, introduction avant les lectures, bases avant les ateliers, approfondissements après, projet puis Documentation ; cartes sans boutons supplémentaires et cibles d’au moins 48 px.
2. Les quatre lectures locales TypeScript ouvrent `ManualOutlineScreen` avec leurs listes exactes ; les deux premières sections apparaissent dans l’ordre déclaré pour chaque sélection.
3. La lecture de base Python transmet ses filtres `manualStages` et sa sélection de sections sans ouvrir le manuel entier.
4. Recherche et chapitre Django accèdent aux vrais passages de tests, préservent la séparation avec ASGI et laissent la Documentation accessible après une recherche vide.
5. Une section TypeScript réellement lue ouvre la suivante dans l’ordre, persiste dans `documentReads`, conserve les XP et le compteur de leçons, puis laisse la reprise guidée ouvrir la première leçon manquante.
6. Toutes les leçons guidées terminées ne déclarent pas le parcours documentaire terminé ; le filtre laisse ses cinq lectures et son projet accessibles à texte ×2.
7. La bibliothèque standard Rust externe ouvre `ManualReferenceScreen` et ne valide aucune lecture ou leçon.
8. Le projet DOM TypeScript ouvre les consignes du catalogue et conserve le carnet après restauration, sans XP ni achèvement inventé.

Les assertions de `course_outline_test.dart` et `course_layout_review_test.dart` ont été lues pour conserver leurs contrats. Aucun de ces fichiers n’a été modifié.

Vérifications statiques effectuées depuis `app` avec le SDK local :

```powershell
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' format --output=none --set-exit-if-changed lib/ui/course_outline.dart test/learning_route_widget_test.dart
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' analyze lib/ui/course_outline.dart test/learning_route_widget_test.dart
```

Les tests Flutter et les builds ne sont pas lancés dans cette mission pour éviter les collisions de génération d’assets avec la session parente. Les huit cas sont donc écrits et analysés statiquement, mais leur exécution reste à effectuer par le parent avec les tests existants. La correction de l’ordre interne des manuels relève du moteur et du catalogue traités séparément ; cette intégration consomme leurs sélections sans les réécrire. Aucun commit n’est créé.
