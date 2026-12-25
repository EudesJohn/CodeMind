# SQLite — suite du projet de référence v3

Cette suite éprouve les manques identifiés dans le premier projet : les refus après restauration et le dernier siège disputé par deux utilisateurs différents. Elle reprend les fonctions `connect`, `reserve` et `invariants` du programme historique, dont l’empreinte est contrôlée, sans lancer sa campagne principale.

Prérequis locaux : connexion et paramètres, contraintes `STRICT`, `NOT NULL`, `CHECK`, `UNIQUE`, clés étrangères activées par connexion, transaction avec annulation, sauvegarde SQLite. Les leçons `sqlite-pro-1-1`, `sqlite-pro-6-1`, `sqlite-pro-7-1` et `sqlite-pro-9-1` les expliquent dans le parcours. Pour lire le banc Python, il faut aussi les listes, dictionnaires, fonctions, exceptions, chemins et blocs `try/finally` ; sa lecture n’est pas exigée pour envoyer les commandes SQL dans le client.

Le banc se lance depuis la racine avec :

```powershell
python evidence/course-finish-20261207/data-ai/v3/sqlite_project_continuation.py
```

La sauvegarde historique est ouverte en lecture seule. L’API de sauvegarde crée un nouveau fichier `restored.db` dans un dossier daté sous `v3/projects/`. Toutes les écritures d’essai ciblent cette copie. La commande conserve stdout, stderr, le code de sortie, les versions et les SHA dans `process.json`, puis lie ce reçu à `receipt.json` et au fichier restauré. Un succès identique déjà trouvé est réutilisé.

Le résultat attendu après restauration est `user_version=1`, `integrity_check=ok`, aucun résultat à `foreign_key_check`, et les mêmes lignes des tables `ateliers`, `utilisateurs` et `reservations`. La connexion doit confirmer `foreign_keys=1`. Sur la copie restaurée, les essais quantité négative, quantité dépassant la capacité, actif hors 0/1, référence absente, doublon utilisateur/atelier et quantité NULL sont refusés. Après chacun, les trois tables doivent être identiques à leur état avant l’essai.

Un nouvel atelier de capacité 1 et deux nouveaux utilisateurs distincts, 101 et 102, isolent le cas de concurrence. La connexion A garde `BEGIN IMMEDIATE` ouvert, retire le siège et inscrit 101. Pendant cette transaction, `reserve` dans B pour 102 doit rencontrer `SQLITE_BUSY` avec un délai nul. Après `COMMIT` dans A, B reprend l’opération complète : le résultat attendu est `unavailable`, sans réservation de 102. L’atelier doit alors présenter capacité 1, places 0 et une seule réservation pour 101.

Le reçu v3 observe 27 contrôles conformes et un code de processus 0 sous Python 3.14.8 / SQLite 3.50.4. Il complète les preuves du projet antérieur ; il ne remplace pas le défaut historique de capture du code de sortie de son ancien shell. Le scénario concurrent est un ordonnancement contrôlé de deux connexions avec transactions qui se chevauchent. Les charges multi-processus, pannes, checkpoints WAL, mesures représentatives et revue indépendante du cours restent distincts et ouverts.
