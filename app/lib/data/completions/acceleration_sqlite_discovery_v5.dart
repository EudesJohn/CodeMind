part of '../catalog.dart';

final _sqliteDiscoveryV5 = <Lesson>[
  Lesson(
    id: "sqlite-select",
    title: "Choisir des colonnes",
    body:
        "Une table organise des lignes et des colonnes. CREATE TABLE décrit ici les trois colonnes ; INSERT ajoute nos trois joueurs inventés. SELECT choisit nom et points ; FROM indique la table. ORDER BY points DESC affiche les points du plus grand au plus petit. Deux joueurs ont 12 points : id ASC les départage en gardant un ordre déterministe. Sans ORDER BY, la table n’annonce aucun ordre de résultat. Lire seulement deux colonnes n’efface pas la troisième. Le bloc contient son schéma et ses données ; pour le rejouer, utilise une autre base neuve ou relance seulement son SELECT.",
    example:
        "CREATE TABLE joueurs(id INTEGER PRIMARY KEY, nom TEXT NOT NULL, points INTEGER NOT NULL);\nINSERT INTO joueurs VALUES(1,'Ada',8),(2,'Noe',12),(3,'Lina',12);\nSELECT nom,points FROM joueurs ORDER BY points DESC,id ASC;",
    question: "Quel mot-clé choisit la table lue ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "SQLite",
    answers: ["SELECT", "FROM", "DESC"],
    correct: 1,
    explanation:
        "FROM joueurs indique la source des lignes ; ORDER BY choisit leur ordre.",
    task:
        "Prédis puis exécute. Remplace DESC par ASC et conserve id ASC : attends Ada, Noe, Lina. Ajoute (4,'Zoe',0) puis relis : Zoe ferme le tri descendant. Sur une copie, retire tous les joueurs avec DELETE FROM joueurs puis relis : attends zéro ligne, pas une erreur de table absente.",
    solution:
        "CREATE TABLE joueurs(id INTEGER PRIMARY KEY, nom TEXT NOT NULL, points INTEGER NOT NULL);\nINSERT INTO joueurs VALUES(1,'Ada',8),(2,'Noe',12),(3,'Lina',12);\nSELECT nom,points FROM joueurs ORDER BY points DESC,id ASC;",
    starter:
        "CREATE TABLE joueurs(id INTEGER PRIMARY KEY, nom TEXT NOT NULL, points INTEGER NOT NULL);\nINSERT INTO joueurs VALUES(1,'Ada',8),(2,'Noe',12),(3,'Lina',12);\nSELECT nom,points FROM joueurs ORDER BY points DESC,id ASC;",
    objectives: [
      "Choisir des colonnes",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: [
      "sqlite-manual-661aeec5e47762c23d5f",
      "sqlite-manual-344ab795a363846fa252",
      "sqlite-manual-7037bbdc57f383dd722e",
      "sqlite-manual-c0214e4d80a46d4be363",
    ],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "Les premiers pas SQLite expliquent CREATE TABLE, INSERT, SELECT et ORDER BY. Ce bloc se lance une fois dans une base d’exercice neuve, sans préparation invisible.",
      ),
      LessonSection(
        'Lire le programme',
        "Les deux colonnes du résultat sont nom puis points. Le joueur 2 précède 3 à égalité de points grâce à id. La ligne à 8 points vient ensuite. La clé identifie ; ORDER BY trie.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Copier uniquement la requête dans une base sans table joueurs, ou supposer que les points égaux suffisent à fixer un ordre.",
      ),
      LessonSection(
        'Attendus et limites',
        "Initial : (Noe,12),(Lina,12),(Ada,8). Tri ascendant : Ada,Noe,Lina. Avec Zoe=0 : Noe,Lina,Ada,Zoe. Table vide : zéro ligne, toujours les deux colonnes nom et points.",
      ),
    ],
    independentPractice:
        "Prédis puis exécute. Remplace DESC par ASC et conserve id ASC : attends Ada, Noe, Lina. Ajoute (4,'Zoe',0) puis relis : Zoe ferme le tri descendant. Sur une copie, retire tous les joueurs avec DELETE FROM joueurs puis relis : attends zéro ligne, pas une erreur de table absente.\n\nInitial : (Noe,12),(Lina,12),(Ada,8). Tri ascendant : Ada,Noe,Lina. Avec Zoe=0 : Noe,Lina,Ada,Zoe. Table vide : zéro ligne, toujours les deux colonnes nom et points.",
    additionalQuestions: [
      QuizQuestion(
        'Quelle preuve faut-il conserver après la manipulation ?',
        [
          'Le programme exact, les données, les sorties et les erreurs attendues.',
          'Seulement une réponse au quiz.',
          'Seulement le nom du manuel.',
        ],
        0,
        'La sortie et le refus doivent correspondre au programme réellement exécuté.',
      ),
    ],
    requiresPractice: true,
    supplementaryPractice: false,
    estimatedMinutes: 40,
  ),
  Lesson(
    id: "sqlite-where",
    title: "Filtrer les lignes",
    body:
        "WHERE conserve les lignes pour lesquelles la condition est vraie. AND exige deux conditions vraies : avoir au moins 10 points et être actif. Notre convention stocke le drapeau actif avec 0 ou 1 ; CHECK protège ce domaine et NOT NULL empêche son absence. La valeur points reste nullable pour montrer qu’une comparaison avec NULL est inconnue et ne passe pas WHERE. Une absence se teste avec IS NULL. Le bloc autonome s’exécute dans une base neuve ; ORDER BY id rend la sortie lisible et stable.",
    example:
        "CREATE TABLE joueurs(id INTEGER PRIMARY KEY, nom TEXT NOT NULL,\n  points INTEGER, actif INTEGER NOT NULL CHECK(actif IN(0,1)));\nINSERT INTO joueurs VALUES(1,'Ada',8,1),(2,'Noe',10,1),(3,'Lina',15,0),(4,'Zoe',NULL,1);\nSELECT nom FROM joueurs WHERE points>=10 AND actif=1 ORDER BY id;",
    question: "Un joueur actif avec 8 points est-il retenu ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "SQLite",
    answers: ["Oui", "Toujours si actif vaut 1", "Non"],
    correct: 2,
    explanation:
        "Les deux conditions sont requises ; 8 ne satisfait pas points>=10.",
    task:
        "Prédis la seule ligne. Passe le seuil à 16 : attends zéro ligne. Essaie points IS NULL : attends Zoe. Essaie AND remplacé par OR dans la requête initiale : attends les quatre noms. Après le bloc valide, essaie séparément INSERT INTO joueurs VALUES(5,'Invalide',9,2); : conserve le diagnostic SQL de la contrainte CHECK. Relis SELECT COUNT(*) FROM joueurs; puis SELECT id,nom,points,actif FROM joueurs ORDER BY id; : attends 4 et les quatre lignes initiales, sans joueur 5. Le contrôle requis reste en SQL ; la classe et le code du pilote seront un retour facultatif après « Piloter SQLite avec des paramètres et des erreurs précises » (sqlite-v5-python-driver).",
    solution:
        "CREATE TABLE joueurs(id INTEGER PRIMARY KEY, nom TEXT NOT NULL,\n  points INTEGER, actif INTEGER NOT NULL CHECK(actif IN(0,1)));\nINSERT INTO joueurs VALUES(1,'Ada',8,1),(2,'Noe',10,1),(3,'Lina',15,0),(4,'Zoe',NULL,1);\nSELECT nom FROM joueurs WHERE points>=10 AND actif=1 ORDER BY id;",
    starter:
        "CREATE TABLE joueurs(id INTEGER PRIMARY KEY, nom TEXT NOT NULL,\n  points INTEGER, actif INTEGER NOT NULL CHECK(actif IN(0,1)));\nINSERT INTO joueurs VALUES(1,'Ada',8,1),(2,'Noe',10,1),(3,'Lina',15,0),(4,'Zoe',NULL,1);\nSELECT nom FROM joueurs WHERE points>=10 AND actif=1 ORDER BY id;",
    objectives: [
      "Filtrer les lignes",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: [
      "sqlite-manual-661aeec5e47762c23d5f",
      "sqlite-manual-344ab795a363846fa252",
      "sqlite-manual-7037bbdc57f383dd722e",
      "sqlite-manual-c0214e4d80a46d4be363",
    ],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "Créer une table, insérer et lire sont expliqués dans les premiers pas. Le schéma et les quatre lignes nécessaires sont inclus ci-dessous.",
      ),
      LessonSection(
        'Lire le programme',
        "Ada échoue au seuil, Noe atteint exactement 10 et passe, Lina est inactive, Zoe a des points inconnus. La frontière >=10 inclut l’égalité.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Remplacer AND par OR ajoute des joueurs qui ne satisfont qu’une condition ; NULL n’est pas zéro.",
      ),
      LessonSection(
        'Attendus et limites',
        "Initial : Noe. Seuil 16 : zéro ligne. IS NULL : Zoe. OR : Ada,Noe,Lina,Zoe. La valeur actif=2 est refusée par CHECK ; COUNT(*) reste à 4 et la lecture triée rend (1,Ada,8,1),(2,Noe,10,1),(3,Lina,15,0),(4,Zoe,NULL,1). Aucun accès à un objet Python n’est requis à cette étape.",
      ),
    ],
    independentPractice:
        "Prédis la seule ligne. Passe le seuil à 16 : attends zéro ligne. Essaie points IS NULL : attends Zoe. Essaie AND remplacé par OR dans la requête initiale : attends les quatre noms. Après le bloc valide, essaie séparément INSERT INTO joueurs VALUES(5,'Invalide',9,2); : conserve le diagnostic SQL de la contrainte CHECK. Relis SELECT COUNT(*) FROM joueurs; puis SELECT id,nom,points,actif FROM joueurs ORDER BY id; : attends 4 et les quatre lignes initiales, sans joueur 5. Le contrôle requis reste en SQL ; la classe et le code du pilote seront un retour facultatif après « Piloter SQLite avec des paramètres et des erreurs précises » (sqlite-v5-python-driver).\n\nInitial : Noe. Seuil 16 : zéro ligne. IS NULL : Zoe. OR : Ada,Noe,Lina,Zoe. La valeur actif=2 est refusée par CHECK ; COUNT(*) reste à 4 et la lecture triée rend (1,Ada,8,1),(2,Noe,10,1),(3,Lina,15,0),(4,Zoe,NULL,1). Aucun accès à un objet Python n’est requis à cette étape.",
    additionalQuestions: [
      QuizQuestion(
        'Quelle preuve faut-il conserver après la manipulation ?',
        [
          'Le programme exact, les données, les sorties et les erreurs attendues.',
          'Seulement une réponse au quiz.',
          'Seulement le nom du manuel.',
        ],
        0,
        'La sortie et le refus doivent correspondre au programme réellement exécuté.',
      ),
    ],
    requiresPractice: true,
    supplementaryPractice: false,
    estimatedMinutes: 40,
  ),
  Lesson(
    id: "sqlite-join",
    title: "Relier deux tables",
    body:
        "Une jointure associe les lignes selon ON. JOIN sans autre qualificatif est ici INNER JOIN : seuls les joueurs avec une équipe correspondante apparaissent. Deux joueurs d’une même équipe donnent deux associations ; la jointure ne les réduit pas à une seule. La clé étrangère protège les écritures, mais la requête doit encore annoncer ON. Un joueur peut ici avoir equipe_id=NULL et rester sans équipe ; il n’a pas de correspondance dans ce INNER JOIN. AS donne un alias court à la table et un nom à la colonne de résultat. Active et lis foreign_keys avant toute transaction. Chaque bloc démarre dans une base neuve avec ses deux tables et ses données.",
    example:
        "PRAGMA foreign_keys=ON;\nPRAGMA foreign_keys;\nCREATE TABLE equipes(id INTEGER PRIMARY KEY, nom TEXT NOT NULL);\nCREATE TABLE joueurs(id INTEGER PRIMARY KEY, nom TEXT NOT NULL,\n  equipe_id INTEGER REFERENCES equipes(id));\nINSERT INTO equipes VALUES(1,'Bleus'),(2,'Verts');\nINSERT INTO joueurs VALUES(1,'Ada',1),(2,'Noe',1),(3,'Zoe',NULL);\nSELECT j.nom,e.nom AS equipe FROM joueurs AS j\n  JOIN equipes AS e ON e.id=j.equipe_id ORDER BY j.id;",
    question: "À quoi sert ON dans cette requête ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "SQLite",
    answers: [
      "À définir la correspondance entre les lignes",
      "À supprimer les doublons automatiquement",
      "À trier les noms",
    ],
    correct: 0,
    explanation:
        "ON relie ici l’identifiant d’équipe du joueur à celui de la table equipes.",
    task:
        "Prédis les résultats. Ajoute (4,'Lina',2) : attends une troisième association avec Verts. Sur une copie, supprime les joueurs : la jointure devient vide. Dans un essai séparé du bloc initial, tente (5,'Intrus',99) : attends FOREIGNKEY/787 et retrouve les trois joueurs initiaux, Zoe comprise.",
    solution:
        "PRAGMA foreign_keys=ON;\nPRAGMA foreign_keys;\nCREATE TABLE equipes(id INTEGER PRIMARY KEY, nom TEXT NOT NULL);\nCREATE TABLE joueurs(id INTEGER PRIMARY KEY, nom TEXT NOT NULL,\n  equipe_id INTEGER REFERENCES equipes(id));\nINSERT INTO equipes VALUES(1,'Bleus'),(2,'Verts');\nINSERT INTO joueurs VALUES(1,'Ada',1),(2,'Noe',1),(3,'Zoe',NULL);\nSELECT j.nom,e.nom AS equipe FROM joueurs AS j\n  JOIN equipes AS e ON e.id=j.equipe_id ORDER BY j.id;",
    starter:
        "PRAGMA foreign_keys=ON;\nPRAGMA foreign_keys;\nCREATE TABLE equipes(id INTEGER PRIMARY KEY, nom TEXT NOT NULL);\nCREATE TABLE joueurs(id INTEGER PRIMARY KEY, nom TEXT NOT NULL,\n  equipe_id INTEGER REFERENCES equipes(id));\nINSERT INTO equipes VALUES(1,'Bleus'),(2,'Verts');\nINSERT INTO joueurs VALUES(1,'Ada',1),(2,'Noe',1),(3,'Zoe',NULL);\nSELECT j.nom,e.nom AS equipe FROM joueurs AS j\n  JOIN equipes AS e ON e.id=j.equipe_id ORDER BY j.id;",
    objectives: [
      "Relier deux tables",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: [
      "sqlite-manual-661aeec5e47762c23d5f",
      "sqlite-manual-344ab795a363846fa252",
      "sqlite-manual-7037bbdc57f383dd722e",
      "sqlite-manual-c0214e4d80a46d4be363",
    ],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "Les relations, la clé étrangère et son activation par connexion sont expliquées dans les premiers pas SQLite. NULL signifie ici joueur sans équipe attribuée.",
      ),
      LessonSection(
        'Lire le programme',
        "Le 1 initial confirme le réglage FK. Ada et Noe pointent sur la même équipe mais gardent leurs lignes distinctes. Verts n’a pas de joueur et Zoe n’a pas d’équipe : ni l’un ni l’autre n’apparaît dans ce résultat de paires.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Compter les associations comme des équipes distinctes ou attendre la protection FK d’une simple requête JOIN.",
      ),
      LessonSection(
        'Attendus et limites',
        "foreign_keys=1 ; associations (Ada,Bleus),(Noe,Bleus). Ajout de Lina : troisième paire (Lina,Verts). Joueurs vides : zéro association. Référence 99 refusée, sans création du joueur 5 ; les trois joueurs initiaux restent présents.",
      ),
    ],
    independentPractice:
        "Prédis les résultats. Ajoute (4,'Lina',2) : attends une troisième association avec Verts. Sur une copie, supprime les joueurs : la jointure devient vide. Dans un essai séparé du bloc initial, tente (5,'Intrus',99) : attends FOREIGNKEY/787 et retrouve les trois joueurs initiaux, Zoe comprise.\n\nforeign_keys=1 ; associations (Ada,Bleus),(Noe,Bleus). Ajout de Lina : troisième paire (Lina,Verts). Joueurs vides : zéro association. Référence 99 refusée, sans création du joueur 5 ; les trois joueurs initiaux restent présents.",
    additionalQuestions: [
      QuizQuestion(
        'Quelle preuve faut-il conserver après la manipulation ?',
        [
          'Le programme exact, les données, les sorties et les erreurs attendues.',
          'Seulement une réponse au quiz.',
          'Seulement le nom du manuel.',
        ],
        0,
        'La sortie et le refus doivent correspondre au programme réellement exécuté.',
      ),
    ],
    requiresPractice: true,
    supplementaryPractice: false,
    estimatedMinutes: 40,
  ),
];
