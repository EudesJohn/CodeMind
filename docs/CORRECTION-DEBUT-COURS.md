# Début des cours Python et HTML — 0.8.1

Le parcours Python ouvrait `py-variable`, un atelier demandant déjà `def`, des paramètres et `return`. Le parcours HTML ouvrait `html-title`, un exercice sur `h1` et `p` accompagné de trois phrases. Les explications nécessaires à une personne qui commence n’étaient pas enseignées avant la demande de code.

## Progression ajoutée

Python commence par onze lectures : découverte du langage, lancement et lecture des exemples, nombres et opérations, variables, texte, affichage avec `print`, commentaires, listes, blocs et boucle, définition d’une fonction, puis distinction entre affichage et valeur renvoyée. Les cent ateliers existants suivent ces lectures.

HTML commence par six lectures : rôle du HTML et du navigateur, balises et contenu, attributs, structure d’un document, création et ouverture d’un fichier, titres et paragraphes. L’exercice `html-title` vient ensuite. Les repères sur listes, liens, images, régions et formulaires se placent auprès de leur chapitre, au lieu de tous précéder les ateliers.

Les lectures affichent les paragraphes et exemples originaux dans le parcours, sans connexion et sans imposer un quiz inventé. La source, la version capturée et les notices restent consultables depuis chaque groupe d’extraits. Le bouton « J’AI LU, CONTINUER » enregistre une lecture ; il n’attribue ni XP, ni activité quotidienne, ni verdict de compétence.

Le catalogue contient désormais 5 833 étapes : les 5 816 identifiants existants et dix-sept nouveaux identifiants. Python possède 111 étapes ; HTML en possède 112. Le format de sauvegarde reste en version 1.

Un [aperçu local des dix-sept lectures](../evidence/delivery-0.8.1/course-opening-preview.html) permet d’examiner les textes, les exemples et les notices sans téléphone. Sa mise en page est distincte de celle de l’application ; les passages proviennent des mêmes références et indices que le parcours.

## Reprise et ordre

La suite d’un parcours recherche sa première étape non terminée, même lorsqu’une leçon plus avancée vient d’être ouverte manuellement. Ainsi, une sauvegarde qui contient déjà `py-variable` retrouve les nouvelles explications préliminaires, en conservant son code et ses points.

Les repères existants de CSS, Java, Flutter et PostgreSQL sont aussi replacés auprès des sujets correspondants. Leurs identifiants et brouillons restent stables. Cette correction d’ordre ne constitue pas une nouvelle rédaction de ces formations.

## Sources et périmètre

Les lectures Python utilisent les captures du tutoriel officiel Python 3.14 déjà incluses dans la bibliothèque. Les explications françaises des opérations, des chaînes et de `append` proviennent aussi de l’introduction officielle 3.10.22 : cette édition conserve ces passages traduits en français. Elle est identifiée comme telle ; elle ne recommande pas l’installation de Python 3.10. Les exemples sélectionnés sont vérifiés avec Python 3.14.8.

Les deux documents HTML ajoutés sont [Syntaxe de base du HTML](https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Structuring_content/Basic_HTML_syntax) et [Titres et paragraphes](https://developer.mozilla.org/fr/docs/Learn_web_development/Core/Structuring_content/Headings_and_paragraphs), par Mozilla Contributors, sous les conditions indiquées par [la notice d’attribution MDN](https://developer.mozilla.org/fr/docs/MDN/Writing_guidelines/Attrib_copyright_license). Les notices et les empreintes des captures sont conservées. Les textes réutilisés restent sous CC-BY-SA 2.5 ou ultérieure ; aucune illustration ni marque MDN n’est reproduite.

La bibliothèque contient dix-neuf documents originaux. Aucun ancien cours n’est promu au statut de formation relue ou certifiée. Les autres cours et les exercices historiques ne sont pas tous révisés pédagogiquement par cette correction.

## Vérification

Les tests vérifient le démarrage depuis une sauvegarde neuve et ancienne, la résolution des passages et de leurs versions, l’ordre avant le premier exercice, le parcours de lecture à 320 pixels, la conservation des points et la reprise après un échec de sauvegarde. Les résultats de la chaîne de compilation sont conservés dans `evidence/delivery-0.8.1/`.
