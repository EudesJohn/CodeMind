# Design des parcours — chantier 0.9

Audit du 6 décembre 2026, limité à l’accueil, au catalogue, au programme et à leur thème commun. Le guide utilisé est [Visual Design Foundations](<C:/Users/Eudes Johnson/.config/opencode/skills/ui-ux/visual-design-foundations/SKILL.md>) : hiérarchie typographique, espacements réguliers, contraste des éléments interactifs et priorité aux contraintes du petit écran.

## Problèmes et changements

| Fichier | Constat | Correction |
| --- | --- | --- |
| `app/lib/ui/home.dart` | Au premier lancement, « Commencer le cours » et « Introduction et mode d’emploi » ouvraient la même étape. Le programme était placé à 12 px du bouton principal dans la même carte. | Une seule action principale ouvre l’introduction. Une carte séparée ouvre le programme, avec 24 px entre cartes. L’introduction redevient une action secondaire lorsque la reprise mène à une autre étape. Le texte explique la boucle lire, explorer, essayer et recommencer. |
| `app/lib/ui/home.dart` | Le parcours visuel conservait un en-tête fixe et des titres dans des positions absolues peu adaptés aux grandes polices. | Sous 400 px ou au-delà d’un facteur de texte de 1,25, l’en-tête et les étapes défilent ensemble. Des cartes gardent les repères hexagonaux, avec des titres sur toute leur largeur. |
| `app/lib/ui/home.dart` | L’entraînement présentait deux actions pleines de même importance. « Plus » proposait un accès documentaire au milieu des outils. | Une action principale lance la pratique ; le choix d’une étape devient secondaire et séparé de 24 px. L’accès « Documentation » de « Plus » est retiré. La sauvegarde et la restauration conservent leur accès. Le pied de page indique le chantier 0.9. |
| `app/lib/ui/course_outline.dart` | Le départ et une carte d’introduction voisine ouvraient la même leçon. Les icônes réduisaient fortement la largeur disponible aux titres. | Le bouton principal porte aussi la clé historique `outline-introduction` lorsque l’introduction est la prochaine étape. La carte de rappel apparaît seulement quand la reprise ouvre une autre leçon. Les cartes d’étapes placent leurs icônes au-dessus du texte sur petit écran ou avec texte agrandi. |
| `app/lib/ui/course_outline.dart` | Des références étaient aussi exposées dans la préparation du parcours. La documentation finale était trop proche des dernières étapes. | Les références du programme sont conservées dans une rubrique dépliable de la carte finale « Documentation ». La préparation reste centrée sur les repères, l’environnement et le projet. La carte finale vient après toutes les étapes filtrées, avec au moins 32 px de séparation. Elle reste accessible avec un filtre sans résultat, sans exiger de terminer les leçons. |
| `app/lib/ui/course_catalog.dart` | Des filtres horizontaux longs et des cartes comprimées donnaient peu de place aux textes à 320 px. Les cartes mettaient en avant les compteurs de manuels et des mentions de réorganisation. | Les modes cours/métiers s’empilent aux petites largeurs ou avec grande police. Un sélecteur de catégorie remplace la rangée horizontale ; le filtre « À découvrir » demeure. Les cartes placent leur symbole au-dessus des textes quand nécessaire. Elles présentent les étapes et la progression locale. Les descriptions documentaires et les mentions de chantier sont retirées des cartes. |
| `app/lib/ui/course_catalog.dart` | Le catalogue et la page métier s’étiraient sur grand écran. Le bouton métier disait « Continuer » avant tout apprentissage. | La largeur utile est plafonnée à 800 px. Le départ d’un métier sans progression dit « Commencer ce parcours ». Les actions passent toujours par les mêmes sauvegardes du contrôleur avant de quitter l’écran. |
| `app/lib/ui/theme.dart` | Les contours des champs et des boutons secondaires se confondaient avec les surfaces. Les petites puces avaient peu d’air. | Un contour interactif dédié complète la bordure discrète des cartes. Les puces gagnent du padding. Les panneaux cliquables garantissent au moins 48 px de hauteur. Les corps de texte gardent un interligne de 1,5 à 1,6 et les titres de 1,2 à 1,4. |

## Principes retenus

