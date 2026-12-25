part of '../catalog.dart';

const _pythonRecoveryLessons = <Lesson>[
  Lesson(
    id: 'python-recovery-utf8-bytes',
    title: 'Encoder du texte sans perdre les octets',
    chapter: '09 · Bibliothèque standard, fichiers et distribution',
    body:
        'Une str contient du texte Unicode ; bytes contient des octets. encoder transforme le texte selon une convention comme UTF-8 ; decode effectue la conversion inverse. Un fichier de sauvegarde a un format : choisir UTF-8 explicitement rend le contrat portable, et errors="strict" refuse une suite d’octets corrompue au lieu de la remplacer ou de la supprimer. Les chemins sont eux-mêmes des valeurs texte : Path accepte les noms Unicode. Avant d’analyser des octets comme JSON, vérifie le décodage, la taille et la structure attendus.',
    example:
        'texte = "Éva café"\noctets = texte.encode("utf-8", errors="strict")\nprint(octets.decode("utf-8", errors="strict"))',
    solution:
        'def lire_utf8(octets):\n    return octets.decode("utf-8", errors="strict")',
    starter: '# Construis lire_utf8(octets)',
    task:
        'Écris lire_utf8. Vérifie une chaîne ASCII, des accents et un emoji ; refuse un octet UTF-8 incomplet et un encodage ASCII impossible pour « é ».',
    independentPractice:
        'Lis un petit fichier de données dans un chemin qui contient des accents. Compare un texte UTF-8 valide à une copie tronquée au dernier octet ; conserve le diagnostic sans remplacer les données invalides.',
    question: 'Quelle opération transforme une chaîne str en octets UTF-8 ?',
    answers: ['str.encode("utf-8")', 'bytes.decode("utf-8")', 'Path.resolve()'],
    correct: 0,
    explanation:
        'encode produit les octets de la chaîne. decode fait le trajet inverse. L’encodage et le décodage doivent s’accorder ; le mode strict expose un fichier corrompu plutôt que d’en fabriquer silencieusement une autre valeur.',
    codeLanguage: 'Python',
    documentTopics: [
      'python-manual-2120d2056e8c4a9ce08f',
      'python-manual-fe77897ef3c3b07664ec',
      'python-manual-b2cc46a522eed893f5e8',
    ],
    objectives: [
      'Encoder et décoder UTF-8 explicitement',
      'Refuser un octet UTF-8 incomplet et un caractère non représentable en ASCII sans perte silencieuse.',
    ],
    requiresPractice: true,
    estimatedMinutes: 35,
    sections: [
      LessonSection(
        'Raisonner',
        'Une chaîne accentuée occupe plusieurs octets en UTF-8. Le point de code et la séquence d’octets ne sont pas interchangeables.',
      ),
      LessonSection(
        'Erreur fréquente',
        'Lire bytes avec str(octets) ne les décode pas : cela affiche une représentation comme b"...". Préfère decode avec le nom d’encodage connu.',
      ),
      LessonSection(
        'Cas attendus à vérifier',
        'lire_utf8(b"cafe") → "cafe"\nlire_utf8("Éva 🧪".encode("utf-8")) → "Éva 🧪"\nlire_utf8(b"\\xc3") → UnicodeDecodeError\n"é".encode("ascii") → UnicodeEncodeError',
      ),
    ],
  ),
  Lesson(
    id: 'python-recovery-json-untrusted',
    title: 'Traiter une sauvegarde JSON comme une entrée non fiable',
    chapter: '09 · Bibliothèque standard, fichiers et distribution',
    body:
        'json.loads transforme du JSON valide en dictionnaires, listes, textes, nombres, booléens et None. Un JSON analysable n’est pas encore une sauvegarde valable pour notre application : son schéma métier, sa version, les types exacts des nombres et les références restent à contrôler après l’analyse. La frontière syntaxique de cette leçon refuse un fichier UTF-8 mal formé, NaN/Infinity, les clés dupliquées et un document supérieur à la limite avant de le décoder. Le décodeur standard garde autrement seulement la dernière valeur d’une clé répétée. Ce format n’autorise ni exécution de code ni confiance dans le contenu reçu.',
    example:
        'import json\n\nobjet = json.loads("{\\"version\\": 2}")\nprint(type(objet["version"]) is int)',
    solution:
        "import json\n\nMAX_JSON_BYTES = 1024 * 1024\n\ndef unique_object(pairs: list[tuple[str, object]]) -> dict:\n    result = {}\n    for key, value in pairs:\n        if key in result:\n            raise ValueError(\"clé JSON dupliquée : \" + key)\n        result[key] = value\n    return result\n\ndef reject_constant(value: str):\n    raise ValueError(\"constante JSON interdite : \" + value)\n\ndef read_json_bytes(data: bytes) -> object:\n    if len(data) > MAX_JSON_BYTES:\n        raise ValueError(\"document JSON supérieur à 1 Mio\")\n    return json.loads(data.decode(\"utf-8\", errors=\"strict\"), object_pairs_hook=unique_object, parse_constant=reject_constant)\n",
    starter: '# Construis read_json_bytes(data)',
    task:
        'Construis read_json_bytes(data), un parseur JSON UTF-8 strict. Il refuse le document au-delà de 1 Mio avant décodage, les clés répétées, NaN et Infinity. Les valeurs analysées seront ensuite validées par le schéma métier du projet.',
    independentPractice:
        'Écris le contrat de restauration d’un fichier : taille maximale, UTF-8, forme JSON, version exacte, références uniques et quantités vérifiées. Fais échouer la restauration avant la première écriture si une ligne tardive est invalide.',
    question: 'À quoi sert object_pairs_hook pour ce parseur ?',
    answers: [
      'À détecter une clé répétée avant de construire le dictionnaire',
      'À convertir tous les nombres en chaînes',
      'À exécuter une fonction nommée dans le document',
    ],
    correct: 0,
    explanation:
        'object_pairs_hook reçoit les paires avant leur réduction en dictionnaire. Le parseur peut ainsi refuser une deuxième occurrence au lieu d’oublier la première. La validation des champs métier reste une étape séparée.',
    codeLanguage: 'Python',
    documentTopics: ['python-manual-d628a03c4a52b1a62332'],
    objectives: [
      'Analyser une entrée JSON UTF-8 sous une limite de taille explicite',
      'Refuser les clés JSON répétées, NaN/Infinity, l’UTF-8 invalide et une entrée surdimensionnée avant écriture.',
    ],
    requiresPractice: true,
    estimatedMinutes: 40,
    sections: [
      LessonSection(
        'Raisonner',
        'L’analyse syntaxique construit des valeurs Python ; le schéma métier impose ensuite des contraintes séparées. La validation complète d’un document précède le début de sa transaction d’écriture.',
      ),
      LessonSection(
        'Erreur fréquente',
        'Un fichier que json.loads accepte n’est pas automatiquement compatible avec la version actuelle ni sûr à importer. Ne supprime pas les champs inconnus ou les lignes invalides pour faire réussir l’import.',
      ),
      LessonSection(
        'Cas attendus à vérifier',
        'read_json_bytes(b"{}") → {}\nread_json_bytes("\\"Éva\\"".encode("utf-8")) → "Éva"\nread_json_bytes(b"{\\"a\\":1,\\"a\\":2}") → ValueError\nread_json_bytes(b"NaN") → ValueError\nread_json_bytes(b"Infinity") → ValueError\nread_json_bytes(b"{}" + b" " * (1024**2 - 2)) → {}\nread_json_bytes(b"{}" + b" " * (1024**2 - 1)) → ValueError\nread_json_bytes(b"\\xff") → UnicodeDecodeError',
      ),
      LessonSection(
        'Callbacks et annotations',
        'object_pairs_hook reçoit une fonction appelée avec la liste des couples clé/valeur ; elle peut détecter une clé déjà vue avant de fabriquer le dictionnaire. parse_constant reçoit une fonction de refus. Les annotations bytes, str et list décrivent les paramètres et le retour ; elles ne remplacent aucun contrôle à l’exécution.',
      ),
    ],
  ),
  Lesson(
    id: 'python-recovery-sqlite-integer-range',
    title: 'Respecter les entiers signés de SQLite',
    chapter: '09 · Bibliothèque standard, fichiers et distribution',
    body:
        'Les entiers Python peuvent grandir au-delà de la capacité d’un INTEGER SQLite. SQLite manipule un entier signé sur 64 bits : pour une quantité stockée en entier, le domaine non négatif va de zéro à 2**63-1. Le pilote ne convertit pas tout grand entier vers REAL ; une valeur trop grande échoue lors de la liaison SQL avec OverflowError. Vérifie le type exact, le signe et la borne avant toute requête. Cette règle doit être identique sur les commandes, le peuplement initial, les migrations et les restaurations. La transaction empêche un changement partiel, mais ne remplace ni la validation ni un message de refus compréhensible.',
    example:
        'MAX_SQLITE_INTEGER = 2**63 - 1\ndef quantite_sqlite(valeur):\n    if type(valeur) is not int or not 0 <= valeur <= MAX_SQLITE_INTEGER:\n        raise ValueError("quantité SQLite attendue")\n    return valeur',
    solution:
        'def quantite_sqlite(valeur):\n    if type(valeur) is not int or not 0 <= valeur <= 2**63 - 1:\n        raise ValueError("quantité SQLite attendue")\n    return valeur',
    starter: '# Construis quantite_sqlite(valeur)',
    task:
        'Contrôle la borne avant db.execute. Teste 0, 2**63-1, True, -1, un float et 2**63. Après un refus de commande, vérifie que stock et historique n’ont pas changé.',
    independentPractice:
        'Cherche chaque chemin d’entrée numérique d’une application SQLite : CLI, JSON, seed, migration et import. Applique la même fonction validatrice puis vérifie que le premier cas hors plage est refusé avant le commit.',
    question:
        'Quelle est la quantité entière maximale liée sans conversion spéciale à SQLite INTEGER ?',
    answers: ['2**63', '2**63 - 1', '2**64 - 1'],
    correct: 1,
    explanation:
        'SQLite expose des entiers signés sur 64 bits, donc leur borne maximale est 2**63-1. Python accepte des entiers bien plus grands et le pilote peut lever OverflowError : le contrat métier le traduit d’abord en ValueError.',
    codeLanguage: 'Python',
    documentTopics: ['sqlite-manual-70c6bae12328e95d8c48'],
    objectives: [
      'Valider les quantités dans le domaine entier de SQLite avant liaison SQL',
      'Refuser les formes booléennes, négatives, flottantes et plus grandes que 2**63-1 sans modifier la base.',
    ],
    requiresPractice: true,
    estimatedMinutes: 35,
    sections: [
      LessonSection(
        'Raisonner',
        'Le type SQLite INTEGER est un entier signé. Une conversion tardive dans la couche de liaison ne peut pas produire le message de validation attendu par l’interface.',
      ),
      LessonSection(
        'Erreur fréquente',
        'isinstance(True, int) vaut True. Utilise type(value) is int quand un booléen n’a aucun sens comme quantité.',
      ),
      LessonSection(
        'Cas attendus à vérifier',
        'quantite_sqlite(0) → 0\nquantite_sqlite(2**63-1) → 9223372036854775807\nquantite_sqlite(True) → ValueError\nquantite_sqlite(-1) → ValueError\nquantite_sqlite(1.5) → ValueError\nquantite_sqlite(2**63) → ValueError',
      ),
    ],
  ),
  Lesson(
    id: 'python-recovery-sqlite-migrate',
    title: 'Migrer une base connue dans une transaction',
    chapter: '09 · Bibliothèque standard, fichiers et distribution',
    body:
        'PRAGMA user_version est un entier réservé par SQLite à la version de schéma de l’application. SQLite ne l’interprète pas : le programme doit reconnaître explicitement les versions qu’il sait convertir. Une base sans tables applicatives est une initialisation ; une base historique exacte peut être migrée ; une version future, une table supplémentaire, un trigger non prévu ou un schéma qui ressemble seulement au bon contrat doivent être refusés. Vérifie le schéma et toutes les lignes avant les changements. Puis, dans une seule transaction, acquiers le verrou d’écriture, renommes les tables, copies les données, supprimes les anciennes tables et écris la nouvelle version. Une exception entraîne rollback des données, du DDL transactionnel et du numéro de version.',
    example:
        'with db:\n    db.execute("ALTER TABLE stock RENAME TO stock_v0")\n    db.execute("CREATE TABLE stock (reference TEXT PRIMARY KEY, quantity INTEGER NOT NULL)")\n    db.execute("INSERT INTO stock SELECT reference, quantity FROM stock_v0")\n    db.execute("DROP TABLE stock_v0")\n    db.execute("PRAGMA user_version=1")',
    solution:
        "import json\nimport sqlite3\n\nSCHEMA_VERSION = 1\nMAX_INTEGER = 2**63 - 1\nMAX_JSON_BYTES = 1024 * 1024\nSTOCK_SQL = \"CREATE TABLE stock (reference TEXT PRIMARY KEY NOT NULL, quantity INTEGER NOT NULL CHECK(typeof(quantity)='integer' AND quantity>=0))\"\nORDERS_SQL = \"CREATE TABLE orders (id TEXT PRIMARY KEY NOT NULL, payload TEXT NOT NULL)\"\nLEGACY_STOCK_SQL = \"CREATE TABLE stock (reference TEXT PRIMARY KEY, quantity INTEGER NOT NULL CHECK(quantity>=0))\"\nLEGACY_ORDERS_SQL = \"CREATE TABLE orders (id TEXT PRIMARY KEY, payload TEXT NOT NULL)\"\n\ndef text_key(value: object) -> str:\n    if not isinstance(value, str) or not value.strip() or \"\\x00\" in value:\n        raise ValueError(\"texte non vide sans NUL attendu\")\n    value.encode(\"utf-8\", errors=\"strict\")\n    return value\n\ndef integer(value: object, *, positive: bool = False) -> int:\n    if type(value) is not int or not (int(positive) <= value <= MAX_INTEGER):\n        raise ValueError(\"entier SQLite positif attendu\" if positive else \"entier SQLite non négatif attendu\")\n    return value\n\ndef unique_object(pairs: list[tuple[str, object]]) -> dict:\n    result = {}\n    for key, value in pairs:\n        if key in result:\n            raise ValueError(\"clé JSON dupliquée : \" + key)\n        result[key] = value\n    return result\n\ndef reject_constant(value: str):\n    raise ValueError(\"constante JSON interdite : \" + value)\n\ndef read_json_bytes(data: bytes) -> object:\n    if len(data) > MAX_JSON_BYTES:\n        raise ValueError(\"document JSON supérieur à 1 Mio\")\n    return json.loads(data.decode(\"utf-8\", errors=\"strict\"), object_pairs_hook=unique_object, parse_constant=reject_constant)\n\ndef decode_payload(payload: object) -> list[tuple[str, int]]:\n    if not isinstance(payload, str):\n        raise ValueError(\"historique sans texte JSON\")\n    raw = read_json_bytes(payload.encode(\"utf-8\"))\n    if not isinstance(raw, list) or not raw:\n        raise ValueError(\"historique de commande vide\")\n    converted = []\n    for line in raw:\n        if not isinstance(line, list) or len(line) != 2:\n            raise ValueError(\"historique de commande mal formé\")\n        reference = text_key(line[0])\n        if reference != reference.strip():\n            raise ValueError(\"référence historique non canonique\")\n        converted.append((reference, integer(line[1], positive=True)))\n    return converted\n\ndef check_schema(db: sqlite3.Connection, *, legacy: bool) -> None:\n    expected = {\"stock\": LEGACY_STOCK_SQL if legacy else STOCK_SQL,\n                \"orders\": LEGACY_ORDERS_SQL if legacy else ORDERS_SQL}\n    objects = list(db.execute(\"SELECT type,name,sql FROM sqlite_schema WHERE name NOT GLOB 'sqlite_*'\"))\n    normalized = lambda sql: \" \".join(sql.split()).lower()\n    if len(objects) != 2 or any(kind != \"table\" or name not in expected or normalized(sql) != normalized(expected[name]) for kind, name, sql in objects):\n        raise ValueError(\"schéma non reconnu ; migration refusée\")\n\ndef validate_stored_rows(db: sqlite3.Connection) -> None:\n    references = set()\n    for reference, quantity in db.execute(\"SELECT reference,quantity FROM stock\"):\n        if text_key(reference) != reference.strip():\n            raise ValueError(\"référence de stock non canonique\")\n        integer(quantity)\n        references.add(reference)\n    for order_id, payload in db.execute(\"SELECT id,payload FROM orders\"):\n        text_key(order_id)\n        if any(reference not in references for reference, _ in decode_payload(payload)):\n            raise ValueError(\"historique avec référence inconnue\")\n\ndef migrate(db: sqlite3.Connection) -> None:\n    version = db.execute(\"PRAGMA user_version\").fetchone()[0]\n    if version not in (0, SCHEMA_VERSION):\n        raise ValueError(\"version de base inconnue\")\n    objects = list(db.execute(\"SELECT name FROM sqlite_schema WHERE name NOT GLOB 'sqlite_*'\"))\n    with db:\n        if not objects and version == 0:\n            db.execute(STOCK_SQL)\n            db.execute(ORDERS_SQL)\n            db.execute(\"PRAGMA user_version=1\")\n            return\n        check_schema(db, legacy=version == 0)\n        if version == SCHEMA_VERSION:\n            validate_stored_rows(db)\n            return\n        # Acquérir le verrou d'écriture avant de valider/copier la base historique.\n        db.execute(\"UPDATE stock SET quantity=quantity WHERE 0\")\n        validate_stored_rows(db)\n        db.execute(\"ALTER TABLE stock RENAME TO stock_v0\")\n        db.execute(\"ALTER TABLE orders RENAME TO orders_v0\")\n        db.execute(STOCK_SQL)\n        db.execute(ORDERS_SQL)\n        db.execute(\"INSERT INTO stock SELECT reference,quantity FROM stock_v0\")\n        db.execute(\"INSERT INTO orders SELECT id,payload FROM orders_v0\")\n        db.execute(\"DROP TABLE stock_v0\")\n        db.execute(\"DROP TABLE orders_v0\")\n        db.execute(\"PRAGMA user_version=1\")\n",
    starter: '# La connexion db existe déjà',
    task:
        'Implémente migrate(db) pour les deux tables v0 stock/orders de forme exacte décrites dans la solution. Refuse un autre numéro, une table utilisateur supplémentaire, une colonne manquante et une quantité hors plage. Injecte une exception au milieu du DDL et compare schéma, données et user_version avant/après.',
    independentPractice:
        'Ajoute une migration v1 vers v2 avec un nouveau champ à valeur par défaut. Décris quels anciens fichiers elle accepte, comment elle récupère d’une interruption et pourquoi une sauvegarde cohérente peut être utile avant la mise à jour.',
    question: 'À quoi sert user_version ?',
    answers: [
      'SQLite convertit automatiquement toutes les tables selon ce nombre',
      'L’application peut y enregistrer la version de son schéma',
      'Il remplace la transaction',
    ],
    correct: 1,
    explanation:
        'SQLite stocke le numéro, mais ne sait pas comment migrer un schéma applicatif. Le code choisit et vérifie la transformation adaptée, dans une transaction atomique.',
    codeLanguage: 'Python',
    documentTopics: [
      'sqlite-manual-f4c14f079c22c25f4f18-4',
      'python-manual-f172e4abd6863b476f2d',
      'python-manual-243990178e68cfe85faa',
    ],
    objectives: [
      'Reconnaître le schéma exact avant migration',
      'Appliquer une migration transactionnelle de v0 vers v1 avec rollback en cas d’échec.',
    ],
    requiresPractice: true,
    estimatedMinutes: 50,
    sections: [
      LessonSection(
        'Raisonner',
        'Les migrations acceptent une liste explicite de versions et de formes de schéma. Une table utilisateur inattendue est une raison de refuser, pas un objet à ignorer.',
      ),
      LessonSection(
        'Erreur fréquente',
        'Le gestionnaire de contexte de Connection valide ou annule une transaction, mais ne ferme pas la connexion. Ferme-la séparément. Evite d’englober une opération de transaction imbriquée sans contrat.',
      ),
      LessonSection(
        'Cas attendus à vérifier',
        'v0 exact et valeurs valides → user_version=1, données conservées\nversion 99 → ValueError, schéma inchangé\nv0 ressemblant avec sqliteXnotes → ValueError, octets avant=octets après\nerreur injectée après renommage → user_version=0 et tables v0 présentes',
      ),
    ],
  ),
  Lesson(
    id: 'python-recovery-sqlite-backup',
    title: 'Sauvegarder SQLite sans copier un état incohérent',
    chapter: '09 · Bibliothèque standard, fichiers et distribution',
    body:
        'Copier à la main le fichier principal pendant que SQLite utilise un journal ou le mode WAL peut ne pas représenter un état cohérent de la base. Connection.backup copie une base active vers une autre connexion SQLite et prend en compte les changements validés pendant la copie. Ouvre la source en lecture seule si aucune écriture n’est nécessaire. La copie constitue un fichier de base distinct ; lance integrity_check puis ferme toutes les connexions. Pour éviter d’écraser une sauvegarde existante, écris d’abord dans un fichier temporaire voisin et publie-le seulement après vérification. Un contrôle d’intégrité ne prouve pas la durabilité face à toute panne matérielle ; une sauvegarde doit aussi être restaurée et testée.',
    example:
        'import sqlite3\nsource = sqlite3.connect("file:stock.sqlite?mode=ro", uri=True, autocommit=True)\ncopie = sqlite3.connect("copie.sqlite", autocommit=True)\ntry:\n    source.backup(copie, pages=16)\n    assert copie.execute("PRAGMA integrity_check").fetchone() == ("ok",)\nfinally:\n    copie.close()\n    source.close()',
    solution:
        "from contextlib import closing\nimport os\nfrom pathlib import Path\nimport sqlite3\nimport tempfile\nimport time\n\n\n\ndef publish_file(temporary: Path, destination: Path) -> None:\n    # Même répertoire/système de fichiers ; os.link échoue si la cible existe.\n    # Une erreur de droits ou de support de liens reste un refus explicite.\n    os.link(temporary, destination)\n\ndef backup_sqlite(source: Path, destination: Path, *, budget: float = 2.0) -> None:\n    started = time.monotonic()\n    def progress(_status, _remaining, _total):\n        if time.monotonic() - started > budget:\n            raise TimeoutError(\"sauvegarde SQLite : délai dépassé\")\n    temporary = None\n    try:\n        with tempfile.NamedTemporaryFile(dir=destination.parent, prefix=\".stock-\", suffix=\".sqlite\", delete=False) as stream:\n            temporary = Path(stream.name)\n        with closing(sqlite3.connect(source.resolve().as_uri() + \"?mode=ro\", uri=True, autocommit=True, timeout=0.15)) as src:\n            with closing(sqlite3.connect(temporary, autocommit=True, timeout=0.15)) as dst:\n                src.backup(dst, pages=16, progress=progress, sleep=0.01)\n                if dst.execute(\"PRAGMA integrity_check\").fetchone() != (\"ok\",):\n                    raise ValueError(\"sauvegarde SQLite intègre exigée\")\n        with temporary.open(\"r+b\") as stream:\n            os.fsync(stream.fileno())\n        publish_file(temporary, destination)\n    finally:\n        if temporary is not None:\n            temporary.unlink(missing_ok=True)\n",
    starter: '# La connexion db de la copie existe déjà',
    task:
        'Depuis une base en mode WAL, écris une sauvegarde avec backup. Valide-la, ferme les connexions et compare l’état restauré. Valide ensuite qu’une destination déjà présente est refusée sans changer ses octets.',
    independentPractice:
        'Simule une erreur durant la copie avec un budget local borné. Conserve la base source et une ancienne destination, retire le fichier temporaire incomplet et note les limites du test par rapport à une panne électrique.',
    question:
        'Pourquoi utiliser Connection.backup au lieu de copier stock.sqlite avec pathlib ?',
    answers: [
      'La méthode copie un état validé cohérent via SQLite, y compris les données validées en WAL',
      'Elle compresse automatiquement les lignes',
      'Elle ferme la base source',
    ],
    correct: 0,
    explanation:
        'La méthode de sauvegarde SQLite copie l’état de la base via l’API SQLite, y compris lorsque la base est consultée concurremment. Le programme reste responsable de contrôler la copie, fermer les connexions et publier le résultat avec prudence.',
    codeLanguage: 'Python',
    documentTopics: ['python-manual-4100012d7e38b2fd83f9'],
    objectives: [
      'Créer et vérifier une sauvegarde cohérente avec Connection.backup',
      'Refuser le remplacement de destination et nettoyer une sauvegarde temporaire inachevée.',
    ],
    requiresPractice: true,
    estimatedMinutes: 40,
    sections: [
      LessonSection(
        'Raisonner',
        'La sauvegarde en ligne copie les pages via SQLite. Le test en WAL compare l’instant validé inclus avec une transaction ultérieure non incluse.',
      ),
      LessonSection(
        'Erreur fréquente',
        'Le gestionnaire de contexte de connexion ne ferme pas la connexion. Il gère la transaction, tandis que fermeture et publication du fichier doivent être traitées séparément.',
      ),
      LessonSection(
        'Cas attendus à vérifier',
        'base avec WAL au commit A → copie contenant A\ncommit B après la copie → B absent de cette copie\nintegrity_check → "ok"\ndestination existante → refus et octets originaux inchangés',
      ),
    ],
  ),
  Lesson(
    id: 'python-recovery-stock-project',
    title: 'Livrer un CLI de stock qui sait redémarrer et restaurer',
    chapter: '10 · Projet intégrateur, tests et livraison',
    body:
        'Une application de stock locale doit pouvoir être créée, peuplée, interrogée et restaurée par des commandes reproductibles. Le projet fourni utilise uniquement Python >= 3.12 et la bibliothèque standard : pathlib, argparse, json, sqlite3 et unittest. L’initialisation refuse une base préexistante ; seed n’écrit que dans une base vide. Les commandes utilisent les paramètres SQL et valident les quantités avant liaison. Une nouvelle commande débite chaque ligne dans une transaction ; identifiant et contenu identiques restent idempotents après redémarrage, tandis qu’un contenu différent avec le même identifiant est refusé. L’export JSON versionné contient stock et lignes complètes des commandes. L’import contrôle la totalité avant l’écriture et refuse une base non vide. La sauvegarde SQLite utilise Connection.backup. Ce projet est un échantillon local déterministe, pas un déploiement multi-utilisateur ni une garantie contre les pannes électriques.',
    example:
        'python -B stock_lab.py stock.sqlite init\npython -B stock_lab.py stock.sqlite seed seed.json\npython -B stock_lab.py stock.sqlite order commande-1 order.json\npython -B stock_lab.py stock.sqlite export sauvegarde.json\npython -B stock_lab.py restaurée.sqlite init\npython -B stock_lab.py restaurée.sqlite restore sauvegarde.json\npython -B stock_lab.py stock.sqlite backup sauvegarde.sqlite',
    solution:
        "\"\"\"Stocks locaux : migration v0, commandes, export portable et sauvegarde SQLite.\n\nPython >= 3.12, bibliothèque standard. Une connexion est réservée à ce module :\nne pas lui transmettre une transaction métier extérieure déjà commencée.\n\"\"\"\nfrom __future__ import annotations\n\nimport argparse\nfrom contextlib import closing\nimport json\nimport os\nfrom pathlib import Path\nimport sqlite3\nimport sys\nimport tempfile\nimport time\n\nSCHEMA_VERSION = 1\nBACKUP_VERSION = 2  # Le snapshot diagnostic historique « version:1 » ne se restaure pas.\nMAX_INTEGER = 2**63 - 1\nMAX_JSON_BYTES = 1024 * 1024\nSTOCK_SQL = \"CREATE TABLE stock (reference TEXT PRIMARY KEY NOT NULL, quantity INTEGER NOT NULL CHECK(typeof(quantity)='integer' AND quantity>=0))\"\nORDERS_SQL = \"CREATE TABLE orders (id TEXT PRIMARY KEY NOT NULL, payload TEXT NOT NULL)\"\nLEGACY_STOCK_SQL = \"CREATE TABLE stock (reference TEXT PRIMARY KEY, quantity INTEGER NOT NULL CHECK(quantity>=0))\"\nLEGACY_ORDERS_SQL = \"CREATE TABLE orders (id TEXT PRIMARY KEY, payload TEXT NOT NULL)\"\n\n\ndef text_key(value: object) -> str:\n    if not isinstance(value, str) or not value.strip() or \"\\x00\" in value:\n        raise ValueError(\"texte non vide sans NUL attendu\")\n    value.encode(\"utf-8\", errors=\"strict\")\n    return value\n\n\ndef integer(value: object, *, positive: bool = False) -> int:\n    if type(value) is not int or not (int(positive) <= value <= MAX_INTEGER):\n        raise ValueError(\"entier SQLite positif attendu\" if positive else \"entier SQLite non négatif attendu\")\n    return value\n\n\ndef fields(value: object, names: set[str]) -> dict:\n    if not isinstance(value, dict) or set(value) != names:\n        raise ValueError(\"champs attendus : \" + \", \".join(sorted(names)))\n    return value\n\n\ndef unique_object(pairs: list[tuple[str, object]]) -> dict:\n    result = {}\n    for key, value in pairs:\n        if key in result:\n            raise ValueError(\"clé JSON dupliquée : \" + key)\n        result[key] = value\n    return result\n\n\ndef reject_constant(value: str):\n    raise ValueError(\"constante JSON interdite : \" + value)\n\n\ndef read_json_bytes(data: bytes) -> object:\n    if len(data) > MAX_JSON_BYTES:\n        raise ValueError(\"document JSON supérieur à 1 Mio\")\n    return json.loads(data.decode(\"utf-8\", errors=\"strict\"), object_pairs_hook=unique_object, parse_constant=reject_constant)\n\n\ndef read_json(path: Path) -> object:\n    with path.open(\"rb\") as stream:\n        return read_json_bytes(stream.read(MAX_JSON_BYTES + 1))\n\n\ndef json_text(value: object) -> str:\n    return json.dumps(value, ensure_ascii=False, allow_nan=False, separators=(\",\", \":\"))\n\n\ndef validate_lines(lines: object) -> list[tuple[str, int]]:\n    if not isinstance(lines, list) or not lines:\n        raise ValueError(\"commande non vide attendue\")\n    result = []\n    for raw in lines:\n        line = fields(raw, {\"reference\", \"quantity\"})\n        result.append((text_key(line[\"reference\"]).strip(), integer(line[\"quantity\"], positive=True)))\n    return result\n\n\ndef decode_payload(payload: object) -> list[tuple[str, int]]:\n    if not isinstance(payload, str):\n        raise ValueError(\"historique sans texte JSON\")\n    raw = read_json_bytes(payload.encode(\"utf-8\"))\n    if not isinstance(raw, list) or not raw:\n        raise ValueError(\"historique de commande vide\")\n    converted = []\n    for line in raw:\n        if not isinstance(line, list) or len(line) != 2:\n            raise ValueError(\"historique de commande mal formé\")\n        reference = text_key(line[0])\n        if reference != reference.strip():\n            raise ValueError(\"référence historique non canonique\")\n        converted.append((reference, integer(line[1], positive=True)))\n    return converted\n\n\ndef check_schema(db: sqlite3.Connection, *, legacy: bool) -> None:\n    expected = {\"stock\": LEGACY_STOCK_SQL if legacy else STOCK_SQL,\n                \"orders\": LEGACY_ORDERS_SQL if legacy else ORDERS_SQL}\n    objects = list(db.execute(\"SELECT type,name,sql FROM sqlite_schema WHERE name NOT GLOB 'sqlite_*'\"))\n    normalized = lambda sql: \" \".join(sql.split()).lower()\n    if len(objects) != 2 or any(kind != \"table\" or name not in expected or normalized(sql) != normalized(expected[name]) for kind, name, sql in objects):\n        raise ValueError(\"schéma non reconnu ; migration refusée\")\n\n\ndef validate_stored_rows(db: sqlite3.Connection) -> None:\n    references = set()\n    for reference, quantity in db.execute(\"SELECT reference,quantity FROM stock\"):\n        if text_key(reference) != reference.strip():\n            raise ValueError(\"référence de stock non canonique\")\n        integer(quantity)\n        references.add(reference)\n    for order_id, payload in db.execute(\"SELECT id,payload FROM orders\"):\n        text_key(order_id)\n        if any(reference not in references for reference, _ in decode_payload(payload)):\n            raise ValueError(\"historique avec référence inconnue\")\n\n\ndef migrate(db: sqlite3.Connection) -> None:\n    version = db.execute(\"PRAGMA user_version\").fetchone()[0]\n    if version not in (0, SCHEMA_VERSION):\n        raise ValueError(\"version de base inconnue\")\n    objects = list(db.execute(\"SELECT name FROM sqlite_schema WHERE name NOT GLOB 'sqlite_*'\"))\n    with db:\n        if not objects and version == 0:\n            db.execute(STOCK_SQL)\n            db.execute(ORDERS_SQL)\n            db.execute(\"PRAGMA user_version=1\")\n            return\n        check_schema(db, legacy=version == 0)\n        if version == SCHEMA_VERSION:\n            validate_stored_rows(db)\n            return\n        # Acquérir le verrou d'écriture avant de valider/copier la base historique.\n        db.execute(\"UPDATE stock SET quantity=quantity WHERE 0\")\n        validate_stored_rows(db)\n        db.execute(\"ALTER TABLE stock RENAME TO stock_v0\")\n        db.execute(\"ALTER TABLE orders RENAME TO orders_v0\")\n        db.execute(STOCK_SQL)\n        db.execute(ORDERS_SQL)\n        db.execute(\"INSERT INTO stock SELECT reference,quantity FROM stock_v0\")\n        db.execute(\"INSERT INTO orders SELECT id,payload FROM orders_v0\")\n        db.execute(\"DROP TABLE stock_v0\")\n        db.execute(\"DROP TABLE orders_v0\")\n        db.execute(\"PRAGMA user_version=1\")\n\n\ndef open_store(path: Path, *, create: bool = False) -> sqlite3.Connection:\n    path = path.resolve()\n    created = False\n    db = None\n    try:\n        if create:\n            with path.open(\"xb\"):\n                pass\n            created = True\n        db = sqlite3.connect(path.as_uri() + \"?mode=rw\", uri=True, autocommit=False, timeout=0.15)\n        migrate(db)\n        return db\n    except BaseException:\n        if db is not None:\n            db.close()\n        if created:\n            path.unlink(missing_ok=True)\n        raise\n\n\ndef snapshot(db: sqlite3.Connection) -> dict:\n    return {\"schemaVersion\": db.execute(\"PRAGMA user_version\").fetchone()[0],\n            \"stock\": dict(db.execute(\"SELECT reference,quantity FROM stock ORDER BY reference\")),\n            \"orderIds\": [row[0] for row in db.execute(\"SELECT id FROM orders ORDER BY id\")]}\n\n\ndef lock_empty(db: sqlite3.Connection) -> None:\n    db.execute(\"UPDATE stock SET quantity=quantity WHERE 0\")\n    if db.execute(\"SELECT EXISTS(SELECT 1 FROM stock) OR EXISTS(SELECT 1 FROM orders)\").fetchone()[0]:\n        raise ValueError(\"base vide exigée ; aucune donnée remplacée\")\n\n\ndef validate_stock(raw: object) -> list[tuple[str, int]]:\n    if not isinstance(raw, list):\n        raise ValueError(\"liste de stocks attendue\")\n    result, seen = [], set()\n    for item in raw:\n        item = fields(item, {\"reference\", \"quantity\"})\n        reference = text_key(item[\"reference\"])\n        if reference != reference.strip() or reference in seen:\n            raise ValueError(\"référence non canonique ou dupliquée\")\n        seen.add(reference)\n        result.append((reference, integer(item[\"quantity\"])))\n    return result\n\n\ndef seed(db: sqlite3.Connection, raw: object) -> None:\n    rows = validate_stock(raw)\n    if not rows:\n        raise ValueError(\"peuplement initial non vide attendu\")\n    with db:\n        lock_empty(db)\n        db.executemany(\"INSERT INTO stock VALUES (?,?)\", rows)\n\n\ndef order(db: sqlite3.Connection, order_id: str, raw: object) -> bool:\n    order_id = text_key(order_id)\n    lines = validate_lines(raw)\n    with db:\n        db.execute(\"UPDATE stock SET quantity=quantity WHERE 0\")\n        previous = db.execute(\"SELECT payload FROM orders WHERE id=?\", (order_id,)).fetchone()\n        if previous is not None:\n            if decode_payload(previous[0]) != lines:\n                raise ValueError(\"identifiant de commande réutilisé avec un autre contenu\")\n            return False\n        db.execute(\"INSERT INTO orders VALUES (?,?)\", (order_id, json_text(lines)))\n        for reference, quantity in lines:\n            changed = db.execute(\"UPDATE stock SET quantity=quantity-? WHERE reference=? AND quantity>=?\", (quantity, reference, quantity))\n            if changed.rowcount != 1:\n                raise ValueError(\"stock insuffisant ou référence inconnue\")\n    return True\n\n\ndef export_document(db: sqlite3.Connection) -> dict:\n    # autocommit=False garde une vue cohérente pour les deux SELECT.\n    return {\"format\": \"coddy-stock\", \"version\": BACKUP_VERSION, \"schemaVersion\": SCHEMA_VERSION,\n            \"stock\": [{\"reference\": ref, \"quantity\": qty} for ref, qty in db.execute(\"SELECT reference,quantity FROM stock ORDER BY reference\")],\n            \"orders\": [{\"id\": oid, \"lines\": [{\"reference\": ref, \"quantity\": qty} for ref, qty in decode_payload(payload)]}\n                       for oid, payload in db.execute(\"SELECT id,payload FROM orders ORDER BY id\")]}\n\n\ndef validate_document(raw: object) -> tuple[list[tuple[str, int]], list[tuple[str, str]]]:\n    doc = fields(raw, {\"format\", \"version\", \"schemaVersion\", \"stock\", \"orders\"})\n    if doc[\"format\"] != \"coddy-stock\" or type(doc[\"version\"]) is not int or doc[\"version\"] != BACKUP_VERSION or type(doc[\"schemaVersion\"]) is not int or doc[\"schemaVersion\"] != SCHEMA_VERSION:\n        raise ValueError(\"format ou version de sauvegarde inconnue\")\n    stock = validate_stock(doc[\"stock\"])\n    if not isinstance(doc[\"orders\"], list):\n        raise ValueError(\"liste de commandes attendue\")\n    references, seen, orders = {r for r, _ in stock}, set(), []\n    for raw_order in doc[\"orders\"]:\n        entry = fields(raw_order, {\"id\", \"lines\"})\n        oid = text_key(entry[\"id\"])\n        lines = validate_lines(entry[\"lines\"])\n        if oid in seen or any(reference not in references for reference, _ in lines):\n            raise ValueError(\"commande dupliquée ou référence inconnue\")\n        seen.add(oid)\n        orders.append((oid, json_text(lines)))\n    return stock, orders\n\n\ndef restore(db: sqlite3.Connection, raw: object) -> None:\n    stock, orders = validate_document(raw)  # Tout valider avant la première écriture.\n    with db:\n        lock_empty(db)\n        db.executemany(\"INSERT INTO stock VALUES (?,?)\", stock)\n        db.executemany(\"INSERT INTO orders VALUES (?,?)\", orders)\n\n\ndef publish_file(temporary: Path, destination: Path) -> None:\n    # Même répertoire/système de fichiers ; os.link échoue si la cible existe.\n    # Une erreur de droits ou de support de liens reste un refus explicite.\n    os.link(temporary, destination)\n\n\ndef export_json(db: sqlite3.Connection, destination: Path) -> None:\n    data = (json.dumps(export_document(db), ensure_ascii=False, allow_nan=False, sort_keys=True, indent=2) + \"\\n\").encode(\"utf-8\")\n    if len(data) > MAX_JSON_BYTES:\n        raise ValueError(\"export supérieur au contrat de 1 Mio ; utiliser backup SQLite\")\n    temporary = None\n    try:\n        with tempfile.NamedTemporaryFile(dir=destination.parent, prefix=\".stock-\", suffix=\".tmp\", delete=False) as stream:\n            temporary = Path(stream.name)\n            stream.write(data)\n            stream.flush()\n            os.fsync(stream.fileno())\n        publish_file(temporary, destination)\n    finally:\n        if temporary is not None:\n            temporary.unlink(missing_ok=True)\n\n\ndef backup_sqlite(source: Path, destination: Path, *, budget: float = 2.0) -> None:\n    started = time.monotonic()\n    def progress(_status, _remaining, _total):\n        if time.monotonic() - started > budget:\n            raise TimeoutError(\"sauvegarde SQLite : délai dépassé\")\n    temporary = None\n    try:\n        with tempfile.NamedTemporaryFile(dir=destination.parent, prefix=\".stock-\", suffix=\".sqlite\", delete=False) as stream:\n            temporary = Path(stream.name)\n        with closing(sqlite3.connect(source.resolve().as_uri() + \"?mode=ro\", uri=True, autocommit=True, timeout=0.15)) as src:\n            with closing(sqlite3.connect(temporary, autocommit=True, timeout=0.15)) as dst:\n                src.backup(dst, pages=16, progress=progress, sleep=0.01)\n                if dst.execute(\"PRAGMA integrity_check\").fetchone() != (\"ok\",):\n                    raise ValueError(\"sauvegarde SQLite intègre exigée\")\n        with temporary.open(\"r+b\") as stream:\n            os.fsync(stream.fileno())\n        publish_file(temporary, destination)\n    finally:\n        if temporary is not None:\n            temporary.unlink(missing_ok=True)\n\n\ndef main(arguments: list[str] | None = None) -> int:\n    parser = argparse.ArgumentParser(description=__doc__)\n    parser.add_argument(\"database\", type=Path)\n    commands = parser.add_subparsers(dest=\"action\", required=True)\n    for action in (\"init\", \"migrate\", \"status\"):\n        commands.add_parser(action)\n    for action in (\"seed\", \"restore\"):\n        commands.add_parser(action).add_argument(\"source\", type=Path)\n    command = commands.add_parser(\"order\")\n    command.add_argument(\"order_id\")\n    command.add_argument(\"source\", type=Path)\n    for action in (\"export\", \"backup\"):\n        commands.add_parser(action).add_argument(\"destination\", type=Path)\n    args = parser.parse_args(arguments)\n    try:\n        # Lire/valider le fichier avant même d'ouvrir/migrer la destination.\n        raw = read_json(args.source) if args.action in (\"seed\", \"order\", \"restore\") else None\n        if args.action == \"seed\":\n            validate_stock(raw)\n        elif args.action == \"order\":\n            text_key(args.order_id)\n            validate_lines(raw)\n        elif args.action == \"restore\":\n            validate_document(raw)\n        with closing(open_store(args.database, create=args.action == \"init\")) as db:\n            applied = None\n            if args.action == \"seed\":\n                seed(db, raw)\n            elif args.action == \"order\":\n                applied = order(db, args.order_id, raw)\n            elif args.action == \"restore\":\n                restore(db, raw)\n            elif args.action == \"export\":\n                export_json(db, args.destination)\n            elif args.action == \"backup\":\n                backup_sqlite(args.database, args.destination)\n            result = {\"action\": args.action, \"state\": snapshot(db)}\n            if applied is not None:\n                result[\"applied\"] = applied\n            print(json.dumps(result, ensure_ascii=True, sort_keys=True))\n        return 0\n    except (ValueError, OSError, sqlite3.Error, RecursionError) as error:\n        print(\"Refus : \" + str(error), file=sys.stderr)\n        return 2\n\n\nif __name__ == \"__main__\":\n    raise SystemExit(main())\n",
    starter: 'Voir project/README.md, stock_lab.py, seed.json et order.json.',
    task:
        'Exécute toutes les commandes depuis un dossier temporaire dont le chemin contient des accents. Ajoute deux commandes, redémarre le processus, rejoue une commande identique, tente un conflit, exporte/restaure et compare l’état. Refuse quantité 2**63, fichier UTF-8 invalide et import sur destination non vide.',
    independentPractice:
        'Étends le format vers une version 3 avec un nouveau champ. Définis précisément les versions lisibles, la migration, le refus d’un champ inconnu et le test de restauration. N’enlève pas les contrôles de version 2.',
    question:
        'Qu’est-ce qu’un export fidèle doit garder pour rejouer l’idempotence ?',
    answers: [
      'Seulement les identifiants de commande',
      'Les identifiants et les lignes de chaque commande',
      'Le nombre de lignes dans chaque table',
    ],
    correct: 1,
    explanation:
        'L’identifiant n’est comparable à une nouvelle commande que si l’ancien contenu est également conservé. Un export diagnostic avec IDs seuls ne fournit pas l’état nécessaire à la règle de conflit.',
    codeLanguage: 'Python',
    documentTopics: [
      'python-manual-77c61403bbcda0fa48d3',
      'python-manual-db27fcb41b7a6f08d824',
      'python-manual-9cdee474206d97475c1e',
      'python-manual-ebf28b34498dbef35315',
      'python-manual-f172e4abd6863b476f2d',
      'python-manual-243990178e68cfe85faa',
      'python-manual-4100012d7e38b2fd83f9',
      'sqlite-manual-f4c14f079c22c25f4f18-4',
      'sqlite-manual-70c6bae12328e95d8c48',
    ],
    objectives: [
      'Expliquer l’environnement local et lancer les commandes disponibles',
      'Initialiser, migrer et peupler sans remplacer des données inconnues',
      'Valider et appliquer les commandes atomiquement et de manière idempotente',
      'Exporter puis restaurer stock, historique complet et versions',
      'Exécuter des essais normaux, limites, refus, rollback, WAL et reprises après redémarrage.',
    ],
    requiresPractice: true,
    estimatedMinutes: 90,
    sections: [
      LessonSection(
        'Livrables exacts',
        'project/README.md décrit les conditions d’exécution et les commandes. project/test_recovery.py est un jeu de tests autonome. Exécute-le depuis son dossier : python -B test_recovery.py. Aucun serveur, service distant, package téléchargé ou appareil n’est nécessaire.',
      ),
      LessonSection(
        'Raisonner',
        'Les validations ont lieu avant l’écriture et les mutations sont groupées dans une transaction. Les commandes par subprocess testent le parcours CLI et les redémarrages réels, pas seulement des appels directs aux fonctions.',
      ),
      LessonSection(
        'Erreur fréquente',
        'Ne traite pas le snapshot historique qui ne conserve que les IDs comme un format de restauration ; il omet les payloads utilisés pour détecter le conflit et rendre les commandes rejouables.',
      ),
      LessonSection(
        'Cas attendus à vérifier',
        'Tests ciblés : init/seed/order/export/restore/replay/backup → codes0 ; même ID, autre payload → code2 sans mutation ; quantité SQLite max → acceptée si stock suffisant, max+1 → code2 sans traceback ; migration v0 exacte → version1 ; version future ou table supplémentaire → code2 et fichier inchangé ; sauvegarde WAL → intégrité ok et frontière temporelle attendue.',
      ),
      LessonSection(
        'Limites du résultat',
        'Les tests vérifient des transactions locales et une injection d’exception ; ils ne simulent ni panne électrique, ni corruption matérielle, ni système de fichiers distant, ni la concurrence multi-processus générale. Le projet reste autonome hors application : son intégration dans la progression et sa revue pédagogique sont à décider indépendamment.',
      ),
    ],
  ),
];
