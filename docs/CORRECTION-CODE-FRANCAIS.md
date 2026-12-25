# Exemples des leçons en français — 0.8.2

La demande du 6 décembre 2026 porte sur la langue des exemples explicatifs. Les commentaires, chaînes de documentation, messages choisis pour les exemples et noms de variables pédagogiques doivent être compréhensibles en français. Les mots-clés du langage, API et diagnostics réellement produits par les outils gardent leur syntaxe.

## Correction

Seize blocs des lectures de démarrage Python possédaient encore du texte anglais, y compris dans la traduction officielle française. Ils affichent désormais une adaptation française : commentaires, guillemets et apostrophes, retours à la ligne, listes, boucle de Fibonacci, fonctions et valeurs renvoyées. Par exemple, `width * height` devient `largeur * hauteur`, `squares` devient `carres` et les sorties des textes traduits correspondent aux nouvelles entrées.

Les adaptations sont conservées dans `app/assets/documentary/lesson_code_fr.json`. Chaque entrée identifie le passage original et son empreinte SHA-256. Le chargement refuse une source absente, modifiée ou dupliquée. Le corpus original, ses identifiants, notices et empreintes restent disponibles dans la bibliothèque. Le lecteur des leçons signale l’adaptation française ; la lecture documentaire et la recherche continuent de présenter les originaux exacts. La licence PSF et l’attribution à la Python Software Foundation restent accessibles depuis chaque extrait.

Le diagnostic natif `NameError` est accompagné d’une explication française : la variable n’a pas été définie. Son texte technique est conservé pour correspondre au comportement de l’interpréteur.

Les identifiants des leçons, le format des sauvegardes, les points et les brouillons ne changent pas.

## État des parcours

L’inventaire actuel contient 56 cours et 5 833 étapes. Python, JavaScript et TypeScript ont chacun 100 ateliers approfondis. HTML, CSS et React ont aussi chacun 100 ateliers distincts, vérifiés dans Chromium. Python compte en plus onze lectures de démarrage, HTML six lectures et six repères historiques, CSS et React trois repères chacun.

Les 50 autres cours proposent surtout dix sujets déclinés en 100 activités de pratique, accompagnées de repères historiques. Ce décompte ne signifie pas qu’ils sont terminés ou qu’ils enseignent 100 notions distinctes. Les six parcours approfondis restent eux aussi à relire et à documenter selon la directive du 5 décembre ; ils ne constituent pas une formation exhaustive validée.

Le relevé de langue du catalogue est conservé dans `evidence/french-lesson-code/catalogue-language-audit.json`. Il porte sur les champs d’exemples et de solutions exportés, avec lecture des commentaires repérés ; il ne constitue pas une relecture pédagogique de chacune des 5 833 étapes. Les occurrences restantes telles que `display`, `submit`, `useState` ou `NameError` appartiennent aux langages et aux outils étudiés.

## Vérification

Le vérificateur `tools/documentary/check_beginner_examples.py` exécute désormais les exemples originaux et leur version française. Les tests Flutter vérifient le rattachement aux sources, l’affichage des seize adaptations sur un écran de 320 pixels, la conservation de la progression et l’accès aux licences.

Le scénario de lecture attendait directement un futur d’assets créé hors de l’horloge simulée du test. Le défilement se bloquait dès la première lecture. Le test réutilise désormais la bibliothèque déjà résolue dans `setUpAll` : la même reproduction parcourt les onze lectures et les seize adaptations en treize secondes, sans blocage. Les journaux avant/après sont conservés dans `evidence/french-lesson-code/verification/`. Ce changement concerne l’organisation du test.

Les résultats de la livraison sont consignés après vérification dans `evidence/delivery-0.8.2/`.
