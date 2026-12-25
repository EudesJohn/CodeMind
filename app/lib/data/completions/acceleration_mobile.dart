part of '../catalog.dart';

final _mobileAccelerationLessons = <String, List<Lesson>>{
  "swift": [
    Lesson(
      id: "swift-accel-codable-candidate-migration",
      title: "Séparer décodage Codable, migration et remplacement",
      body:
          "Foundation fournit Data, le tampon d’octets, et les encodeurs JSON. Decodable demande comment construire une valeur depuis une représentation ; Codable réunit Decodable et Encodable. La synthèse décode les types déclarés mais ne vérifie pas automatiquement les montants du domaine. Header lit la version, switch choisit le modèle v1 ou v2, puis BudgetValue.init valide taille et bornes avant de retourner un candidat. throw refuse une donnée récupérable ; try rend ce chemin visible et catch traite le refus. La migration est une fonction en mémoire. Encoder produit seulement v2. Le remplacement reçoit les octets originaux courants, conserve un précédent puis utilise .atomic. Codable ignore ici les clés inconnues ; aucune validation stricte de toutes les clés n’est revendiquée. Sendable exprime que cette structure de valeurs peut franchir une frontière d’isolation.",
      example:
          "import Foundation\n\nenum ArchiveError: Error { case version, domain, tooLarge }\n\nstruct BudgetValue: Equatable, Sendable {\n    let cents: [Int]\n    let revision: Int\n    init(cents: [Int], revision: Int) throws {\n        guard cents.count <= 1_000, cents.allSatisfy({ (0...100_000_000).contains(\$0) }),\n              (0...1_000_000).contains(revision) else { throw ArchiveError.domain }\n        self.cents = cents\n        self.revision = revision\n    }\n}\n\nstruct Header: Decodable { let version: Int }\nstruct ArchiveV1: Decodable { let version: Int; let cents: [Int] }\nstruct ArchiveV2: Codable {\n    let version: Int\n    let currency: String\n    let revision: Int\n    let cents: [Int]\n}\n\n// A pure conversion in memory; it never touches the source file.\nfunc migrate(_ data: Data) throws -> BudgetValue {\n    guard data.count <= 65_536 else { throw ArchiveError.tooLarge }\n    let decoder = JSONDecoder()\n    let header = try decoder.decode(Header.self, from: data)\n    switch header.version {\n    case 1:\n        let old = try decoder.decode(ArchiveV1.self, from: data)\n        return try BudgetValue(cents: old.cents, revision: 0)\n    case 2:\n        let current = try decoder.decode(ArchiveV2.self, from: data)\n        guard current.currency == \"EUR\" else { throw ArchiveError.version }\n        return try BudgetValue(cents: current.cents, revision: current.revision)\n    default:\n        throw ArchiveError.version\n    }\n}\n\nfunc encode(_ value: BudgetValue) throws -> Data {\n    let data = try JSONEncoder().encode(ArchiveV2(\n        version: 2, currency: \"EUR\", revision: value.revision, cents: value.cents\n    ))\n    guard data.count <= 65_536 else { throw ArchiveError.tooLarge }\n    return data\n}\n\n// A small synchronous teaching fixture. Real files must first use the bounded\n// FileHandle reader in the reviewed package; Data(contentsOf:) is not bounded.\nfunc replaceValidated(_ value: BudgetValue, at file: URL, original: Data) throws {\n    _ = try migrate(original)\n    let candidate = try encode(value)\n    try original.write(to: file.appendingPathExtension(\"previous\"), options: .atomic)\n    try candidate.write(to: file, options: .atomic)\n}\n\n@main struct MigrationWorkshop {\n    static func main() {\n        for text in [\n            #\"{\"version\":1,\"cents\":[0,1200]}\"#,\n            #\"{\"version\":2,\"currency\":\"EUR\",\"revision\":3,\"cents\":[]}\"#,\n            #\"{\"version\":1,\"cents\":[-1]}\"#,\n            #\"{\"version\":3,\"cents\":[]}\"#\n        ] {\n            do {\n                let value = try migrate(Data(text.utf8))\n                print(\"\\(value.cents.count) dépenses ; révision \\(value.revision)\")\n            } catch { print(\"Refus\") }\n        }\n    }\n}\n",
      starter:
          "import Foundation\n\nenum ArchiveError: Error { case version, domain, tooLarge }\n\nstruct BudgetValue: Equatable, Sendable {\n    let cents: [Int]\n    let revision: Int\n    init(cents: [Int], revision: Int) throws {\n        guard cents.count <= 1_000, cents.allSatisfy({ (0...100_000_000).contains(\$0) }),\n              (0...1_000_000).contains(revision) else { throw ArchiveError.domain }\n        self.cents = cents\n        self.revision = revision\n    }\n}\n\nstruct Header: Decodable { let version: Int }\nstruct ArchiveV1: Decodable { let version: Int; let cents: [Int] }\nstruct ArchiveV2: Codable {\n    let version: Int\n    let currency: String\n    let revision: Int\n    let cents: [Int]\n}\n\n// A pure conversion in memory; it never touches the source file.\nfunc migrate(_ data: Data) throws -> BudgetValue {\n    guard data.count <= 65_536 else { throw ArchiveError.tooLarge }\n    let decoder = JSONDecoder()\n    let header = try decoder.decode(Header.self, from: data)\n    switch header.version {\n    case 1:\n        let old = try decoder.decode(ArchiveV1.self, from: data)\n        return try BudgetValue(cents: old.cents, revision: 0)\n    case 2:\n        let current = try decoder.decode(ArchiveV2.self, from: data)\n        guard current.currency == \"EUR\" else { throw ArchiveError.version }\n        return try BudgetValue(cents: current.cents, revision: current.revision)\n    default:\n        throw ArchiveError.version\n    }\n}\n\nfunc encode(_ value: BudgetValue) throws -> Data {\n    let data = try JSONEncoder().encode(ArchiveV2(\n        version: 2, currency: \"EUR\", revision: value.revision, cents: value.cents\n    ))\n    guard data.count <= 65_536 else { throw ArchiveError.tooLarge }\n    return data\n}\n\n// A small synchronous teaching fixture. Real files must first use the bounded\n// FileHandle reader in the reviewed package; Data(contentsOf:) is not bounded.\nfunc replaceValidated(_ value: BudgetValue, at file: URL, original: Data) throws {\n    _ = try migrate(original)\n    let candidate = try encode(value)\n    try original.write(to: file.appendingPathExtension(\"previous\"), options: .atomic)\n    try candidate.write(to: file, options: .atomic)\n}\n\n@main struct MigrationWorkshop {\n    static func main() {\n        for text in [\n            #\"{\"version\":1,\"cents\":[0,1200]}\"#,\n            #\"{\"version\":2,\"currency\":\"EUR\",\"revision\":3,\"cents\":[]}\"#,\n            #\"{\"version\":1,\"cents\":[-1]}\"#,\n            #\"{\"version\":3,\"cents\":[]}\"#\n        ] {\n            do {\n                let value = try migrate(Data(text.utf8))\n                print(\"\\(value.cents.count) dépenses ; révision \\(value.revision)\")\n            } catch { print(\"Refus\") }\n        }\n    }\n}\n",
      solution:
          "import Foundation\n\nenum ArchiveError: Error { case version, domain, tooLarge }\n\nstruct BudgetValue: Equatable, Sendable {\n    let cents: [Int]\n    let revision: Int\n    init(cents: [Int], revision: Int) throws {\n        guard cents.count <= 1_000, cents.allSatisfy({ (0...100_000_000).contains(\$0) }),\n              (0...1_000_000).contains(revision) else { throw ArchiveError.domain }\n        self.cents = cents\n        self.revision = revision\n    }\n}\n\nstruct Header: Decodable { let version: Int }\nstruct ArchiveV1: Decodable { let version: Int; let cents: [Int] }\nstruct ArchiveV2: Codable {\n    let version: Int\n    let currency: String\n    let revision: Int\n    let cents: [Int]\n}\n\n// A pure conversion in memory; it never touches the source file.\nfunc migrate(_ data: Data) throws -> BudgetValue {\n    guard data.count <= 65_536 else { throw ArchiveError.tooLarge }\n    let decoder = JSONDecoder()\n    let header = try decoder.decode(Header.self, from: data)\n    switch header.version {\n    case 1:\n        let old = try decoder.decode(ArchiveV1.self, from: data)\n        return try BudgetValue(cents: old.cents, revision: 0)\n    case 2:\n        let current = try decoder.decode(ArchiveV2.self, from: data)\n        guard current.currency == \"EUR\" else { throw ArchiveError.version }\n        return try BudgetValue(cents: current.cents, revision: current.revision)\n    default:\n        throw ArchiveError.version\n    }\n}\n\nfunc encode(_ value: BudgetValue) throws -> Data {\n    let data = try JSONEncoder().encode(ArchiveV2(\n        version: 2, currency: \"EUR\", revision: value.revision, cents: value.cents\n    ))\n    guard data.count <= 65_536 else { throw ArchiveError.tooLarge }\n    return data\n}\n\n// A small synchronous teaching fixture. Real files must first use the bounded\n// FileHandle reader in the reviewed package; Data(contentsOf:) is not bounded.\nfunc replaceValidated(_ value: BudgetValue, at file: URL, original: Data) throws {\n    _ = try migrate(original)\n    let candidate = try encode(value)\n    try original.write(to: file.appendingPathExtension(\"previous\"), options: .atomic)\n    try candidate.write(to: file, options: .atomic)\n}\n\n@main struct MigrationWorkshop {\n    static func main() {\n        for text in [\n            #\"{\"version\":1,\"cents\":[0,1200]}\"#,\n            #\"{\"version\":2,\"currency\":\"EUR\",\"revision\":3,\"cents\":[]}\"#,\n            #\"{\"version\":1,\"cents\":[-1]}\"#,\n            #\"{\"version\":3,\"cents\":[]}\"#\n        ] {\n            do {\n                let value = try migrate(Data(text.utf8))\n                print(\"\\(value.cents.count) dépenses ; révision \\(value.revision)\")\n            } catch { print(\"Refus\") }\n        }\n    }\n}\n",
      task:
          "Dans une toolchain Swift 6 autorisée, relève la version, compile avec swiftc -parse-as-library Migration.swift -o Migration puis lance le fichier après succès. Attendu à vérifier : 2 dépenses ; révision 0, 0 dépenses ; révision 3, Refus, Refus. Cette remise a vérifié le code en lecture uniquement.",
      independentPractice:
          "Écris des cas Swift Testing pour champ absent, devise inconnue, montant négatif, limite de taille et version future. Pour un fichier réel, utilise le lecteur FileHandle borné du package V4 indiqué dans le README, puis teste panne avant remplacement et reprise. Garde les octets originaux ; une migration SwiftData reste un sujet distinct.",
      question:
          "Quelle étape protège réellement le domaine des montants après le décodage des types ?",
      explanation:
          "Le décodeur produit des entiers ; l’initialiseur refuse ensuite ceux qui sortent du domaine et une collection trop grande. Une conversion typée n’établit pas seule l’invariant métier.",
      chapter: "12 · Persistance et bibliothèque appliquée",
      typeChecks: "",
      codeLanguage: "Swift",
      answers: [
        "La présence du mot Codable",
        "L’initialiseur validant de BudgetValue",
        "L’extension .json du fichier",
      ],
      objectives: ["Séparer décodage Codable, migration et remplacement"],
      documentTopics: [
        "https://developer.apple.com/documentation/foundation/jsondecoder/decode(_:from:)",
        "https://developer.apple.com/documentation/foundation/data/write(to:options:)",
        "swift-book-fbd89c729f436b45d385",
      ],
      correct: 1,
      estimatedMinutes: 30,
      requiresPractice: true,
      supplementaryPractice: false,
      additionalQuestions: [],
      sections: [
        LessonSection(
          "Lire les types avant usage",
          "Un struct contient des propriétés. Header et ArchiveV1 sont Decodable ; ArchiveV2 est aussi Encodable. cents est un tableau d’Int, revision un Int. Le v1 portait déjà des centimes EUR : le contrat attribue révision 0 sans inventer un taux de conversion.",
          code: "",
        ),
        LessonSection(
          "Ne pas perdre la limite de lecture",
          "Vérifier Data.count après une lecture complète ne borne pas l’allocation de cette lecture. Ce programme console emploie de petits textes embarqués ; son raccord au disque doit utiliser le lecteur borné de Sources/BudgetCore/Budget.swift, pas le fichier racine antérieur.",
          code: "",
        ),
        LessonSection(
          "Environnement et preuve",
          "Les API Apple et Swift Testing exigent leur vraie toolchain. La compilation et les sorties sont des attentes non exécutées dans cette remise. Ni la lecture ni une traduction en Dart ne constituent un succès Swift natif.",
          code: "",
        ),
      ],
    ),
  ],
  "swiftui": [
    Lesson(
      id: "swiftui-accel-commit-cancellation",
      title:
          "Raccorder une écriture à l’état sans confondre annulation et rollback",
      body:
          "Cette étape réexplique sa frontière Swift dans le cours : un protocol énumère une opération requise ; any Writer stocke un objet qui la fournit. @MainActor place ici le modèle et Writer sur une isolation explicite. @Observable suit les propriétés ; le State de l’écran possède le modèle. private(set) autorise la lecture et réserve les mutations au modèle. Une fonction async throws peut suspendre et refuser ; try await attend ce résultat. busy est réservé avant suspension, et defer le libère au départ de la fonction. Une annulation est coopérative. La vérifier avant de démarrer l’écriture évite un travail inutile ; la revérifier après une écriture déjà confirmée peut masquer l’effet réussi. Un retour normal publie le candidat ; une erreur impose une réconciliation. Le dépôt de ce fichier est explicitement mémoire : la persistance réelle demande l’adaptateur du projet, avec son format et ses essais propres.",
      example:
          "import SwiftUI\nimport Observation\n\nenum SaveError: Error { case domain, busy, reconcileRequired }\n\n// Keep the writer on the same explicit actor for this introductory seam.\n// A real adapter may delegate to an actor with a synchronous, non-suspending\n// commit method. This source fixture does not claim actual persistence.\n@MainActor protocol Writer {\n    func write(_ cents: [Int]) async throws\n}\n\n@Observable @MainActor final class SaveModel {\n    private(set) var cents: [Int] = [1200]\n    private(set) var busy = false\n    private(set) var reconcileRequired = false\n    private(set) var message = \"Chargé en mémoire ; aucune écriture exécutée\"\n    private let writer: any Writer\n\n    init(writer: any Writer) { self.writer = writer }\n\n    func add(_ amount: Int) async throws {\n        guard !busy else { throw SaveError.busy }\n        guard !reconcileRequired else { throw SaveError.reconcileRequired }\n        guard (0...100_000_000).contains(amount), cents.count < 1_000 else {\n            throw SaveError.domain\n        }\n        busy = true // Before suspension; also rejects direct reentrant calls.\n        defer { busy = false }\n        let candidate = cents + [amount]\n        do {\n            try Task.checkCancellation() // Before starting the write.\n            try await writer.write(candidate)\n            // No cancellation check here: write may already have committed.\n            // If its contract confirms success, publish that confirmed value.\n            cents = candidate\n            message = \"Opération du dépôt confirmée\"\n        } catch {\n            reconcileRequired = true\n            message = \"Résultat incertain ; recharger le dépôt avant tout nouvel ajout\"\n            throw error\n        }\n    }\n}\n\n// Controlled fixture, intentionally not a file adapter.\n@MainActor final class MemoryWriter: Writer {\n    func write(_ cents: [Int]) async throws {\n        try await Task.sleep(for: .milliseconds(200))\n    }\n}\n\nstruct ConfirmationView: View {\n    @State private var model = SaveModel(writer: MemoryWriter())\n    @State private var operation: Task<Void, Never>?\n    var body: some View {\n        Form {\n            Text(\"\\(model.cents.count) dépenses\")\n            Text(model.message)\n            Button(\"Ajouter 800 — dépôt mémoire\") {\n                guard operation == nil else { return }\n                operation = Task {\n                    defer { operation = nil }\n                    do { try await model.add(800) }\n                    catch { /* The model exposes a visible, retained message. */ }\n                }\n            }\n            .disabled(model.busy || model.reconcileRequired)\n        }\n        .onDisappear { operation?.cancel() }\n    }\n}\n",
      starter:
          "import SwiftUI\nimport Observation\n\nenum SaveError: Error { case domain, busy, reconcileRequired }\n\n// Keep the writer on the same explicit actor for this introductory seam.\n// A real adapter may delegate to an actor with a synchronous, non-suspending\n// commit method. This source fixture does not claim actual persistence.\n@MainActor protocol Writer {\n    func write(_ cents: [Int]) async throws\n}\n\n@Observable @MainActor final class SaveModel {\n    private(set) var cents: [Int] = [1200]\n    private(set) var busy = false\n    private(set) var reconcileRequired = false\n    private(set) var message = \"Chargé en mémoire ; aucune écriture exécutée\"\n    private let writer: any Writer\n\n    init(writer: any Writer) { self.writer = writer }\n\n    func add(_ amount: Int) async throws {\n        guard !busy else { throw SaveError.busy }\n        guard !reconcileRequired else { throw SaveError.reconcileRequired }\n        guard (0...100_000_000).contains(amount), cents.count < 1_000 else {\n            throw SaveError.domain\n        }\n        busy = true // Before suspension; also rejects direct reentrant calls.\n        defer { busy = false }\n        let candidate = cents + [amount]\n        do {\n            try Task.checkCancellation() // Before starting the write.\n            try await writer.write(candidate)\n            // No cancellation check here: write may already have committed.\n            // If its contract confirms success, publish that confirmed value.\n            cents = candidate\n            message = \"Opération du dépôt confirmée\"\n        } catch {\n            reconcileRequired = true\n            message = \"Résultat incertain ; recharger le dépôt avant tout nouvel ajout\"\n            throw error\n        }\n    }\n}\n\n// Controlled fixture, intentionally not a file adapter.\n@MainActor final class MemoryWriter: Writer {\n    func write(_ cents: [Int]) async throws {\n        try await Task.sleep(for: .milliseconds(200))\n    }\n}\n\nstruct ConfirmationView: View {\n    @State private var model = SaveModel(writer: MemoryWriter())\n    @State private var operation: Task<Void, Never>?\n    var body: some View {\n        Form {\n            Text(\"\\(model.cents.count) dépenses\")\n            Text(model.message)\n            Button(\"Ajouter 800 — dépôt mémoire\") {\n                guard operation == nil else { return }\n                operation = Task {\n                    defer { operation = nil }\n                    do { try await model.add(800) }\n                    catch { /* The model exposes a visible, retained message. */ }\n                }\n            }\n            .disabled(model.busy || model.reconcileRequired)\n        }\n        .onDisappear { operation?.cancel() }\n    }\n}\n",
      solution:
          "import SwiftUI\nimport Observation\n\nenum SaveError: Error { case domain, busy, reconcileRequired }\n\n// Keep the writer on the same explicit actor for this introductory seam.\n// A real adapter may delegate to an actor with a synchronous, non-suspending\n// commit method. This source fixture does not claim actual persistence.\n@MainActor protocol Writer {\n    func write(_ cents: [Int]) async throws\n}\n\n@Observable @MainActor final class SaveModel {\n    private(set) var cents: [Int] = [1200]\n    private(set) var busy = false\n    private(set) var reconcileRequired = false\n    private(set) var message = \"Chargé en mémoire ; aucune écriture exécutée\"\n    private let writer: any Writer\n\n    init(writer: any Writer) { self.writer = writer }\n\n    func add(_ amount: Int) async throws {\n        guard !busy else { throw SaveError.busy }\n        guard !reconcileRequired else { throw SaveError.reconcileRequired }\n        guard (0...100_000_000).contains(amount), cents.count < 1_000 else {\n            throw SaveError.domain\n        }\n        busy = true // Before suspension; also rejects direct reentrant calls.\n        defer { busy = false }\n        let candidate = cents + [amount]\n        do {\n            try Task.checkCancellation() // Before starting the write.\n            try await writer.write(candidate)\n            // No cancellation check here: write may already have committed.\n            // If its contract confirms success, publish that confirmed value.\n            cents = candidate\n            message = \"Opération du dépôt confirmée\"\n        } catch {\n            reconcileRequired = true\n            message = \"Résultat incertain ; recharger le dépôt avant tout nouvel ajout\"\n            throw error\n        }\n    }\n}\n\n// Controlled fixture, intentionally not a file adapter.\n@MainActor final class MemoryWriter: Writer {\n    func write(_ cents: [Int]) async throws {\n        try await Task.sleep(for: .milliseconds(200))\n    }\n}\n\nstruct ConfirmationView: View {\n    @State private var model = SaveModel(writer: MemoryWriter())\n    @State private var operation: Task<Void, Never>?\n    var body: some View {\n        Form {\n            Text(\"\\(model.cents.count) dépenses\")\n            Text(model.message)\n            Button(\"Ajouter 800 — dépôt mémoire\") {\n                guard operation == nil else { return }\n                operation = Task {\n                    defer { operation = nil }\n                    do { try await model.add(800) }\n                    catch { /* The model exposes a visible, retained message. */ }\n                }\n            }\n            .disabled(model.busy || model.reconcileRequired)\n        }\n        .onDisappear { operation?.cancel() }\n    }\n}\n",
      task:
          "Dans une App iOS 17 minimum, ajoute ce fichier puis présente ConfirmationView(). Aucun second @main n’est nécessaire. Relève Xcode/Swift/SDK. Vérifie la durée de vie du Task d’événement conservé, les clics répétés et la sortie d’écran pendant attente. Aucun essai Apple n’est revendiqué ici.",
      independentPractice:
          "Remplace MemoryWriter par un dépôt contrôlé puis un adaptateur fichier réel. Ajoute une commande de relecture qui partage la réserve busy et ne lève reconcileRequired qu’après succès. Teste un dépôt qui confirme malgré l’annulation et un dépôt qui écrit puis lève. N’utilise pas try? pour transformer ce dernier cas en succès.",
      question:
          "Le dépôt retourne normalement après avoir écrit, mais le Task est désormais annulé. Que dit ce contrat ?",
      explanation:
          "Le contrat du dépôt détermine l’effet. Une demande d’annulation après succès ne défait pas ce succès. En cas d’erreur, relire le dépôt plutôt que conclure à l’absence d’écriture.",
      chapter: "12 · Persistance et bibliothèque appliquée",
      typeChecks: "",
      codeLanguage: "Swift",
      answers: [
        "Le fichier doit avoir été automatiquement restauré",
        "Une annulation supprime toutes les dépenses",
        "La valeur confirmée doit être publiée ; annulation ne signifie pas rollback",
      ],
      objectives: [
        "Raccorder une écriture à l’état sans confondre annulation et rollback",
      ],
      documentTopics: [
        "swift-book-972bd1b184b106ca670e",
        "swift-book-c2e6b61f39e48146a0f4",
        "swift-book-ece022dbc26c49b1e655",
        "https://developer.apple.com/documentation/swift/mainactor",
      ],
      correct: 2,
      estimatedMinutes: 30,
      requiresPractice: true,
      supplementaryPractice: false,
      additionalQuestions: [],
      sections: [
        LessonSection(
          "Propriétaire de l’opération",
          "Task { } réagit au bouton et son handle permet cancel lors de onDisappear. L’annulation ne termine pas de force l’opération et ne garantit pas que le dépôt l’observe. Le verrou du modèle protège aussi les appels directs, pas seulement les clics du bouton.",
          code: "",
        ),
        LessonSection(
          "Le cas bloqué est visible",
          "Si reconcileRequired devient vrai, ce petit écran bloque l’ajout jusqu’à l’implémentation d’un chargement confirmé. Il ne réactive pas une sauvegarde depuis un état devenu suspect. Le README décrit les essais requis et le raccord Apple encore ouvert.",
          code: "",
        ),
      ],
    ),
  ],
  "dart": [
    Lesson(
      id: "dart-accel-uri-query-values",
      title: "Construire une URI à partir de valeurs non encodées",
      body:
          "Une URI identifie une ressource : schéma https, autorité example.org, chemin /depenses et paramètres après ?. Uri appartient à dart:core, importé automatiquement. Uri.https reçoit un chemin et des valeurs non encodés et réalise leur encodage ; une chaîne qui contient & ne doit pas créer un autre paramètre. Une Map associe q à son texte. queryParameters lit la valeur décodée ; queryParametersAll garde toutes les occurrences d’une même clé sous forme de List<String>. Une valeur vide reste présente. import dart:convert rend jsonEncode disponible pour afficher la Map de listes de façon exacte. Construire une URI ne fait aucune requête réseau.",
      example:
          "import 'dart:convert';\n\nUri search(String query) => Uri.https('example.org', '/depenses', {'q': query});\n\nvoid main() {\n  for (final query in ['repas & café', '', 'a+b/é']) {\n    final uri = search(query);\n    print(uri);\n    if (uri.queryParameters['q'] != query) throw StateError('Aller-retour URI');\n  }\n  final repeated = Uri.parse('https://example.org/?tag=a&tag=b&empty');\n  print(jsonEncode(repeated.queryParametersAll));\n}\n",
      starter:
          "import 'dart:convert';\n\nUri search(String query) => Uri.https('example.org', '/depenses', {'q': query});\n\nvoid main() {\n  for (final query in ['repas & café', '', 'a+b/é']) {\n    final uri = search(query);\n    print(uri);\n    if (uri.queryParameters['q'] != query) throw StateError('Aller-retour URI');\n  }\n  final repeated = Uri.parse('https://example.org/?tag=a&tag=b&empty');\n  print(jsonEncode(repeated.queryParametersAll));\n}\n",
      solution:
          "import 'dart:convert';\n\nUri search(String query) => Uri.https('example.org', '/depenses', {'q': query});\n\nvoid main() {\n  for (final query in ['repas & café', '', 'a+b/é']) {\n    final uri = search(query);\n    print(uri);\n    if (uri.queryParameters['q'] != query) throw StateError('Aller-retour URI');\n  }\n  final repeated = Uri.parse('https://example.org/?tag=a&tag=b&empty');\n  print(jsonEncode(repeated.queryParametersAll));\n}\n",
      task:
          "Sauvegarde ce fichier autonome comme uri.dart puis exécute-le avec le SDK Dart local. Prédis les quatre lignes, compare à la sortie et modifie une seule valeur à la fois. L’aller-retour doit restituer exactement chaque texte, y compris la chaîne vide.",
      independentPractice:
          "Construis un filtre avec deux tags et un terme contenant +, espace et accent. Lis queryParametersAll et explique pourquoi une valeur déjà encodée ne doit pas être passée comme si elle était brute. Ajoute une politique qui refuse une autorité autre que celle du service avant d’effectuer une vraie requête.",
      question:
          "Quelle expression conserve les deux valeurs de tag dans la dernière URI ?",
      explanation:
          "queryParametersAll associe chaque clé à la liste de ses valeurs décodées. Une Map simple à valeur String ne représente pas deux occurrences.",
      chapter: "12 · Persistance et bibliothèque appliquée",
      typeChecks: "",
      codeLanguage: "Dart",
      answers: [
        "repeated.queryParametersAll[\"tag\"]",
        "La concaténation manuelle du texte après ?",
        "Le chemin /depenses uniquement",
      ],
      objectives: ["Construire une URI à partir de valeurs non encodées"],
      documentTopics: [
        "https://api.dart.dev/dart-core/Uri/Uri.https.html",
        "https://api.dart.dev/dart-core/Uri/queryParametersAll.html",
      ],
      correct: 0,
      estimatedMinutes: 30,
      requiresPractice: true,
      supplementaryPractice: false,
      additionalQuestions: [],
      sections: [
        LessonSection(
          "Attendu vérifié sur Dart 3.10.3",
          "https://example.org/depenses?q=repas+%26+caf%C3%A9 puis https://example.org/depenses?q puis https://example.org/depenses?q=a%2Bb%2F%C3%A9 puis {\"tag\":[\"a\",\"b\"],\"empty\":[\"\"]}. La forme ?q de la valeur vide est celle effectivement obtenue ; la lecture redonne une chaîne vide.",
          code: "",
        ),
        LessonSection(
          "Erreur à diagnostiquer",
          "Remplace Uri.https par une concaténation contenant repas & café. Observe les clés obtenues et reviens au constructeur à partir des valeurs. Un test de source ne prouverait ni le décodage ni une communication HTTP.",
          code: "",
        ),
      ],
    ),
    Lesson(
      id: "dart-accel-utc-calendar-boundary",
      title: "Distinguer un instant UTC et une date civile valide",
      body:
          "DateTime représente une date et une heure. Un décalage +02:00 indique que 10:30 local correspond ici à 08:30 UTC ; toUtc exprime le même instant en UTC et isAtSameMomentAs compare les instants. Une journée de calendrier sans heure est un autre contrat : la fonction strictDay accepte seulement AAAA-MM-JJ, de l’année 0001 à 9999. RegExp décrit ici la forme, substring extrait les chiffres et int.parse les convertit. DateTime.utc normalise les composantes hors plage ; comparer year, month et day aux valeurs d’entrée permet donc de refuser un jour inexistant. DateTime.parse seul accepte certains débordements tels que le 42 janvier. Ni tryParse ni une expression régulière de forme ne constituent seuls une validation du calendrier.",
      example:
          "DateTime strictDay(String text) {\n  if (!RegExp(r'^\\d{4}-\\d{2}-\\d{2}\$').hasMatch(text)) {\n    throw const FormatException('Forme AAAA-MM-JJ requise');\n  }\n  final year = int.parse(text.substring(0, 4));\n  final month = int.parse(text.substring(5, 7));\n  final day = int.parse(text.substring(8, 10));\n  if (year < 1 || year > 9999) throw const FormatException('Année refusée');\n  final date = DateTime.utc(year, month, day);\n  if (date.year != year || date.month != month || date.day != day) {\n    throw const FormatException('Jour inexistant');\n  }\n  return date;\n}\n\nvoid main() {\n  final first = DateTime.parse('2026-12-09T10:30:00+02:00').toUtc();\n  final second = DateTime.parse('2026-12-09T08:30:00Z');\n  print(first.toIso8601String());\n  print(first.isAtSameMomentAs(second));\n  for (final day in ['2024-02-29', '2025-02-29', '2026-13-01', '2026-1-01']) {\n    try { print(strictDay(day).toIso8601String()); }\n    on FormatException { print('Refus : \$day'); }\n  }\n  print(DateTime.parse('2020-01-42').toIso8601String().substring(0, 10));\n}\n",
      starter:
          "DateTime strictDay(String text) {\n  if (!RegExp(r'^\\d{4}-\\d{2}-\\d{2}\$').hasMatch(text)) {\n    throw const FormatException('Forme AAAA-MM-JJ requise');\n  }\n  final year = int.parse(text.substring(0, 4));\n  final month = int.parse(text.substring(5, 7));\n  final day = int.parse(text.substring(8, 10));\n  if (year < 1 || year > 9999) throw const FormatException('Année refusée');\n  final date = DateTime.utc(year, month, day);\n  if (date.year != year || date.month != month || date.day != day) {\n    throw const FormatException('Jour inexistant');\n  }\n  return date;\n}\n\nvoid main() {\n  final first = DateTime.parse('2026-12-09T10:30:00+02:00').toUtc();\n  final second = DateTime.parse('2026-12-09T08:30:00Z');\n  print(first.toIso8601String());\n  print(first.isAtSameMomentAs(second));\n  for (final day in ['2024-02-29', '2025-02-29', '2026-13-01', '2026-1-01']) {\n    try { print(strictDay(day).toIso8601String()); }\n    on FormatException { print('Refus : \$day'); }\n  }\n  print(DateTime.parse('2020-01-42').toIso8601String().substring(0, 10));\n}\n",
      solution:
          "DateTime strictDay(String text) {\n  if (!RegExp(r'^\\d{4}-\\d{2}-\\d{2}\$').hasMatch(text)) {\n    throw const FormatException('Forme AAAA-MM-JJ requise');\n  }\n  final year = int.parse(text.substring(0, 4));\n  final month = int.parse(text.substring(5, 7));\n  final day = int.parse(text.substring(8, 10));\n  if (year < 1 || year > 9999) throw const FormatException('Année refusée');\n  final date = DateTime.utc(year, month, day);\n  if (date.year != year || date.month != month || date.day != day) {\n    throw const FormatException('Jour inexistant');\n  }\n  return date;\n}\n\nvoid main() {\n  final first = DateTime.parse('2026-12-09T10:30:00+02:00').toUtc();\n  final second = DateTime.parse('2026-12-09T08:30:00Z');\n  print(first.toIso8601String());\n  print(first.isAtSameMomentAs(second));\n  for (final day in ['2024-02-29', '2025-02-29', '2026-13-01', '2026-1-01']) {\n    try { print(strictDay(day).toIso8601String()); }\n    on FormatException { print('Refus : \$day'); }\n  }\n  print(DateTime.parse('2020-01-42').toIso8601String().substring(0, 10));\n}\n",
      task:
          "Exécute ce fichier autonome. Vérifie que les deux représentations désignent le même instant, puis prédis le jour bissextile accepté et les trois refus. Explique la dernière ligne 2020-02-11, issue d’une normalisation volontairement laissée visible.",
      independentPractice:
          "Ajoute 2000-02-29, 1900-02-29, 0000-01-01 et 9999-12-31. Garde les résultats prévus et observés. Pour un rendez-vous local, décris séparément le fuseau et la règle lors d’un changement d’heure ; ne déduis pas une durée de journée locale de 24 heures fixes.",
      question: "Pourquoi comparer les composantes après DateTime.utc ?",
      explanation:
          "Le constructeur peut déplacer une composante hors plage vers une autre date. Une différence de composantes révèle ce déplacement et le contrat strict la refuse.",
      chapter: "12 · Persistance et bibliothèque appliquée",
      typeChecks: "",
      codeLanguage: "Dart",
      answers: [
        "Pour changer le fuseau système",
        "Pour détecter une normalisation d’un jour ou mois invalide",
        "Pour rendre les années toujours bissextiles",
      ],
      objectives: ["Distinguer un instant UTC et une date civile valide"],
      documentTopics: [
        "https://api.dart.dev/dart-core/DateTime/parse.html",
        "https://api.dart.dev/dart-core/DateTime/toUtc.html",
      ],
      correct: 1,
      estimatedMinutes: 30,
      requiresPractice: true,
      supplementaryPractice: false,
      additionalQuestions: [],
      sections: [
        LessonSection(
          "Attendu",
          "2026-12-09T08:30:00.000Z ; true ; 2024-02-29T00:00:00.000Z ; Refus : 2025-02-29 ; Refus : 2026-13-01 ; Refus : 2026-1-01 ; 2020-02-11. Le calcul reste indépendant du fuseau du poste grâce aux instants avec décalage et aux constructions UTC.",
          code: "",
        ),
        LessonSection(
          "Erreur fréquente",
          "Une date qui se parse peut être normalisée. La politique de validation vient du contrat de la fonction, pas du nom parse.",
          code: "",
        ),
      ],
    ),
    Lesson(
      id: "dart-accel-schema-migration-strict",
      title: "Migrer un JSON sans perdre les champs inconnus en silence",
      body:
          "Ce programme appartient au projet Carnet révisé fourni dans l’atelier : conserver le fichier examples/json_migration.dart et projects/dart-ledger/lib/ledger.dart avec leurs chemins relatifs. Un import relatif sélectionne une autre bibliothèque ; il n’installe aucun package. jsonDecode produit une donnée extérieure sans contrat de domaine. Le décodeur conserve cette donnée sous Object?, vérifie objet, clés, types puis valeurs. Les clés inconnues sont refusées par ce format. La version v1 contient entries avec id et cents ; ces cents désignaient déjà des centimes EUR. V2 ajoute currency et revision. La migration en mémoire attribue EUR et la révision 0, sans lire ni écrire de fichier. Le record nommé de retour garde la version d’origine pour le diagnostic. Encoder produit toujours v2. Un numéro JSON 1.0, un booléen ou une version future est refusé au lieu d’être converti arbitrairement.",
      example:
          "import '../projects/dart-ledger/lib/ledger.dart';\n\nvoid main() {\n  for (final text in [\n    '{\"version\":1,\"entries\":[{\"id\":\"repas\",\"cents\":1200}]}',\n    '{\"version\":2,\"currency\":\"EUR\",\"revision\":2,\"entries\":[]}',\n    '{\"version\":1.0,\"entries\":[]}',\n    '{\"version\":1,\"entries\":[],\"unknown\":0}',\n    '{\"version\":2,\"currency\":\"USD\",\"revision\":0,\"entries\":[]}',\n  ]) {\n    try {\n      final decoded = decodeLedger(text);\n      print('v\${decoded.originalVersion} -> \${decoded.ledger.encode()}');\n    } on FormatException { print('Refus'); }\n  }\n}\n",
      starter:
          "import '../projects/dart-ledger/lib/ledger.dart';\n\nvoid main() {\n  for (final text in [\n    '{\"version\":1,\"entries\":[{\"id\":\"repas\",\"cents\":1200}]}',\n    '{\"version\":2,\"currency\":\"EUR\",\"revision\":2,\"entries\":[]}',\n    '{\"version\":1.0,\"entries\":[]}',\n    '{\"version\":1,\"entries\":[],\"unknown\":0}',\n    '{\"version\":2,\"currency\":\"USD\",\"revision\":0,\"entries\":[]}',\n  ]) {\n    try {\n      final decoded = decodeLedger(text);\n      print('v\${decoded.originalVersion} -> \${decoded.ledger.encode()}');\n    } on FormatException { print('Refus'); }\n  }\n}\n",
      solution:
          "import '../projects/dart-ledger/lib/ledger.dart';\n\nvoid main() {\n  for (final text in [\n    '{\"version\":1,\"entries\":[{\"id\":\"repas\",\"cents\":1200}]}',\n    '{\"version\":2,\"currency\":\"EUR\",\"revision\":2,\"entries\":[]}',\n    '{\"version\":1.0,\"entries\":[]}',\n    '{\"version\":1,\"entries\":[],\"unknown\":0}',\n    '{\"version\":2,\"currency\":\"USD\",\"revision\":0,\"entries\":[]}',\n  ]) {\n    try {\n      final decoded = decodeLedger(text);\n      print('v\${decoded.originalVersion} -> \${decoded.ledger.encode()}');\n    } on FormatException { print('Refus'); }\n  }\n}\n",
      task:
          "Copie le dossier d’atelier complet et lance examples/json_migration.dart depuis sa racine. Lis aussi les définitions Entry, Ledger, exactKeys et decodeLedger dans lib/ledger.dart avant de modifier le programme. Compare les cinq sorties exactes ; aucune migration de ce programme ne change les octets d’un fichier.",
      independentPractice:
          "Ajoute une v1 avec zéro dépense, un id dupliqué et une révision négative v2. Vérifie que les clés supplémentaires sont refusées même sur une dépense. Propose ensuite une v3 : décris quelle information manque pour migrer et refuse toute conversion qui l’inventerait.",
      question:
          "À quel moment les octets v1 sont-ils modifiés par decodeLedger ?",
      explanation:
          "La conversion ne fait aucun accès fichier. Une commande de sauvegarde distincte décide si elle remplace un principal après validation et préparation du précédent.",
      chapter: "12 · Persistance et bibliothèque appliquée",
      typeChecks: "",
      codeLanguage: "Dart",
      answers: [
        "À chaque lecture du champ version",
        "Dès le premier appel à jsonDecode",
        "Jamais : decodeLedger prépare seulement une valeur en mémoire",
      ],
      objectives: ["Migrer un JSON sans perdre les champs inconnus en silence"],
      documentTopics: [
        "https://api.dart.dev/dart-convert/jsonDecode.html",
        "https://api.dart.dev/dart-io/File/writeAsString.html",
      ],
      correct: 2,
      estimatedMinutes: 30,
      requiresPractice: true,
      supplementaryPractice: false,
      additionalQuestions: [],
      sections: [
        LessonSection(
          "Résultats",
          "Les deux premières lignes encodent v2 en gardant respectivement total 1200/révision 0 et liste vide/révision 2. Les trois suivantes disent Refus : version fractionnaire, clé inconnue, puis devise USD. La sortie complète est dans le reçu lié au programme exact.",
          code: "",
        ),
        LessonSection(
          "Contrat local du projet",
          "Entry expose des champs final validés. Ledger copie sa liste avec List.unmodifiable, refuse doublons et plus de 1 000 dépenses. Les montants sont des entiers de 0 à 100 000 000 ; révision de 0 à 1 000 000. La liste immuable n’est sûre ici que parce que ses Entry ne sont pas mutables.",
          code: "",
        ),
      ],
    ),
    Lesson(
      id: "dart-accel-write-acknowledgement",
      title: "Réconcilier une écriture dont la confirmation a échoué",
      body:
          "Une Future qui lève une erreur ne prouve pas que son effet externe n’a pas eu lieu. Ce fichier isole la règle avec un dépôt mémoire contrôlé ; il ne prétend écrire aucun fichier. Completer<void> fournit une Future que le test termine explicitement : entered signale le point atteint et release autorise la suite. Le service réserve busy avant await, prépare le candidat, attend write puis publie seulement après son retour normal. catch conserve l’affichage et demande une relecture ; finally libère la réserve sur succès et erreur. then attache le traitement d’erreur avant de libérer l’opération contrôlée. Le projet Carnet révisé applique cette règle à un vrai fichier et teste aussi une erreur après rename.",
      example:
          "import 'dart:async';\n\nfinal class Confirmation {\n  int visible = 1200;\n  bool busy = false;\n  bool reloadRequired = false;\n\n  Future<void> save(Future<void> Function(int) write) async {\n    if (busy || reloadRequired) throw StateError('Opération interdite');\n    busy = true;\n    final candidate = visible + 800;\n    try {\n      await write(candidate);\n      visible = candidate;\n    } catch (_) {\n      reloadRequired = true;\n      rethrow;\n    } finally { busy = false; }\n  }\n}\n\nFuture<void> main() async {\n  final model = Confirmation();\n  final entered = Completer<void>();\n  final release = Completer<void>();\n  var diskFixture = 1200; // Controlled memory fixture, not a file.\n  final pending = model.save((candidate) async {\n    entered.complete();\n    await release.future;\n    diskFixture = candidate;\n    throw StateError('Confirmation perdue après effet');\n  });\n  // Attach the error handler before completing the controlled operation.\n  final handled = pending.then<void>((_) {}, onError: (Object error) {\n    if (error is! StateError) throw error;\n  });\n  await entered.future;\n  print('Pendant : \${model.visible}');\n  try { await model.save((_) async {}); }\n  on StateError { print('Concurrent refusé'); }\n  release.complete();\n  await handled;\n  print('Mémoire : \${model.visible} ; dépôt contrôlé : \$diskFixture');\n  print('Relecture requise : \${model.reloadRequired}');\n}\n",
      starter:
          "import 'dart:async';\n\nfinal class Confirmation {\n  int visible = 1200;\n  bool busy = false;\n  bool reloadRequired = false;\n\n  Future<void> save(Future<void> Function(int) write) async {\n    if (busy || reloadRequired) throw StateError('Opération interdite');\n    busy = true;\n    final candidate = visible + 800;\n    try {\n      await write(candidate);\n      visible = candidate;\n    } catch (_) {\n      reloadRequired = true;\n      rethrow;\n    } finally { busy = false; }\n  }\n}\n\nFuture<void> main() async {\n  final model = Confirmation();\n  final entered = Completer<void>();\n  final release = Completer<void>();\n  var diskFixture = 1200; // Controlled memory fixture, not a file.\n  final pending = model.save((candidate) async {\n    entered.complete();\n    await release.future;\n    diskFixture = candidate;\n    throw StateError('Confirmation perdue après effet');\n  });\n  // Attach the error handler before completing the controlled operation.\n  final handled = pending.then<void>((_) {}, onError: (Object error) {\n    if (error is! StateError) throw error;\n  });\n  await entered.future;\n  print('Pendant : \${model.visible}');\n  try { await model.save((_) async {}); }\n  on StateError { print('Concurrent refusé'); }\n  release.complete();\n  await handled;\n  print('Mémoire : \${model.visible} ; dépôt contrôlé : \$diskFixture');\n  print('Relecture requise : \${model.reloadRequired}');\n}\n",
      solution:
          "import 'dart:async';\n\nfinal class Confirmation {\n  int visible = 1200;\n  bool busy = false;\n  bool reloadRequired = false;\n\n  Future<void> save(Future<void> Function(int) write) async {\n    if (busy || reloadRequired) throw StateError('Opération interdite');\n    busy = true;\n    final candidate = visible + 800;\n    try {\n      await write(candidate);\n      visible = candidate;\n    } catch (_) {\n      reloadRequired = true;\n      rethrow;\n    } finally { busy = false; }\n  }\n}\n\nFuture<void> main() async {\n  final model = Confirmation();\n  final entered = Completer<void>();\n  final release = Completer<void>();\n  var diskFixture = 1200; // Controlled memory fixture, not a file.\n  final pending = model.save((candidate) async {\n    entered.complete();\n    await release.future;\n    diskFixture = candidate;\n    throw StateError('Confirmation perdue après effet');\n  });\n  // Attach the error handler before completing the controlled operation.\n  final handled = pending.then<void>((_) {}, onError: (Object error) {\n    if (error is! StateError) throw error;\n  });\n  await entered.future;\n  print('Pendant : \${model.visible}');\n  try { await model.save((_) async {}); }\n  on StateError { print('Concurrent refusé'); }\n  release.complete();\n  await handled;\n  print('Mémoire : \${model.visible} ; dépôt contrôlé : \$diskFixture');\n  print('Relecture requise : \${model.reloadRequired}');\n}\n",
      task:
          "Exécute le fichier console : attends Pendant : 1200, Concurrent refusé, Mémoire : 1200 ; dépôt contrôlé : 2000, puis Relecture requise : true. Lance ensuite le projet de fichiers réels à partir de son README, avec un répertoire de laboratoire neuf.",
      independentPractice:
          "Dans le projet réel, provoque une erreur à after-commit puis vérifie que load rapproche fichier et mémoire avant un nouvel ajout. Garde un identifiant stable pour la même action. Teste qu’un retry avec le même id est refusé ; un autre id ne prouve pas qu’il s’agit d’une nouvelle dépense.",
      question:
          "Après une erreur de confirmation suivant le commit, que faut-il faire avant un nouvel ajout ?",
      explanation:
          "L’effet peut être présent sur disque alors que la mémoire est ancienne. Une relecture validée précède toute nouvelle mutation ; sinon un retry peut perdre ou doubler une opération.",
      chapter: "12 · Persistance et bibliothèque appliquée",
      typeChecks: "",
      codeLanguage: "Dart",
      answers: [
        "Relire le principal validé pour réconcilier l’état",
        "Déduire que le fichier est resté inchangé",
        "Réessayer sans lire avec un nouvel identifiant",
      ],
      objectives: ["Réconcilier une écriture dont la confirmation a échoué"],
      documentTopics: [
        "https://api.dart.dev/dart-io/File/writeAsString.html",
        "https://api.dart.dev/dart-io/File/rename.html",
        "https://api.dart.dev/dart-io/RandomAccessFile/read.html",
      ],
      correct: 0,
      estimatedMinutes: 30,
      requiresPractice: true,
      supplementaryPractice: false,
      additionalQuestions: [],
      sections: [
        LessonSection(
          "Le projet de fichier réel",
          "save écrit un candidat fermé, prépare un précédent validé puis renomme. Le service reçoit une erreur même après commit et active needsReload. Un .pending ne devient jamais valide par sa seule présence ; il bloque la prochaine écriture et reste à examiner.",
          code: "",
        ),
        LessonSection(
          "Limites à expliquer",
          "Le banc exécute des sorties logicielles contrôlées en code 91, pas une coupure électrique. Un seul processus et une instance par chemin. Le programme ne fournit pas de verrou entre processus et ne promet aucune durabilité universelle de rename ou flush.",
          code: "",
        ),
      ],
    ),
  ],
  "flutter": [
    Lesson(
      id: "flutter-accel-reconcile-after-write",
      title: "Recharger un principal après une confirmation incertaine",
      body:
          "Le cours a expliqué Future, await et les erreurs avant cet écran. Un import relatif lit un autre fichier de la même application. Le projet fournit LedgerService, son modèle et son dépôt fichier ; les lire avant de brancher l’écran, sans supposer un cours Dart extérieur. late final reçoit une valeur dans initState avant la première lecture. Le State possède cette instance pour un fichier fixe. Le modèle joint reste local à cet atelier : Entry possède un id textuel stable et des cents entiers validés par son constructeur ; Ledger protège sa List<Entry> par une copie non modifiable et refuse les ids dupliqués. Une Map JSON associe des clés String à Object?, une valeur de type inconnu ou absente ; is vérifie son type avant la lecture. Un record nommé garde budget et version d’origine. La v1 signifiait déjà des centimes EUR, v2 ajoute devise EUR et révision 0 ; decodeLedger prépare ce candidat sans écrire. Le dépôt lit par blocs bornés, écrit un candidat fermé et un précédent validé avant rename. Une révision compte les ajouts de ce service, sans verrou optimiste entre plusieurs écrivains. requestActive protège les interactions d’écran ; la réserve du service protège aussi les appels concurrents directs. await peut finir après dispose, donc mounted précède les mutations d’écran. L’effet de stockage reste indépendant de cette durée de vie. Une erreur active needsReload : le bouton de relecture reste disponible et un ajout demeure interdit jusqu’à un principal valide relu. Un temporaire orphelin exige encore une décision de récupération.",
      example:
          "// Copy dart-ledger/lib/ledger.dart beside this file in a native Flutter project.\nimport 'dart:io';\nimport 'package:flutter/material.dart';\nimport 'ledger.dart';\n\n// Pass an existing writable application data directory supplied by the host.\n// No portable directory is guessed here; web cannot use dart:io.\nclass LedgerScreen extends StatefulWidget {\n  const LedgerScreen({super.key, required this.file});\n  final File file;\n  @override State<LedgerScreen> createState() => _LedgerScreenState();\n}\n\nclass _LedgerScreenState extends State<LedgerScreen> {\n  late final LedgerService service;\n  bool requestActive = false;\n  String message = 'Chargement requis';\n  @override void initState() {\n    super.initState();\n    service = LedgerService(LedgerFile(widget.file));\n  }\n\n  Future<void> perform(Future<void> Function() operation, String success) async {\n    if (requestActive) return;\n    setState(() { requestActive = true; message = 'Opération en cours'; });\n    try {\n      await operation();\n      if (!mounted) return;\n      setState(() { message = success; });\n    } catch (error) {\n      if (!mounted) return;\n      setState(() { message = 'Échec ou confirmation incertaine ; recharger : \$error'; });\n    } finally {\n      if (mounted) setState(() { requestActive = false; });\n    }\n  }\n\n  @override Widget build(BuildContext context) => Scaffold(\n    appBar: AppBar(title: const Text('Carnet révisé')),\n    body: SafeArea(child: ListView(padding: const EdgeInsets.all(16), children: [\n      Text('Total confirmé : \${service.current?.total ?? \"non chargé\"}'),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive ? null : () => perform(service.load, 'Principal relu'),\n        child: const Text('Charger / réconcilier')),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive || service.current == null || service.needsReload\n        ? null : () => perform(() => service.add(Entry('transport', 800)), 'Écriture confirmée'),\n        child: const Text('Ajouter transport 800 une fois')),\n      const SizedBox(height: 12),\n      Semantics(liveRegion: true, child: Text(message)),\n    ])),\n  );\n}\n",
      starter:
          "// Copy dart-ledger/lib/ledger.dart beside this file in a native Flutter project.\nimport 'dart:io';\nimport 'package:flutter/material.dart';\nimport 'ledger.dart';\n\n// Pass an existing writable application data directory supplied by the host.\n// No portable directory is guessed here; web cannot use dart:io.\nclass LedgerScreen extends StatefulWidget {\n  const LedgerScreen({super.key, required this.file});\n  final File file;\n  @override State<LedgerScreen> createState() => _LedgerScreenState();\n}\n\nclass _LedgerScreenState extends State<LedgerScreen> {\n  late final LedgerService service;\n  bool requestActive = false;\n  String message = 'Chargement requis';\n  @override void initState() {\n    super.initState();\n    service = LedgerService(LedgerFile(widget.file));\n  }\n\n  Future<void> perform(Future<void> Function() operation, String success) async {\n    if (requestActive) return;\n    setState(() { requestActive = true; message = 'Opération en cours'; });\n    try {\n      await operation();\n      if (!mounted) return;\n      setState(() { message = success; });\n    } catch (error) {\n      if (!mounted) return;\n      setState(() { message = 'Échec ou confirmation incertaine ; recharger : \$error'; });\n    } finally {\n      if (mounted) setState(() { requestActive = false; });\n    }\n  }\n\n  @override Widget build(BuildContext context) => Scaffold(\n    appBar: AppBar(title: const Text('Carnet révisé')),\n    body: SafeArea(child: ListView(padding: const EdgeInsets.all(16), children: [\n      Text('Total confirmé : \${service.current?.total ?? \"non chargé\"}'),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive ? null : () => perform(service.load, 'Principal relu'),\n        child: const Text('Charger / réconcilier')),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive || service.current == null || service.needsReload\n        ? null : () => perform(() => service.add(Entry('transport', 800)), 'Écriture confirmée'),\n        child: const Text('Ajouter transport 800 une fois')),\n      const SizedBox(height: 12),\n      Semantics(liveRegion: true, child: Text(message)),\n    ])),\n  );\n}\n",
      solution:
          "// Copy dart-ledger/lib/ledger.dart beside this file in a native Flutter project.\nimport 'dart:io';\nimport 'package:flutter/material.dart';\nimport 'ledger.dart';\n\n// Pass an existing writable application data directory supplied by the host.\n// No portable directory is guessed here; web cannot use dart:io.\nclass LedgerScreen extends StatefulWidget {\n  const LedgerScreen({super.key, required this.file});\n  final File file;\n  @override State<LedgerScreen> createState() => _LedgerScreenState();\n}\n\nclass _LedgerScreenState extends State<LedgerScreen> {\n  late final LedgerService service;\n  bool requestActive = false;\n  String message = 'Chargement requis';\n  @override void initState() {\n    super.initState();\n    service = LedgerService(LedgerFile(widget.file));\n  }\n\n  Future<void> perform(Future<void> Function() operation, String success) async {\n    if (requestActive) return;\n    setState(() { requestActive = true; message = 'Opération en cours'; });\n    try {\n      await operation();\n      if (!mounted) return;\n      setState(() { message = success; });\n    } catch (error) {\n      if (!mounted) return;\n      setState(() { message = 'Échec ou confirmation incertaine ; recharger : \$error'; });\n    } finally {\n      if (mounted) setState(() { requestActive = false; });\n    }\n  }\n\n  @override Widget build(BuildContext context) => Scaffold(\n    appBar: AppBar(title: const Text('Carnet révisé')),\n    body: SafeArea(child: ListView(padding: const EdgeInsets.all(16), children: [\n      Text('Total confirmé : \${service.current?.total ?? \"non chargé\"}'),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive ? null : () => perform(service.load, 'Principal relu'),\n        child: const Text('Charger / réconcilier')),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive || service.current == null || service.needsReload\n        ? null : () => perform(() => service.add(Entry('transport', 800)), 'Écriture confirmée'),\n        child: const Text('Ajouter transport 800 une fois')),\n      const SizedBox(height: 12),\n      Semantics(liveRegion: true, child: Text(message)),\n    ])),\n  );\n}\n",
      task:
          "Dans un projet Flutter natif réservé à l’intégrateur, copie ce fichier comme lib/ledger_screen.dart et le lib/ledger.dart du projet fourni comme lib/ledger.dart. Présente LedgerScreen(file: fichier) dans MaterialApp avec un fichier réel du répertoire d’application. Le README décrit l’initialisation v1 et le raccord hôte ; aucun emplacement mobile n’est deviné.",
      independentPractice:
          "Faire exécuter par l’intégrateur les cas widget : retour pendant écriture, erreur après commit, relecture, double clic et même identifiant deux fois. Vérifier petit écran, texte agrandi et annonce réelle de Semantics liveRegion. Conserver séparément les preuves du service Dart et celles de l’écran Flutter.",
      question:
          "Quel état doit désactiver l’ajout après une erreur de confirmation ?",
      explanation:
          "mounted décrit la durée de vie du State, pas le résultat du stockage. needsReload empêche une nouvelle mutation depuis un état qui peut être antérieur au disque.",
      chapter: "12 · Persistance et bibliothèque appliquée",
      typeChecks: "",
      codeLanguage: "Dart",
      answers: [
        "needsReload tant qu’un chargement valide n’a pas réconcilié le service",
        "Uniquement le texte du bouton",
        "Aucun : mounted prouve que le disque est inchangé",
      ],
      objectives: ["Recharger un principal après une confirmation incertaine"],
      documentTopics: [
        "https://api.flutter.dev/flutter/widgets/State/mounted.html",
        "https://api.dart.dev/dart-io/File/rename.html",
        "https://api.dart.dev/dart-io/File/writeAsString.html",
      ],
      correct: 0,
      estimatedMinutes: 30,
      requiresPractice: true,
      supplementaryPractice: false,
      additionalQuestions: [],
      sections: [
        LessonSection(
          "Projet complet de modèle joint",
          "Le service réutilise le projet Dart réel avec Entry, Ledger et LedgerFile. Lire le constructeur validant, la liste non modifiable, la migration et le verrou avant l’UI. Les contrôles d’écran ne remplacent pas ces invariants.",
          code: "",
        ),
        LessonSection(
          "Plateforme et preuve",
          "dart:io vise ici le natif. Le host fournit son fichier autorisé ; un plugin de répertoire doit être versionné et vérifié séparément. Aucun Flutter/pub/test widget/build n’a été lancé dans cette remise. Les attentes d’UI restent à exécuter, même si le service Dart possède des reçus.",
          code: "",
        ),
        LessonSection(
          "Identité de démonstration",
          "Le bouton demande une seule dépense transport, avec un id fixe. Une seconde demande teste le refus du doublon. Pour de nouvelles dépenses, définir une création d’identité distincte ; changer arbitrairement l’id d’une tentative incertaine pourrait la doubler.",
          code: "",
        ),
      ],
    ),
  ],
};
