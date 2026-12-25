# SQLite — continuation v4 avancée

État : **preuve auteur en cours**, aucun cours accepté ou terminé.

Le programme `evidence/course-finish-20261207/data-ai/v4/sqlite-advanced/sqlite_advanced_continuation.py` utilise uniquement `sqlite3` de la bibliothèque standard Python. Il crée son fichier de mesure sous son dossier de sortie et ne modifie ni `app/lib`, ni les paquets v2/v3 gelés.

## Couverture vérifiable

- affinités de stockage et comparaisons `BINARY`, `NOCASE`, `RTRIM` ;
- `UNION`, `UNION ALL`, `INTERSECT`, `EXCEPT`, doublons et `NULL` ;
- activation par connexion des clés étrangères, contrainte différée jusqu’à `COMMIT`, réparation puis `ON UPDATE CASCADE`/`ON DELETE CASCADE` ;
- paramètres littéraux, callbacks de trace/progression et sauvegarde entre connexions ;
- disponibilité réelle de FTS5 et requête `MATCH`, ou refus explicitement enregistré si le module n’est pas compilé ;
- WAL sur fichier, checkpoints `PASSIVE`/`TRUNCATE` et cinq lectures mesurées sur 5 000 lignes.

Le reçu réussi est `evidence/course-finish-20261207/data-ai/v4/sqlite-advanced/run-20261208T2250Z/receipt.json`. Il lie le programme et les sections de manuels utilisés à leurs SHA. Sous CPython 3.14.8 / SQLite 3.50.4, FTS5 était disponible et `MATCH` a rendu le document SQLite attendu. Le jeu de 5 000 lignes a été lu cinq fois : médiane 1,442 ms, maximum 2,8197 ms ; checkpoint passif `(0,25,25)`, puis `TRUNCATE` `(0,0,0)`. Il s’agit seulement d’une mesure locale mono-processus, pas d’un benchmark représentatif.

`sqlite3.Connection.backup` reste non vérifié dans cette continuation : un probe minimal distinct s’est bloqué avant la sortie et son seul processus enfant a été arrêté par son propriétaire, avec reçu dans `run-20261208T2235Z/termination-receipt.json`. Le contrôle ne compte donc pas comme succès. Cette preuve ne ferme pas la revue indépendante, les extensions chargeables, la récupération après crash, la charge multi-processus, ni l’ensemble du périmètre documentaire.
