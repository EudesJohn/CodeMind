# Inventaire fonctionnel de Coddy

Releve commence le 4 decembre 2026 sur la version Android 2.3.10. L'objectif prioritaire indique par le porteur du projet est de couvrir les apprentissages et les differents modes, en plus de l'interface.

## Lecture des statuts

- **Ecran observe** : la section a ete ouverte et une capture a ete relue.
- **Entree visible** : le lien ou le bouton existe, sans validation du fonctionnement suivant.
- **Interaction verifiee** : une action precise et son resultat ont ete observes ; cela ne valide pas tous les cas.
- **A explorer** : comportement ou contenu encore inconnu.

Ces statuts décrivent l’application originale. Notre application indépendante est suivie séparément dans `COVERAGE.md` ; ne pas confondre une fonction observée et une fonction implémentée. Les identifiants personnels et les valeurs propres au compte ne sont pas recopiés dans cet inventaire.

## Apprentissages et modes — priorite principale

| Fonction | Faits observes | Statut et suite |
| --- | --- | --- |
| Parcours guide | Carte avec chemin, niveaux termines, noeuds verrouilles, embranchement bonus, objectif quotidien et acces au chapitre. Un parcours Full Stack et une reference a HTML sont visibles. | Ecran observe ; catalogue des parcours et structure complete a relever. |
| Lecons | Une fiche de noeud propose Commencer et Ignorer. Une lecon HTML presente Reference, Defi, Code, Vue web et Solution. | Lecon et editeur observes ; une soumission du code deja present a produit un echec de tests. Reussite et autres types de lecons a explorer. |
| Pratique personnalisee | Mode annonce comme adapte aux points faibles, erreurs passees et objectifs. | Ecran observe ; session et regles d'adaptation a explorer. |
| Defi quotidien | La section affiche une indisponibilite pour la langue actuellement selectionnee. | Ecran observe ; fonctionnement dans les autres langues non verifie. |
| Projets | Liste de projets, etat vide, bouton de nouveau projet et raccourci vers le terminal. | Ecran observe ; creation, langages et execution a explorer. |
| Terminal d'entrainement | Ecran de terminal Linux avec saisie de commande, execution, annulation et reinitialisation. Le texte annonce des fichiers conserves jusqu'a la sortie ou reinitialisation. | Ecran observe ; aucune commande executee et persistance non testee. |
| Histoire | Mode de cartes liees a HTML, carte a reveler, collection et quota quotidien visibles. | Ecran observe ; revelation, collection et quiz a explorer. |
| Quiz d'Histoire | Une mission quotidienne mentionne un quiz base sur les cartes ouvertes et un seuil de reussite. | Entree mentionnee ; quiz non ouvert. |
| Entretien | Plan de problemes, date cible, statistiques par difficulte, series Debutant 30, Coddy 75 ou tous les problemes ; objectif de 1, 3 ou 5 problemes par jour. | Ecran et parametres observes ; premier exercice ouvert sans soumission. |
| Langages d'entretien | Python, Java, C++, C, JavaScript, TypeScript, C#, Go, Rust, Swift, Dart, PHP, Ruby, R et Lua proposes dans le selecteur. | Deux portions de liste observees ; execution de ces langages non testee. |
| Sujets d'entretien | Tableaux et chaines, hachage, deux pointeurs, sommes prefixes, programmation dynamique, maths et simulation, manipulation de bits. | Filtres visibles ; aucune preference modifiee. |
| Editeur de code d'entretien | Onglets Similaires, Defi, Code et Solution ; enonce, contraintes, exemples, selection de langage, code colore, cas de test, sortie attendue, console, annulation et reinitialisation. | Enonce et editeur observes ; compilation, correction et solutions non testees. |
| Aide au code | Boutons Deboguer et Demander a l'IA dans l'editeur. | Entrees visibles ; cout, limites et comportement non verifies. |
| Sortie de session | Une demande de confirmation propose de continuer a coder ou d'arreter la session. | Dialogue observe apres ouverture d'un exercice sans execution. |
| Recherche | Entree Rechercher dans le menu Plus. | Entree visible ; portee de recherche a explorer. |

## Motivation, progression et fonctions annexes

| Fonction | Faits observes | Statut et suite |
| --- | --- | --- |
| Missions quotidiennes | Objectifs, jauges, recompenses et delai de renouvellement. Les activites, reussites consecutives et quiz d'Histoire sont cites. | Ecran observe ; changement de jour et attribution non testes. |
| Progression et monnaies | Serie, jetons, energie et marques de mission visibles selon les sections. | Ecrans observes ; formules et rechargement inconnus. |
| Ligue | Classement par XP, ligue actuelle, recompenses et acces aux amis. Les etats de chargement et de resultat ont ete observes. | Ecran observe ; changement de ligue non teste. |
| Amis | Acces depuis le classement et le profil. | Entrees visibles ; relations et invitations non testees. |
| Escouades | Acces dans le classement et le menu Plus. | Entrees visibles ; fonctionnement a explorer. |
| Boutique | Coffres gratuits ou verrouilles et categories Boosters, Themes, Bugsy, Profil et Lecons. Sous-sections Serie, Coffres et Bonus visibles. | Ecran observe ; aucun achat ni ouverture de coffre. |
| Collections | Acces depuis la boutique et le profil ; personnalisation et vitrine annoncees. | Entrees visibles ; inventaire a explorer. |
| Profil | Avatar, statistiques, ligue, parcours courant, vitrine et niveaux. | Ecran observe ; edition et historique a explorer. |
| Reglages et notifications | Boutons visibles dans le profil. | Entrees visibles ; options a explorer. |

## Conditions avant d'annoncer une couverture complete

- Inventorier tous les parcours et les modes accessibles, avec leur structure.
- Ouvrir une lecon et une session representative de chaque type d'exercice identifie.
- Documenter consigne, reponse, execution, correction, indice, reussite, erreur, abandon et reprise.
- Distinguer la langue de l'interface, les langages de programmation et les parcours metiers.
- Documenter les fonctions gratuites, les fonctions soumises a quota et les ecrans bloques, sans inventer leur contenu.
- Verifier separement les hypotheses de fonctionnement hors connexion et de sauvegarde.
- Ecrire ensuite une matrice de correspondance entre fonctions observees, fonctions implementees et fonctions testees dans notre application.

Les contenus pedagogiques de notre application seront rediges pour le projet. La gratuite vise notre implementation ; les limites de l'application originale restent intactes pendant l'observation.

## Releves complementaires

`CATALOGUE-OBSERVE.md` detaille les familles de cours, les neuf parcours metiers visibles et les huit etapes du parcours Full Stack. Les captures `034` et `037` documentent respectivement l'arbre UI d'une lecon et une correction incorrecte avec resultat par test. Ce releve ne valide pas encore tous les formats d'exercice ni tous les modes.
