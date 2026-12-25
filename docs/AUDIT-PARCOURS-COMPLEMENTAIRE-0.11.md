# Revue complémentaire des parcours

Cette revue répond à la demande de compléter les cours et de suivre les agents déjà actifs. L’audit indépendant a lu les 37 parcours des fichiers `foundations_frameworks.dart` et `foundations_applied.dart`, soit 403 premières étapes dans l’état audité, puis le coordinateur a relu les quatre passages retenus. Aucun de ces deux fichiers n’a été modifié par cette revue. Les corrections ont été transmises au responsable des contenus `ses_db297ed58ffeF3v7Xrcfzw9JmR` et à l’intégrateur `ses_db29c508cffeiKovR74zEzag5t`.

Les lignes ci-dessous désignent l’état avant correction. Elles peuvent se déplacer lorsque les propriétaires complètent les fichiers. Leur présence dans ce rapport ne signifie pas que ces défauts sont toujours ouverts après leurs interventions.

| Cours et étape | Défaut relu dans la source | Correction demandée |
| --- | --- | --- |
| Power BI, `erreur-conversion` puis `premier-visuel` | `foundations_applied.dart:1513` crée un autre fichier, `controle-ventes.pbix`, contenant `SaisieControle(VenteId, Quantite)`. L’étape suivante, ligne 1544, utilise `Ventes[Produit]` sans demander de rouvrir le fichier `fete.pbix`. | Rouvrir explicitement `fete.pbix` avant le graphique et vérifier la table et les trois ventes initiales. |
| SQLite, `integrite` | La tâche de `foundations_applied.dart:285` demande `UPDATE jeux_controles SET exemplaires = -1 WHERE id = 1` alors que cette écriture n’est expliquée que dans `transaction`, après cette étape. | Expliquer localement `UPDATE`, `SET` et `WHERE` avant la manipulation, ou provoquer le refus avec un `INSERT` déjà appris. |
| Next.js, `route-json` | `foundations_frameworks.dart:2232` utilise plusieurs conditions `if`; la tâche à la ligne 2247 demande une seconde branche. Les premiers pas JavaScript de ce parcours n’expliquent pas encore la construction `if (condition) { ... }`. | Préparer les conditions JavaScript dans le parcours, avec un exemple simple, avant d’ajouter la validation HTTP. |
| PLC, `environnement` | `foundations_applied.dart:4718` décrit une simulation CODESYS mais sa référence à la ligne 4739 renvoie vers OpenPLC Editor. Le résolveur rend ce lien externe explicite, ce qui ne le rend pas pertinent pour CODESYS. | Lire puis référencer les pages CODESYS exactes pour la création du projet et la simulation. |

Les identifiants des étapes et les clés des sauvegardes doivent être conservés. Les tests qui comparent intégralement les anciens champs doivent enregistrer les corrections pédagogiques précises, sans supprimer globalement leur protection contre les modifications involontaires.

**Relecture après corrections :** les quatre défauts du tableau sont corrigés dans les sources présentes. Power BI revient explicitement à `fete.pbix` et vérifie ses trois ventes ; SQLite explique `UPDATE`, `SET` et `WHERE` avant l’essai ; Next.js explique `if`, les booléens, les accolades, les comparaisons et le retour anticipé avant le gestionnaire ; l’environnement PLC renvoie aux trois pages CODESYS précises. Cette relecture ne revendique ni un lancement Power BI/CODESYS, ni une nouvelle exécution Flutter. Leurs tests applicatifs restent dans la campagne centrale.

La revue confirme aussi que les formulaires Django, les collections React/Flutter et les reprises de projets ajoutées en 0.10 sont présents. Elle ne retient pas d’accusation générale d’exécution fictive : le classificateur actuel distingue les moteurs intégrés et les dépendances externes. Les sujets dont les preuves étaient insuffisantes ont été écartés de ce retour.

## Revue des 19 parcours de langages

L’audit indépendant des langages a lu les 247 fondations présentes dans son instantané, SHA-256 `a5b1d15c748de5b90a4250c9830dbfa461cdb938a5250988d7c535bdda6004d9`. Il a vérifié que les 192 occurrences d’ancres exactes, représentant 162 identifiants distincts, possèdent un corps dans 48 parties. Ce contrôle établit l’existence des passages, pas la justesse de chaque interprétation pédagogique.

