part of '../catalog.dart';

const _gamesAccelerationLessons = <String, List<Lesson>>{
  "unity": [
    Lesson.quiz(
      "unity-acceleration-restore-inventory",
      "Restaurer un inventaire sans partager son tableau",
      "Reprends les valeurs/fonctions C#, la règle de score, les listes et les composants du laboratoire local. Une classe possède des instances; private réserve le stockage à sa classe. List<string> contient des identifiants textuels, foreach parcourt les entrées et Contains recherche un doublon. Un tableau string[] est une référence mutable : le conserver directement partagerait ses modifications avec l’appelant. Ici Instantane crée un nouveau tableau avec ToArray; Restaurer parcourt d’abord toutes les valeurs dans une liste candidate, refuse null, inconnu et doublon, puis remplace son stockage après succès seulement. L’inventaire vide est valide. Cette frontière métier reste distincte d’un asset ScriptableObject partagé et d’un fichier de sauvegarde.",
      "using System.Collections.Generic;\n\nnamespace Coddy.Inventory\n{\n    // Stable identifiers are domain data, independent of Unity object references.\n    public sealed class Inventaire\n    {\n        private List<string> objets = new List<string>();\n\n        private static bool Connu(string id)\n        {\n            return id == \"ambre\" || id == \"jade\" || id == \"saphir\";\n        }\n\n        public int Nombre { get { return objets.Count; } }\n\n        public bool Collecter(string id)\n        {\n            if (!Connu(id) || objets.Contains(id)) return false;\n            objets.Add(id);\n            return true;\n        }\n\n        public string[] Instantane()\n        {\n            return objets.ToArray();\n        }\n\n        public bool Restaurer(string[] source)\n        {\n            if (source == null || source.Length > 3) return false;\n            var candidat = new List<string>();\n            foreach (string id in source)\n            {\n                if (!Connu(id) || candidat.Contains(id)) return false;\n                candidat.Add(id);\n            }\n            objets = candidat;\n            return true;\n        }\n    }\n}\n",
      "Une entrée contient jade puis jade. Que doit conserver Restaurer ?",
      [
        "L’ancien inventaire intact",
        "Le premier jade seulement",
        "Le tableau entrant partagé",
      ],
      0,
      "La seconde entrée invalide le candidat entier. La publication se fait seulement après la boucle; l’ancien inventaire reste donc intact.",
      starter: "",
      solution:
          "using System.Collections.Generic;\n\nnamespace Coddy.Inventory\n{\n    // Stable identifiers are domain data, independent of Unity object references.\n    public sealed class Inventaire\n    {\n        private List<string> objets = new List<string>();\n\n        private static bool Connu(string id)\n        {\n            return id == \"ambre\" || id == \"jade\" || id == \"saphir\";\n        }\n\n        public int Nombre { get { return objets.Count; } }\n\n        public bool Collecter(string id)\n        {\n            if (!Connu(id) || objets.Contains(id)) return false;\n            objets.Add(id);\n            return true;\n        }\n\n        public string[] Instantane()\n        {\n            return objets.ToArray();\n        }\n\n        public bool Restaurer(string[] source)\n        {\n            if (source == null || source.Length > 3) return false;\n            var candidat = new List<string>();\n            foreach (string id in source)\n            {\n                if (!Connu(id) || candidat.Contains(id)) return false;\n                candidat.Add(id);\n            }\n            objets = candidat;\n            return true;\n        }\n    }\n}\n",
      task:
          "Importe Assets/Inventaire dans la copie de laboratoire Unity 6000.3 prévue. Prédis les deux tests Edit Mode, puis teste Play Mode et deux propriétaires. Modifie ensuite un tableau renvoyé pour prouver que l’inventaire ne change pas.",
      chapter: "11 · Projets et contrats vérifiables",
      objectives: [
        "Préparer une restauration indépendante puis publier une seule fois",
      ],
      independentPractice:
          "Sans modèle, ajoute une limite distincte de quantité par identifiant; vérifie zéro, borne et borne+1 sans mutation partielle. Conserve les tests Unity et explique les garanties qui manquent encore pour JSON et remplacement sur disque.",
      estimatedMinutes: 35,
      typeChecks: "",
      requiresPractice: true,
      codeLanguage: "C#",
      documentTopics: [
        "csharp-manual-67e540624a90180453db",
        "csharp-manual-4792fa1b50a7ed041582",
        "https://docs.unity.com/en-us/engine/6000.3/script-reference/unityengine/scriptableobject",
      ],
      supplementaryPractice: false,
      sections: [
        LessonSection(
          "Préparer et exécuter",
          "Projet complet et procédure : projects/unity/v1/README.md. Attendu après exécution réelle : 2 tests Edit Mode et 1 test Play Mode réussis, puis bouton ambre 0→1→1 et repartir à vide 0. L’éditeur est absent ici; aucun résultat Unity n’est affirmé.",
        ),
        LessonSection(
          "Erreur à diagnostiquer",
          "Affecter objets au tableau reçu supprimerait la séparation de propriété. Muter la liste actuelle pendant le parcours laisserait un état partiel au premier doublon. Une réussite .NET sur un autre SDK ne prouve pas les assemblies Unity.",
        ),
        LessonSection(
          "Ce qui sera vérifié",
          "Le quiz vérifie cette lecture de contrat. Le carnet conserve code, prédiction, commande, version, sorties et erreurs. Aucun succès moteur ni correction automatique du projet de l’apprenant ne résulte du quiz.",
        ),
      ],
    ),
  ],
  "godot": [
    Lesson.quiz(
      "godot-acceleration-bounded-save-reader",
      "Borner les octets avant de décoder une sauvegarde",
      "Après les dictionnaires, JSON et la restauration candidate enseignés dans ce cours, préparons la lecture physique. Un fichier fournit des octets; UTF-8 les transforme en texte, puis JSON en données. get_length observe une taille mais le fichier peut grossir ensuite. get_buffer(limite+1) borne la lecture réelle : un octet sentinelle permet de distinguer une taille exactement autorisée d’un dépassement. Ferme le FileAccess avant de décoder, accepte seulement OK ou fin de fichier, refuse les octets trop longs puis exige le retour exact texte→UTF-8. Le contrat de ce projet refuse explicitement le BOM. Ces refus ne changent pas la scène actuelle; la validation métier du candidat vient ensuite. Cette méthode ne promet pas un snapshot atomique si un autre processus modifie le fichier.",
      "extends RefCounted\n\nconst Regles = preload(\"res://regles.gd\")\nconst LIMITE_OCTETS = 65536\nconst CHEMIN = \"user://clairiere.json\"\n\nstatic func decoder(texte: String) -> Dictionary:\n    var json := JSON.new()\n    if json.parse(texte) != OK or not json.data is Dictionary:\n        return {\"ok\": false, \"message\": \"JSON refusé\"}\n    var donnees: Dictionary = json.data\n    var version = donnees.get(\"version\")\n    if not (version is int or version is float) or (version != 1 and version != 2):\n        return {\"ok\": false, \"message\": \"Version inconnue\"}\n    # V1 already stored stable key identifiers; V2 adds an explicit level.\n    var niveau = \"clairiere\" if version == 1 else donnees.get(\"niveau\")\n    if not niveau is String or niveau != \"clairiere\":\n        return {\"ok\": false, \"message\": \"Niveau inconnu\"}\n    var lignes = donnees.get(\"ramasses\")\n    if not lignes is Array or lignes.size() > 3:\n        return {\"ok\": false, \"message\": \"Collection refusée\"}\n    var identifiants: Array[String] = []\n    for ligne in lignes:\n        if not ligne is String:\n            return {\"ok\": false, \"message\": \"Identifiant non textuel\"}\n        identifiants.append(ligne)\n    var regles = Regles.new()\n    if not regles.restaurer(identifiants):\n        return {\"ok\": false, \"message\": \"Doublon ou objet inconnu\"}\n    return {\"ok\": true, \"version\": 2, \"niveau\": \"clairiere\", \"ramasses\": regles.instantane()}\n\nstatic func lire(chemin: String) -> Dictionary:\n    if not FileAccess.file_exists(chemin):\n        return {\"ok\": false, \"message\": \"Fichier absent\"}\n    var fichier := FileAccess.open(chemin, FileAccess.READ)\n    if fichier == null:\n        return {\"ok\": false, \"message\": \"Ouverture refusée : \" + str(FileAccess.get_open_error())}\n    if fichier.get_length() > LIMITE_OCTETS:\n        fichier.close()\n        return {\"ok\": false, \"message\": \"Fichier trop grand\"}\n    # Re-check the actual bytes too: the file can grow after get_length().\n    # This allocation is always capped at the domain bound plus one sentinel.\n    var octets := fichier.get_buffer(LIMITE_OCTETS + 1)\n    var erreur := fichier.get_error()\n    fichier.close()\n    if erreur != OK and erreur != ERR_FILE_EOF:\n        return {\"ok\": false, \"message\": \"Lecture refusée : \" + str(erreur)}\n    if octets.size() > LIMITE_OCTETS:\n        return {\"ok\": false, \"message\": \"Fichier trop grand\"}\n    var texte := octets.get_string_from_utf8()\n    # Exact round-trip is this project's explicit no-BOM/valid UTF-8 policy.\n    if texte.to_utf8_buffer() != octets or (octets.size() >= 3 and octets[0] == 239 and octets[1] == 187 and octets[2] == 191):\n        return {\"ok\": false, \"message\": \"Encodage UTF-8 refusé\"}\n    return decoder(texte)\n\nstatic func recuperer(chemin: String = CHEMIN) -> Dictionary:\n    var principal := lire(chemin)\n    if principal[\"ok\"]:\n        principal[\"origine\"] = \"principal\"\n        return principal\n    var secours := lire(chemin + \".bak\")\n    if secours[\"ok\"]:\n        secours[\"origine\"] = \"secours\"\n        secours[\"avertissement\"] = principal[\"message\"]\n        return secours\n    return {\"ok\": false, \"message\": \"Aucune sauvegarde valide : \" + principal[\"message\"]}\n\nstatic func ecrire_ferme(chemin: String, texte: String) -> Error:\n    var fichier := FileAccess.open(chemin, FileAccess.WRITE)\n    if fichier == null:\n        return FileAccess.get_open_error()\n    fichier.store_string(texte)\n    fichier.flush()\n    var erreur := fichier.get_error()\n    fichier.close()\n    return erreur\n\nstatic func enregistrer(identifiants: Array[String], chemin: String = CHEMIN, interruption: String = \"\") -> Dictionary:\n    var texte := JSON.stringify({\"version\": 2, \"niveau\": \"clairiere\", \"ramasses\": identifiants})\n    if not decoder(texte)[\"ok\"]:\n        return {\"ok\": false, \"message\": \"État mémoire refusé\"}\n    var temporaire := chemin + \".tmp\"\n    var secours_temp := chemin + \".bak.tmp\"\n    if FileAccess.file_exists(temporaire) or FileAccess.file_exists(secours_temp):\n        return {\"ok\": false, \"message\": \"Temporaires d’une interruption : diagnostic requis\"}\n    var existe := FileAccess.file_exists(chemin)\n    if existe and not lire(chemin)[\"ok\"]:\n        return {\"ok\": false, \"message\": \"Principal invalide conservé ; écriture refusée\"}\n    var erreur := ecrire_ferme(temporaire, texte)\n    if erreur != OK:\n        return {\"ok\": false, \"message\": \"Écriture temporaire refusée : \" + str(erreur)}\n    if interruption == \"temporaire-ferme\":\n        return {\"ok\": false, \"message\": \"Interruption de laboratoire avant secours\"}\n    if existe:\n        erreur = DirAccess.copy_absolute(ProjectSettings.globalize_path(chemin), ProjectSettings.globalize_path(secours_temp))\n        if erreur != OK or not lire(secours_temp)[\"ok\"]:\n            return {\"ok\": false, \"message\": \"Copie secours refusée\"}\n        erreur = DirAccess.rename_absolute(ProjectSettings.globalize_path(secours_temp), ProjectSettings.globalize_path(chemin + \".bak\"))\n        if erreur != OK:\n            return {\"ok\": false, \"message\": \"Remplacement secours refusé : \" + str(erreur)}\n    if interruption == \"secours-remplace\":\n        return {\"ok\": false, \"message\": \"Interruption de laboratoire avant principal\"}\n    erreur = DirAccess.rename_absolute(ProjectSettings.globalize_path(temporaire), ProjectSettings.globalize_path(chemin))\n    if erreur != OK:\n        return {\"ok\": false, \"message\": \"Remplacement principal refusé : \" + str(erreur)}\n    return {\"ok\": true, \"message\": \"Progression sauvegardée\"}\n",
      "Pourquoi lire limite+1 octets après avoir déjà consulté get_length ?",
      [
        "Pour détecter un dépassement réel dans une allocation bornée",
        "Pour rendre toutes les écritures atomiques",
        "Pour convertir automatiquement un BOM en score",
      ],
      0,
      "La taille peut changer entre les opérations. La borne s’applique aux octets effectivement lus; le sentinelle provoque un refus au-delà de la limite.",
      starter: "",
      solution:
          "extends RefCounted\n\nconst Regles = preload(\"res://regles.gd\")\nconst LIMITE_OCTETS = 65536\nconst CHEMIN = \"user://clairiere.json\"\n\nstatic func decoder(texte: String) -> Dictionary:\n    var json := JSON.new()\n    if json.parse(texte) != OK or not json.data is Dictionary:\n        return {\"ok\": false, \"message\": \"JSON refusé\"}\n    var donnees: Dictionary = json.data\n    var version = donnees.get(\"version\")\n    if not (version is int or version is float) or (version != 1 and version != 2):\n        return {\"ok\": false, \"message\": \"Version inconnue\"}\n    # V1 already stored stable key identifiers; V2 adds an explicit level.\n    var niveau = \"clairiere\" if version == 1 else donnees.get(\"niveau\")\n    if not niveau is String or niveau != \"clairiere\":\n        return {\"ok\": false, \"message\": \"Niveau inconnu\"}\n    var lignes = donnees.get(\"ramasses\")\n    if not lignes is Array or lignes.size() > 3:\n        return {\"ok\": false, \"message\": \"Collection refusée\"}\n    var identifiants: Array[String] = []\n    for ligne in lignes:\n        if not ligne is String:\n            return {\"ok\": false, \"message\": \"Identifiant non textuel\"}\n        identifiants.append(ligne)\n    var regles = Regles.new()\n    if not regles.restaurer(identifiants):\n        return {\"ok\": false, \"message\": \"Doublon ou objet inconnu\"}\n    return {\"ok\": true, \"version\": 2, \"niveau\": \"clairiere\", \"ramasses\": regles.instantane()}\n\nstatic func lire(chemin: String) -> Dictionary:\n    if not FileAccess.file_exists(chemin):\n        return {\"ok\": false, \"message\": \"Fichier absent\"}\n    var fichier := FileAccess.open(chemin, FileAccess.READ)\n    if fichier == null:\n        return {\"ok\": false, \"message\": \"Ouverture refusée : \" + str(FileAccess.get_open_error())}\n    if fichier.get_length() > LIMITE_OCTETS:\n        fichier.close()\n        return {\"ok\": false, \"message\": \"Fichier trop grand\"}\n    # Re-check the actual bytes too: the file can grow after get_length().\n    # This allocation is always capped at the domain bound plus one sentinel.\n    var octets := fichier.get_buffer(LIMITE_OCTETS + 1)\n    var erreur := fichier.get_error()\n    fichier.close()\n    if erreur != OK and erreur != ERR_FILE_EOF:\n        return {\"ok\": false, \"message\": \"Lecture refusée : \" + str(erreur)}\n    if octets.size() > LIMITE_OCTETS:\n        return {\"ok\": false, \"message\": \"Fichier trop grand\"}\n    var texte := octets.get_string_from_utf8()\n    # Exact round-trip is this project's explicit no-BOM/valid UTF-8 policy.\n    if texte.to_utf8_buffer() != octets or (octets.size() >= 3 and octets[0] == 239 and octets[1] == 187 and octets[2] == 191):\n        return {\"ok\": false, \"message\": \"Encodage UTF-8 refusé\"}\n    return decoder(texte)\n\nstatic func recuperer(chemin: String = CHEMIN) -> Dictionary:\n    var principal := lire(chemin)\n    if principal[\"ok\"]:\n        principal[\"origine\"] = \"principal\"\n        return principal\n    var secours := lire(chemin + \".bak\")\n    if secours[\"ok\"]:\n        secours[\"origine\"] = \"secours\"\n        secours[\"avertissement\"] = principal[\"message\"]\n        return secours\n    return {\"ok\": false, \"message\": \"Aucune sauvegarde valide : \" + principal[\"message\"]}\n\nstatic func ecrire_ferme(chemin: String, texte: String) -> Error:\n    var fichier := FileAccess.open(chemin, FileAccess.WRITE)\n    if fichier == null:\n        return FileAccess.get_open_error()\n    fichier.store_string(texte)\n    fichier.flush()\n    var erreur := fichier.get_error()\n    fichier.close()\n    return erreur\n\nstatic func enregistrer(identifiants: Array[String], chemin: String = CHEMIN, interruption: String = \"\") -> Dictionary:\n    var texte := JSON.stringify({\"version\": 2, \"niveau\": \"clairiere\", \"ramasses\": identifiants})\n    if not decoder(texte)[\"ok\"]:\n        return {\"ok\": false, \"message\": \"État mémoire refusé\"}\n    var temporaire := chemin + \".tmp\"\n    var secours_temp := chemin + \".bak.tmp\"\n    if FileAccess.file_exists(temporaire) or FileAccess.file_exists(secours_temp):\n        return {\"ok\": false, \"message\": \"Temporaires d’une interruption : diagnostic requis\"}\n    var existe := FileAccess.file_exists(chemin)\n    if existe and not lire(chemin)[\"ok\"]:\n        return {\"ok\": false, \"message\": \"Principal invalide conservé ; écriture refusée\"}\n    var erreur := ecrire_ferme(temporaire, texte)\n    if erreur != OK:\n        return {\"ok\": false, \"message\": \"Écriture temporaire refusée : \" + str(erreur)}\n    if interruption == \"temporaire-ferme\":\n        return {\"ok\": false, \"message\": \"Interruption de laboratoire avant secours\"}\n    if existe:\n        erreur = DirAccess.copy_absolute(ProjectSettings.globalize_path(chemin), ProjectSettings.globalize_path(secours_temp))\n        if erreur != OK or not lire(secours_temp)[\"ok\"]:\n            return {\"ok\": false, \"message\": \"Copie secours refusée\"}\n        erreur = DirAccess.rename_absolute(ProjectSettings.globalize_path(secours_temp), ProjectSettings.globalize_path(chemin + \".bak\"))\n        if erreur != OK:\n            return {\"ok\": false, \"message\": \"Remplacement secours refusé : \" + str(erreur)}\n    if interruption == \"secours-remplace\":\n        return {\"ok\": false, \"message\": \"Interruption de laboratoire avant principal\"}\n    erreur = DirAccess.rename_absolute(ProjectSettings.globalize_path(temporaire), ProjectSettings.globalize_path(chemin))\n    if erreur != OK:\n        return {\"ok\": false, \"message\": \"Remplacement principal refusé : \" + str(erreur)}\n    return {\"ok\": true, \"message\": \"Progression sauvegardée\"}\n",
      task:
          "Dans une copie jetable du projet, relève Godot 4.5 --version puis lance tests/lecture_bornee.gd en headless avec délai de 20 secondes. Compare 65536/65537, vide, absence, UTF-8 invalide et BOM. Vérifie les codes et conserve les fixtures.",
      chapter: "11 · Projets et contrats vérifiables",
      objectives: [
        "Séparer lecture bornée, encodage, parsing et validation métier",
      ],
      independentPractice:
          "Reconstruis lire sans la solution, puis ajoute un champ de version inconnu et vérifie que la partie en mémoire reste inchangée. Étudie séparément lecteur et écrivain : aucun .tmp ne devient valide par son nom.",
      estimatedMinutes: 35,
      typeChecks: "",
      requiresPractice: true,
      codeLanguage: "GDScript",
      documentTopics: [
        "https://docs.godotengine.org/en/4.5/classes/class_fileaccess.html#class-fileaccess-method-get-buffer",
        "https://raw.githubusercontent.com/godotengine/godot/4.5/doc/classes/PackedByteArray.xml",
      ],
      supplementaryPractice: false,
      sections: [
        LessonSection(
          "Préparer et exécuter",
          "Projet jouable et banc : projects/godot/v2/README.md. Attendu sur moteur réel : Lecture bornee 4.5 : 0 echec(s), exit 0. Le premier cas accepte exactement 65536 octets; tous les cas invalides restent refusés. Aucun Godot n’est présent ici.",
        ),
        LessonSection(
          "Erreur à diagnostiquer",
          "get_as_text lit le fichier entier; un test de taille avant l’appel ne borne pas son allocation en présence d’un changement externe. Un JSON syntaxiquement valide n’est pas automatiquement une sauvegarde métier valable.",
        ),
        LessonSection(
          "Ce qui sera vérifié",
          "Le quiz vérifie cette lecture de contrat. Le carnet conserve code, prédiction, commande, version, sorties et erreurs. Aucun succès moteur ni correction automatique du projet de l’apprenant ne résulte du quiz.",
        ),
      ],
    ),
  ],
  "gdscript": [
    Lesson.quiz(
      "gdscript-acceleration-resource-copy-policy",
      "Choisir la duplication d’une Resource en Godot 4.5",
      "L’atelier local sur Array/Dictionary a montré les alias. Une Resource est un objet Godot référencé qui peut stocker des propriétés; extends Resource dérive une classe de ce type. @export rend les champs éditables et stockables. preload charge son script et new crée une instance sans argument requis. Une affectation conserve l’identité. Resource.duplicate(false) crée une racine et partage conteneurs/sous-ressources. En 4.5, duplicate(true) copie les conteneurs récursivement et duplique les Resource locales, en conservant dans la copie les références internes multiples vers une même ressource. duplicate_deep(DEEP_DUPLICATE_NONE) copie les conteneurs mais conserve les Resource. Les ressources externes et les flags de stockage ont leurs règles; deep ne signifie donc pas tous les objets. Un constructeur _init exigeant des paramètres empêcherait cette duplication automatique.",
      "extends SceneTree\n\nconst Sac = preload(\"res://sac.gd\")\nvar echecs := 0\n\nfunc verifier(condition: bool, contrat: String) -> void:\n\tif not condition:\n\t\techecs += 1\n\t\tprinterr(\"ECHEC : \", contrat)\n\nfunc _initialize() -> void:\n\tvar original = Sac.new()\n\toriginal.preparer()\n\tvar alias = original\n\tverifier(is_same(alias, original), \"affectation Resource partage l'identite\")\n\tvar superficiel = original.duplicate(false)\n\tverifier(not is_same(superficiel, original), \"copie racine distincte\")\n\tverifier(is_same(superficiel.article, original.article), \"sous-Resource partagee superficiellement\")\n\tverifier(is_same(superficiel.lignes, original.lignes), \"Array partage superficiellement\")\n\tvar profond = original.duplicate(true)\n\tverifier(not is_same(profond.article, original.article), \"Resource locale dupliquee en 4.5\")\n\tverifier(not is_same(profond.lignes, original.lignes), \"Array profond distinct\")\n\tverifier(is_same(profond.article, profond.lignes[0]), \"alias interne preserve dans la copie\")\n\tprofond.article.quantite = 7\n\tprofond.lignes[1][\"note\"] = \"copie\"\n\tverifier(original.article.quantite == 2, \"mutation de copie ne touche pas l'original\")\n\tverifier(original.lignes[1][\"note\"] == \"initiale\", \"Dictionary imbrique duplique\")\n\tvar conteneurs = original.duplicate_deep(Resource.DEEP_DUPLICATE_NONE)\n\tverifier(is_same(conteneurs.article, original.article), \"NONE garde les Resource\")\n\tverifier(not is_same(conteneurs.lignes, original.lignes), \"NONE copie pourtant les conteneurs\")\n\tprint(\"Copies Resource 4.5 : \", echecs, \" echec(s)\")\n\tquit(0 if echecs == 0 else 1)\n",
      "Deux champs de la Resource originale pointent vers le même article local. Après duplicate(true), que vise leur copie ?",
      [
        "Deux copies différentes de l’article",
        "Le même nouvel article dupliqué une fois",
        "Toujours l’article original",
      ],
      1,
      "La documentation Resource 4.5 préserve les alias internes : une sous-ressource rencontrée plusieurs fois est dupliquée une seule fois et référencée plusieurs fois dans la copie.",
      starter: "",
      solution:
          "extends SceneTree\n\nconst Sac = preload(\"res://sac.gd\")\nvar echecs := 0\n\nfunc verifier(condition: bool, contrat: String) -> void:\n\tif not condition:\n\t\techecs += 1\n\t\tprinterr(\"ECHEC : \", contrat)\n\nfunc _initialize() -> void:\n\tvar original = Sac.new()\n\toriginal.preparer()\n\tvar alias = original\n\tverifier(is_same(alias, original), \"affectation Resource partage l'identite\")\n\tvar superficiel = original.duplicate(false)\n\tverifier(not is_same(superficiel, original), \"copie racine distincte\")\n\tverifier(is_same(superficiel.article, original.article), \"sous-Resource partagee superficiellement\")\n\tverifier(is_same(superficiel.lignes, original.lignes), \"Array partage superficiellement\")\n\tvar profond = original.duplicate(true)\n\tverifier(not is_same(profond.article, original.article), \"Resource locale dupliquee en 4.5\")\n\tverifier(not is_same(profond.lignes, original.lignes), \"Array profond distinct\")\n\tverifier(is_same(profond.article, profond.lignes[0]), \"alias interne preserve dans la copie\")\n\tprofond.article.quantite = 7\n\tprofond.lignes[1][\"note\"] = \"copie\"\n\tverifier(original.article.quantite == 2, \"mutation de copie ne touche pas l'original\")\n\tverifier(original.lignes[1][\"note\"] == \"initiale\", \"Dictionary imbrique duplique\")\n\tvar conteneurs = original.duplicate_deep(Resource.DEEP_DUPLICATE_NONE)\n\tverifier(is_same(conteneurs.article, original.article), \"NONE garde les Resource\")\n\tverifier(not is_same(conteneurs.lignes, original.lignes), \"NONE copie pourtant les conteneurs\")\n\tprint(\"Copies Resource 4.5 : \", echecs, \" echec(s)\")\n\tquit(0 if echecs == 0 else 1)\n",
      task:
          "Lis objet.gd puis sac.gd avant tests/copies.gd. Prédis chaque is_same, puis exécute la commande headless 4.5 décrite avec délai 20 secondes. Compare les mutations de copie à l’état original.",
      chapter: "11 · Projets et contrats vérifiables",
      objectives: [
        "Différencier identité, copie superficielle et politique des sous-ressources",
      ],
      independentPractice:
          "Ajoute un .tres externe original et autorisé. Compare les modes NONE, INTERNAL et ALL, relève les identités et justifie le coût. Observe un refus de constructeur requis dans un fichier séparé, puis restaure le banc valide.",
      estimatedMinutes: 35,
      typeChecks: "",
      requiresPractice: true,
      codeLanguage: "GDScript",
      documentTopics: [
        "https://raw.githubusercontent.com/godotengine/godot/4.5/doc/classes/Resource.xml",
      ],
      supplementaryPractice: false,
      sections: [
        LessonSection(
          "Préparer et exécuter",
          "Projet sans scène et sans IO utilisateur : projects/gdscript/v1/README.md. Attendu sur moteur exact : Copies Resource 4.5 : 0 echec(s), exit 0 et fermeture automatique. Le banc emploie des retours explicites, conservés en release. Ici le moteur manque.",
        ),
        LessonSection(
          "Erreur à diagnostiquer",
          "Confondre Array.duplicate(true) et Resource.duplicate(true) donne des promesses inexactes. Il faut nommer le type racine et les règles de sa version; une ressource externe n’est pas forcément dupliquée par true.",
        ),
        LessonSection(
          "Ce qui sera vérifié",
          "Le quiz vérifie cette lecture de contrat. Le carnet conserve code, prédiction, commande, version, sorties et erreurs. Aucun succès moteur ni correction automatique du projet de l’apprenant ne résulte du quiz.",
        ),
      ],
    ),
  ],
  "pygame": [
    Lesson.quiz(
      "pygame-acceleration-confirmed-record-controller",
      "Relier fin de partie et record confirmé sans confondre les scores",
      "Les premières étapes de ce cours ont déjà repris Python, fonctions, conditions, temps et boucles. L’atelier de record puis la migration ont séparé données en mémoire et fichier. Ici une classe Controleur possède la Partie et une SessionRecord : self est l’instance courante et __init__ prépare ses champs. perdre_focus impose la pause sans la retirer au retour; recommencer appelle d’abord confirmer puis crée une Partie neuve. Le score de la tentative est transmis au dépôt mais le record affiché reste la dernière valeur confirmée par save. Après échec, le message indique non sauvegardé et l’ancien record demeure. Le vrai jeu appelle ces mêmes méthodes pour R, perte de focus et fermeture; ses événements et son rendu restent à vérifier avec Pygame 2.6.1. Des appels directs Python à ces méthodes ne sont pas un test de clavier ou de fenêtre.",
      "\"\"\"Exact Python game transitions used by jeu.py; no Pygame or window substitution.\"\"\"\nfrom dataclasses import replace\nfrom pathlib import Path\nfrom regles import Partie, avancer\nfrom v3.session_record import SessionRecord\n\n\nclass Controleur:\n    def __init__(self, path: Path):\n        self.session = SessionRecord.ouvrir(path)\n        self.partie = Partie()\n        self.message = self.session.etat.avertissement or \"Prêt\"\n\n    def perdre_focus(self):\n        self.partie = replace(self.partie, pause=True)\n\n    def basculer_pause(self):\n        self.partie = replace(self.partie, pause=not self.partie.pause)\n\n    def avancer(self, direction, secondes):\n        self.partie = avancer(self.partie, direction, secondes)\n\n    def confirmer(self):\n        resultat = self.session.terminer(self.partie.score)\n        self.message = resultat.message\n        return resultat\n\n    def recommencer(self):\n        resultat = self.confirmer()\n        self.partie = Partie()\n        return resultat\n",
      "Un nouveau score 1 échoue à cause d’un .tmp. Quel record le jeu affiche-t-il après R ?",
      [
        "Le score 1 comme s’il était sauvegardé",
        "Le record durable précédent, avec diagnostic d’échec",
        "Toujours zéro même si un record 12 existait",
      ],
      1,
      "SessionRecord ne promeut son record qu’après succès. Le redémarrage de la Partie ne transforme pas l’échec disque en confirmation.",
      starter: "",
      solution:
          "\"\"\"Exact Python game transitions used by jeu.py; no Pygame or window substitution.\"\"\"\nfrom dataclasses import replace\nfrom pathlib import Path\nfrom regles import Partie, avancer\nfrom v3.session_record import SessionRecord\n\n\nclass Controleur:\n    def __init__(self, path: Path):\n        self.session = SessionRecord.ouvrir(path)\n        self.partie = Partie()\n        self.message = self.session.etat.avertissement or \"Prêt\"\n\n    def perdre_focus(self):\n        self.partie = replace(self.partie, pause=True)\n\n    def basculer_pause(self):\n        self.partie = replace(self.partie, pause=not self.partie.pause)\n\n    def avancer(self, direction, secondes):\n        self.partie = avancer(self.partie, direction, secondes)\n\n    def confirmer(self):\n        resultat = self.session.terminer(self.partie.score)\n        self.message = resultat.message\n        return resultat\n\n    def recommencer(self):\n        resultat = self.confirmer()\n        self.partie = Partie()\n        return resultat\n",
      task:
          "Reconstruis les quatre transitions puis lance python -B -m unittest test_controleur -v dans une copie temporaire. Lis la fiche de fenêtre séparée avant toute conclusion sur Pygame.",
      chapter: "11 · Projets et contrats vérifiables",
      objectives: [
        "Tester la frontière de session puis la raccorder aux événements réels",
      ],
      independentPractice:
          "Depuis un cahier sans solution, ajoute une décision explicite de reprise après échec sans effacer le fichier incompris. Vérifie la vraie fenêtre, focus, R et fermeture dans la copie d’essai sous l’environnement exact déjà autorisé; conserve aussi les cas non exécutés.",
      estimatedMinutes: 35,
      typeChecks: "",
      requiresPractice: true,
      codeLanguage: "Python",
      documentTopics: [
        "https://raw.githubusercontent.com/pygame/pygame/2.6.1/docs/reST/ref/event.rst",
        "https://docs.python.org/3.12/library/os.html#os.replace",
      ],
      supplementaryPractice: false,
      sections: [
        LessonSection(
          "Préparer et exécuter",
          "Projet complet de raccordement : projects/pygame/v1/README.md. Le programme exact a été exécuté : 4 tests Python 3.12.15, exit 0, reçus et SHA dans receipts/pygame-controller-tests.json. Pygame 2.6.1 est absent des environnements retrouvés : aucune fenêtre ou interaction physique vérifiée.",
        ),
        LessonSection(
          "Erreur à diagnostiquer",
          "max(record, score) en mémoire avant le retour du dépôt annonce prématurément un record durable. Un pilote factice ou un modèle de clavier ne prouverait pas le comportement de focus Windows.",
        ),
        LessonSection(
          "Ce qui sera vérifié",
          "Le quiz vérifie cette lecture de contrat. Le carnet conserve code, prédiction, commande, version, sorties et erreurs. Aucun succès moteur ni correction automatique du projet de l’apprenant ne résulte du quiz.",
        ),
      ],
    ),
  ],
  "roblox": [
    Lesson.quiz(
      "roblox-acceleration-confirmation-boundary",
      "Confirmer une récompense après une transformation réexécutable",
      "Reprends les valeurs, fonctions, conditions, tables et ModuleScripts du cours. require retourne l’API du ModuleScript voisin. Un appel store:UpdateAsync(cle, callback) fournit store comme self; pcall exécute une fonction et renvoie d’abord un booléen de succès. La transformation pure reçoit l’ancien état et retourne une nouvelle table ou nil pour annuler. Elle peut être rejouée : aucun son, victoire ou modification de table d’entrée dans ce callback. Le serveur produit l’identifiant stable d’une action qu’il a autorisée; une chaîne fournie par le client ne prouve pas la récompense. L’adaptateur conserve UserIds/métadonnées s’ils existent et ne renvoie une confirmation qu’après le retour réussi du dépôt. Le registre est borné à 128 et n’efface pas une ancienne requête pour en admettre une nouvelle. L’atelier injecte un double qui rejoue le callback; ce dispositif teste une hypothèse de logique, jamais le service Roblox.",
      "--!strict\n-- Injectable adapter. No GetDataStore call or publication occurs on require.\nlocal Transformation = require(script.Parent.Transformation)\nlocal function confirmer(store: any, cle: string, requeteServeur: string): (boolean, any, string?)\n    local ok, resultat = pcall(function()\n        return store:UpdateAsync(cle, function(ancien: any, info: any)\n            local candidat = Transformation.transformer(ancien, requeteServeur)\n            if candidat == nil then return nil end\n            if info == nil then return candidat end\n            return candidat, info:GetUserIds(), info:GetMetadata()\n        end)\n    end)\n    if not ok then return false, nil, \"Service refuse; aucun succes confirme\" end\n    if resultat == nil then return false, nil, \"Transformation refusee\" end\n    -- Presentation effects belong to the caller after this confirmation.\n    return true, resultat, nil\nend\nreturn table.freeze({confirmer = confirmer})\n",
      "Le double de dépôt appelle deux fois le callback. Que doit-il se passer pour la présentation ?",
      [
        "Un son à chaque callback",
        "Une décision après le résultat confirmé, hors callback",
        "Une publication obligatoire depuis Studio",
      ],
      1,
      "La transformation peut être réexécutée ou annulée. La présentation doit être réconciliée après confirmation avec sa propre politique d’idempotence.",
      starter: "",
      solution:
          "--!strict\n-- Injectable adapter. No GetDataStore call or publication occurs on require.\nlocal Transformation = require(script.Parent.Transformation)\nlocal function confirmer(store: any, cle: string, requeteServeur: string): (boolean, any, string?)\n    local ok, resultat = pcall(function()\n        return store:UpdateAsync(cle, function(ancien: any, info: any)\n            local candidat = Transformation.transformer(ancien, requeteServeur)\n            if candidat == nil then return nil end\n            if info == nil then return candidat end\n            return candidat, info:GetUserIds(), info:GetMetadata()\n        end)\n    end)\n    if not ok then return false, nil, \"Service refuse; aucun succes confirme\" end\n    if resultat == nil then return false, nil, \"Transformation refusee\" end\n    -- Presentation effects belong to the caller after this confirmation.\n    return true, resultat, nil\nend\nreturn table.freeze({confirmer = confirmer})\n",
      task:
          "Dans une place locale non publiée, crée deux ModuleScripts et un Script de test selon le README. Prédis A,B,A, maximum, registre plein, erreur et métadonnées avant Run. Arrête le test et conserve les sorties.",
      chapter: "11 · Projets et contrats vérifiables",
      objectives: [
        "Séparer pureté du callback, confirmation du dépôt et effets de présentation",
      ],
      independentPractice:
          "Implémente une UI de confirmation locale qui ne s’active pas après refus. Dans la campagne privée ultérieure, conserve le même contrat pour deux clients, requêtes forgées/répétées, budgets/retries bornés, refus de chargement et conflits, sans les déclarer couverts par le double.",
      estimatedMinutes: 35,
      typeChecks: "",
      requiresPractice: true,
      codeLanguage: "Luau",
      documentTopics: [
        "https://github.com/Roblox/creator-docs/blob/15274606f14d3fdbd5536f1f482ab31ab2318a69/content/en-us/cloud-services/data-stores/index.md#update-data",
        "luau-manual-5a13aa6ab57721f1e986",
      ],
      supplementaryPractice: false,
      sections: [
        LessonSection(
          "Préparer et exécuter",
          "Module et Script prêts à importer : projects/roblox/v1/README.md. Attendu après vraie exécution Studio : message du Script Tests, assertions vraies, aucune action DataStoreService. Studio manque ici. La vérification DataStore réelle reste bloquée par l’absence d’expérience privée autorisée, publication interdite dans cette mission.",
        ),
        LessonSection(
          "Erreur à diagnostiquer",
          "Un double de test qui réussit n’établit ni budget, ni conflit serveur, ni shutdown. Un ancien profil v1 n’enregistre pas tous les reçus et ne peut pas devenir v2 par une migration qui les invente.",
        ),
        LessonSection(
          "Ce qui sera vérifié",
          "Le quiz vérifie cette lecture de contrat. Le carnet conserve code, prédiction, commande, version, sorties et erreurs. Aucun succès moteur ni correction automatique du projet de l’apprenant ne résulte du quiz.",
        ),
      ],
    ),
  ],
  "luau": [
    Lesson.quiz(
      "luau-acceleration-raw-replacement",
      "Valider une table sans exécuter son comportement caché",
      "Une table Luau peut avoir une métatable, table spéciale qui définit un comportement pour des opérations. Lire raw.nom peut alors appeler __index si le champ est absent. Ce callback synchrone peut réentrer dans l’API et changer l’inventaire avant que le remplacement soit refusé; il n’a pas besoin de yield. Notre frontière accepte seulement des tables de données sans métatable sur la liste et chaque article. getmetatable(x) peut rendre le sentinelle de protection __metatable, dont false : le test correct est ~= nil, pas if getmetatable(x). next parcourt les clés brutes et rawget lit un champ sans __index. Nous recopions seulement les champs scalaires validés dans un candidat privé; la dernière affectation publie le nouvel état. Une table vide est valide, une liste discontinue, un doublon ou une entrée hors domaine conserve l’état antérieur.",
      "--!strict\n-- Versioned defensive replacement policy; v1 remains read-only evidence.\nexport type Article = {id: string, nom: string, quantite: number}\nexport type Inventaire = {\n    ajouter: (id: string, nom: string, quantite: number) -> (boolean, string?),\n    retirer: (id: string, quantite: number) -> (boolean, string?),\n    lire: (id: string) -> number?,\n    instantane: () -> {Article},\n    remplacer: (source: any) -> (boolean, string?),\n}\n\nlocal MAX_ARTICLES = 128\nlocal MAX_QUANTITE = 999999\n\nlocal function entierBorne(value: any): boolean\n    return type(value) == \"number\" and value == value and value >= 0\n        and value <= MAX_QUANTITE and value % 1 == 0\nend\n\nlocal function identifiantValide(value: any): boolean\n    return type(value) == \"string\" and #value > 0 and #value <= 64\n        and string.match(value, \"^[a-z0-9_-]+\$\") ~= nil\nend\n\nlocal function nomValide(value: any): boolean\n    if type(value) ~= \"string\" or #value == 0 or #value > 256 then return false end\n    local points = utf8.len(value)\n    return points ~= nil and points > 0\nend\n\nlocal function creer(): Inventaire\n    local stockage: {[string]: Article} = {}\n    local nombre = 0\n\n    local function ajouter(id: string, nom: string, quantite: number): (boolean, string?)\n        if not identifiantValide(id) or not nomValide(nom) or not entierBorne(quantite) then\n            return false, \"Entree invalide\"\n        end\n        local ancien = stockage[id]\n        if ancien ~= nil then\n            if ancien.nom ~= nom then return false, \"Nom en conflit\" end\n            if quantite > MAX_QUANTITE - ancien.quantite then return false, \"Capacite depassee\" end\n            stockage[id] = {id = id, nom = nom, quantite = ancien.quantite + quantite}\n        else\n            if nombre >= MAX_ARTICLES then return false, \"Inventaire plein\" end\n            stockage[id] = {id = id, nom = nom, quantite = quantite}\n            nombre += 1\n        end\n        return true, nil\n    end\n\n    local function retirer(id: string, quantite: number): (boolean, string?)\n        if not identifiantValide(id) or not entierBorne(quantite) then return false, \"Entree invalide\" end\n        local ancien = stockage[id]\n        if ancien == nil then return false, \"Article absent\" end\n        if quantite > ancien.quantite then return false, \"Stock insuffisant\" end\n        stockage[id] = {id = ancien.id, nom = ancien.nom, quantite = ancien.quantite - quantite}\n        return true, nil\n    end\n\n    local function lire(id: string): number?\n        local article = stockage[id]\n        return if article == nil then nil else article.quantite\n    end\n\n    local function instantane(): {Article}\n        local sortie: {Article} = {}\n        for _, article in pairs(stockage) do\n            local copie: Article = {id = article.id, nom = article.nom, quantite = article.quantite}\n            table.freeze(copie)\n            table.insert(sortie, copie)\n        end\n        table.sort(sortie, function(a, b) return a.id < b.id end)\n        table.freeze(sortie)\n        return sortie\n    end\n\n    local function remplacer(source: any): (boolean, string?)\n        if type(source) ~= \"table\" then return false, \"Liste requise\" end\n        -- getmetatable may return a protected sentinel (including false), not nil.\n        -- Reject every metatable before traversing either the list or its records.\n        if getmetatable(source) ~= nil then return false, \"Metatable interdite\" end\n        local candidat: {[string]: Article} = {}\n        local compteur, maximum = 0, 0\n        local index: any = nil\n        while true do\n            local raw: any\n            index, raw = next(source, index)\n            if index == nil then break end\n            if type(index) ~= \"number\" or index % 1 ~= 0 or index < 1 or index > MAX_ARTICLES then\n                return false, \"Indice invalide\"\n            end\n            compteur += 1\n            maximum = math.max(maximum, index)\n            if type(raw) ~= \"table\" then return false, \"Article invalide\" end\n            if getmetatable(raw) ~= nil then return false, \"Metatable interdite\" end\n            -- Raw access is deliberate: no caller-provided __index callback can run.\n            local id = rawget(raw, \"id\")\n            local nom = rawget(raw, \"nom\")\n            local quantite = rawget(raw, \"quantite\")\n            if not identifiantValide(id) or not nomValide(nom) or not entierBorne(quantite) then\n                return false, \"Article invalide\"\n            end\n            if candidat[id] ~= nil then return false, \"Identifiant duplique\" end\n            candidat[id] = {id = id, nom = nom, quantite = quantite}\n        end\n        if maximum ~= compteur then return false, \"Liste discontinue\" end\n        -- Only fresh, validated local tables reach this single publication point.\n        stockage, nombre = candidat, compteur\n        return true, nil\n    end\n\n    local api: Inventaire = {ajouter = ajouter, retirer = retirer, lire = lire,\n                             instantane = instantane, remplacer = remplacer}\n    table.freeze(api)\n    return api\nend\n\nreturn table.freeze({creer = creer})\n",
      "Pourquoi getmetatable(x) ~= nil doit-il remplacer le simple test de vérité ?",
      [
        "Une métatable protégée peut renvoyer false",
        "Toutes les tables simples renvoient false",
        "rawget exécute toujours __index",
      ],
      0,
      "Le champ de protection __metatable est retourné tel quel. false signifie encore présence d’une métatable; seul nil représente l’absence pour notre contrat.",
      starter: "",
      solution:
          "--!strict\n-- Versioned defensive replacement policy; v1 remains read-only evidence.\nexport type Article = {id: string, nom: string, quantite: number}\nexport type Inventaire = {\n    ajouter: (id: string, nom: string, quantite: number) -> (boolean, string?),\n    retirer: (id: string, quantite: number) -> (boolean, string?),\n    lire: (id: string) -> number?,\n    instantane: () -> {Article},\n    remplacer: (source: any) -> (boolean, string?),\n}\n\nlocal MAX_ARTICLES = 128\nlocal MAX_QUANTITE = 999999\n\nlocal function entierBorne(value: any): boolean\n    return type(value) == \"number\" and value == value and value >= 0\n        and value <= MAX_QUANTITE and value % 1 == 0\nend\n\nlocal function identifiantValide(value: any): boolean\n    return type(value) == \"string\" and #value > 0 and #value <= 64\n        and string.match(value, \"^[a-z0-9_-]+\$\") ~= nil\nend\n\nlocal function nomValide(value: any): boolean\n    if type(value) ~= \"string\" or #value == 0 or #value > 256 then return false end\n    local points = utf8.len(value)\n    return points ~= nil and points > 0\nend\n\nlocal function creer(): Inventaire\n    local stockage: {[string]: Article} = {}\n    local nombre = 0\n\n    local function ajouter(id: string, nom: string, quantite: number): (boolean, string?)\n        if not identifiantValide(id) or not nomValide(nom) or not entierBorne(quantite) then\n            return false, \"Entree invalide\"\n        end\n        local ancien = stockage[id]\n        if ancien ~= nil then\n            if ancien.nom ~= nom then return false, \"Nom en conflit\" end\n            if quantite > MAX_QUANTITE - ancien.quantite then return false, \"Capacite depassee\" end\n            stockage[id] = {id = id, nom = nom, quantite = ancien.quantite + quantite}\n        else\n            if nombre >= MAX_ARTICLES then return false, \"Inventaire plein\" end\n            stockage[id] = {id = id, nom = nom, quantite = quantite}\n            nombre += 1\n        end\n        return true, nil\n    end\n\n    local function retirer(id: string, quantite: number): (boolean, string?)\n        if not identifiantValide(id) or not entierBorne(quantite) then return false, \"Entree invalide\" end\n        local ancien = stockage[id]\n        if ancien == nil then return false, \"Article absent\" end\n        if quantite > ancien.quantite then return false, \"Stock insuffisant\" end\n        stockage[id] = {id = ancien.id, nom = ancien.nom, quantite = ancien.quantite - quantite}\n        return true, nil\n    end\n\n    local function lire(id: string): number?\n        local article = stockage[id]\n        return if article == nil then nil else article.quantite\n    end\n\n    local function instantane(): {Article}\n        local sortie: {Article} = {}\n        for _, article in pairs(stockage) do\n            local copie: Article = {id = article.id, nom = article.nom, quantite = article.quantite}\n            table.freeze(copie)\n            table.insert(sortie, copie)\n        end\n        table.sort(sortie, function(a, b) return a.id < b.id end)\n        table.freeze(sortie)\n        return sortie\n    end\n\n    local function remplacer(source: any): (boolean, string?)\n        if type(source) ~= \"table\" then return false, \"Liste requise\" end\n        -- getmetatable may return a protected sentinel (including false), not nil.\n        -- Reject every metatable before traversing either the list or its records.\n        if getmetatable(source) ~= nil then return false, \"Metatable interdite\" end\n        local candidat: {[string]: Article} = {}\n        local compteur, maximum = 0, 0\n        local index: any = nil\n        while true do\n            local raw: any\n            index, raw = next(source, index)\n            if index == nil then break end\n            if type(index) ~= \"number\" or index % 1 ~= 0 or index < 1 or index > MAX_ARTICLES then\n                return false, \"Indice invalide\"\n            end\n            compteur += 1\n            maximum = math.max(maximum, index)\n            if type(raw) ~= \"table\" then return false, \"Article invalide\" end\n            if getmetatable(raw) ~= nil then return false, \"Metatable interdite\" end\n            -- Raw access is deliberate: no caller-provided __index callback can run.\n            local id = rawget(raw, \"id\")\n            local nom = rawget(raw, \"nom\")\n            local quantite = rawget(raw, \"quantite\")\n            if not identifiantValide(id) or not nomValide(nom) or not entierBorne(quantite) then\n                return false, \"Article invalide\"\n            end\n            if candidat[id] ~= nil then return false, \"Identifiant duplique\" end\n            candidat[id] = {id = id, nom = nom, quantite = quantite}\n        end\n        if maximum ~= compteur then return false, \"Liste discontinue\" end\n        -- Only fresh, validated local tables reach this single publication point.\n        stockage, nombre = candidat, compteur\n        return true, nil\n    end\n\n    local api: Inventaire = {ajouter = ajouter, retirer = retirer, lire = lire,\n                             instantane = instantane, remplacer = remplacer}\n    table.freeze(api)\n    return api\nend\n\nreturn table.freeze({creer = creer})\n",
      task:
          "Analyse puis exécute Inventaire.luau et tests.luau avec release Luau fixée. Le test réentrant tente un ajouter puis retourne un nom vide; exige refus, appels==0, aucun injecte et initial==2. Teste aussi le sentinelle false sur les deux couches.",
      chapter: "11 · Projets et contrats vérifiables",
      objectives: [
        "Éviter les callbacks à la frontière de données avant publication",
      ],
      independentPractice:
          "Sans modèle, écris un import d’une autre collection scalaire. Prépare normal/vide/refus, métatable ouverte/protégée false, clé discontinue et mutation de l’entrée après succès. Conserve les refus avant toute publication; n’utilise pas Lua ou Python comme résultat Luau.",
      estimatedMinutes: 35,
      typeChecks: "",
      requiresPractice: true,
      codeLanguage: "Luau",
      documentTopics: [
        "luau-manual-5a13aa6ab57721f1e986",
        "luau-manual-ddb54666d80546d3503b",
      ],
      supplementaryPractice: false,
      sections: [
        LessonSection(
          "Préparer et exécuter",
          "Module corrigé et banc négatif : projects/luau/v2/README.md. La correction et le test ont une contre-revue indépendante de source aux SHA remis. Analyseur/runtime absents : aucun succès Luau natif n’est annoncé. Après exécution réelle, attendu message Luau v2 et code 0, plus diagnostics stricts conservés.",
        ),
        LessonSection(
          "Erreur à diagnostiquer",
          "Valider puis lire une seconde fois raw.nom par accès normal peut encore exécuter un callback. table.freeze est superficiel et ne copie pas; les copies et le gel des instantanés restent donc séparés de cette validation brute.",
        ),
        LessonSection(
          "Ce qui sera vérifié",
          "Le quiz vérifie cette lecture de contrat. Le carnet conserve code, prédiction, commande, version, sorties et erreurs. Aucun succès moteur ni correction automatique du projet de l’apprenant ne résulte du quiz.",
        ),
      ],
    ),
  ],
};