- Un seul bouton plein par carte de départ ; les autres destinations se distinguent par leur rôle et leur surface.
- Espacements principalement de 8, 12, 16, 24 et 32 px. Les groupes d’actions distincts disposent de 24 px ; la documentation finale dispose d’au moins 32 px.
- Les titres, paragraphes et libellés de boutons peuvent prendre plusieurs lignes. Le texte système n’est pas réduit pour faire tenir le contenu. Les titres de barre d’application conservent une ligne avec ellipse ; le titre complet reste dans la page.
- Cibles interactives d’au moins 48 px, boutons principaux d’au moins 52 px, hauteur libre selon le contenu. La navigation garde ses sept destinations, ses libellés sémantiques et son défilement horizontal.
- Les statuts utilisent du texte et des icônes en plus de la couleur. Le contraste calculé du texte secondaire `#ABB2AC` sur `#2B2F2D` est de **6,27:1** ; celui du contour interactif `#7D8C82` est de **3,84:1**. Les quatre accents configurables donnent un contraste de **5,18:1 à 6,50:1** comme texte sur cette surface. Ces calculs ne constituent pas un audit WCAG complet.

## Validation ciblée

Le nouveau fichier `app/test/course_layout_review_test.dart` contient **neuf scénarios** : accueil, départ unique, reprise vers la première étape manquante, rappel de l’introduction, position finale et navigation de Documentation, absence de raccourci documentaire dans Plus, navigation vers les sept onglets, parcours visuel, choix de cours sauvegardé et modes cours/métiers. Les scénarios utilisent 320 × 640 avec texte multiplié par deux ; le catalogue et le départ métier sont également essayés à 1200 px.

Commandes exécutées depuis `D:\Coddy-Rebuild\app` :

```powershell
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' format lib/ui/home.dart lib/ui/course_outline.dart lib/ui/course_catalog.dart lib/ui/theme.dart test/course_layout_review_test.dart
& 'D:\tools\flutter\bin\cache\dart-sdk\bin\dart.exe' analyze lib/ui/home.dart lib/ui/course_outline.dart lib/ui/course_catalog.dart lib/ui/theme.dart test/course_layout_review_test.dart

$env:GIT_CONFIG_COUNT = '1'
$env:GIT_CONFIG_KEY_0 = 'safe.directory'
$env:GIT_CONFIG_VALUE_0 = 'D:/tools/flutter'
& 'D:\tools\flutter\bin\flutter.bat' --no-version-check test --no-pub --no-test-assets test/course_layout_review_test.dart --concurrency=1 --reporter expanded
```

Résultats réels :

- Le test de départ avant correction a échoué avec **12 px mesurés**, contre au moins 24 px attendus entre la reprise et le programme.
- Le formatage final a réussi. La dernière analyse ciblée des cinq fichiers a retourné **No issues found!**. L’analyse ciblée n’atteste pas la compilation des fichiers de données importés.
- Le dernier passage qui a pu exécuter les widgets a donné **7 réussites sur 8** : accueil, reprise/introduction, Plus, parcours visuel, choix de cours sauvegardé et les deux largeurs du départ métier. Le huitième scénario a échoué dans sa mesure après un saut vers la fin de la liste Python ; sa navigation de test a depuis été ajustée pour stabiliser la fin de cette liste avant la mesure. Le contrôle des sept onglets a aussi été ajouté depuis.
- Des tests Flutter concurrents ont aussi provoqué la suppression partielle de `build/unit_test_assets`, puis l’absence du shader `ink_sparkle.frag`. La dernière commande réutilise les assets existants avec `--no-test-assets`, conformément à la coordination avec la session principale. Aucun `flutter clean` ni changement de configuration Git globale n’a été exécuté.
- La dernière exécution de la commande ci-dessus a été **bloquée à la compilation avant tout scénario**, par des modifications concurrentes hors périmètre dans `lib/data/foundations_frameworks.dart` : chaînes brutes PHP avec guillemets aux lignes 642 et 672, puis interpolations Dart involontaires de `$texte`, `$pseudo` et `$_GET` aux lignes 732 et 807. Les corrections sont laissées au responsable de ces données et signalées à la session principale. Les neuf scénarios finaux restent donc à confirmer après stabilisation de ces fichiers ; aucun résultat global n’est revendiqué.

## Limites et intégration

- Aucun build, suite globale, essai Android ou capture de rendu sur appareil n’a été réalisé dans cette mission. La validation finale et l’installation relèvent de la session principale.
- Les leçons, lectures, données pédagogiques, exécution du code et mécanismes de sauvegarde sont hors du périmètre de modification. Le thème étant partagé, la session principale doit vérifier son effet dans ces écrans lors de sa campagne d’intégration.
- Le test historique qui cherche « Documentation » dans `CourseStudyPlanScreen` doit désormais chercher les références dans la carte finale du programme. La session principale gère cette adaptation ; ce fichier historique n’a pas été modifié ici.
- Sur une recherche vide ou filtrée, la carte Documentation reste la dernière section affichée ; « fin du cours » désigne son emplacement dans le programme, sans verrou de progression.
- À taille normale et largeur d’au moins 400 px, le parcours visuel conserve son tracé historique. Sa variante à petites dimensions affiche les mêmes étapes sous forme de cartes.
