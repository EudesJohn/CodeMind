part of '../catalog.dart';

final _sqliteV5Lessons = <Lesson>[
  Lesson(
    id: "sqlite-v5-affinity-storage",
    title: "Distinguer type déclaré, valeur stockée et table STRICT",
    body:
        "Le type écrit après un nom de colonne et le type d’une valeur sont deux informations différentes. Dans une table ordinaire, l’affinité INTEGER essaie de convertir un texte numérique en entier ; elle peut conserver un texte non numérique. typeof(x) révèle la classe de la valeur lue : null, integer, real, text ou blob. BLOB est aussi le nom d’une affinité qui ne demande aucune conversion : insérer le texte '3' dans cette colonne conserve du texte. Une table STRICT impose les types INT, INTEGER, REAL, TEXT, BLOB ou ANY. Elle accepte encore une conversion sans perte, comme '3' vers INTEGER, mais refuse 'trois' avec SQLITE_CONSTRAINT_DATATYPE. ANY dans une table STRICT conserve la valeur telle qu’elle arrive. Le type ne remplace ni NOT NULL pour la présence ni CHECK pour le domaine. STRICT nécessite SQLite 3.37 ou plus ; relève SELECT sqlite_version() dans ton laboratoire. Chaque bloc démarre dans une base d’exercice neuve.",
    example:
        "CREATE TABLE souple(i INTEGER, t TEXT, n NUMERIC, b BLOB, r REAL);\nINSERT INTO souple VALUES('3','3','3','3','3');\nSELECT typeof(i),typeof(t),typeof(n),typeof(b),typeof(r) FROM souple;\nINSERT INTO souple(i) VALUES('trois');\nSELECT i,typeof(i) FROM souple WHERE i='trois';\nCREATE TABLE controle(q INTEGER NOT NULL CHECK(q>=0), brut ANY) STRICT;\nINSERT INTO controle VALUES('3','0003');\nSELECT q,typeof(q),brut,typeof(brut) FROM controle;",
    question:
        "Que conserve une colonne BLOB ordinaire si on lui fournit le texte '3' ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "SQLite",
    answers: [
      "Le texte '3', car cette affinité ne force pas une conversion.",
      "Toujours trois octets binaires.",
      "Toujours l’entier 3.",
    ],
    correct: 0,
    explanation:
        "L’affinité BLOB n’impose pas une classe blob. Le contrat est observé avec typeof.",
    task:
        "Prédis les trois résultats puis exécute le bloc valide dans une base neuve. Ensuite, dans cette même base, essaie séparément INSERT INTO controle VALUES('trois','x'); puis INSERT INTO controle VALUES(-1,'x'); puis INSERT INTO controle VALUES(NULL,'x');. Après chaque refus, conserve le diagnostic SQL et relis SELECT q,typeof(q),brut,typeof(brut) FROM controle; : attends uniquement (3,integer,0003,text). Explique les trois causes : texte non convertible en entier dans STRICT, quantité négative interdite par CHECK, absence interdite par NOT NULL. Dans une copie neuve, pars du bloc valide puis essaie INSERT INTO controle VALUES(0,'zero'); : la frontière 0 est admise. Les classes et codes du pilote sont un retour facultatif après « Piloter SQLite avec des paramètres et des erreurs précises » (sqlite-v5-python-driver).",
    solution:
        "CREATE TABLE souple(i INTEGER, t TEXT, n NUMERIC, b BLOB, r REAL);\nINSERT INTO souple VALUES('3','3','3','3','3');\nSELECT typeof(i),typeof(t),typeof(n),typeof(b),typeof(r) FROM souple;\nINSERT INTO souple(i) VALUES('trois');\nSELECT i,typeof(i) FROM souple WHERE i='trois';\nCREATE TABLE controle(q INTEGER NOT NULL CHECK(q>=0), brut ANY) STRICT;\nINSERT INTO controle VALUES('3','0003');\nSELECT q,typeof(q),brut,typeof(brut) FROM controle;",
    starter:
        "CREATE TABLE souple(i INTEGER, t TEXT, n NUMERIC, b BLOB, r REAL);\nINSERT INTO souple VALUES('3','3','3','3','3');\nSELECT typeof(i),typeof(t),typeof(n),typeof(b),typeof(r) FROM souple;\nINSERT INTO souple(i) VALUES('trois');\nSELECT i,typeof(i) FROM souple WHERE i='trois';\nCREATE TABLE controle(q INTEGER NOT NULL CHECK(q>=0), brut ANY) STRICT;\nINSERT INTO controle VALUES('3','0003');\nSELECT q,typeof(q),brut,typeof(brut) FROM controle;",
    objectives: [
      "Distinguer type déclaré, valeur stockée et table STRICT",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: [
      "sqlite-manual-135b6699a78d22d40a27",
      "sqlite-manual-7f774f4d79e1f4457e76",
    ],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "Créer une table, insérer une ligne et distinguer NOT NULL de CHECK sont expliqués dans les premiers pas SQLite. typeof et STRICT sont introduits ici avant le schéma professionnel.",
      ),
      LessonSection(
        'Lire le programme',
        "Les cinq entrées identiques suivent cinq affinités. La seconde ligne conserve trois en texte dans la table souple. La dernière convertit q mais préserve les zéros du texte brut dans ANY. Observer typeof vaut mieux que déduire le stockage du seul nom INTEGER.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Croire que STRICT interdit toute conversion, ou qu’un INTEGER suffit à refuser NULL et les quantités négatives.",
      ),
      LessonSection(
        'Attendus et limites',
        "Résultats du bloc valide : (integer,text,integer,text,real), (trois,text), (3,integer,0003,text). Les trois entrées invalides sont refusées pour des raisons distinctes ; après chacune, controle garde une seule ligne, (3,0003), avec les classes de stockage integer et text. Dans la copie avec la frontière 0, l’insertion est acceptée et controle contient deux lignes. La vérification requise utilise les diagnostics et lectures SQL ; les classes d’exception Python et les codes du pilote seront examinés facultativement après la leçon pilote.",
      ),
    ],
    independentPractice:
        "Prédis les trois résultats puis exécute le bloc valide dans une base neuve. Ensuite, dans cette même base, essaie séparément INSERT INTO controle VALUES('trois','x'); puis INSERT INTO controle VALUES(-1,'x'); puis INSERT INTO controle VALUES(NULL,'x');. Après chaque refus, conserve le diagnostic SQL et relis SELECT q,typeof(q),brut,typeof(brut) FROM controle; : attends uniquement (3,integer,0003,text). Explique les trois causes : texte non convertible en entier dans STRICT, quantité négative interdite par CHECK, absence interdite par NOT NULL. Dans une copie neuve, pars du bloc valide puis essaie INSERT INTO controle VALUES(0,'zero'); : la frontière 0 est admise. Les classes et codes du pilote sont un retour facultatif après « Piloter SQLite avec des paramètres et des erreurs précises » (sqlite-v5-python-driver).\n\nRésultats du bloc valide : (integer,text,integer,text,real), (trois,text), (3,integer,0003,text). Les trois entrées invalides sont refusées pour des raisons distinctes ; après chacune, controle garde une seule ligne, (3,0003), avec les classes de stockage integer et text. Dans la copie avec la frontière 0, l’insertion est acceptée et controle contient deux lignes. La vérification requise utilise les diagnostics et lectures SQL ; les classes d’exception Python et les codes du pilote seront examinés facultativement après la leçon pilote.",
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
    id: "sqlite-v5-collations",
    title: "Choisir ce que signifie comparer deux textes",
    body:
        "Une collation décide de l’égalité et de l’ordre de textes. BINARY distingue les octets ; NOCASE rapproche les 26 lettres ASCII majuscules et minuscules ; RTRIM ignore les espaces ordinaires à droite. NOCASE ne rapproche pas toutes les majuscules Unicode : É et é restent différents dans ce laboratoire sans extension. RTRIM ne retire pas une tabulation. Déclarer COLLATE sur une colonne fixe son défaut ; écrire COLLATE dans une comparaison le remplace explicitement. La valeur stockée reste inchangée. Pour présenter des lignes, ORDER BY nom COLLATE NOCASE, id départage les noms égaux avec l’identifiant. Une règle de recherche humaine, une règle d’unicité et un tri d’affichage peuvent demander des décisions différentes. Documente-les avant de créer les index concernés.",
    example:
        "SELECT 'a'='A' COLLATE BINARY, 'a'='A' COLLATE NOCASE;\nSELECT 'abc  '='abc' COLLATE RTRIM, ('abc'||char(9))='abc' COLLATE RTRIM;\nSELECT 'É'='é' COLLATE NOCASE;\nCREATE TABLE noms(id INTEGER PRIMARY KEY, nom TEXT COLLATE NOCASE NOT NULL);\nINSERT INTO noms VALUES(1,'a'),(2,'A'),(3,'b');\nSELECT id,nom FROM noms ORDER BY nom,id;\nSELECT COUNT(*) FROM noms WHERE nom='A' COLLATE BINARY;",
    question:
        "COLLATE NOCASE transforme-t-il 'É' en 'é' avec les fonctions intégrées ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "SQLite",
    answers: [
      "Non : le rapprochement intégré de casse porte sur ASCII.",
      "Oui pour toute écriture Unicode.",
      "Oui, et le texte stocké est écrasé.",
    ],
    correct: 0,
    explanation:
        "Une collation compare. Elle ne nettoie ni ne réécrit les valeurs ; NOCASE intégré reste limité à ASCII.",
    task:
        "Exécute les cinq lectures. Remplace NOCASE par BINARY dans la première : le second résultat devient 0. Force NOCASE dans le dernier filtre : le compte devient 2. Ajoute (4,'a') puis retrouve 1,2,4,3 avec le tri complet. Explique pourquoi le traitement de É/é demanderait un contrat Unicode supplémentaire.",
    solution:
        "SELECT 'a'='A' COLLATE BINARY, 'a'='A' COLLATE NOCASE;\nSELECT 'abc  '='abc' COLLATE RTRIM, ('abc'||char(9))='abc' COLLATE RTRIM;\nSELECT 'É'='é' COLLATE NOCASE;\nCREATE TABLE noms(id INTEGER PRIMARY KEY, nom TEXT COLLATE NOCASE NOT NULL);\nINSERT INTO noms VALUES(1,'a'),(2,'A'),(3,'b');\nSELECT id,nom FROM noms ORDER BY nom,id;\nSELECT COUNT(*) FROM noms WHERE nom='A' COLLATE BINARY;",
    starter:
        "SELECT 'a'='A' COLLATE BINARY, 'a'='A' COLLATE NOCASE;\nSELECT 'abc  '='abc' COLLATE RTRIM, ('abc'||char(9))='abc' COLLATE RTRIM;\nSELECT 'É'='é' COLLATE NOCASE;\nCREATE TABLE noms(id INTEGER PRIMARY KEY, nom TEXT COLLATE NOCASE NOT NULL);\nINSERT INTO noms VALUES(1,'a'),(2,'A'),(3,'b');\nSELECT id,nom FROM noms ORDER BY nom,id;\nSELECT COUNT(*) FROM noms WHERE nom='A' COLLATE BINARY;",
    objectives: [
      "Choisir ce que signifie comparer deux textes",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: [
      "sqlite-manual-9c9f6e7cf2070eb9cd8c",
      "sqlite-manual-6546db51f88295688165",
    ],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "Les filtres, NULL et les fonctions texte sont déjà expliqués dans ce cours. COLLATE fixe ici la règle de comparaison ; il ne modifie pas le texte enregistré.",
      ),
      LessonSection(
        'Lire le programme',
        "Le couple a/A rend le choix BINARY/NOCASE observable. Les deux variantes d’espacement empêchent de confondre espace et tout caractère blanc. Dans la table, NOCASE rapproche a et A pour le tri, puis id rend l’ordre total. La comparaison finale force BINARY et ne trouve que la ligne A.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Tester NOCASE avec une seule lettre face à NULL : cela n’exerce aucune différence de casse.",
      ),
      LessonSection(
        'Attendus et limites',
        "Lectures : (0,1), (1,0), (0), les lignes (1,a),(2,A),(3,b), puis 1. Les variantes donnent 0, un compte 2, puis les identifiants 1,2,4,3.",
      ),
    ],
    independentPractice:
        "Exécute les cinq lectures. Remplace NOCASE par BINARY dans la première : le second résultat devient 0. Force NOCASE dans le dernier filtre : le compte devient 2. Ajoute (4,'a') puis retrouve 1,2,4,3 avec le tri complet. Explique pourquoi le traitement de É/é demanderait un contrat Unicode supplémentaire.\n\nLectures : (0,1), (1,0), (0), les lignes (1,a),(2,A),(3,b), puis 1. Les variantes donnent 0, un compte 2, puis les identifiants 1,2,4,3.",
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
    id: "sqlite-v5-compound-select",
    title: "Assembler des résultats et tester les vrais doublons",
    body:
        "UNION ALL juxtapose toutes les lignes. UNION supprime les lignes en double ; INTERSECT conserve les lignes communes et EXCEPT celles du résultat gauche absentes à droite. Les deux côtés doivent présenter le même nombre de colonnes. L’ordre de sortie demande un ORDER BY final, qui porte sur tout le composé. Trois opérateurs s’associent de gauche à droite : utilise des sous-requêtes pour rendre tes groupes explicites. Pour éliminer les doublons, deux NULL sont considérés égaux, contrairement à la comparaison scalaire NULL=NULL dont le résultat est inconnu. Aucune conversion d’affinité n’est appliquée pendant cette comparaison : l’entier 1 et le texte '1' restent deux valeurs distinctes. La règle de collation suit celle des opérandes gauche/droit de =, avec une exception : le postfixe COLLATE ne reçoit pas une priorité accrue dans le composé. Nos exemples simples portent la collation sur le SELECT gauche. Si a et A forment un seul doublon sous NOCASE, ne promets pas lequel sera rendu : compte les classes d’équivalence.",
    example:
        "SELECT x FROM (SELECT 1 AS x UNION ALL SELECT 1 UNION ALL SELECT 2) ORDER BY x;\nSELECT x FROM (SELECT 1 AS x UNION SELECT 1 UNION SELECT 2) ORDER BY x;\nSELECT x FROM (SELECT 1 AS x UNION SELECT 2) INTERSECT SELECT 2 ORDER BY x;\nSELECT x FROM (SELECT 1 AS x UNION SELECT 2) EXCEPT SELECT 2 ORDER BY x;\nSELECT COUNT(*) FROM (SELECT NULL AS v UNION SELECT NULL);\nSELECT COUNT(*) FROM (SELECT 'a' COLLATE NOCASE AS v UNION SELECT 'A');\nSELECT COUNT(*) FROM (SELECT 'a' COLLATE BINARY AS v UNION SELECT 'A');\nSELECT COUNT(*) FROM (SELECT 1 AS v UNION SELECT '1');",
    question: "Pourquoi vérifier COUNT(*) pour a/A sous UNION NOCASE ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "SQLite",
    answers: [
      "Pour vérifier l’équivalence sans imposer la graphie du représentant.",
      "Parce que COUNT transforme les valeurs en majuscules.",
      "Parce que UNION garantit toujours de garder la première graphie.",
    ],
    correct: 0,
    explanation:
        "Le contrat porte sur la suppression des doublons équivalents, pas sur un représentant textuel promis.",
    task:
        "Prédis les huit résultats. Rejoue la paire NULL avec UNION ALL : attends 2. Remplace NOCASE par BINARY : attends 2. Essaie séparément SELECT 1 UNION SELECT 1,2; : conserve le diagnostic SQL qui refuse le nombre différent de colonnes. Ce refus n’est pas un résultat vide. Corrige en SELECT 1 UNION SELECT 1; : attends une seule ligne, valeur 1, puis retrouve les huit résultats du bloc valide. Cette manipulation se fait en SQL ; la classe et le code Python du refus sont un retour facultatif après « Piloter SQLite avec des paramètres et des erreurs précises » (sqlite-v5-python-driver).",
    solution:
        "SELECT x FROM (SELECT 1 AS x UNION ALL SELECT 1 UNION ALL SELECT 2) ORDER BY x;\nSELECT x FROM (SELECT 1 AS x UNION SELECT 1 UNION SELECT 2) ORDER BY x;\nSELECT x FROM (SELECT 1 AS x UNION SELECT 2) INTERSECT SELECT 2 ORDER BY x;\nSELECT x FROM (SELECT 1 AS x UNION SELECT 2) EXCEPT SELECT 2 ORDER BY x;\nSELECT COUNT(*) FROM (SELECT NULL AS v UNION SELECT NULL);\nSELECT COUNT(*) FROM (SELECT 'a' COLLATE NOCASE AS v UNION SELECT 'A');\nSELECT COUNT(*) FROM (SELECT 'a' COLLATE BINARY AS v UNION SELECT 'A');\nSELECT COUNT(*) FROM (SELECT 1 AS v UNION SELECT '1');",
    starter:
        "SELECT x FROM (SELECT 1 AS x UNION ALL SELECT 1 UNION ALL SELECT 2) ORDER BY x;\nSELECT x FROM (SELECT 1 AS x UNION SELECT 1 UNION SELECT 2) ORDER BY x;\nSELECT x FROM (SELECT 1 AS x UNION SELECT 2) INTERSECT SELECT 2 ORDER BY x;\nSELECT x FROM (SELECT 1 AS x UNION SELECT 2) EXCEPT SELECT 2 ORDER BY x;\nSELECT COUNT(*) FROM (SELECT NULL AS v UNION SELECT NULL);\nSELECT COUNT(*) FROM (SELECT 'a' COLLATE NOCASE AS v UNION SELECT 'A');\nSELECT COUNT(*) FROM (SELECT 'a' COLLATE BINARY AS v UNION SELECT 'A');\nSELECT COUNT(*) FROM (SELECT 1 AS v UNION SELECT '1');",
    objectives: [
      "Assembler des résultats et tester les vrais doublons",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: ["sqlite-manual-0a618ce6a1b10442a44d"],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "SELECT, COUNT(*), NULL et les collations ont été expliqués localement. Une sous-requête entre parenthèses sert ici de table de résultat.",
      ),
      LessonSection(
        'Lire le programme',
        "Les quatre premiers résultats séparent conservation, union, intersection et différence. Les comptes suivants vérifient chacun une règle différente : NULL, casse NOCASE, casse BINARY, classes integer/text. Modifier NOCASE en BINARY fait passer 1 à 2 ; le test détecte donc cette erreur.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Déduire un tri de l’implémentation de UNION, ou exiger le représentant A plutôt que a parmi deux valeurs équivalentes.",
      ),
      LessonSection(
        'Attendus et limites',
        "Résultats : [1,1,2], [1,2], [2], [1], puis comptes 1,1,2,2. Variantes : 2 pour NULL avec ALL ; 2 sous BINARY. Le composé à une colonne contre deux est refusé avec un diagnostic SQL, sans résultat exploitable. Après correction des deux côtés à une colonne, SELECT 1 UNION SELECT 1 donne une ligne de valeur 1. Le diagnostic et les résultats SQL suffisent ici ; l’observation de la classe et du code du pilote attend la leçon pilote.",
      ),
    ],
    independentPractice:
        "Prédis les huit résultats. Rejoue la paire NULL avec UNION ALL : attends 2. Remplace NOCASE par BINARY : attends 2. Essaie séparément SELECT 1 UNION SELECT 1,2; : conserve le diagnostic SQL qui refuse le nombre différent de colonnes. Ce refus n’est pas un résultat vide. Corrige en SELECT 1 UNION SELECT 1; : attends une seule ligne, valeur 1, puis retrouve les huit résultats du bloc valide. Cette manipulation se fait en SQL ; la classe et le code Python du refus sont un retour facultatif après « Piloter SQLite avec des paramètres et des erreurs précises » (sqlite-v5-python-driver).\n\nRésultats : [1,1,2], [1,2], [2], [1], puis comptes 1,1,2,2. Variantes : 2 pour NULL avec ALL ; 2 sous BINARY. Le composé à une colonne contre deux est refusé avec un diagnostic SQL, sans résultat exploitable. Après correction des deux côtés à une colonne, SELECT 1 UNION SELECT 1 donne une ligne de valeur 1. Le diagnostic et les résultats SQL suffisent ici ; l’observation de la classe et du code du pilote attend la leçon pilote.",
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
    id: "sqlite-v5-deferred-fk",
    title: "Réparer une référence différée avant de valider",
    body:
        "Une clé étrangère immédiate doit être satisfaite à la fin de l’instruction ; DEFERRABLE INITIALLY DEFERRED reporte le contrôle à COMMIT dans une transaction explicite. Cela permet de charger un enfant avant son parent, à condition de réparer avant validation. PRAGMA foreign_keys=ON est un réglage de chaque connexion : applique-le et lis sa valeur avant BEGIN. Le changer pendant la transaction ne le modifie pas et ne produit pas nécessairement une erreur. Une validation refusée pour la référence manquante laisse la transaction ouverte ; on peut ajouter le parent puis valider, ou annuler. Une absence d’erreur à l’INSERT ne démontre donc pas une transaction valide. En dehors d’un BEGIN explicite, la transaction implicite finit avec l’instruction et la contrainte différée ne procure pas ce délai. Conserve le diagnostic SQL de clé étrangère du COMMIT refusé, puis choisis réparation ou ROLLBACK dans la même connexion. Le contrôle supplémentaire de l’objet Python est proposé après la leçon sqlite-v5-python-driver.",
    example:
        "PRAGMA foreign_keys=ON;\nPRAGMA foreign_keys;\nCREATE TABLE parents(id INTEGER PRIMARY KEY);\nCREATE TABLE enfants(id INTEGER PRIMARY KEY, parent_id INTEGER NOT NULL\n  REFERENCES parents(id) DEFERRABLE INITIALLY DEFERRED);\nBEGIN;\nINSERT INTO enfants VALUES(1,9);\nSELECT COUNT(*) FROM enfants;\nINSERT INTO parents VALUES(9);\nCOMMIT;\nSELECT id,parent_id FROM enfants ORDER BY id;\nPRAGMA foreign_key_check;",
    question:
        "Après un COMMIT refusé par cette référence différée, que faut-il vérifier ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "SQLite",
    answers: [
      "La transaction encore ouverte, puis choisir réparation ou ROLLBACK.",
      "Supposer que tout a déjà été validé.",
      "Ignorer le refus SQL et supposer la transaction validée.",
    ],
    correct: 0,
    explanation:
        "Le type de refus et l’état transactionnel sont deux observations nécessaires.",
    task:
        "Lance le bloc valide dans une base neuve. Dans une autre base neuve, reprends le même schéma et exécute les commandes une à une dans la même connexion jusqu’au SELECT COUNT(*) FROM enfants, avant INSERT INTO parents. Tente COMMIT : conserve le diagnostic SQL de clé étrangère. Sans fermer cette connexion, lis SELECT id,parent_id FROM enfants ORDER BY id : attends (1,9), encore provisoire. Envoie INSERT INTO parents VALUES(9); puis COMMIT; : la seconde validation doit réussir. Relis l’enfant (1,9) et PRAGMA foreign_key_check, sans ligne de défaut. Dans une troisième base neuve, reproduis le premier COMMIT refusé puis envoie ROLLBACK; dans cette même connexion : SELECT COUNT(*) FROM enfants; et SELECT COUNT(*) FROM parents; donnent chacun 0. Dans un essai séparé, active les clés étrangères avant BEGIN, puis essaie PRAGMA foreign_keys=OFF; et relis PRAGMA foreign_keys; pendant BEGIN : attends 1 et termine par ROLLBACK. Ces vérifications utilisent seulement SQL. Le contrôle Python in_transaction est un retour facultatif à faire après « Piloter SQLite avec des paramètres et des erreurs précises » (sqlite-v5-python-driver).",
    solution:
        "PRAGMA foreign_keys=ON;\nPRAGMA foreign_keys;\nCREATE TABLE parents(id INTEGER PRIMARY KEY);\nCREATE TABLE enfants(id INTEGER PRIMARY KEY, parent_id INTEGER NOT NULL\n  REFERENCES parents(id) DEFERRABLE INITIALLY DEFERRED);\nBEGIN;\nINSERT INTO enfants VALUES(1,9);\nSELECT COUNT(*) FROM enfants;\nINSERT INTO parents VALUES(9);\nCOMMIT;\nSELECT id,parent_id FROM enfants ORDER BY id;\nPRAGMA foreign_key_check;",
    starter:
        "PRAGMA foreign_keys=ON;\nPRAGMA foreign_keys;\nCREATE TABLE parents(id INTEGER PRIMARY KEY);\nCREATE TABLE enfants(id INTEGER PRIMARY KEY, parent_id INTEGER NOT NULL\n  REFERENCES parents(id) DEFERRABLE INITIALLY DEFERRED);\nBEGIN;\nINSERT INTO enfants VALUES(1,9);\nSELECT COUNT(*) FROM enfants;\nINSERT INTO parents VALUES(9);\nCOMMIT;\nSELECT id,parent_id FROM enfants ORDER BY id;\nPRAGMA foreign_key_check;",
    objectives: [
      "Réparer une référence différée avant de valider",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: [
      "sqlite-manual-610574b1bbd03ba274b1",
      "sqlite-manual-f79880a457a8f2f34167",
      "sqlite-manual-099fd815e11a25546de7-60",
    ],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "BEGIN, COMMIT, ROLLBACK et les clés étrangères sont expliqués dans ce cours. Le bloc et ses variantes se font en SQL dans une même connexion. Après le COMMIT volontairement refusé, continue à saisir les commandes une à une dans cette connexion ; ne relance pas le bloc depuis le début. Le pilote Python est étudié plus tard dans sqlite-v5-python-driver et ne fait pas partie des prérequis de cet exercice.",
      ),
      LessonSection(
        'Lire le programme',
        "Le contrôle initial doit afficher 1. L’enfant existe dans l’état provisoire. Le parent 9 arrive avant COMMIT, puis foreign_key_check ne retourne aucune ligne. Le bloc valide évite une erreur volontaire ; la variante d’échec se lance à part et garde la même connexion.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Fermer la connexion ou ouvrir une nouvelle session après l’erreur et croire avoir réparé la transaction initiale.",
      ),
      LessonSection(
        'Attendus et limites',
        "Bloc valide : foreign_keys=1, un enfant provisoire, puis (1,9) après COMMIT et aucune ligne de foreign_key_check. Premier COMMIT sans parent : refus SQL de clé étrangère ; la lecture dans la même connexion voit encore (1,9). Réparation : insertion du parent 9 et second COMMIT acceptés, enfant (1,9) conservé, aucun défaut FK. Autre essai avec ROLLBACK après le refus : zéro enfant et zéro parent. Le réglage FK reste à 1 pendant BEGIN. Le diagnostic et les lectures SQL suffisent ici ; l’inspection d’un objet Python attend la leçon pilote.",
      ),
    ],
    independentPractice:
        "Lance le bloc valide dans une base neuve. Dans une autre base neuve, reprends le même schéma et exécute les commandes une à une dans la même connexion jusqu’au SELECT COUNT(*) FROM enfants, avant INSERT INTO parents. Tente COMMIT : conserve le diagnostic SQL de clé étrangère. Sans fermer cette connexion, lis SELECT id,parent_id FROM enfants ORDER BY id : attends (1,9), encore provisoire. Envoie INSERT INTO parents VALUES(9); puis COMMIT; : la seconde validation doit réussir. Relis l’enfant (1,9) et PRAGMA foreign_key_check, sans ligne de défaut. Dans une troisième base neuve, reproduis le premier COMMIT refusé puis envoie ROLLBACK; dans cette même connexion : SELECT COUNT(*) FROM enfants; et SELECT COUNT(*) FROM parents; donnent chacun 0. Dans un essai séparé, active les clés étrangères avant BEGIN, puis essaie PRAGMA foreign_keys=OFF; et relis PRAGMA foreign_keys; pendant BEGIN : attends 1 et termine par ROLLBACK. Ces vérifications utilisent seulement SQL. Le contrôle Python in_transaction est un retour facultatif à faire après « Piloter SQLite avec des paramètres et des erreurs précises » (sqlite-v5-python-driver).\n\nBloc valide : foreign_keys=1, un enfant provisoire, puis (1,9) après COMMIT et aucune ligne de foreign_key_check. Premier COMMIT sans parent : refus SQL de clé étrangère ; la lecture dans la même connexion voit encore (1,9). Réparation : insertion du parent 9 et second COMMIT acceptés, enfant (1,9) conservé, aucun défaut FK. Autre essai avec ROLLBACK après le refus : zéro enfant et zéro parent. Le réglage FK reste à 1 pendant BEGIN. Le diagnostic et les lectures SQL suffisent ici ; l’inspection d’un objet Python attend la leçon pilote.",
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
    id: "sqlite-v5-fk-actions",
    title: "Choisir l’effet d’une modification du parent",
    body:
        "ON UPDATE et ON DELETE définissent des actions séparées. CASCADE propage une nouvelle clé ou supprime les enfants dépendants ; SET NULL conserve l’enfant en effaçant sa référence, si sa colonne admet NULL ; SET DEFAULT lui affecte sa valeur par défaut. Cette valeur doit toujours satisfaire la clé étrangère : un parent par défaut absent fait refuser l’opération. NO ACTION ne réalise aucune action automatique ; la contrainte demeure vérifiée à son échéance immédiate ou différée. RESTRICT refuse dès la modification du parent dépendant, même si sa contrainte est déclarée différée. Choisis la politique selon le sens du domaine : supprimer une équipe ne signifie pas toujours supprimer ses joueurs. Une cascade n’est pas une sauvegarde et son effet appartient à la transaction. Les compteurs de l’instruction du parent ne prouvent pas à eux seuls l’état des enfants : relis-les.",
    example:
        "PRAGMA foreign_keys=ON;\nCREATE TABLE equipes_action(id INTEGER PRIMARY KEY);\nCREATE TABLE membres_action(id INTEGER PRIMARY KEY, equipe_id INTEGER\n  REFERENCES equipes_action(id) ON UPDATE CASCADE ON DELETE SET NULL);\nINSERT INTO equipes_action VALUES(1);\nINSERT INTO membres_action VALUES(10,1),(11,1);\nBEGIN;\nUPDATE equipes_action SET id=3 WHERE id=1;\nSELECT id,equipe_id FROM membres_action ORDER BY id;\nDELETE FROM equipes_action WHERE id=3;\nSELECT id,equipe_id FROM membres_action ORDER BY id;\nROLLBACK;\nSELECT id,equipe_id FROM membres_action ORDER BY id;",
    question: "SET DEFAULT garantit-il qu’une suppression sera acceptée ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "SQLite",
    answers: [
      "Non ; le nouvel état doit encore satisfaire toutes les contraintes.",
      "Oui, même sans parent correspondant au défaut.",
      "Oui, car DEFAULT désactive la clé étrangère.",
    ],
    correct: 0,
    explanation:
        "L’action propose le nouvel état ; les contraintes continuent de le contrôler.",
    task:
        "Exécute puis compare trois copies indépendantes : ON DELETE CASCADE donne zéro membre ; SET DEFAULT avec DEFAULT 0 et parent 0 absent refuse avec 787 et garde les lignes ; ajoute ensuite le parent 0 et la suppression réussit en affectant 0. Enfin déclare RESTRICT DEFERRABLE INITIALLY DEFERRED : supprimer un parent dépendant est refusé à l’instruction, sans attendre COMMIT ; relève son code exact puis ROLLBACK.",
    solution:
        "PRAGMA foreign_keys=ON;\nCREATE TABLE equipes_action(id INTEGER PRIMARY KEY);\nCREATE TABLE membres_action(id INTEGER PRIMARY KEY, equipe_id INTEGER\n  REFERENCES equipes_action(id) ON UPDATE CASCADE ON DELETE SET NULL);\nINSERT INTO equipes_action VALUES(1);\nINSERT INTO membres_action VALUES(10,1),(11,1);\nBEGIN;\nUPDATE equipes_action SET id=3 WHERE id=1;\nSELECT id,equipe_id FROM membres_action ORDER BY id;\nDELETE FROM equipes_action WHERE id=3;\nSELECT id,equipe_id FROM membres_action ORDER BY id;\nROLLBACK;\nSELECT id,equipe_id FROM membres_action ORDER BY id;",
    starter:
        "PRAGMA foreign_keys=ON;\nCREATE TABLE equipes_action(id INTEGER PRIMARY KEY);\nCREATE TABLE membres_action(id INTEGER PRIMARY KEY, equipe_id INTEGER\n  REFERENCES equipes_action(id) ON UPDATE CASCADE ON DELETE SET NULL);\nINSERT INTO equipes_action VALUES(1);\nINSERT INTO membres_action VALUES(10,1),(11,1);\nBEGIN;\nUPDATE equipes_action SET id=3 WHERE id=1;\nSELECT id,equipe_id FROM membres_action ORDER BY id;\nDELETE FROM equipes_action WHERE id=3;\nSELECT id,equipe_id FROM membres_action ORDER BY id;\nROLLBACK;\nSELECT id,equipe_id FROM membres_action ORDER BY id;",
    objectives: [
      "Choisir l’effet d’une modification du parent",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: ["sqlite-manual-ab5a36af1e342ab29966"],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "Relations parent/enfant, NULL et transactions différées sont expliqués dans les leçons SQLite précédentes. Les cinq politiques sont distinguées ici avant de choisir une règle métier.",
      ),
      LessonSection(
        'Lire le programme',
        "La mise à jour déplace les deux références vers 3. La suppression conserve les membres avec NULL. ROLLBACK retrouve les références 1 et leur parent. Le schéma autorise NULL volontairement ; ajouter NOT NULL changerait le contrat de suppression.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Interpréter NO ACTION comme une désactivation de l’intégrité, ou SET DEFAULT comme une permission de référencer un parent absent.",
      ),
      LessonSection(
        'Attendus et limites',
        "Bloc : références 3, NULL puis 1 pour les deux membres. Variantes : zéro enfant sous CASCADE ; refus FOREIGNKEY/787 sans parent 0, puis référence 0 avec lui ; RESTRICT refuse immédiatement (SQLITE_CONSTRAINT_TRIGGER/1811 observé sous SQLite 3.50.4), la transaction est encore ouverte et les lignes restent présentes.",
      ),
    ],
    independentPractice:
        "Exécute puis compare trois copies indépendantes : ON DELETE CASCADE donne zéro membre ; SET DEFAULT avec DEFAULT 0 et parent 0 absent refuse avec 787 et garde les lignes ; ajoute ensuite le parent 0 et la suppression réussit en affectant 0. Enfin déclare RESTRICT DEFERRABLE INITIALLY DEFERRED : supprimer un parent dépendant est refusé à l’instruction, sans attendre COMMIT ; relève son code exact puis ROLLBACK.\n\nBloc : références 3, NULL puis 1 pour les deux membres. Variantes : zéro enfant sous CASCADE ; refus FOREIGNKEY/787 sans parent 0, puis référence 0 avec lui ; RESTRICT refuse immédiatement (SQLITE_CONSTRAINT_TRIGGER/1811 observé sous SQLite 3.50.4), la transaction est encore ouverte et les lignes restent présentes.",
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
    id: "sqlite-v5-python-driver",
    title: "Piloter SQLite avec des paramètres et des erreurs précises",
    body:
        "Le module sqlite3 de Python envoie du SQL à une connexion. Dans un fichier .py, import rend le module disponible ; nom = valeur garde une valeur dans une variable ; nom.methode(...) appelle une opération. Une chaîne entre guillemets contient le SQL, une liste [] contient plusieurs éléments et un tuple () transporte une ligne. Le tuple à un seul élément s’écrit (valeur,) avec une virgule. print affiche et fetchall rassemble les lignes retournées. try délimite l’opération essayée, except reçoit une exception précise et finally ferme la connexion même si une erreur traverse le programme. L’indentation de quatre espaces délimite ces blocs. Pour suivre nos BEGIN/COMMIT SQL, nous fixons explicitement LEGACY_TRANSACTION_CONTROL et isolation_level=None : Python n’ouvre pas une transaction en secret. Ce choix pédagogique n’est pas autocommit=False, qui maintient une transaction PEP 249 ouverte. Les paramètres ? reçoivent des valeurs séparées ; ils ne remplacent pas un nom de table ni un filtre d’autorisation. Un paramètre manquant est une ProgrammingError, une référence invalide une IntegrityError. Depuis Python 3.11, une erreur issue du moteur possède sqlite_errorcode et sqlite_errorname. Une panne sans ces attributs ne prouve pas le refus SQLite attendu.",
    example:
        "import sqlite3\n\ncon = sqlite3.connect(':memory:',\n    autocommit=sqlite3.LEGACY_TRANSACTION_CONTROL, isolation_level=None)\ntry:\n    con.execute('CREATE TABLE messages(texte TEXT NOT NULL)')\n    valeur = \"' OR 1=1 --\"\n    con.execute('INSERT INTO messages VALUES(?)', (valeur,))\n    print(con.execute('SELECT texte FROM messages WHERE texte=?', (valeur,)).fetchall())\n    print(con.execute('SELECT texte FROM messages WHERE texte=?', ('absent',)).fetchall())\n    try:\n        con.execute('SELECT ?', ())\n    except sqlite3.ProgrammingError as erreur:\n        print(type(erreur).__name__)\n    print(con.execute('SELECT COUNT(*) FROM messages').fetchone()[0])\nfinally:\n    con.close()",
    question: "Que permet le paramètre ? d’un SELECT ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "Python",
    answers: [
      "Fournir une valeur séparément de la syntaxe SQL.",
      "Choisir dynamiquement un nom de table sans règle supplémentaire.",
      "Accorder le droit de lire les données d’un autre utilisateur.",
    ],
    correct: 0,
    explanation:
        "Liaison de valeur, choix des identifiants SQL et autorisation ont des contrats distincts.",
    task:
        "Enregistre le bloc en pilote.py puis lance python -B pilote.py depuis le terminal du système. Avec un autre nom de Python, utilise le même interpréteur pour tout le laboratoire. Prédis les quatre sorties. Remplace valeur par une chaîne vide puis par le texte SQLite : chacune reste une seule ligne littérale. Retire le second argument de la lecture SELECT ? dans un essai séparé : conserve ProgrammingError, sans l’étiqueter erreur de clé étrangère.",
    solution:
        "import sqlite3\n\ncon = sqlite3.connect(':memory:',\n    autocommit=sqlite3.LEGACY_TRANSACTION_CONTROL, isolation_level=None)\ntry:\n    con.execute('CREATE TABLE messages(texte TEXT NOT NULL)')\n    valeur = \"' OR 1=1 --\"\n    con.execute('INSERT INTO messages VALUES(?)', (valeur,))\n    print(con.execute('SELECT texte FROM messages WHERE texte=?', (valeur,)).fetchall())\n    print(con.execute('SELECT texte FROM messages WHERE texte=?', ('absent',)).fetchall())\n    try:\n        con.execute('SELECT ?', ())\n    except sqlite3.ProgrammingError as erreur:\n        print(type(erreur).__name__)\n    print(con.execute('SELECT COUNT(*) FROM messages').fetchone()[0])\nfinally:\n    con.close()",
    starter:
        "import sqlite3\n\ncon = sqlite3.connect(':memory:',\n    autocommit=sqlite3.LEGACY_TRANSACTION_CONTROL, isolation_level=None)\ntry:\n    con.execute('CREATE TABLE messages(texte TEXT NOT NULL)')\n    valeur = \"' OR 1=1 --\"\n    con.execute('INSERT INTO messages VALUES(?)', (valeur,))\n    print(con.execute('SELECT texte FROM messages WHERE texte=?', (valeur,)).fetchall())\n    print(con.execute('SELECT texte FROM messages WHERE texte=?', ('absent',)).fetchall())\n    try:\n        con.execute('SELECT ?', ())\n    except sqlite3.ProgrammingError as erreur:\n        print(type(erreur).__name__)\n    print(con.execute('SELECT COUNT(*) FROM messages').fetchone()[0])\nfinally:\n    con.close()",
    objectives: [
      "Piloter SQLite avec des paramètres et des erreurs précises",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: [
      "python-manual-4100012d7e38b2fd83f9",
      "python-manual-3ae9fbf7863500190b0b",
      "python-manual-ebf28b34498dbef35315",
    ],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "Cette leçon réexplique Python nécessaire : import, variable, appel, chaîne, liste, tuple, bloc indenté et try/except/finally. Aucun cours Python externe n’est requis.",
      ),
      LessonSection(
        'Lire le programme',
        "Le texte ressemble à une tentative d’injection mais reste une seule donnée. Le filtre absent donne une liste vide. Le mauvais nombre de paramètres est traité comme une erreur de programmation précise. [0] lit la première colonne du tuple retourné par fetchone. finally ferme la ressource ; il n’annonce pas une validation automatique des transactions.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Construire le SQL en concaténant la saisie, ou accepter n’importe quelle exception comme preuve d’intégrité.",
      ),
      LessonSection(
        'Attendus et limites',
        "Sortie : une liste contenant le texte exact, [], ProgrammingError, puis 1. Les variantes de texte conservent une seule ligne. Le paramètre absent provoque ProgrammingError ; aucun code FOREIGNKEY n’est revendiqué.",
      ),
      LessonSection(
        'Retour facultatif sur la transaction différée',
        "Retour facultatif, après avoir terminé cette leçon pilote et la manipulation SQL de « Réparer une référence différée avant de valider » (sqlite-v5-deferred-fk). Une propriété se lit sur un objet avec un point : con.in_transaction donne un booléen, True si une transaction SQLite est active et False sinon ; True signifie vrai et False faux. Garde le réglage explicite de cette leçon, autocommit=sqlite3.LEGACY_TRANSACTION_CONTROL et isolation_level=None : les commandes SQL BEGIN, COMMIT et ROLLBACK décident alors de la transaction. Reprends dans une connexion neuve le schéma parents/enfants et la variante déjà étudiée. Après BEGIN puis l’insertion de l’enfant sans parent, attends True. Traite le COMMIT refusé avec except sqlite3.IntegrityError et vérifie le code sqlite_errorcode=787 : attends encore True sur la même connexion. Ajoute le parent et envoie le second COMMIT : attends False, ainsi que l’enfant (1,9) et aucune ligne de foreign_key_check. Dans un autre essai, ROLLBACK après le refus donne False et deux tables vides. Ce contrôle supplémentaire d’objet Python se fait à ce stade ; il n’est pas requis pour terminer la leçon SQL antérieure.",
      ),
      LessonSection(
        'Retour facultatif sur les diagnostics du pilote',
        "Retour facultatif après cette leçon pilote et les manipulations SQL de « Distinguer type déclaré, valeur stockée et table STRICT » (sqlite-v5-affinity-storage), « Assembler des résultats et tester les vrais doublons » (sqlite-v5-compound-select) et « Filtrer les lignes » (sqlite-where). Reprends chaque scénario dans une connexion neuve, avec son schéma et ses données déjà étudiés. La classe d’exception Python indique une catégorie ; sqlite_errorcode et sqlite_errorname portent le diagnostic du moteur, selon la version du pilote. Traite les refus de la table controle avec except sqlite3.IntegrityError et conserve le type, le code, le nom et les lignes après refus. Sous le laboratoire Python 3.14.8 / SQLite 3.50.4, le texte 'trois' dans q donne IntegrityError, code 3091 ; SQLite nomme ce code SQLITE_CONSTRAINT_DATATYPE, mais ce pilote expose sqlite_errorname='unknown'. La quantité -1 donne IntegrityError, code 275 et SQLITE_CONSTRAINT_CHECK ; NULL dans q donne IntegrityError, code 1299 et SQLITE_CONSTRAINT_NOTNULL. Ces trois diagnostics gardent les lignes du scénario SQL inchangées. Le composé SELECT 1 UNION SELECT 1,2 est traité avec except sqlite3.OperationalError : attends le code 1 et SQLITE_ERROR, puis retrouve une ligne de valeur 1 avec SELECT 1 UNION SELECT 1. Le drapeau actif=2 dans joueurs donne IntegrityError, code 275 et SQLITE_CONSTRAINT_CHECK ; retrouve les quatre lignes initiales. Une ValueError extérieure, une autre contrainte ou un autre code ne démontre pas le refus attendu. Ces attentes sont liées au pilote et aux preuves déjà consignées ; sur une autre version, conserve le diagnostic réellement observé et sa version. Cette inspection supplémentaire n’est pas exigée pour terminer les trois leçons SQL antérieures.",
      ),
    ],
    independentPractice:
        "Enregistre le bloc en pilote.py puis lance python -B pilote.py depuis le terminal du système. Avec un autre nom de Python, utilise le même interpréteur pour tout le laboratoire. Prédis les quatre sorties. Remplace valeur par une chaîne vide puis par le texte SQLite : chacune reste une seule ligne littérale. Retire le second argument de la lecture SELECT ? dans un essai séparé : conserve ProgrammingError, sans l’étiqueter erreur de clé étrangère.\n\nSortie : une liste contenant le texte exact, [], ProgrammingError, puis 1. Les variantes de texte conservent une seule ligne. Le paramètre absent provoque ProgrammingError ; aucun code FOREIGNKEY n’est revendiqué.\n\nRetour facultatif, après avoir terminé cette leçon pilote et la manipulation SQL de « Réparer une référence différée avant de valider » (sqlite-v5-deferred-fk). Une propriété se lit sur un objet avec un point : con.in_transaction donne un booléen, True si une transaction SQLite est active et False sinon ; True signifie vrai et False faux. Garde le réglage explicite de cette leçon, autocommit=sqlite3.LEGACY_TRANSACTION_CONTROL et isolation_level=None : les commandes SQL BEGIN, COMMIT et ROLLBACK décident alors de la transaction. Reprends dans une connexion neuve le schéma parents/enfants et la variante déjà étudiée. Après BEGIN puis l’insertion de l’enfant sans parent, attends True. Traite le COMMIT refusé avec except sqlite3.IntegrityError et vérifie le code sqlite_errorcode=787 : attends encore True sur la même connexion. Ajoute le parent et envoie le second COMMIT : attends False, ainsi que l’enfant (1,9) et aucune ligne de foreign_key_check. Dans un autre essai, ROLLBACK après le refus donne False et deux tables vides. Ce contrôle supplémentaire d’objet Python se fait à ce stade ; il n’est pas requis pour terminer la leçon SQL antérieure.\n\nRetour facultatif après cette leçon pilote et les manipulations SQL de « Distinguer type déclaré, valeur stockée et table STRICT » (sqlite-v5-affinity-storage), « Assembler des résultats et tester les vrais doublons » (sqlite-v5-compound-select) et « Filtrer les lignes » (sqlite-where). Reprends chaque scénario dans une connexion neuve, avec son schéma et ses données déjà étudiés. La classe d’exception Python indique une catégorie ; sqlite_errorcode et sqlite_errorname portent le diagnostic du moteur, selon la version du pilote. Traite les refus de la table controle avec except sqlite3.IntegrityError et conserve le type, le code, le nom et les lignes après refus. Sous le laboratoire Python 3.14.8 / SQLite 3.50.4, le texte 'trois' dans q donne IntegrityError, code 3091 ; SQLite nomme ce code SQLITE_CONSTRAINT_DATATYPE, mais ce pilote expose sqlite_errorname='unknown'. La quantité -1 donne IntegrityError, code 275 et SQLITE_CONSTRAINT_CHECK ; NULL dans q donne IntegrityError, code 1299 et SQLITE_CONSTRAINT_NOTNULL. Ces trois diagnostics gardent les lignes du scénario SQL inchangées. Le composé SELECT 1 UNION SELECT 1,2 est traité avec except sqlite3.OperationalError : attends le code 1 et SQLITE_ERROR, puis retrouve une ligne de valeur 1 avec SELECT 1 UNION SELECT 1. Le drapeau actif=2 dans joueurs donne IntegrityError, code 275 et SQLITE_CONSTRAINT_CHECK ; retrouve les quatre lignes initiales. Une ValueError extérieure, une autre contrainte ou un autre code ne démontre pas le refus attendu. Ces attentes sont liées au pilote et aux preuves déjà consignées ; sur une autre version, conserve le diagnostic réellement observé et sa version. Cette inspection supplémentaire n’est pas exigée pour terminer les trois leçons SQL antérieures.",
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
    id: "sqlite-v5-fts5-contract",
    title: "Rechercher avec FTS5 sans masquer une panne de requête",
    body:
        "FTS5 est un module de table virtuelle pour chercher des termes dans des documents. CREATE VIRTUAL TABLE ... USING fts5(titre,corps) définit les colonnes sans type ni PRIMARY KEY ; rowid identifie la ligne. MATCH reçoit une expression FTS : ses mots, guillemets et opérateurs forment une seconde grammaire, même quand elle est liée par un paramètre SQL. Une valeur liée empêche qu’elle devienne de la syntaxe SQL, mais ne la rend pas automatiquement littérale dans la grammaire FTS. Pour chercher une phrase littérale, entoure-la de guillemets doubles FTS et double ses guillemets internes ; explique le mode choisi à l’utilisateur. La disponibilité se teste sur la création d’une table neuve. Seul le refus précis no such module: fts5 à ce CREATE signifie module absent dans notre diagnostic. Une erreur d’insertion, de colonne ou de MATCH après création signifie une opération défaillante et doit remonter. Un module absent reste un essai FTS non exécuté, jamais un succès de recherche. ORDER BY rowid rend nos attentes déterministes ; un classement par pertinence se traiterait séparément.",
    example:
        "CREATE VIRTUAL TABLE documents USING fts5(titre,corps);\nINSERT INTO documents(rowid,titre,corps) VALUES\n  (1,'SQLite','SQLite stores relational data'),\n  (2,'Spark','Spark processes distributed data');\nSELECT rowid,titre FROM documents WHERE documents MATCH 'relational' ORDER BY rowid;\nSELECT rowid,titre FROM documents WHERE documents MATCH 'absent' ORDER BY rowid;\nSELECT rowid,titre FROM documents WHERE documents MATCH '\"relational data\"' ORDER BY rowid;",
    question: "Après CREATE FTS réussi, une faute de colonne signifie quoi ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "SQLite",
    answers: [
      "La requête échoue ; le module a déjà été démontré disponible.",
      "Le module est absent et l’essai peut être compté réussi.",
      "Le corpus est vide sans autre diagnostic.",
    ],
    correct: 0,
    explanation:
        "La détection du module et la validation des requêtes doivent conserver leurs étapes séparées.",
    task:
        "Lance les trois lectures si CREATE réussit. Reprends le SELECT avec misspelled_title : attends OperationalError/SQLITE_ERROR (1), garde FTS disponible et signale la requête en échec. Lie ensuite la chaîne FTS constituée d’un guillemet double seul : attends une erreur de syntaxe FTS, distincte d’un résultat vide. Double les guillemets d’un texte avant de l’entourer de guillemets FTS, puis cherche ce littéral. Si le moteur refuse CREATE avec no such module: fts5, conserve l’environnement et le statut bloqué pour ces manipulations.",
    solution:
        "CREATE VIRTUAL TABLE documents USING fts5(titre,corps);\nINSERT INTO documents(rowid,titre,corps) VALUES\n  (1,'SQLite','SQLite stores relational data'),\n  (2,'Spark','Spark processes distributed data');\nSELECT rowid,titre FROM documents WHERE documents MATCH 'relational' ORDER BY rowid;\nSELECT rowid,titre FROM documents WHERE documents MATCH 'absent' ORDER BY rowid;\nSELECT rowid,titre FROM documents WHERE documents MATCH '\"relational data\"' ORDER BY rowid;",
    starter:
        "CREATE VIRTUAL TABLE documents USING fts5(titre,corps);\nINSERT INTO documents(rowid,titre,corps) VALUES\n  (1,'SQLite','SQLite stores relational data'),\n  (2,'Spark','Spark processes distributed data');\nSELECT rowid,titre FROM documents WHERE documents MATCH 'relational' ORDER BY rowid;\nSELECT rowid,titre FROM documents WHERE documents MATCH 'absent' ORDER BY rowid;\nSELECT rowid,titre FROM documents WHERE documents MATCH '\"relational data\"' ORDER BY rowid;",
    objectives: [
      "Rechercher avec FTS5 sans masquer une panne de requête",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: [
      "sqlite-manual-88226b6841eb8f6f6d8c",
      "sqlite-manual-e3cfa4024a97289a577d",
      "python-manual-3ae9fbf7863500190b0b",
    ],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "Tables, paramètres et classes d’erreurs sont expliqués localement. Une table virtuelle expose des lignes SQL dont le stockage et les opérations sont fournis par un module.",
      ),
      LessonSection(
        'Lire le programme',
        "Le terme relational et la phrase relational data trouvent le document 1 ; absent ne trouve aucune ligne. Ce résultat vide est valide et se distingue d’une requête rejetée. Aucun téléchargement d’extension n’est nécessaire si le module est déjà compilé dans le moteur observé.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Attraper sqlite3.Error autour de tout le scénario et transformer une faute de colonne en module optionnel absent.",
      ),
      LessonSection(
        'Attendus et limites',
        "Recherche relational : (1,SQLite) ; absent : zéro ligne ; phrase : (1,SQLite). Colonne invalide et expression FTS incomplète : OperationalError/code 1. Elles ne rendent pas le module indisponible. La citation FTS littérale d’un guillemet seul est une expression valide sans résultat dans ce corpus.",
      ),
    ],
    independentPractice:
        "Lance les trois lectures si CREATE réussit. Reprends le SELECT avec misspelled_title : attends OperationalError/SQLITE_ERROR (1), garde FTS disponible et signale la requête en échec. Lie ensuite la chaîne FTS constituée d’un guillemet double seul : attends une erreur de syntaxe FTS, distincte d’un résultat vide. Double les guillemets d’un texte avant de l’entourer de guillemets FTS, puis cherche ce littéral. Si le moteur refuse CREATE avec no such module: fts5, conserve l’environnement et le statut bloqué pour ces manipulations.\n\nRecherche relational : (1,SQLite) ; absent : zéro ligne ; phrase : (1,SQLite). Colonne invalide et expression FTS incomplète : OperationalError/code 1. Elles ne rendent pas le module indisponible. La citation FTS littérale d’un guillemet seul est une expression valide sans résultat dans ce corpus.",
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
    id: "sqlite-v5-progress-trace",
    title: "Observer puis interrompre une requête avec une fonction de rappel",
    body:
        "Une fonction de rappel est une fonction que le moteur appelle pendant son travail. set_trace_callback reçoit le texte SQL réellement exécuté ; son résultat est ignoré. Cette trace aide au diagnostic, mais elle ne constitue ni un journal durable ni un filtre de droits. Elle peut exposer les valeurs des paramètres : notre laboratoire n’utilise que des données inventées. set_progress_handler(fonction,n) appelle la fonction toutes les n instructions de la machine virtuelle, sans promesse de durée exacte. Rendre un nombre non nul interrompt la requête. Notre rappel rend 1 dès le premier appel : le coût reste borné et on observe OperationalError/SQLITE_INTERRUPT, code 9, sur ce moteur. finally désactive les deux rappels puis ferme la connexion. Une interruption ne remplace pas le traitement des transactions ; ici la requête est seulement une lecture. Ne fais pas de la trace un contrôle métier dont les exceptions devraient remonter : les exceptions du trace_callback ne sont pas propagées.",
    example:
        "import sqlite3\n\ndef arreter():\n    return 1\n\ncon = sqlite3.connect(':memory:',\n    autocommit=sqlite3.LEGACY_TRANSACTION_CONTROL, isolation_level=None)\ntraces = []\ntry:\n    con.set_trace_callback(traces.append)\n    print(con.execute('SELECT ?', ('diagnostic',)).fetchall())\n    print(len(traces) > 0)\n    con.set_progress_handler(arreter, 1)\n    try:\n        con.execute('WITH RECURSIVE n(x) AS (SELECT 1 UNION ALL SELECT x+1 FROM n WHERE x<20) SELECT sum(x) FROM n').fetchall()\n    except sqlite3.OperationalError as erreur:\n        print(erreur.sqlite_errorcode, erreur.sqlite_errorname)\n        if erreur.sqlite_errorcode != sqlite3.SQLITE_INTERRUPT:\n            raise\n    else:\n        raise AssertionError('Interruption attendue')\n    finally:\n        con.set_progress_handler(None, 0)\n    print(con.execute('SELECT 2+3').fetchone()[0])\nfinally:\n    con.set_progress_handler(None, 0)\n    con.set_trace_callback(None)\n    con.close()",
    question: "Que garantit un intervalle de progression n=1 ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "Python",
    answers: [
      "Un appel selon les instructions de la machine virtuelle, sans durée en millisecondes garantie.",
      "Une échéance portable d’une milliseconde.",
      "L’enregistrement durable de toutes les actions.",
    ],
    correct: 0,
    explanation:
        "Le callback suit le travail du moteur, pas une horloge ni une transaction d’audit indépendante.",
    task:
        "Exécute et retrouve les quatre sorties. Dans une copie, retire le rappel et lis la somme de la CTE : attends 210. Dans une autre copie, garde arreter mais retire le traitement : conserve OperationalError/9. Explique pourquoi le SELECT final exige la désactivation du rappel et pourquoi une trace de valeurs réelles demanderait un choix de confidentialité.",
    solution:
        "import sqlite3\n\ndef arreter():\n    return 1\n\ncon = sqlite3.connect(':memory:',\n    autocommit=sqlite3.LEGACY_TRANSACTION_CONTROL, isolation_level=None)\ntraces = []\ntry:\n    con.set_trace_callback(traces.append)\n    print(con.execute('SELECT ?', ('diagnostic',)).fetchall())\n    print(len(traces) > 0)\n    con.set_progress_handler(arreter, 1)\n    try:\n        con.execute('WITH RECURSIVE n(x) AS (SELECT 1 UNION ALL SELECT x+1 FROM n WHERE x<20) SELECT sum(x) FROM n').fetchall()\n    except sqlite3.OperationalError as erreur:\n        print(erreur.sqlite_errorcode, erreur.sqlite_errorname)\n        if erreur.sqlite_errorcode != sqlite3.SQLITE_INTERRUPT:\n            raise\n    else:\n        raise AssertionError('Interruption attendue')\n    finally:\n        con.set_progress_handler(None, 0)\n    print(con.execute('SELECT 2+3').fetchone()[0])\nfinally:\n    con.set_progress_handler(None, 0)\n    con.set_trace_callback(None)\n    con.close()",
    starter:
        "import sqlite3\n\ndef arreter():\n    return 1\n\ncon = sqlite3.connect(':memory:',\n    autocommit=sqlite3.LEGACY_TRANSACTION_CONTROL, isolation_level=None)\ntraces = []\ntry:\n    con.set_trace_callback(traces.append)\n    print(con.execute('SELECT ?', ('diagnostic',)).fetchall())\n    print(len(traces) > 0)\n    con.set_progress_handler(arreter, 1)\n    try:\n        con.execute('WITH RECURSIVE n(x) AS (SELECT 1 UNION ALL SELECT x+1 FROM n WHERE x<20) SELECT sum(x) FROM n').fetchall()\n    except sqlite3.OperationalError as erreur:\n        print(erreur.sqlite_errorcode, erreur.sqlite_errorname)\n        if erreur.sqlite_errorcode != sqlite3.SQLITE_INTERRUPT:\n            raise\n    else:\n        raise AssertionError('Interruption attendue')\n    finally:\n        con.set_progress_handler(None, 0)\n    print(con.execute('SELECT 2+3').fetchone()[0])\nfinally:\n    con.set_progress_handler(None, 0)\n    con.set_trace_callback(None)\n    con.close()",
    objectives: [
      "Observer puis interrompre une requête avec une fonction de rappel",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: [
      "python-manual-4100012d7e38b2fd83f9",
      "python-manual-3ae9fbf7863500190b0b",
    ],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "La CTE récursive bornée est expliquée dans ce cours. En Python, def nom(...): définit une fonction et return rend sa valeur ; le pilote appelle ensuite cette fonction de rappel.",
      ),
      LessonSection(
        'Lire le programme',
        "append ajoute chaque texte de trace à la liste. len(traces)>0 vérifie au moins une observation sans fixer le nombre interne d’événements. Le rappel d’arrêt interrompt la lecture, et le SELECT final fonctionne après retrait du rappel. raise sans argument retransmet une erreur imprévue ; else s’exécute si le try n’a levé aucune exception.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Utiliser le nombre d’appels de progression comme durée portable, ou laisser le rappel d’arrêt actif sur les prochaines commandes.",
      ),
      LessonSection(
        'Attendus et limites',
        "Sortie : [('diagnostic',)], True, 9 SQLITE_INTERRUPT, 5. Sans interruption : somme 210. L’erreur non traitée reste OperationalError/9, sans résultat numérique inventé.",
      ),
    ],
    independentPractice:
        "Exécute et retrouve les quatre sorties. Dans une copie, retire le rappel et lis la somme de la CTE : attends 210. Dans une autre copie, garde arreter mais retire le traitement : conserve OperationalError/9. Explique pourquoi le SELECT final exige la désactivation du rappel et pourquoi une trace de valeurs réelles demanderait un choix de confidentialité.\n\nSortie : [('diagnostic',)], True, 9 SQLITE_INTERRUPT, 5. Sans interruption : somme 210. L’erreur non traitée reste OperationalError/9, sans résultat numérique inventé.",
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
    id: "sqlite-v5-wal-checkpoint",
    title: "Lire un checkpoint WAL et vérifier une mesure utile",
    body:
        "En WAL, COMMIT ajoute les modifications au journal ; un checkpoint les reporte vers le fichier principal. Il reste un seul écrivain à la fois. Un lecteur conserve son instantané et peut limiter la progression du checkpoint. PRAGMA journal_mode=WAL doit réellement renvoyer wal sur un fichier ; une base :memory: ne démontre pas ce mode. wal_checkpoint retourne un tuple de trois entiers : indicateur busy, nombre de pages du journal et nombre reporté. PASSIVE n’attend pas les lecteurs ; busy=0 ne prouve donc pas que toutes les pages ont été reportées. Dans notre fixture sans autre connexion, nous exigeons 0, un nombre non négatif et autant de pages reportées que présentes. Nous ne fixons pas leur nombre exact, dépendant du schéma et de l’environnement. TRUNCATE réussi et sans lecteur doit donner (0,0,0). Hors WAL, les compteurs peuvent valoir -1 : ce cas ne valide pas notre exercice WAL. Une mesure de lecture doit aussi vérifier sa réponse indépendante : pour 5000 textes row-00000 à row-04999 de neuf caractères, le compte attendu est 5000 et la somme des longueurs 45000. Cinq réponses identiques mais fausses ne suffisent pas. Le projet conserve cinq temps et leur médiane sans promettre un gain général.",
    example:
        "PRAGMA journal_mode=WAL;\nPRAGMA wal_autocheckpoint=0;\nCREATE TABLE mesures(id INTEGER PRIMARY KEY, texte TEXT NOT NULL);\nBEGIN;\nINSERT INTO mesures VALUES(1,'row-00000'),(2,'row-00001'),(3,'row-00002');\nCOMMIT;\nSELECT COUNT(*),SUM(length(texte)) FROM mesures;\nPRAGMA wal_checkpoint(PASSIVE);\nPRAGMA wal_checkpoint(TRUNCATE);\nSELECT COUNT(*),SUM(length(texte)) FROM mesures;",
    question: "Cinq réponses identiques valident-elles le contenu mesuré ?",
    chapter: "SQLite · Approfondir et diagnostiquer",
    codeLanguage: "SQLite",
    answers: [
      "Il faut aussi comparer chacune à un attendu calculé indépendamment.",
      "Oui, même si elles valent toutes (5000,1).",
      "Oui, la médiane corrige une réponse erronée.",
    ],
    correct: 0,
    explanation:
        "La stabilité est nécessaire ici mais elle ne démontre pas la justesse. Les attentes du fixture portent sur les valeurs.",
    task:
        "Ouvre un fichier neuf avec le pilote ou un client SQLite, puis exécute le bloc et contrôle chaque tuple. Dans le projet fourni, lance le scénario 5000 lignes depuis son README et retrouve 5000/45000 à chaque lecture. Propose trois diagnostics sur reçus : tuple busy=1, compteurs -1, ou bilan 5000/1 ; chacun doit refuser notre contrat. Le cas lecteur concurrent, la charge et le crash restent des expériences distinctes à préparer avec leurs preuves.",
    solution:
        "PRAGMA journal_mode=WAL;\nPRAGMA wal_autocheckpoint=0;\nCREATE TABLE mesures(id INTEGER PRIMARY KEY, texte TEXT NOT NULL);\nBEGIN;\nINSERT INTO mesures VALUES(1,'row-00000'),(2,'row-00001'),(3,'row-00002');\nCOMMIT;\nSELECT COUNT(*),SUM(length(texte)) FROM mesures;\nPRAGMA wal_checkpoint(PASSIVE);\nPRAGMA wal_checkpoint(TRUNCATE);\nSELECT COUNT(*),SUM(length(texte)) FROM mesures;",
    starter:
        "PRAGMA journal_mode=WAL;\nPRAGMA wal_autocheckpoint=0;\nCREATE TABLE mesures(id INTEGER PRIMARY KEY, texte TEXT NOT NULL);\nBEGIN;\nINSERT INTO mesures VALUES(1,'row-00000'),(2,'row-00001'),(3,'row-00002');\nCOMMIT;\nSELECT COUNT(*),SUM(length(texte)) FROM mesures;\nPRAGMA wal_checkpoint(PASSIVE);\nPRAGMA wal_checkpoint(TRUNCATE);\nSELECT COUNT(*),SUM(length(texte)) FROM mesures;",
    objectives: [
      "Lire un checkpoint WAL et vérifier une mesure utile",
      "Prédire et vérifier les cas normaux, frontières et refus nommés.",
    ],
    documentTopics: [
      "sqlite-manual-18ea9d503c29cbca15d7",
      "sqlite-manual-50b582cebb602f407ff5",
      "sqlite-manual-6e36d6f44b397bd8fae9",
      "sqlite-manual-f4c14f079c22c25f4f18-4",
    ],
    sections: [
      LessonSection(
        'Prérequis locaux',
        "Transactions et pilote Python ont été expliqués localement. Un chemin désigne ici un fichier de laboratoire neuf ; il doit rester distinct des données personnelles.",
      ),
      LessonSection(
        'Lire le programme',
        "Le petit exemple SQL annonce ses trois lignes et 27 caractères. Le projet agrandit explicitement le fixture à 5000 lignes et 45000 caractères ; il ne réutilise pas 27 comme attendu. Le contrôle de contenu reste distinct de la durée. Un checkpoint n’est ni une copie de sauvegarde ni un essai de récupération après crash.",
      ),
      LessonSection(
        'Erreur à diagnostiquer',
        "Interpréter seulement busy=0 comme un checkpoint complet, ou présenter une médiane locale comme une mesure de charge multi-processus.",
      ),
      LessonSection(
        'Attendus et limites',
        "Petit bloc : wal, 0, (3,27), PASSIVE=(0,N,N), TRUNCATE=(0,0,0), puis (3,27). Projet : cinq réponses (5000,45000), temps bruts en ms et médiane. Les trois reçus altérés sont rejetés. Aucun succès backup ni crash n’est déduit.",
      ),
    ],
    independentPractice:
        "Ouvre un fichier neuf avec le pilote ou un client SQLite, puis exécute le bloc et contrôle chaque tuple. Dans le projet fourni, lance le scénario 5000 lignes depuis son README et retrouve 5000/45000 à chaque lecture. Propose trois diagnostics sur reçus : tuple busy=1, compteurs -1, ou bilan 5000/1 ; chacun doit refuser notre contrat. Le cas lecteur concurrent, la charge et le crash restent des expériences distinctes à préparer avec leurs preuves.\n\nPetit bloc : wal, 0, (3,27), PASSIVE=(0,N,N), TRUNCATE=(0,0,0), puis (3,27). Projet : cinq réponses (5000,45000), temps bruts en ms et médiane. Les trois reçus altérés sont rejetés. Aucun succès backup ni crash n’est déduit.",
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