Les défauts suivants ont été transmis au propriétaire des fondations et de l’ordre documentaire :

- `python/dictionaries` : l’essai vide conserve `print(stock["pomme"])` après avoir retiré l’affectation. Il déclenche `KeyError` avant les observations demandées ; les deux lectures directes doivent être retirées ou la variante complète doit être donnée.
- `lua/keyed-tables` : remplacer la table par `{}` ne produit pas zéro champ si `stock.pomme = 5` et les écritures des essais précédents restent présentes. La consigne doit repartir du modèle et retirer les écritures pour le cas vide.
- Les premières lectures C# ouvrent un sujet LINQ ; Ruby commence par les classes internes de résolution de gems ; l’assembleur présente les formats objets avant le lancement de NASM. Les cas C et Kotlin sont aussi transmis, déjà dans le lot de correction de l’ordre.
- Le document `gnucobol-manual` est le manuel du compilateur, distinct du Programmer’s Guide dont plusieurs fondations citent les chapitres. Son titre et les renvois doivent respecter cette distinction. Une absence dans ce manuel ne doit pas être cachée par un rapprochement approximatif de titres.
- Plusieurs renvois Java, C++ et COBOL restent des libellés sans URL ni passage local exact. Les nouveaux identifiants exacts et les corrections Icarus/Solidity ne sont pas concernés.
- Les modules JavaScript avaient besoin d’une définition locale du terminal, du dossier courant et de la manière de l’ouvrir avant les commandes du serveur Python.

**Relecture de la reprise :** les consignes des dictionnaires Python et Lua retirent maintenant explicitement les accès ou écritures incompatibles avec leur essai vide. L’étape des modules JavaScript définit aussi le terminal, le dossier courant et son ouverture avant le serveur. Le responsable de reprise termine les tests de conservation et le rapport des langages après l’arrêt de la session précédente ; ces trois corrections déjà présentes n’ont pas été réappliquées par cette revue.

La validation des fondations atteste actuellement la réponse au quiz ; elle ne prouve pas les manipulations ouvertes demandées. Le libellé de validation et un éventuel carnet doivent refléter cette limite. La continuation des seules leçons guidées peut aussi sauter les lectures documentaires intercalées par le programme ; l’interface l’annonce désormais. Ces points ont été transmis aux responsables de la progression.

## Deux corrections implémentées dans cette session

Le cours historique C# `cs-class`, dans `app/lib/data/foundation_courses.dart`, plaçait une instruction de premier niveau après une déclaration de classe, ordre refusé par les versions C# modernes. Le programme place maintenant la création et l’affichage du profil avant `class Profil`. L’explication décrit cet ordre et le remplacement de `Program.cs` dans le projet console. L’identifiant, le quiz et la réponse Ada sont conservés.

L’atelier `ts-arrays`, dans `app/lib/data/curricula/typescript.dart`, introduit maintenant la fonction transmise comme argument, ses deux paramètres, la syntaxe fléchée et la valeur initiale de `reduce` avant la manipulation. La trace `[2, 3, 4]` explique les résultats successifs 2, 5 et 9 ; le tableau vide rend 0 sans appel. Son code, ses cas de référence, ses contrats de types et son identifiant sont inchangés.

L’analyse Dart des deux fichiers retourne `No issues found!` et leur contrôle de format indique deux fichiers, zéro changement. Un export Dart du catalogue réel confirme la présence des deux leçons corrigées ; le vérificateur TypeScript existant contrôle ensuite la solution en mode strict et exécute ses trois cas avec succès, avec TypeScript 6.0.3. Les preuves sont conservées dans `evidence/course-completion-0.11/lesson-corrections/`. Le poste possède un runtime .NET mais `dotnet --list-sdks` ne fournit aucun SDK : aucune compilation C# n’est revendiquée ici. Aucun Flutter, Gradle ou `pub get` n’a été lancé par cette session.

Les consultations des huit projets et les remplacements précis sont détaillés dans [la recherche ciblée](RECHERCHE-COMPLETUDE-0.11.md). Les états des corrections confiées aux autres propriétaires doivent être relus dans leurs livrables finaux. Cette revue ne constitue pas une certification pédagogique des 56 cours.
