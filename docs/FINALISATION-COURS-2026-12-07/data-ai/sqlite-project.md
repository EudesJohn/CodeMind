# Projet de référence SQLite — réservations et reprise

Le laboratoire porte une ligne par atelier, utilisateur et réservation d’une place. Le montant de ce jeu est exprimé en centimes. Le schéma initial est l’extrait exact du module `sqlite-pro-1-1`, conservé dans le dossier d’exécution avec son SHA ; le programme de pilote est une adaptation Python de vérification, distincte de la syntaxe SQL enseignée.

Le service doit conserver `capacite = places restantes + nombre de réservations`, une inscription unique par utilisateur et atelier, des références existantes et un solde positif ou nul. Une demande répétée retrouve la réservation existante ; elle ne retire pas une seconde place. Une annulation répétée ne rend pas deux places. Une écriture échouée annule toute la transaction métier. Une connexion concurrente ne devient pas un second écrivain actif. La procédure de reprise conserve les données, la version et les contraintes.

Production : `evidence/course-finish-20261207/data-ai/projects/sqlite_reference.py`. Le script extrait son schéma de l’export isolé, crée un dossier neuf horodaté, ouvre deux connexions avec clés étrangères contrôlées et délai d’attente nul pour rendre le conflit observable. Il conserve la base source, la sauvegarde restaurée, le SQL et un reçu de cas. Le reçu courant est indexé par `sqlite-project-index.json`.

Pour exécuter depuis la racine avec le Python présent :

```powershell
python evidence/course-finish-20261207/data-ai/projects/sqlite_reference.py
```

Les attentes portent sur état initial, inscription répétée, atelier sans capacité, identifiant absent, parent invalide avec retrait annulé, refus du deuxième écrivain, reprise après validation du premier, annulation et répétition, valeur liée ressemblant à une injection, migration et restauration. Les contrôles comparent les lignes complètes, `integrity_check`, `foreign_key_check`, l’invariant et `user_version`, pas seulement le nombre de fichiers produits.

Le premier reçu est présent dans `projects/sqlite-20261207T105847Z/receipt.json`. Le processus de shell a été signalé annulé lors d’un redémarrage après production des artefacts : le reçu montre les assertions atteintes et les artefacts conservés, mais le code de sortie du processus doit rester distingué de la valeur écrite par le banc. La revue indépendante doit vérifier cette limite de capture.

Restent à compléter pour le cours complet : mesures sur données représentatives, concurrence entre utilisateurs différents après le dernier siège, WAL/checkpoints, spécialisations et sections documentaires ouvertes dans la matrice. Ce projet ne certifie ni tous les pilotes ni l’exécution intégrée de l’application.
