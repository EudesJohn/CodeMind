# Projets v2 : migrations et interruptions

Ces productions complètent les projets Dart et Pygame du lot. Elles ne remplacent pas les anciennes preuves et ne ferment pas les autres objectifs de `course_scopes.json`.

## Budget Dart

Le schéma v1 contient une liste de dépenses en centimes, avec EUR implicite. V2 conserve tous ces identifiants, catégories et centimes et ajoute `devise: EUR`. La transformation lit et valide sans écrire ; l’encodage suivant produit v2. Toute autre version/devise est refusée. Les types, les doublons, les domaines et la taille restent vérifiés.

`projects/dart/v2/budget_v2.dart` définit le modèle et le dépôt natif. `lireTexteBorne` compte les octets effectivement reçus du flux, sans se fier uniquement à une longueur relevée avant lecture. La limite protège la taille de l’entrée ; une lecture pendant une écriture extérieure n’est pas un snapshot cohérent. L’application doit utiliser une seule instance du dépôt et un chemin canonique par fichier. L’exclusion `_occupe` refuse la réentrance de ce dépôt, sans verrou interprocessus.

L’enregistrement suit les étapes suivantes : valider/encoder, refuser un temporaire ancien, vérifier le principal existant, écrire puis fermer le temporaire, copier le principal dans un secours temporaire validé, remplacer le secours, puis remplacer le principal. Un principal invalide est conservé et l’écriture est refusée. `recuperer` choisit explicitement le secours quand le principal échoue et renvoie un avertissement ; si le secours échoue aussi, l’erreur est propagée. Il ne remet jamais le budget silencieusement à zéro.

Pour lancer dans un environnement autorisé, utiliser le SDK Dart installé avec `--packages=<app/.dart_tool/package_config.json absolu>` et un dossier d’essai distinct, puis exécuter `checks_v2.dart`. Pour le CLI, passer un fichier JSON : le résultat annonce nombre de dépenses, centimes EUR et origine principal/secours. Usage invalide : code 64 ; format refusé : 65 ; aucune copie lisible : 74. Les commandes exactes déjà exécutées et les sorties figurent dans le reçu versionné ; ne pas les rejouer à SHA égal.

Le banc a aussi exécuté le même écrivain dans un enfant qui quitte avec le code 91 immédiatement après `temporaire-ferme`, `secours-remplace` ou `principal-remplace`. La reprise observe respectivement l’ancien principal, l’ancien principal avec secours, puis le nouveau principal avec secours ancien. Les fichiers d’essai sont conservés. Ce sont des sorties réelles de processus entre étapes terminées. Le banc n’a ni interrompu un appel système au milieu ni provoqué une coupure électrique. `File.rename` décrit un remplacement dont les garanties sont propres à la plateforme ; aucune atomicité durable générale n’est ajoutée au contrat.

Les tests `package:test` compatibles et une politique d’accès concurrent de plusieurs processus restent ouverts. Aucune résolution de dépendances n’a été faite.

## Record Pygame

`projects/pygame/v2/stockage.py` fournit un dépôt sans import Pygame. V1 contient le record ; v2 ajoute un niveau entre 1 et 100. Le projet définit que le record v1 appartient au niveau 1. Le décodeur conserve le score et refuse les booléens comme versions, scores ou niveaux. Il valide avant toute écriture. La lecture est bornée à 4096 octets ; un UTF-8 invalide est refusé.

`RecordStore` utilise un verrou non bloquant pour une instance unique et un chemin donné. Il écrit des temporaires exclusifs, ferme et synchronise les fichiers, valide le principal avant de copier ses octets en secours, puis utilise `os.replace`. Un temporaire présent bloque une nouvelle tentative pour préserver la trace d’interruption. Le jeu doit proposer à l’utilisateur un diagnostic/rétablissement explicite ; un `.tmp` ne devient jamais une réussite seulement parce qu’il existe. Le dépôt n’est pas un verrou partagé entre plusieurs instances ou processus.

Lancer `test_stockage.py` depuis un dossier d’essai avec le même interpréteur que le projet. Les cinq tests exécutés couvrent migration et schémas refusés, corruption du principal/secours, réentrance, taille/UTF-8 et les trois sorties d’enfants avec `os._exit(91)`. Le reçu corrigé relie les octets de sortie et les SHA des deux fichiers. Les sorties CRLF ont été interprétées sans troisième exécution.

Ces règles pures ont été éprouvées avec Python 3.14.8. La fenêtre complète, Python 3.12/Pygame 2.6.1, l’intégration du dépôt au jeu, les niveaux, le focus réel, les contrôles, les ressources/audio, les masques/caméra, le profilage et la distribution restent ouverts. Un test de stockage ne prouve aucune de ces interactions.

## Roblox : relecture de la transformation v2

Le fichier `proposals/v2/roblox_transform.luau` est exactement celui de la leçon de remplacement. Le score maximal reste 999999. La déduplication consulte le registre avant de refuser une nouvelle mutation au maximum. Une requête nouvelle doit disposer d’une place libre dans le registre et d’un score strictement inférieur à la borne. Le registre de 128 entrées n’évince jamais un reçu ancien. Lorsqu’il est plein, le refus conserve l’état ; une stratégie d’extension nécessite une autre conception et n’est pas inventée.

| Entrée et demande | Résultat attendu par relecture | Ancien état |
| --- | --- | --- |
| Score 999998, registre vide, A | Nouveau score 999999, A mémorisé | Score 999998, registre vide |
| Résultat précédent, A répété | Score 999999, copie du registre | Inchangé |
| Score 999999 avec A, B nouveau | `nil`, opération refusée | A conservé, B absent |
| État absent, A puis B puis A | Scores 1, 2, 2 | Les versions antérieures gardent leurs entrées |
| 128 reçus, demande nouvelle | `nil`, aucun reçu évincé | Tous les reçus conservés |
| 128 reçus, demande déjà mémorisée | Copie au même score | Inchangé |
| Profil v1 avec dernière requête seule | Refus explicite | Aucun historique inventé |

Ce tableau est une relecture du contrôle de flux, pas une sortie Luau. Le runtime/analyseur Luau et Studio ne sont pas disponibles dans le précontrôle transmis. Le fichier contient les assertions natives à exécuter sur ces outils exacts, sans substituer un interpréteur Lua. Le vrai service, ses budgets, les métadonnées/UserIds, les conflits de serveurs et la présentation après confirmation restent à éprouver. Le serveur attribue les identifiants d’actions ; un identifiant arbitraire du client ne prouve pas une récompense légitime.
