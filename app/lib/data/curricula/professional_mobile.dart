part of '../catalog.dart';

final _mobilePrograms = _withMobileTeachingSupport(const <
  String,
  ProfessionalProgram
>{
  'swift': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Console et Swift Package Manager, mode de langage Swift 6.0 ou ultérieur ; relève swift --version et la cible. '
        'Les scripts synchrones se compilent avec swiftc fichier.swift -o atelier ; sous Windows, produire atelier.exe. '
        'Le module asynchrone avec @main se compile avec swiftc -parse-as-library fichier.swift -o atelier. '
        'Le paquet de test des premiers pas exige une toolchain fournissant Testing. '
        'Les API Foundation doivent être disponibles sur la plateforme ; SwiftUI et Xcode sont étudiés séparément.',
    reference:
        'https://docs.swift.org/swift-book/documentation/the-swift-programming-language/',
    project: 'Bibliothèque et application de suivi de dépenses Swift',
    requirements: [
      'Modéliser valeurs, identités, optionnels et erreurs.',
      'Persister des données versionnées et traiter les interruptions.',
      'Gérer concurrence structurée et isolation des états.',
      'Livrer tests, documentation et paquet reproductible.',
    ],
    modules: [
      ProfessionalModule(
        'Types et mutabilité',
        'let empêche la réaffectation ; les types valeur et référence ont des comportements distincts de copie. Le domaine numérique et les unités doivent être explicites.',
        'let prix = 1200\nvar quantite = 2\nlet total = prix * quantite',
        'Ajoute print(total), puis quantite = 3 et print(total, prix * quantite). Prédis 2400 puis 2400 et 3600. Recommence avec zéro. Dans une copie, essaie de réaffecter prix et relève le diagnostic du compilateur.',
        'Une référence constante vers une classe ne rend pas toutes les propriétés de son instance immuables.',
        documentTopics: [
          'swift-book-c7e58ee1e71888afc137',
          'swift-book-4029b3efdea1feff498f',
        ],
        sections: [
          LessonSection(
            'Lire une affectation',
            'Le prix est en centimes. Swift déduit ici le type entier Int des deux nombres. Le signe = enregistre le résultat de l’expression de droite au moment où la ligne s’exécute. Si quantite change ensuite, il faut recalculer le produit. Le script fourni reste silencieux tant que tu n’ajoutes pas print.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Avec prix à 1200 et quantite à 2, tu calcules let total = prix * quantite. Tu passes ensuite quantite à 4. Qu’affiche print(total, prix * quantite) ?",
            ["4800 4800", "2400 4800", "2400 2400"],
            1,
            "total garde le résultat du premier calcul, 1200 × 2. Le produit dans print utilise la nouvelle quantité, soit 1200 × 4.",
          ),
        ],
      ),
      ProfessionalModule(
        'Optionnels et contrôle de flux',
        'Un optionnel représente une présence ou une absence. guard et if let rendent les préconditions visibles sans forcer un accès à une valeur manquante.',
        'func nomValide(_ nom: String?) -> String? {\n  guard let nom, !nom.isEmpty else { return nil }\n  return nom\n}',
        'Affiche nomValide(entree) ?? "Refus" pour nil, "", "Ada" et " ". Attends deux refus, Ada puis un espace. Dans une variante, décide si le dernier cas doit rester valide et écris le test correspondant.',
        'Forcer un déballage avec point d’exclamation peut arrêter le programme sur une absence attendue.',
        documentTopics: [
          'swift-book-4f487e9fb8f0488155a0',
          'swift-book-77f4e3c24aa173123b86',
        ],
        sections: [
          LessonSection(
            'Lire la condition de sortie',
            'String? autorise une chaîne ou nil. Le trait de soulignement permet l’appel nomValide(nil) sans étiquette. guard let nom extrait la chaîne si elle existe. La virgule demande aussi que !nom.isEmpty soit vrai. L’opérateur ?? fournit le texte à afficher en cas de nil. Un espace est un caractère.',
          ),
        ],
        questions: [
          QuizQuestion(
            "nomValide refuse nil et les chaînes vides. Si entree contient un seul espace, que vaut nomValide(entree) ?? \"Refus\" ?",
            ["Le texte « Refus »", "Une chaîne vide", "Une chaîne d’un espace"],
            2,
            "L’espace compte comme un caractère. Le test !nom.isEmpty réussit, la fonction renvoie cet espace et le repli de ?? ne sert pas.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions et closures',
        'Les noms d’arguments clarifient les appels ; les closures peuvent capturer des valeurs ou références. Le contrat précise effets, durée et résultat.',
        'func total(prix: Int, quantite: Int) -> Int { prix * quantite }\nlet doubler: (Int) -> Int = { valeur in valeur * 2 }',
        'Appelle doubler(total(prix: 300, quantite: 2)) puis recommence avec zéro. Attends 1200 puis 0. Crée ensuite deux compteurs avec la même fabrique de closures et vérifie que les appels A, A, B donnent 1, 2, 1.',
        'Une closure conservée par un objet peut participer à un cycle de références avec cet objet.',
        documentTopics: [
          'swift-book-7dd7b0166d48e29b6e38',
          'swift-book-ce5b42ba496501ec1743',
        ],
        sections: [
          LessonSection(
            'Appeler et capturer',
            'Les noms prix et quantite figurent dans l’appel. (Int) -> Int décrit une fonction qui reçoit un entier et rend un entier. Dans doubler, valeur est fourni à l’appel. Pour observer une capture, déclare var n = 0 dans une fonction qui renvoie () -> Int et retourne une closure qui incrémente n puis le renvoie. Chaque appel de la fabrique crée son propre n.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Deux appels à la fabrique créent les compteurs A et B. Chaque closure incrémente son n initialisé à 0, puis le renvoie. Que donnent les appels A(), B(), B(), A() ?",
            ["1, 1, 2, 2", "1, 2, 3, 4", "1, 1, 1, 1"],
            0,
            "Chaque appel de la fabrique crée un n distinct. B atteint 2 pendant que A reste à 1. Le dernier appel fait passer A à 2.",
          ),
        ],
      ),
      ProfessionalModule(
        'Structures, classes et enums',
        'Les structures et enums modélisent des valeurs ; une classe introduit une identité de référence. Un enum avec données associées rend des états incompatibles explicites.',
        r'''struct Depense {
  let categorie: String
  var centimes: Int
}
enum Chargement {
  case attente
  case succes([Depense])
  case echec(String)
}
let original = Depense(categorie: "Repas", centimes: 1200)
var copie = original
copie.centimes = 900
let etat = Chargement.succes([original])
switch etat {
case .attente: print("Patiente")
case .succes(let depenses): print(depenses.count)
case .echec(let message): print(message)
}
print(original.centimes, copie.centimes)''',
        'Relève 1 puis 1200 et 900. Change uniquement etat pour essayer .attente, .succes([]) et .echec("Version"). Le premier affichage doit devenir Patiente, 0 puis Version. Vérifie que la copie conserve sa propre valeur dans les trois cas.',
        'Utiliser plusieurs drapeaux indépendants permet parfois de représenter simultanément succès et échec.',
        documentTopics: [
          'swift-book-e2d862e29a3a80b655be',
          'swift-book-8f5685f2a31021135783',
          'swift-book-4029b3efdea1feff498f',
        ],
        sections: [
          LessonSection(
            'Lire les valeurs associées',
            '[Depense] est un tableau. .succes transporte ce tableau, .echec transporte un texte et .attente n’a aucune donnée à extraire. Le switch choisit un cas et let donne un nom local à sa donnée. La structure Depense est copiée à l’affectation. Avec une classe, deux variables pourraient viser la même instance.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Une Depense de 1200 centimes est copiée, puis la copie passe à 900. Avec let etat = Chargement.succes([]), qu’affichent le switch puis print(original.centimes, copie.centimes) ?",
            ["Patiente puis 1200 900", "0 puis 900 900", "0 puis 1200 900"],
            2,
            "Le cas succes contient ici un tableau vide, donc son count vaut 0. Depense est une structure et la modification de la copie laisse l’original à 1200.",
          ),
        ],
      ),
      ProfessionalModule(
        'Protocoles et génériques',
        'Un protocole énumère des opérations requises ; une structure conforme les implémente. '
            'Dans somme<D: Depot>, D désigne un type choisi par l’appelant et conforme à Depot. '
            'throws transmet les erreurs et try rend cet effet visible à chaque appel. '
            'some Depot cache un type concret unique choisi par une implémentation ; any Depot permet de stocker des types conformes différents. '
            'Commence par le contrat et la fonction générique ci-dessous avant de comparer ces deux formes.',
        r'''protocol Depot {
  func lire() throws -> [Int]
}
struct Memoire: Depot {
  let montants: [Int]
  func lire() throws -> [Int] { montants }
}
func somme<D: Depot>(_ depot: D) throws -> Int {
  var total = 0
  for montant in try depot.lire() { total += montant }
  return total
}
do {
  print(try somme(Memoire(montants: [1200, 800])))
  print(try somme(Memoire(montants: [])))
} catch { print("Lecture refusée : \(error)") }''',
        'Obtiens 2000 puis 0. Ajoute un dépôt qui lève une erreur, vérifie sa propagation sans la transformer en liste vide, puis remplace le dépôt sans changer somme. Compare some et any dans un second fichier.',
        'Un protocole qui expose tout le stockage empêche une substitution simple des dépendances.',
      ),
      ProfessionalModule(
        'Collections et Unicode',
        'Les collections Swift sont des valeurs avec optimisations de copie. String respecte des frontières de caractères ; ses indices ne sont pas de simples positions entières en octets.',
        r'''let categories = ["Repas", "🏕️", "Repas"]
let uniques = Set(categories).sorted()
let premier: String? = uniques.first
print(uniques.count)
let texte = "e\u{301}"
print(texte.count, texte.utf8.count)
if let caractere = texte.first { print(caractere) }
print(premier != nil)''',
        'Prédis 2 puis 1 et 3 pour les deux premières lignes. Compare le e suivi de l’accent combiné à "é" précomposé. Vérifie leur égalité et compte les octets de chacun. Remplace la première ligne par let categories: [String] = []. L’annotation indique le type des éléments du tableau vide. Vérifie que le test final donne false.',
        'Compter les octets UTF-8 n’équivaut pas à compter les caractères visibles.',
        documentTopics: [
          'swift-book-4c6c0de9f76a0c456041',
          'swift-book-4efba68d7142e1d47942',
        ],
        sections: [
          LessonSection(
            'Compter à deux niveaux',
            'Set ne conserve qu’un exemplaire de chaque catégorie. first est optionnel car la collection peut être vide. Dans le texte, le e et l’accent combiné forment un seul Character, représenté par trois octets UTF-8. Le même caractère précomposé en occupe deux.',
          ),
        ],
        questions: [
          QuizQuestion(
            "La chaîne texte contient un e, l’accent aigu combiné U+0301 puis un point d’exclamation. Qu’affiche print(texte.count, texte.utf8.count) ?",
            ["3 4", "2 4", "2 3"],
            1,
            "Le e et son accent forment un seul caractère sur trois octets UTF-8. Le point d’exclamation ajoute un caractère et un octet.",
          ),
        ],
      ),
      ProfessionalModule(
        'Erreurs, Codable et fichiers',
        'import Foundation fournit Data, URL et les encodeurs JSON. Codable réunit les contrats de décodage et d’encodage ; '
            'la conformité synthétisée contrôle les types, pas le domaine du montant. '
            'L’enveloppe porte une version ; on décode dans une valeur provisoire, puis on valide avant de publier ou sauvegarder. '
            'Data.write avec .atomic demande une écriture par fichier auxiliaire et remplacement ; cela ne promet ni sauvegarde historique ni résistance à toute panne matérielle.',
        r'''import Foundation
struct Depense: Codable {
  let categorie: String
  let centimes: Int
}
struct Archive: Codable {
  let version: Int
  let depenses: [Depense]
}
enum ImportErreur: Error { case version, domaine }
func lire(_ donnees: Data) throws -> Archive {
  let archive = try JSONDecoder().decode(Archive.self, from: donnees)
  guard archive.version == 1 else { throw ImportErreur.version }
  guard archive.depenses.allSatisfy({ !$0.categorie.isEmpty && $0.centimes >= 0 })
    else { throw ImportErreur.domaine }
  return archive
}
let texte = #"{"version":1,"depenses":[{"categorie":"Repas","centimes":1200}]}"#
do {
  let archive = try lire(Data(texte.utf8))
  print(archive.depenses.count)
} catch { print("Import refusé : \(error)") }''',
        'Attends 1. Essaie collection vide, montant négatif, champ absent, syntaxe cassée et version 2. Ajoute ensuite une fonction de fichier qui reçoit une URL, propage l’erreur de lecture et écrit seulement une archive validée avec .atomic ; conserve l’ancien fichier lors d’un refus de validation.',
        'try? peut effacer la distinction entre un échec de lecture et une absence métier.',
        documentTopics: [
          'https://developer.apple.com/documentation/foundation/jsondecoder/decode(_:from:)',
          'https://developer.apple.com/documentation/foundation/nsdata/writingoptions/atomic',
        ],
        sections: [
          LessonSection(
            'Distinguer lecture et validation',
            'Data contient les octets. JSONDecoder tente de reconstruire Archive et ses dépenses. allSatisfy applique la condition à chaque dépense, désignée ici par \$0. Une liste vide satisfait ce test. Pour le fichier, lis avec try Data(contentsOf: url), vérifie les octets avec lire, puis utilise try donnees.write(to: url, options: .atomic) sur une destination d’essai.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Une archive JSON de version 1 contient une seule dépense de catégorie « Repas » avec centimes égal à -5. À quelle étape la fonction lire la refuse-t-elle ?",
            [
              "Au contrôle des dépenses, avec ImportErreur.domaine",
              "Au décodage, car JSONDecoder attend un Int",
              "À aucune étape, car la version vaut 1",
            ],
            0,
            "-5 est un Int que JSONDecoder sait lire. Le contrôle allSatisfy exige ensuite au moins zéro centime pour chaque dépense.",
          ),
        ],
      ),
      ProfessionalModule(
        'ARC et durées de vie',
        'ARC gère les références fortes ; weak et unowned expriment des contrats de vie différents. Les ressources et abonnements demandent encore un propriétaire clair.',
        'final class Modele {\n  var action: (() -> Void)?\n  func preparer() { action = { [weak self] in self?.actualiser() } }\n  func actualiser() {}\n}',
        'Dans une copie, ajoute deinit { print("Libéré") } à Modele. Crée une instance dans une variable Modele?, appelle preparer puis affecte nil à la variable. Compare la trace avec et sans capture faible. Garde une référence weak de contrôle et vérifie si elle est devenue nil.',
        'unowned suppose que la référence cible existe encore et peut provoquer un arrêt si cette hypothèse est fausse.',
        documentTopics: [
          'swift-book-5f31f956428337b20462',
          'swift-book-f0223050fdab942986a9',
        ],
        sections: [
          LessonSection(
            'Suivre le propriétaire',
            'La propriété action garde la closure. Si la closure garde aussi self, l’instance reste accessible depuis elle-même. Remplace temporairement le corps de preparer par action = { self.actualiser() } pour former le cycle. Avec [weak self], self peut devenir nil et ?. saute alors l’appel. Observe la libération avec deinit et une référence faible extérieure.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Tu conserves l’action de Modele qui capture [weak self], puis tu mets à nil la dernière référence forte au modèle. Que se passe-t-il quand tu appelles l’action conservée ?",
            [
              "Le modèle a été libéré et l’appel à actualiser est ignoré.",
              "L’action a gardé le modèle en vie et appelle actualiser.",
              "Le modèle a été libéré et l’accès à self provoque un arrêt.",
            ],
            0,
            "La capture faible laisse ARC libérer le modèle. Dans la closure, self vaut alors nil et self?.actualiser() saute l’appel.",
          ),
        ],
      ),
      ProfessionalModule(
        'Concurrence structurée et acteurs',
        'async annonce une fonction susceptible de suspendre ; await marque le point possible de suspension. '
            'Un actor protège son état mutable et les appels extérieurs attendent son accès avec await. '
            'async let crée des tâches enfants attendues dans leur portée ; leur ordre de fin n’est pas garanti. '
            'L’annulation est coopérative : checkCancellation lève CancellationError si elle est demandée. '
            'Une suspension permet une autre opération sur l’acteur : revérifie les invariants après await. '
            'Fixe aussi les réglages d’isolation du projet ; async seul ne garantit pas un calcul sur un autre thread.',
        r'''actor Compteur {
  private var valeur = 0
  func ajouter() -> Int { valeur += 1; return valeur }
  func lire() -> Int { valeur }
}
@main struct Atelier {
  static func main() async throws {
    let compteur = Compteur()
    async let a = compteur.ajouter()
    async let b = compteur.ajouter()
    let valeurs = await [a, b]
    try Task.checkCancellation()
    print(valeurs.sorted())
    print(await compteur.lire())
  }
}''',
        'Compile selon la procédure @main de l’environnement : attends [1, 2] puis 2. Crée ensuite une tâche annulable avec checkCancellation avant publication, puis un dépôt qui suspend entre lecture et écriture ; démontre et corrige son résultat obsolète.',
        'L’isolation d’un acteur n’implique pas qu’une méthode reste indivisible à travers tous ses points de suspension.',
      ),
      ProfessionalModule(
        'Tests et livraison Swift',
        'Les tests vérifient valeurs, erreurs et concurrence avec dépendances contrôlées. Le paquet et les cibles documentent les plateformes et versions réellement prises en charge.',
        'swift test\nswift build -c release',
        'Dans le paquet Swift Testing des premiers pas, vérifie la somme du dépôt mémoire pour [2, 3], [] et une lecture refusée. Fais échouer volontairement la première attente, corrige-la puis exécute les deux commandes à la racine de la copie propre. Garde sorties, versions et cible de la démonstration.',
        'Un paquet compilable sur une plateforme ne prouve pas la disponibilité de toutes ses API sur une autre.',
        documentTopics: [
          'https://www.swift.org/getting-started/library-swiftpm/',
        ],
        sections: [
          LessonSection(
            'Préparer le paquet',
            'Place le protocole, le dépôt et somme dans la cible de bibliothèque sous Sources. Laisse les appels et les print dans la démonstration. Dans la cible Tests, importe Testing puis le module testé comme aux premiers pas. Un test peut déclarer throws et comparer le résultat avec #expect. swift test lance les tests. Le second appel construit la configuration de livraison.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Un test Swift Testing attend 6 pour la somme du dépôt [2, 3]. Le paquet compile et les autres tests passent. Quel résultat attends-tu à la racine du paquet ?",
            [
              "swift test réussit et swift build -c release signale la mauvaise somme.",
              "Les deux commandes signalent la même attente en échec.",
              "swift test signale l’échec et swift build -c release peut réussir.",
            ],
            2,
            "swift test exécute #expect et compare 5 à 6. La commande de construction en mode release peut produire le paquet sans exécuter ce test.",
          ),
        ],
      ),
    ],
  ),
  'swiftui': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Le cours reprend les bases Swift dans ses premiers pas ; aucun autre cours obligatoire. '
        'Mac, Xcode et SDK Apple dont les versions sont relevées. Les extraits NavigationStack et Task.sleep(for:) ciblent iOS 16 ou ultérieur ; '
        'Observation avec @Observable demande iOS 17 si tu l’ajoutes, mais aucun extrait de ce parcours ne l’utilise. '
        'Crée un projet App SwiftUI puis remplace ContentView.swift pour chaque exemple complet. '
        'Le simulateur permet les essais d’écran ; VoiceOver, gestes, stockage, cycle de vie et performance demandent des essais documentés sur la cible.',
    reference: 'https://developer.apple.com/documentation/swiftui',
    project: 'Application de suivi de dépenses SwiftUI',
    requirements: [
      'Composer écrans, navigation et formulaires accessibles.',
      'Définir propriété de l’état et identité des listes.',
      'Traiter chargements, persistance, annulation et erreurs.',
      'Tester tailles de texte, usages réels et build de livraison.',
    ],
    modules: [
      ProfessionalModule(
        'Vues et composition',
        'Une View décrit une valeur d’interface et son body compose d’autres vues. Les modificateurs produisent des vues dérivées dont l’ordre influence le résultat.',
        'import SwiftUI\nstruct ContentView: View {\n  var body: some View { Text("Dépenses").padding().background(.thinMaterial) }\n}',
        'Extrais le texte dans une vue Titre avec une entrée let libelle: String. Compare deux exemplaires avec les mêmes mots et inverse padding et background sur le second. Repère la surface couverte par le fond, puis recommence avec un libellé sur deux lignes.',
        'Traiter body comme un événement de montage unique mène à des effets répétés.',
        documentTopics: [
          'swiftui-manual-4e7354697a62abe3e8d5',
          'https://developer.apple.com/documentation/swiftui/configuring-views',
        ],
        sections: [
          LessonSection(
            'Construire la vue',
            'ContentView est un type de vue et body est une propriété calculée. some View indique que le résultat est un type précis de vue. padding ajoute une marge intérieure autour de Text. background couvre ce qui le précède. L’ordre des deux appels décide donc si la marge reçoit le fond.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Deux titres affichent « Dépenses ». Le premier applique .padding().background(.thinMaterial), le second .background(.thinMaterial).padding(). Où le fond couvre-t-il aussi la marge intérieure ?",
            [
              "Sur le premier titre uniquement",
              "Sur le second titre uniquement",
              "Sur les deux titres",
            ],
            0,
            "background couvre la vue obtenue à ce stade. Sur le premier titre, padding a déjà agrandi la surface. Sur le second, la marge vient après le fond.",
          ),
        ],
      ),
      ProfessionalModule(
        'Disposition et tailles proposées',
        'Les conteneurs proposent des tailles et les enfants répondent avec leurs besoins. Piles, grilles et préférences de taille doivent supporter texte long et tailles dynamiques.',
        'import SwiftUI\nstruct ContentView: View {\n  var body: some View {\n    ScrollView {\n      VStack(alignment: .leading, spacing: 12) {\n        Text("Mes dépenses").font(.title)\n        Text("Un résumé lisible, même lorsque le texte grandit.").fixedSize(horizontal: false, vertical: true)\n      }.padding()\n    }\n  }\n}',
        'Répète la phrase trois fois dans le second Text. Compare portrait, paysage et la plus grande taille de texte accessible. Vérifie que la dernière phrase reste lisible en faisant défiler. Dans une copie, ajoute .frame(height: 20) après fixedSize. Observe le débordement éventuel, puis ajoute .clipped() pour couper le texte aux bords du cadre. Retire ces deux modificateurs et retrouve la phrase entière.',
        'Une hauteur fixe pour un texte peut couper le contenu lorsque l’utilisateur augmente sa taille.',
        documentTopics: [
          'swiftui-manual-274a04af3ad4ea913460',
          'https://developer.apple.com/documentation/swiftui/view/fixedsize(horizontal:vertical:)',
        ],
        sections: [
          LessonSection(
            'Lire la proposition de taille',
            'VStack empile les vues et spacing fixe l’écart entre elles. Le texte garde la largeur proposée. fixedSize(horizontal: false, vertical: true) lui laisse demander la hauteur idéale pour cette largeur. ScrollView permet d’atteindre les lignes qui dépassent la hauteur disponible.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans la ScrollView verticale, le résumé devient trop long pour une ligne. Avec fixedSize(horizontal: false, vertical: true), comment le texte utilise-t-il la place proposée ?",
            [
              "Il demande la largeur d’une seule ligne, même au-delà de l’écran.",
              "Il réduit la police pour tenir dans la hauteur d’une ligne.",
              "Il passe à la ligne et demande la hauteur de toutes les lignes.",
            ],
            2,
            "Le texte accepte la largeur proposée et demande sa hauteur idéale pour cette largeur. Le défilement permet ensuite d’atteindre les dernières lignes.",
          ),
        ],
      ),
      ProfessionalModule(
        'État et liaisons',
        'State possède un état local lié à l’identité de la vue. Binding donne un accès contrôlé à un état possédé ailleurs ; les modèles observables ont leur propre durée de vie.',
        r'''import SwiftUI
struct Editeur: View {
  @Binding var nom: String
  var body: some View { TextField("Catégorie", text: $nom) }
}
struct ContentView: View {
  @State private var nom = ""
  var body: some View {
    Form {
      Editeur(nom: $nom)
      Text("Catégorie : \(nom)")
    }
  }
}''',
        'Choisis un propriétaire pour chaque valeur et crée un formulaire sans copies d’état divergentes.',
        'Réinitialiser un modèle à chaque recalcul de body perd son état et ses opérations.',
      ),
      ProfessionalModule(
        'Listes et identité',
        'ForEach associe les éléments à une identité stable. L’identité pilote aussi la conservation de l’état et les transitions.',
        r'''import SwiftUI
struct Depense: Identifiable {
  let id: Int
  let categorie: String
}
struct ContentView: View {
  @State private var depenses = [Depense(id: 1, categorie: "Repas"),
                                Depense(id: 2, categorie: "Repas")]
  var body: some View {
    List {
      ForEach(depenses) { depense in Text(depense.categorie) }
        .onDelete { indices in depenses.remove(atOffsets: indices) }
    }.toolbar { EditButton() }
  }
}''',
        'Affiche les identifiants des deux Repas et ajoute un bouton qui appelle depenses.reverse(). Inverse les lignes, supprime la première visible et vérifie qu’il reste l’ID 1. Construis ensuite une édition avec un brouillon. Essaie Annuler puis Valider et vérifie que seule la validation change le libellé. Supprime enfin la dernière ligne.',
        'Utiliser un identifiant régénéré à chaque rendu recrée les lignes et leurs états.',
        documentTopics: [
          'swiftui-manual-e68fd48657f977512e7c',
          'https://developer.apple.com/documentation/swiftui/foreach',
          'https://developer.apple.com/documentation/swiftui/dynamicviewcontent/ondelete(perform:)',
        ],
        sections: [
          LessonSection(
            'Reconnaître une ligne après le tri',
            'Les deux libellés sont identiques. ForEach distingue les lignes par id. onDelete fournit des positions dans l’ordre affiché. Ici, le tableau alimente directement la liste. Si tu tries une copie, retrouve d’abord les identifiants à supprimer. Pour afficher le bouton d’édition, entoure la liste et sa barre d’outils d’une NavigationStack. Le geste de suppression permet aussi le premier essai.',
          ),
          LessonSection(
            'Modifier sans perdre l’identité',
            'EditButton active le mode d’édition de la liste. Pour renommer une dépense, ajoute à ContentView deux propriétés @State, un identifiant Int? initialisé à nil et un brouillon String vide. Un bouton sur la ligne mémorise son id et copie sa catégorie dans le brouillon. Lie un TextField à ce brouillon. Annuler remet l’identifiant à nil. Pour valider, retrouve la position actuelle de cet id avec firstIndex(where:). Si la ligne existe encore, remplace la valeur par une nouvelle Depense avec le même id et la catégorie saisie. Les propriétés let de l’ancienne valeur restent immuables.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le tableau contient deux « Repas » d’ID 1 et 2. ForEach affiche une copie triée dans l’ordre 2, 1. onDelete reçoit la position 0. Que faut-il retirer du tableau d’origine ?",
            [
              "La dépense d’ID 1, à la position 0 du tableau d’origine",
              "La dépense d’ID 2, à la position 0 de la copie affichée",
              "Les deux dépenses dont le libellé est « Repas »",
            ],
            1,
            "La position reçue correspond à l’ordre affiché. On y lit l’ID 2, puis on retire cet ID du tableau d’origine pour conserver le bon « Repas ».",
          ),
        ],
      ),
      ProfessionalModule(
        'Navigation et présentation',
        'NavigationStack représente un parcours ; sheets et alertes répondent à des interactions distinctes. La fermeture et les données transmises doivent être cohérentes avec le modèle.',
        r'''import SwiftUI
enum Route: Hashable { case ajout, detail(Int) }
struct ContentView: View {
  var body: some View {
    NavigationStack {
      List {
        NavigationLink("Ajouter", value: Route.ajout)
        NavigationLink("Dépense 1", value: Route.detail(1))
      }
      .navigationTitle("Budget")
      .navigationDestination(for: Route.self) { route in
        switch route {
        case .ajout: Text("Nouvelle dépense")
        case .detail(let id): Text("Dépense \(id)")
        }
      }
    }
  }
}''',
        'Construis liste, détail et ajout avec retour arrière et restauration du parcours.',
        'Mélanger plusieurs sources de vérité de navigation produit des écrans déconnectés de l’état.',
      ),
      ProfessionalModule(
        'Formulaires et accessibilité',
        'Un formulaire doit expliquer le champ, permettre de corriger et annoncer le refus sans perdre la saisie. '
            'Int(texte) renvoie un optionnel : guard let exige une conversion réussie puis un montant positif. '
            'Le clavier numérique aide la saisie mais ne la valide pas. Labels, focus et tailles dynamiques font partie de la tâche avec les technologies d’assistance.',
        r'''import SwiftUI
struct ContentView: View {
  @State private var centimes = ""
  @State private var message = ""
  @AccessibilityFocusState private var resultatAuFocus: Bool
  private func enregistrer() {
    guard let montant = Int(centimes), montant > 0 else {
      message = "Saisis un nombre entier de centimes supérieur à zéro."
      resultatAuFocus = true
      return
    }
    resultatAuFocus = false
    message = "Montant accepté : \(montant) centimes ; pas encore sauvegardé."
  }
  var body: some View {
    Form {
      TextField("Montant en centimes", text: $centimes).keyboardType(.numberPad)
      Button("Vérifier", action: enregistrer)
      Text(message)
        .accessibilityIdentifier("resultat")
        .accessibilityFocused($resultatAuFocus)
    }
  }
}''',
        'Saisis du texte vide, 0 puis 12. Vérifie deux refus avec saisie conservée puis un message d’acceptation qui ne promet aucune sauvegarde. À grande taille, écoute le champ, active Vérifier et fais lire le résultat avec VoiceOver. Note si une action supplémentaire est nécessaire pour trouver l’erreur.',
        'Un symbole visuel seul peut ne pas donner un nom compréhensible à une action.',
        documentTopics: [
          'https://developer.apple.com/documentation/swiftui/view/accessibilityidentifier(_:)',
          'https://developer.apple.com/documentation/swiftui/accessibilityfocusstate',
        ],
        sections: [
          LessonSection(
            'Vérifier une annonce',
            'Le contrôle Int tolère seulement une conversion réussie et le test montant > 0 exclut zéro. L’identifiant resultat permet de retrouver le Text dans un test. À lui seul, il ne demande aucune annonce. Pour guider VoiceOver, relie le message à une propriété @AccessibilityFocusState par accessibilityFocused et demande le focus quand le refus devient visible.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Après la saisie de 0, le test retrouve l’erreur avec l’identifiant resultat. VoiceOver reste sur le bouton Vérifier. Comment demander le déplacement du focus vers le message ?",
            [
              "Donner le texte complet de l’erreur à accessibilityIdentifier",
              "Lier le message à @AccessibilityFocusState et lui donner le focus au refus",
              "Redonner le focus de saisie au TextField qui contient le zéro",
            ],
            1,
            "L’identifiant aide le test à retrouver le texte. Avec accessibilityFocused, la vue peut demander à VoiceOver de rejoindre le message dès qu’il apparaît.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tâches et chargements',
        'task(id:) relance le travail si son identifiant change et demande l’annulation de la tâche précédente. '
            'L’annulation est coopérative : sleep peut lever CancellationError ; checkCancellation vérifie encore avant de publier. '
            'Dans cette vue, l’état est modifié dans le contexte principal de SwiftUI. '
            'Avec une API qui ignore l’annulation, il faut aussi comparer une génération ou l’identité avant publication.',
        r'''import SwiftUI
struct ContentView: View {
  @State private var identifiant = 1
  @State private var message = "En attente"
  var body: some View {
    VStack {
      Text(message)
      Button("Changer") { identifiant += 1 }
    }
    .task(id: identifiant) {
      let demande = identifiant
      message = "Chargement \(demande)"
      do {
        try await Task.sleep(for: .milliseconds(150))
        try Task.checkCancellation()
        guard demande == identifiant else { return }
        message = "Résultat \(demande)"
      } catch is CancellationError {
        // Une tâche remplacée ne doit pas effacer le message de la nouvelle.
      } catch { message = "Erreur : \(error)" }
    }
  }
}''',
        'Au repos, attends Résultat 1. Allonge le délai à deux secondes, touche Changer deux fois et attends Résultat 3 sans retour à 1 ou 2. Provoque ensuite un échec pour la demande 3, puis relance avec 4. Vérifie que seule la dernière demande peut afficher une erreur ou un résultat.',
        'Une réponse ancienne peut remplacer les données de la sélection actuelle si son identité n’est pas vérifiée.',
        documentTopics: [
          'https://developer.apple.com/documentation/swiftui/view/task(id:name:priority:file:line:_:)',
          'swiftui-manual-9a9963e2dd2ab6ce0178',
        ],
        sections: [
          LessonSection(
            'Provoquer une erreur contrôlée',
            'Le délai simule une attente. Il ne contacte aucun serveur. Pour tester le chemin d’échec, déclare enum Panne: Error { case essai } et place if demande == 3 { throw Panne.essai } après le contrôle d’identité. Si tu remplaces ce délai par un service externe, vérifie aussi l’identité et l’annulation dans le catch avant de publier son message.',
          ),
        ],
        questions: [
          QuizQuestion(
            "La demande 2 affiche déjà « Chargement 2 » quand la tâche 1 reçoit CancellationError. Quel texte doit rester visible juste après le passage dans son catch ?",
            ["Chargement 2", "En attente", "Erreur de chargement 1"],
            0,
            "Le changement d’identifiant a lancé la tâche 2. Le catch réservé à l’annulation de la tâche 1 laisse le message de la nouvelle demande intact.",
          ),
        ],
      ),
      ProfessionalModule(
        'Persistance et frontières',
        'Le modèle persistant et la présentation ont des responsabilités distinctes. Les données décodées ou migrées doivent satisfaire les invariants avant affichage et modification.',
        r'''// Fonction de modèle : fichier Depot.swift, séparé du body.
import Foundation
struct ArchiveBudget: Codable {
  let version: Int
  let centimes: [Int]
}
enum ErreurBudget: Error { case format }
func chargerBudget(url: URL) throws -> ArchiveBudget {
  let donnees = try Data(contentsOf: url)
  let archive = try JSONDecoder().decode(ArchiveBudget.self, from: donnees)
  guard archive.version == 1, archive.centimes.allSatisfy({ $0 >= 0 })
    else { throw ErreurBudget.format }
  return archive
}''',
        'Dans une cible de tests, appelle chargerBudget sur de petits fichiers temporaires. Vérifie que la version 1 accepte [0, 12] et [], puis refuse [-1], une version 2 et du JSON tronqué. Compare aussi un chemin inexistant. Une erreur doit conserver le budget précédent et permettre une nouvelle lecture corrigée.',
        'Afficher une liste vide après une erreur de stockage peut faire croire que les données ont disparu.',
        documentTopics: [
          'https://developer.apple.com/documentation/foundation/data/init(contentsof:options:)',
          'https://developer.apple.com/documentation/foundation/jsondecoder/decode(_:from:)',
          'https://developer.apple.com/documentation/foundation/nsdata/writingoptions/atomic',
        ],
        sections: [
          LessonSection(
            'Préparer les fichiers',
            'Une URL de fichier désigne un emplacement. Écris d’abord {"version":1,"centimes":[0,12]} en UTF-8 dans un dossier de test. Data(contentsOf:) lit les octets de façon synchrone. Appelle la fonction depuis le test, hors de body. try propage les erreurs et do/catch permet de distinguer fichier inaccessible, décodage impossible et ErreurBudget.format.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Chaque essai part d’un budget affiché de [12]. On charge une archive de version 1 contenant [] dans le premier essai et [0, -1] dans le second. Quel budget afficher dans chaque cas ?",
            ["[12] dans les deux cas", "[] puis [0]", "[] puis [12]"],
            2,
            "La liste vide respecte la règle. Dans le second essai, -1 fait échouer la validation de toute l’archive. Le budget précédent reste donc [12].",
          ),
        ],
      ),
      ProfessionalModule(
        'Gestes, transitions et performance',
        'Le mouvement doit suivre un changement compréhensible et respecter Reduce Motion. Les mesures d’Instruments identifient calculs, allocations et mises à jour coûteuses.',
        r'''import SwiftUI
struct ContentView: View {
  @Environment(\.accessibilityReduceMotion) private var reduire
  @State private var details = false
  var body: some View {
    VStack {
      Button("Afficher les détails") {
        withAnimation(reduire ? nil : .easeOut(duration: 0.15)) { details.toggle() }
      }
      if details { Text("Dépenses de la semaine").transition(.opacity) }
    }
  }
}''',
        'Sur appareil, active deux fois le bouton avec Réduire les animations désactivé, puis activé. Vérifie dans les deux modes que le détail apparaît puis disparaît. Compare les traces Instruments sur le même trajet et repère un recalcul de body avant d’en modifier le coût.',
        'Animer chaque changement de données peut ralentir la lecture et masquer le résultat utile.',
        documentTopics: [
          'https://developer.apple.com/documentation/swiftui/environmentvalues/accessibilityreducemotion',
          'https://developer.apple.com/documentation/xcode/understanding-and-improving-swiftui-performance',
        ],
        questions: [
          QuizQuestion(
            "L’option Réduire les animations est activée et details vaut false. Que voit-on après deux appuis successifs sur « Afficher les détails » dans l’exemple ?",
            [
              "Le détail apparaît puis disparaît avec un fondu de 0,15 seconde.",
              "Le détail apparaît puis disparaît sans le fondu de 0,15 seconde.",
              "Le détail reste masqué lors des deux appuis.",
            ],
            1,
            "Quand reduire vaut true, withAnimation reçoit nil. Le bouton exécute toujours details.toggle() et inverse donc la visibilité à chaque appui.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et livraison SwiftUI',
        'Les previews aident à explorer les états ; les tests vérifient règles et parcours réels. La livraison fixe cibles, configuration, ressources et conditions de fonctionnement hors ligne.',
        r'''// Dans la cible de tests UI, avec le formulaire du module 6 au démarrage.
import XCTest

final class MontantUITests: XCTestCase {
    func testMontant() {
        let app = XCUIApplication()
        app.launch()
        let champ = app.textFields["Montant en centimes"]
        let resultat = app.staticTexts["resultat"]
        let verifier = app.buttons["Vérifier"]
        XCTAssertTrue(champ.waitForExistence(timeout: 5))
        verifier.tap()
        XCTAssertTrue(resultat.waitForExistence(timeout: 3))
        XCTAssertTrue(resultat.label.contains("supérieur à zéro"))
        champ.tap()
        champ.typeText("12")
        verifier.tap()
        XCTAssertTrue(resultat.label.contains("12 centimes"))
    }
}''',
        'Ajoute une cible de tests UI et lance l’application avec XCUIApplication().launch(). Rejoue un montant refusé puis corrigé. Recherche le résultat par son identifiant et vérifie son texte. Dans la version dotée du stockage, ajoute, relance, supprime puis relance. Conserve les résultats par version du système et par appareil.',
        'Une preview correcte ne remplace pas l’essai du clavier, du stockage et du cycle de vie réel.',
        documentTopics: [
          'https://developer.apple.com/documentation/xcode/organizing-tests-to-improve-feedback',
          'https://developer.apple.com/documentation/xcuiautomation/xcuiapplication',
        ],
        questions: [
          QuizQuestion(
            "Un test UI trouve la liste vide après une suppression et une relance. Quelle observation préalable permet d’écarter le cas où l’ajout n’a jamais été sauvegardé ?",
            [
              "Retrouver la dépense après une première relance, avant de la supprimer",
              "Retrouver le message d’acceptation juste après la saisie du montant",
              "Retrouver la dépense dans la liste avant de quitter la première fois",
            ],
            0,
            "La première relance vérifie que la dépense a bien été conservée. Son absence après la suppression et la seconde relance devient alors un résultat utile.",
          ),
        ],
      ),
    ],
  ),
  'dart': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Exemples console compatibles Dart 3.10.3, exécutés comme fichiers autonomes avec le SDK relevé par dart --version. '
        'dart:io et dart:isolate concernent ici la VM native, pas une page web. '
        'Le projet de package:test des premiers pas cible explicitement Dart >=3.11 et test 1.32.0 ; '
        'un SDK 3.10 ne peut pas l’exécuter et doit conserver ce blocage. Les vérifications natives sans dépendance restent distinctes. '
        'Sépare API Dart, API Flutter et bibliothèques tierces.',
    reference: 'https://dart.dev/language',
    project: 'Bibliothèque de budget et importateur Dart',
    requirements: [
      'Définir types, nullabilité et invariants de données.',
      'Gérer fichiers, JSON, erreurs et transformations.',
      'Traiter Future, Stream et calculs isolés avec annulation adaptée.',
      'Livrer package, tests, documentation et outil CLI.',
    ],
    modules: [
      ProfessionalModule(
        'Types et valeurs',
        'Dart infère des types statiques ; final autorise une affectation tandis que const exige une valeur constante. La mutabilité de l’objet reste distincte de celle de la référence.',
        'void main() {\n  final noms = <String>["Ada"];\n  noms.add("Lin");\n  const limite = 10;\n  print(noms);\n  print(limite);\n}',
        'Attends [Ada, Lin] puis 10. Essaie séparément de réaffecter noms, de modifier une liste const et de changer le type inféré ; distingue le diagnostic statique du refus de mutation à l’exécution.',
        'Une liste référencée par final reste mutable si elle n’est pas créée comme liste constante ou protégée.',
        documentTopics: ['dart-language-5ca8a6b585fcb651710a'],
        questions: [
          QuizQuestion(
            "Avec final noms = <String>[\"Ada\"], tu exécutes noms.add(\"Lin\"). Dans une seconde version, tu remplaces cet appel par noms = <String>[\"Lin\"]. Que donnent les deux essais ?",
            [
              "L’analyse refuse add et la nouvelle affectation.",
              "add donne [Ada, Lin] et l’analyse refuse la nouvelle affectation.",
              "add donne [Ada, Lin] et la nouvelle affectation donne [Lin].",
            ],
            1,
            "final lie noms à une seule liste. Cette liste accepte add, mais affecter une autre liste au même nom est interdit.",
          ),
        ],
      ),
      ProfessionalModule(
        'Null safety et motifs',
        'String? autorise une chaîne ou null ; ?? fournit un repli pour null uniquement. '
            'int.tryParse renvoie int? : zéro est un entier présent et un texte illisible produit null. '
            'Le test local valeur != null permet ensuite les calculs par promotion de type. '
            'Un motif avec if (entree case int n) reconnaît un type et lie sa valeur ; il ne convertit pas une chaîne en entier. '
            'Le point d’exclamation promet une présence et peut échouer à l’exécution ; il ne valide pas une entrée.',
        r'''String afficher(String? nom) => nom ?? 'Invité';
void main() {
  for (final texte in ['0', '12', 'dragon', '']) {
    final valeur = int.tryParse(texte);
    print(valeur == null ? 'Invalide' : 'Valeur : $valeur');
  }
  final Object? entree = 3;
  if (entree case int n) { print(n + 1); }
  print(afficher(null));
}''',
        'Attends Valeur : 0, Valeur : 12, deux refus Invalide, 4 puis Invité. Compare nom null et chaîne vide. Essaie un booléen comme entree : le motif ne doit pas entrer et aucune conversion forcée ne doit être ajoutée.',
        'Le repli sur zéro peut masquer une erreur de conversion qui devrait être signalée.',
      ),
      ProfessionalModule(
        'Fonctions et paramètres',
        'Les paramètres nommés et required rendent les contrats lisibles. Les fonctions sont des valeurs et leurs captures doivent garder une durée de vie comprise.',
        r'''int total({required int prix, required int quantite}) {
  if (prix < 0 || quantite < 0) throw ArgumentError('Valeurs négatives');
  return prix * quantite;
}
void main() {
  print(total(prix: 1200, quantite: 2));
  print(total(prix: 1200, quantite: 0));
  try { total(prix: 1200, quantite: -1); }
  on ArgumentError { print('Refus'); }
}''',
        'Attends 2400, 0 puis Refus. Retire provisoirement quantite de l’appel : l’analyse doit signaler le paramètre required manquant. Crée ensuite une fonction de transformation reçue en paramètre et garde l’affichage à l’extérieur du calcul.',
        'Un paramètre nommé ne remplace pas la validation de son domaine.',
        documentTopics: ['dart-language-99370d36923bd083bd59'],
        sections: [
          LessonSection(
            'Isoler un paramètre fonction',
            'Dans les accolades, required impose la présence d’un argument nommé. Le test sur la valeur refuse séparément les nombres négatifs. Pour la variante, ajoute int appliquer(int n, int Function(int) f) => f(n) * 2; en dehors de main. Avec appliquer(3, (n) => n + 1), attends 8. Changer uniquement la fonction reçue en (n) => n doit donner 6.',
          ),
        ],
        questions: [
          QuizQuestion(
            "La fonction total exige les paramètres nommés prix et quantite et refuse les valeurs négatives. Quel appel passe l’analyse puis déclenche le bloc on ArgumentError de l’exemple ?",
            [
              "total(prix: 4)",
              "total(prix: 4, quantite: 0)",
              "total(prix: 4, quantite: -1)",
            ],
            2,
            "-1 est bien un int fourni à quantite, mais la fonction le refuse au moment du calcul. Oublier quantite est une erreur d’analyse et zéro donne un total nul.",
          ),
        ],
      ),
      ProfessionalModule(
        'Collections et généricité',
        'List<T> garde l’ordre, Set<T> l’unicité et Map<K,V> une association par clé. '
            'T est un paramètre de type : premier<T> garde le type de son entrée et rend T? pour le cas vide. '
            'where et map produisent un Iterable paresseux, recalculé lors du parcours ; toList matérialise une copie à cet instant. '
            'List.unmodifiable protège la liste exposée, mais ne rend pas automatiquement immuables ses objets imbriqués.',
        r'''T? premier<T>(List<T> valeurs) => valeurs.isEmpty ? null : valeurs.first;
void main() {
  final source = <int>[1, 2, 2];
  final vue = source.where((n) => n.isEven);
  final copie = vue.toList();
  source.add(4);
  print(vue.toList());
  print(copie);
  print(source.toSet().length);
  print(premier(<String>[]));
}''',
        'Attends [2, 2, 4], [2, 2], 3 puis null. Regroupe ensuite des dépenses par catégorie dans une Map sans modifier leur liste source. Compare coût, ordre et gestion des doublons, puis essaie de modifier une List.unmodifiable et traite le refus attendu.',
        'Conserver un Iterable paresseux sur une source modifiée peut changer le résultat d’une lecture ultérieure.',
      ),
      ProfessionalModule(
        'Classes et types fermés',
        'Une classe regroupe champs, constructeur et méthodes ; extends réutilise un type de base. '
            'sealed limite les sous-types directs à la bibliothèque et permet un switch exhaustif. '
            'Le motif Succes(:final valeurs) lit le champ nommé et lie une variable. '
            'Une copie non modifiable de la liste évite que l’appelant change les données après construction. '
            'Par défaut les objets de classe se comparent par identité ; une égalité métier exige == et hashCode cohérents.',
        r'''sealed class Chargement {}
class Attente extends Chargement {}
class Succes extends Chargement {
  final List<int> valeurs;
  Succes(List<int> source) : valeurs = List.unmodifiable(source);
}
class Echec extends Chargement {
  final String message;
  Echec(this.message);
}
String decrire(Chargement etat) => switch (etat) {
  Attente() => 'Patiente',
  Succes(:final valeurs) => '${valeurs.length} valeurs',
  Echec(:final message) => 'Erreur : $message',
};

void main() {
  for (final etat in <Chargement>[Attente(), Succes([]), Echec('Fichier')]) {
    print(decrire(etat));
  }
}''',
        'Attends Patiente, 0 valeurs puis Erreur : Fichier. Retire une branche et observe le refus d’exhaustivité. Ajoute ensuite un succès contenant deux montants, modifie sa liste d’origine et vérifie que le résultat construit conserve deux valeurs.',
        'Une classe immuable en surface peut encore exposer une liste interne mutable.',
      ),
      ProfessionalModule(
        'Erreurs et données externes',
        'import dart:convert fournit jsonDecode, dont le résultat n’a pas encore les garanties du domaine. '
            'Un motif de Map vérifie ici la présence des champs version et centimes ; int version et int montant exigent que leurs valeurs satisfassent le type int de la cible, sans convertir une chaîne en nombre. '
            'La garde exige ensuite version == 1 et montant >= 0. Sur la VM native, utilisée sur desktop ou Android, int et double sont distincts : le motif constant 1 compare par égalité et peut accepter le double 1.0, tandis que le motif int version le refuse avant la garde. '
            'Sur une cible JavaScript, un nombre sans partie fractionnaire peut satisfaire int et double : après décodage JSON, version: 1.0 et centimes: 0.0 peuvent donc être acceptés par le même parseur. Cette différence vient de la représentation numérique de la cible et ne constitue pas une erreur du langage ou du motif typé. '
            'Une valeur JSON décodée ne conserve pas forcément la forme écrite 1 plutôt que 1.0 sur JavaScript. Si un protocole impose une écriture numérique exacte, définis ce contrat séparément et utilise une analyse lexicale structurée du JSON avant conversion, ou un autre format explicitement convenu ; un simple test de type après décodage ne suffit pas. '
            'La correspondance accepte les autres clés : un format qui les interdit doit aussi contrôler keys. '
            'FormatException représente le refus attendu ; on FormatException ne masque pas un autre défaut de programme.',
        r'''import 'dart:convert';
int lireMontant(String texte) {
  final Object? donnees = jsonDecode(texte);
  if (donnees case {'version': int version, 'centimes': int montant}
      when version == 1 && montant >= 0) {
    return montant;
  }
  throw const FormatException('Version ou montant invalide');
}
void main() {
  for (final texte in ['{"version":1,"centimes":0}',
      '{"version":1,"centimes":-1}', '{"version":2}', '{']) {
    try { print(lireMontant(texte)); }
    on FormatException { print('Refus'); }
  }
}''',
        'Attends 0 puis trois Refus. Essaie champ manquant, booléen, fraction, montant positif et clé supplémentaire. Ajoute un rapport qui distingue erreur de syntaxe, version et domaine sans remplacer l’erreur par zéro. Sur la VM native, vérifie explicitement que version: 1.0, version: true, version: 2, centimes: 0.0 et centimes: -1 sont refusés ; version: 1 avec un montant entier positif ou nul reste accepté, même avec une clé supplémentaire. Ces attendus visent la VM native sur desktop ou Android ; relève séparément les plateformes réellement exécutées. Compare ensuite les trois documents version: 1 / centimes: 0, version: 1.0 / centimes: 0 et version: 1 / centimes: 0.0 avec le même code compilé en JavaScript : les trois peuvent être acceptés sur cette cible. Note compilateur, moteur et résultats sans transformer une exécution dans Node en essai de navigateur ou d’appareil. Explique la différence entre valider une valeur numérique et imposer son écriture dans le texte JSON ; pour cette seconde exigence, spécifie un autre contrat explicite ou une analyse lexicale structurée avant conversion.',
        'Un cast forcé d’un champ JSON ne constitue pas une validation de contrat.',
        documentTopics: [
          'https://dart.dev/language/pattern-types#constant',
          'https://dart.dev/language/pattern-types#variable',
          'https://dart.dev/language/pattern-types#map',
          'https://dart.dev/resources/language/number-representation#types-and-type-checking',
        ],
        sections: [
          LessonSection(
            'Documentation',
            'Dart, Google et contributeurs — Pattern types, sections Constant, Variable et Map : '
                'https://dart.dev/language/pattern-types#constant ; '
                'https://dart.dev/language/pattern-types#variable ; '
                'https://dart.dev/language/pattern-types#map. '
                'Consultation du 10 décembre 2026 ; page datée du 15 mai 2026, site reflétant Dart 3.14. '
                'La référence précise « Matches if 1 == number » et qu’un motif de variable typée exige le type déclaré. '
                'Numbers in Dart, Types and type checking : https://dart.dev/resources/language/number-representation#types-and-type-checking, '
                'page du 18 novembre 2026 reflétant Dart 3.14, consultée le 10 décembre 2026. Son tableau indique 1.0 is int : false en natif, true sur JavaScript. '
                'Documentation CC BY 4.0, exemples BSD-3-Clause ; explication et parseur adaptés pour ce cours. '
                'L’environnement console et les observations VM/dart2js de référence concernent Dart 3.10.3 ; la version documentaire reste distincte. '
                'Les attendus natifs ne sont pas des résultats d’exécution Android ou navigateur.',
          ),
        ],
      ),
      ProfessionalModule(
        'Future et coordination',
        'Future représente un résultat futur ; await compose ses erreurs. Les opérations indépendantes peuvent être coordonnées, mais une Future seule ne fournit pas une annulation universelle.',
        r'''import 'dart:async';
Future<int> charger(int valeur) async => valeur;
Future<void> main() async {
  final resultats = await Future.wait([charger(2), charger(3)]);
  print(resultats);
  try {
    await Future<int>.delayed(const Duration(milliseconds: 40), () => 9)
        .timeout(const Duration(milliseconds: 1));
  } on TimeoutException { print('Délai dépassé'); }
}''',
        'Attends [2, 3] et Délai dépassé. Vérifie séparément que timeout cesse d’attendre mais n’annule pas l’opération source. Pour une recherche, numérote les demandes et n’applique que la génération actuelle ; teste l’arrivée inversée de deux réponses.',
        'Marquer une fonction async ne déplace pas un calcul CPU lourd hors de son isolate.',
      ),
      ProfessionalModule(
        'Streams et durée de vie',
        'Un Stream produit événements, erreurs puis fin. async* construit un générateur et yield émet une valeur. '
            'await for consomme ce flux à abonnement unique ; break annule son abonnement et attend son nettoyage. '
            'Avec listen, conserve le StreamSubscription et attends cancel pour connaître la fin du nettoyage. '
            'Un broadcast autorise plusieurs auditeurs mais ne rejoue pas automatiquement les événements antérieurs.',
        r'''import 'dart:async';
Stream<int> points() async* {
  try { yield 2; yield 4; }
  finally { print('Fermé'); }
}
Future<void> main() async {
  await for (final valeur in points()) {
    print(valeur);
    break;
  }
  print('Après annulation');
}''',
        'Attends 2, Fermé puis Après annulation, sans 4. Compare flux vide, erreur du producteur et consommation complète comme dans les premiers pas. Avec listen et un StreamController, journalise onCancel et ferme le contrôleur ; distingue arrêt du consommateur et fermeture de la source.',
        'Oublier d’annuler un abonnement peut conserver des objets et continuer des mises à jour inutiles.',
      ),
      ProfessionalModule(
        'Isolates et fichiers',
        'Chaque isolate dispose de sa mémoire et de sa boucle d’événements. Isolate.run lance un calcul et renvoie son résultat ; '
            'on importe dart:isolate sur la VM native. Les valeurs transférées doivent être autorisées et les captures d’une closure peuvent envoyer plus que prévu. '
            'Les ports permettent des échanges durables, avec fermeture et protocole d’erreur explicites. '
            'dart:io fournit File ; les lectures doivent fixer encodage, taille acceptable et traitement d’erreur avant de publier un nouvel état.',
        r'''import 'dart:isolate';
int somme(List<int> nombres) => nombres.fold(0, (total, n) => total + n);
Future<void> main() async {
  final nombres = <int>[2, 3, 5];
  final resultat = await Isolate.run(() => somme(nombres));
  print(resultat);
  print(await Isolate.run(() => somme([])));
}''',
        'Attends 10 puis 0 sur la VM native. Mesure un calcul plus grand avant de décider si le transfert vaut son coût. Construis ensuite un import de fichier à taille bornée et une écriture temporaire validée ; teste fichier absent, version refusée et échec d’écriture en préservant la destination.',
        'Le coût d’envoi et de copie peut annuler le bénéfice d’un isolate pour un petit calcul.',
      ),
      ProfessionalModule(
        'Outils, tests et publication Dart',
        'L’analyse, le formatage et les tests vérifient des aspects complémentaires. Le package doit fixer SDK, dépendances et API publique documentée.',
        'dart format --output=none --set-exit-if-changed .\ndart analyze\ndart test',
        'Dans une copie du paquet des premiers pas, relève le SDK requis avant d’exécuter ces commandes de terminal. Teste un total ordinaire, nul et refusé. Provoque séparément un défaut de format, un argument manquant puis une attente fausse. Identifie la commande qui les signale et conserve la trace de chaque correction.',
        'Des tests qui vérifient seulement des détails privés cassent lors d’une refactorisation sans détecter les vrais contrats.',
        documentTopics: [
          'https://dart.dev/tools/dart-analyze',
          'https://dart.dev/tools/dart-format',
          'https://dart.dev/tools/dart-test',
        ],
        sections: [
          LessonSection(
            'Choisir la bonne racine',
            'La racine du paquet contient pubspec.yaml. Le point représente le dossier courant. Avec --output=none, le contrôle de format ne réécrit aucun fichier. --set-exit-if-changed signale un écart par le code 1. L’analyse vérifie le source. Le dernier appel cherche des tests dans test/ et demande le paquet test. Avec le SDK 3.10.3, garde les essais autonomes et consigne l’incompatibilité du projet prévu pour 3.11 ou plus.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans un paquet compatible avec ton SDK, tu lances « dart format --output=none --set-exit-if-changed . ». Si un fichier présente un écart de formatage, que fait l’outil ?",
            [
              "Il renvoie le code 1 et réécrit le fichier.",
              "Il renvoie le code 0 et laisse le fichier intact.",
              "Il renvoie le code 1 et laisse le fichier intact.",
            ],
            2,
            "--output=none évite toute réécriture. Avec --set-exit-if-changed, un écart de format suffit à produire le code 1.",
          ),
        ],
      ),
    ],
  ),
  'flutter': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Les premiers pas enseignent les valeurs, fonctions et classes Dart nécessaires sans autre cours obligatoire. '
        'Relève Flutter, Dart et les SDK de plateforme réellement installés. Les exemples se placent dans un projet carnet, '
        'dans lib/main.dart ou dans le widget explicitement indiqué. Les plugins ont une version, des permissions et une procédure propres. '
        'Les tests widget, le navigateur, le simulateur et l’appareil constituent des vérifications distinctes.',
    reference: 'https://docs.flutter.dev/',
    project: 'Application de budget hors connexion Flutter',
    requirements: [
      'Composer écrans adaptatifs, formulaires et navigation.',
      'Gérer état, stockage et erreurs avec reprise après redémarrage.',
      'Tester clavier, petits écrans, accessibilité et cycle de vie.',
      'Livrer tests, build signé localement et rapport sur appareil.',
    ],
    modules: [
      ProfessionalModule(
        'Widgets et composition',
        'Un widget est une configuration immuable ; l’arbre des éléments conserve l’identité utile. Découper la composition clarifie responsabilités et dépendances.',
        'class Titre extends StatelessWidget {\n  const Titre({super.key});\n  @override Widget build(BuildContext context) => const Text("Budget");\n}',
        'Dans lib/main.dart, place Titre après l’import Material et affiche const Titre() dans le body du Scaffold des premiers pas. Vérifie Budget, remplace ensuite le texte fixe par une entrée obligatoire et instancie deux titres différents dans une Column. Vérifie que modifier le premier laisse le second intact.',
        'Effectuer une écriture ou lancer une requête à chaque build répète un effet de façon imprévisible.',
        documentTopics: ['flutter-manual-7e5984fca073f5f021dc'],
        sections: [
          LessonSection(
            'Placer la classe',
            'Titre est un fragment de lib/main.dart. Garde le main, le MaterialApp et le Scaffold déjà vus. build reçoit la position de ce widget dans l’arbre et renvoie une description du texte. Pour le rendre configurable, ajoute final String libelle; et reçois required this.libelle dans le constructeur. Utilise Text(libelle), sans const devant cet appel.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Deux widgets Titre reçoivent « Budget » et « Dépenses » via leur champ final String libelle. Que doit renvoyer build pour afficher le texte propre à chaque titre ?",
            ["Text(libelle)", "const Text(libelle)", "const Text(\"libelle\")"],
            0,
            "Dans build, le champ libelle varie selon l’instance et ne peut pas servir à construire un Text constant. Les guillemets feraient afficher le mot « libelle ».",
          ),
        ],
      ),
      ProfessionalModule(
        'Contraintes et disposition',
        'Les parents transmettent des contraintes et les enfants choisissent une taille compatible. Expanded, défilement et dimensions non bornées doivent être combinés selon ces règles.',
        r'''import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: Ecran()));
class Ecran extends StatelessWidget {
  const Ecran({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Column(children: [
      const Text('Dépenses'),
      Expanded(child: ListView.builder(
        itemCount: 100,
        itemBuilder: (context, index) => ListTile(title: Text('Dépense $index')),
      )),
    ])),
  );
}''',
        'Teste une page à 320 pixels avec clavier ouvert, texte long et grand facteur de texte.',
        'Un enfant flexible placé dans un axe non borné ne peut pas calculer la part d’espace attendue.',
      ),
      ProfessionalModule(
        'État et identité',
        'State appartient à un élément identifié ; les clés aident à conserver la bonne association. Une source de vérité explicite évite les copies incohérentes entre écrans.',
        'setState(() { quantite += 1; });\n// Les lignes réordonnées utilisent une ValueKey fondée sur leur identifiant.',
        'Crée deux lignes d’ID 7 et 9 avec le même titre. Saisis un brouillon dans la ligne 7, inverse les lignes puis supprime la 9. Vérifie après chaque opération que le brouillon reste dans la 7. Reproduis le défaut en utilisant la position comme clé et explique la différence.',
        'Créer un contrôleur dans build peut perdre son contenu à chaque reconstruction.',
        documentTopics: ['flutter-manual-af5b9a7f97accff5defe'],
        sections: [
          LessonSection(
            'Retrouver le bon état',
            'Place quantite dans le State d’une ligne et initialise-la à zéro. L’extrait va dans le gestionnaire du bouton. Il change la valeur et demande une reconstruction. Sur les enfants directs de la liste réordonnée, donne à chaque ligne une ValueKey(id) stable et distincte. La position change au tri, l’identifiant accompagne la donnée.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Deux lignes de même type et de même titre ont les ID 7 et 9. Le brouillon vit dans le State de la ligne 7. Quelle clé sur chaque ligne lui permet de garder ce brouillon après inversion ?",
            ["ValueKey(position)", "ValueKey(id)", "ValueKey(titre)"],
            1,
            "L’ID 7 suit la donnée quand elle change de place. La position désignerait alors l’autre ligne, et le titre commun ne permet pas de les distinguer.",
          ),
        ],
      ),
      ProfessionalModule(
        'Formulaires et focus',
        'Les contrôleurs, validateurs et FocusNode ont une durée de vie à gérer. Le défilement doit garder le champ et les actions accessibles lorsque le clavier réduit l’espace.',
        r'''import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: Saisie()));
class Saisie extends StatefulWidget {
  const Saisie({super.key});
  @override State<Saisie> createState() => _SaisieState();
}
class _SaisieState extends State<Saisie> {
  final formulaire = GlobalKey<FormState>();
  final nom = TextEditingController();
  final focus = FocusNode();
  String message = '';
  @override void dispose() { nom.dispose(); focus.dispose(); super.dispose(); }
  void verifier() {
    if (!formulaire.currentState!.validate()) { focus.requestFocus(); return; }
    setState(() { message = 'Accepté : ${nom.text.trim()}'; });
  }
  @override Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Form(key: formulaire, child: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextFormField(controller: nom, focusNode: focus,
          decoration: const InputDecoration(labelText: 'Nom'),
          validator: (v) => v == null || v.trim().isEmpty ? 'Nom requis' : null),
        FilledButton(onPressed: verifier, child: const Text('Vérifier')),
        Text(message),
      ],
    ))),
  );
}''',
        'Réalise ajout et correction d’erreur sur petit écran puis teste navigation du focus.',
        'Une mise en page fixe peut masquer le bouton de validation sous le clavier.',
        documentTopics: ['https://docs.flutter.dev/cookbook/forms/validation'],
      ),
      ProfessionalModule(
        'Navigation et cycle de vie',
        'Le retour doit préserver ou abandonner un brouillon selon un contrat explicite. Une opération asynchrone peut terminer après la fermeture de l’écran.',
        'final resultat = await charger();\nif (!mounted) return;\nsetState(() { donnees = resultat; });',
        'Ouvre un éditeur avec Navigator.push, démarre un chargement contrôlé puis reviens en arrière avant sa fin. Termine le chargement et vérifie l’absence de mise à jour après dispose. Recommence en restant sur place, puis compare un retour Annuler et un retour avec résultat enregistré.',
        'Appeler setState après dispose révèle une durée de vie asynchrone mal coordonnée.',
        documentTopics: [
          'flutter-manual-a23ae59d0d9cdbb57763',
          'https://api.flutter.dev/flutter/widgets/State/mounted.html',
        ],
        sections: [
          LessonSection(
            'Encadrer le fragment asynchrone',
            'Dans le State, déclare String donnees = ""; et une méthode Future<String> charger() qui renvoie Future.delayed(const Duration(seconds: 2), () => "Prêt"). Mets l’extrait dans une méthode Future<void> ouvrir() async appelée par un bouton. Affiche donnees dans un Text. Après await, mounted indique si cet état est encore dans l’arbre.',
          ),
        ],
        questions: [
          QuizQuestion(
            "L’éditeur a déjà exécuté dispose quand charger() renvoie « Prêt ». Avec if (!mounted) return juste après await, que fait ouvrir() ?",
            [
              "Elle se termine sans appeler setState.",
              "Elle transmet « Prêt » à l’écran précédent via Navigator.",
              "Elle met donnees à jour une dernière fois dans setState.",
            ],
            0,
            "Après dispose, mounted vaut false. La méthode reçoit bien le résultat, puis return la fait sortir avant la mise à jour de l’écran.",
          ),
        ],
      ),
      ProfessionalModule(
        'Données et persistance',
        'Le stockage est une frontière susceptible d’échouer. L’état publié à l’utilisateur doit refléter la réussite réelle de la sauvegarde ; le format versionné permet des migrations.',
        'await stockage.ecrire(nouvelEtat.encode());\nif (!mounted) return;\nsetState(() { etat = nouvelEtat; });',
        'Remplace le stockage par un double qui conserve la dernière chaîne et peut refuser l’écriture avant toute modification. Pars de 7, enregistre 9 puis tente 12 avec refus. Relis 9 et vérifie que 12 reste corrigeable. Sérialise deux demandes rapprochées et contrôle leur ordre après relecture.',
        'Afficher une sauvegarde réussie avant confirmation peut perdre des données que l’utilisateur croit enregistrées.',
        documentTopics: [
          'flutter-manual-0e85de3d3dd542452457',
          'flutter-manual-6d3cfce04004debe6f4c',
        ],
        sections: [
          LessonSection(
            'Définir le contrat du stockage',
            'L’extrait se place dans une méthode async de State. etat est la valeur affichée et nouvelEtat une proposition séparée. encode produit une chaîne avec une version. ecrire reçoit cette chaîne et renvoie une Future<void>. Dans le double, termine cette Future seulement après conservation, ou lève une erreur avant. Traite l’échec avec try/catch. Si la confirmation se perd après écriture réelle, relis le stockage avant une nouvelle tentative.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le stockage contient 7. L’écriture de 9 est confirmée, puis celle de 12 échoue avant toute modification. Si l’écran reste ouvert, quelles valeurs doit-on pouvoir relire et corriger ?",
            [
              "Relire 7 et corriger 12",
              "Relire 12 et corriger 9",
              "Relire 9 et corriger 12",
            ],
            2,
            "La dernière écriture réussie a conservé 9. L’erreur empêche de publier 12 comme valeur enregistrée, mais la saisie reste disponible pour un nouvel essai.",
          ),
        ],
      ),
      ProfessionalModule(
        'Réseau et travail asynchrone',
        'Les réponses peuvent être obsolètes et les ressources doivent être annulées ou ignorées selon la durée de vie. Le calcul lourd demande une stratégie différente de l’attente réseau.',
        'final generationLocale = ++generation;\nfinal resultat = await recherche(texte);\nif (!mounted || generationLocale != generation) return;',
        'Lance A puis B. Termine B avant A, puis recommence en faisant échouer A. B doit rester visible dans les deux essais. Ferme ensuite la page avant la réponse et vérifie que le journal ne signale aucun setState après dispose. Distingue ce résultat de l’arrêt réel du transport.',
        'Une future ancienne qui termine tard peut écraser le résultat de la recherche actuelle.',
        documentTopics: [
          'flutter-manual-7c342c24243537287ffb',
          'flutter-manual-4b027c0e3305cb2fd4d8',
          'https://api.flutter.dev/flutter/widgets/State/mounted.html',
        ],
        sections: [
          LessonSection(
            'Numéroter les demandes',
            'Déclare int generation = 0; dans le State. Le fragment débute une méthode async qui reçoit String texte. recherche renvoie une Future<String>. ++generation incrémente le numéro avant de le copier. Après le dernier if, publie le résultat par setState. Dans catch, vérifie à nouveau mounted et le numéro. Pour maîtriser l’ordre, fournis une Future par demande à l’aide de Completer<String> de dart:async et termine-les avec complete ou completeError.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Tu lances les recherches A puis B. B affiche son résultat avant l’échec d’A. La page reste ouverte. Quel contrôle dans catch empêche l’erreur tardive de masquer B ?",
            [
              "Sortir si !mounted est vrai, sans autre contrôle",
              "Sortir si !mounted ou si generationLocale != generation",
              "Sortir si !mounted ou si generationLocale == generation",
            ],
            1,
            "La page est encore montée, mais A a conservé le numéro 1 et B a porté la génération à 2. Cette différence suffit à écarter l’erreur tardive d’A.",
          ),
        ],
      ),
      ProfessionalModule(
        'Accessibilité et plateforme',
        'Les widgets Material exposent déjà des rôles et des actions sémantiques. '
            'IconButton avec tooltip donne ici un nom à son symbole ; vérifie l’arbre sémantique pour éviter d’annoncer deux fois la même action. '
            'Focus, cibles tactiles, texte adaptable et permissions refusées se testent sur chaque plateforme ciblée.',
        'IconButton(\n  tooltip: "Ajouter une dépense",\n  onPressed: ajouter,\n  icon: const Icon(Icons.add),\n)\n// Dans build : ajouter est le callback void Function() possédé par cet écran.',
        'Accomplis le parcours avec lecteur d’écran et grand texte puis vérifie permissions refusées.',
        'Un symbole seul ou une cible trop petite rend une action difficile à identifier ou activer.',
      ),
      ProfessionalModule(
        'Tests et profilage Flutter',
        'Les tests unitaires vérifient règles et stockage ; les tests widget examinent interactions et contraintes. Le profilage sur appareil identifie les images coûteuses, reconstructions et saccades.',
        'await tester.enterText(find.byKey(const Key("montant")), "12");\nawait tester.tap(find.text("Enregistrer"));\nawait tester.pumpAndSettle();',
        'Dans le test de la variante Montant, vérifie le texte de confirmation après les trois actions fournies. Rejoue avec un champ vide puis une écriture refusée. Contrôle message et saisie conservée. Refais le parcours à largeur réduite puis mesure le défilement sur un appareil en mode profile.',
        'Un rendu fluide sur ordinateur en debug ne représente pas la performance d’un téléphone ciblé.',
        documentTopics: [
          'https://docs.flutter.dev/cookbook/testing/widget/tap-drag',
          'flutter-manual-f9bd1f5433755ca79786',
        ],
        sections: [
          LessonSection(
            'Préparer la variante Montant',
            'Le test suppose un autre formulaire que Nom. Dans une copie de Saisie, ajoute key: const Key("montant") au TextFormField, nomme le bouton Enregistrer et attends la réponse du stockage avant de montrer « Enregistré 12 ». Dans un testWidgets, monte MaterialApp(home: Saisie()) avec tester.pumpWidget avant l’extrait. Après les interactions, ajoute expect(find.text("Enregistré 12"), findsOneWidget). Termine la réponse du double avant d’attendre la fin des animations.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le test a saisi 12 et touché Enregistrer. Le double de stockage attend encore ta réponse. Quelle suite vérifie que « Enregistré 12 » apparaît seulement après confirmation ?",
            [
              "Vérifier sa présence après un premier rendu, puis confirmer l’écriture.",
              "Vérifier son absence après un rendu, confirmer l’écriture puis vérifier sa présence au rendu suivant.",
              "Confirmer l’écriture, attendre la fin des animations puis vérifier sa présence une seule fois.",
            ],
            1,
            "Un premier pump révèle une confirmation prématurée. Une fois le double terminé, pumpAndSettle permet de vérifier que le texte apparaît une seule fois.",
          ),
        ],
      ),
      ProfessionalModule(
        'Build et livraison Flutter',
        'La livraison fixe identifiant, version, signature, permissions et compatibilité. Un build réussi doit être complété par des essais d’installation et de mise à jour.',
        'flutter analyze\nflutter test\nflutter build apk --release',
        'Sur une cible de test compatible, relève version, identifiant et empreinte de l’artefact obtenu. Vérifie premier démarrage, création d’une dépense hors ligne puis mise à jour signée avec la même identité. Relis la dépense. Documente séparément un refus d’installation et les conditions de reprise.',
        'Compiler un APK ne prouve pas que la migration des données fonctionne lors d’une mise à jour.',
        documentTopics: [
          'flutter-manual-186903cb108af8464340',
          'flutter-manual-8af15573625171a7f51b',
        ],
        questions: [
          QuizQuestion(
            "Deux APK de versions successives ont la même identité et une signature compatible. Quel essai, effectué hors ligne, montre si une dépense survit à la mise à jour ?",
            [
              "Créer la dépense dans la version 1, installer la version 2 par-dessus et relire la dépense.",
              "Créer la dépense dans la version 1, effacer les données puis installer la version 2.",
              "Installer chaque version sur un appareil vierge et y créer la même dépense.",
            ],
            0,
            "Installer la mise à jour sur la première version conserve les données à migrer. La relecture hors ligne vérifie que la nouvelle version sait les retrouver.",
          ),
        ],
      ),
    ],
  ),
  'unity': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Les premiers pas reprennent C#, coordonnées, vitesse et contacts ; aucun autre cours obligatoire. '
        'Cible Unity 6.3 LTS, branche 6000.3 : conserve le correctif exact et Input System 1.17.0 du laboratoire U1–U5. '
        'Le Test Framework du cœur suit l’éditeur et ses assemblies Edit/Play Mode ; ne force pas une version indépendante. '
        'Chaque script de composant se place dans un fichier du même nom sous Assets, avec using UnityEngine. '
        'Le manuel officiel local 6.6 et le tutoriel Cg historique doivent être distingués de cette cible et de son pipeline de rendu.',
    reference: 'https://docs.unity3d.com/Manual/',
    project: 'Jeu d’exploration avec inventaire et sauvegarde',
    requirements: [
      'Composer scènes, contrôles, collisions et objectifs jouables.',
      'Gérer états, interface, audio et sauvegarde versionnée.',
      'Tester indépendance au framerate, réapparition et erreurs de ressources.',
      'Livrer build, contrôles documentés et mesures sur la cible.',
    ],
    modules: [
      ProfessionalModule(
        'Scènes et composants',
        'Un GameObject compose des composants ; Transform porte son repère spatial. La scène organise les instances et les références dont les durées de vie doivent être claires.',
        'using UnityEngine;\npublic class Depart : MonoBehaviour {\n  void Start() { transform.position = Vector3.zero; }\n}',
        'Construis une scène jouable et documente les responsabilités des composants.',
        'Une référence vers un objet détruit ne doit pas être traitée comme une dépendance toujours valide.',
      ),
      ProfessionalModule(
        'Cycle de vie et temps',
        'Awake, OnEnable, Start, Update et OnDisable répondent à des moments différents. Le déplacement doit dépendre de la durée appropriée et du mode de simulation.',
        'using UnityEngine;\npublic class Avancer : MonoBehaviour {\n  public float vitesse = 2f;\n  void Update() {\n    transform.Translate(Vector3.right * vitesse * Time.deltaTime, Space.World);\n  }\n}',
        'Sur un cube sans autre pilote, conserve vitesse = 2 et additionne les deltaTime pendant lesquels Avancer est actif. À deux cadences mesurées, compare le déplacement sur X au double de la durée cumulée. Désactive puis réactive le composant et relève les appels à Start et OnEnable.',
        'Ajouter une vitesse fixe à chaque image rend le déplacement dépendant du framerate.',
        documentTopics: [
          'https://docs.unity3d.com/6000.3/Documentation/ScriptReference/Time-deltaTime.html',
          'https://docs.unity3d.com/6000.3/Documentation/Manual/execution-order.html',
        ],
        sections: [
          LessonSection(
            'Relier la distance au temps',
            'Update est appelé par image active. Une vitesse de deux unités par seconde donne 0,04 unité en 0,02 seconde. Space.World garde l’axe X du monde même si le cube tourne. Ajoute des traces dans OnEnable, Start et OnDisable sur la même instance. OnEnable revient lors de la réactivation et Start n’est appelé qu’une fois.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Avancer se déplace à 2 unités par seconde. Il reste actif pendant 1,5 seconde de jeu, désactivé pendant 1 seconde, puis actif pendant 0,5 seconde. De combien varie sa position X sans autre mouvement ?",
            ["De 4 unités", "De 6 unités", "De 3 unités"],
            0,
            "Update ajoute 2 × Time.deltaTime lorsque le composant est actif. Les deux périodes actives totalisent 2 secondes, donc 4 unités sur l’axe X du monde.",
          ),
        ],
      ),
      ProfessionalModule(
        'Entrées et caméra',
        'Les actions d’entrée expriment des intentions indépendantes du périphérique. La caméra et les coordonnées locales ou monde influencent la direction du mouvement.',
        r'''using UnityEngine;
public class DirectionCamera : MonoBehaviour {
  public Transform cameraTransform;
  void Start() {
    if (cameraTransform == null) {
      Debug.LogError("Assigne la caméra", this);
      enabled = false;
      return;
    }
    Vector3 direction = cameraTransform.forward;
    direction.y = 0f;
    direction = direction.sqrMagnitude > 0f ? direction.normalized : Vector3.zero;
    Debug.Log(direction, this);
  }
}''',
        'Attache DirectionCamera et assigne Main Camera. Compare caméra droite, tournée et verticale : la projection verticale doit donner zéro sans vitesse inventée. Reprends l’action Move et son cycle Enable/Disable de U1 pour ajouter clavier/manette et remappage sans mélanger ancien et nouveau systèmes.',
        'Mélanger coordonnées locales et monde peut inverser une direction lorsque la caméra tourne.',
        documentTopics: [
          'https://docs.unity3d.com/6000.3/Documentation/ScriptReference/Transform-forward.html',
          'https://docs.unity3d.com/Packages/com.unity.inputsystem@1.17/manual/Actions.html',
        ],
        sections: [
          LessonSection(
            'Distinguer direction et commande',
            'Le script affiche une direction au démarrage. Il ne lit encore aucune touche. forward est l’axe avant de la caméra exprimé dans le monde. Mettre y à zéro projette cet axe dans le plan horizontal. Avec une caméra exactement verticale, attends un vecteur nul à la précision du calcul. Sans référence assignée, attends le message d’erreur et la désactivation du composant.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans DirectionCamera, le vecteur forward a pour composantes (0.6, -0.8, 0). Quelle direction le script affiche-t-il après projection et normalisation ?",
            ["(0.6, 0, 0)", "(0.6, -0.8, 0)", "(1, 0, 0)"],
            2,
            "Mettre y à zéro laisse (0.6, 0, 0). La normalisation ramène sa longueur à 1 tout en gardant la direction de l’axe X positif.",
          ),
        ],
      ),
      ProfessionalModule(
        'Physique et collisions',
        'Rigidbody gère le mouvement simulé et Collider sa forme de contact. '
            'Ce module choisit un corps dynamique, distinct du corps cinématique MovePosition de U2. '
            'AddForce avec ForceMode.Acceleration reçoit une accélération : le moteur applique lui-même la durée du pas, ne la multiplie pas encore par deltaTime. '
            'RequireComponent demande le composant et Awake conserve sa référence. Les couches, le pas et le mode de détection doivent correspondre aux vitesses.',
        r'''using UnityEngine;
[RequireComponent(typeof(Rigidbody))]
public class Pousser : MonoBehaviour {
  Rigidbody corps;
  public float acceleration = 2f;
  void Awake() { corps = GetComponent<Rigidbody>(); }
  void FixedUpdate() {
    if (!corps.isKinematic) {
      corps.AddForce(Vector3.right * acceleration, ForceMode.Acceleration);
    }
  }
}''',
        'Sur un cube dynamique avec collider et sol, désactive les autres pilotes et teste accélération nulle, positive, pente et obstacle. Relève Fixed Timestep, gravité, masse et détection continue/discrète ; compare une collision rapide et documente la limite constatée.',
        'Déplacer directement le Transform d’un corps dynamique peut contourner les interactions attendues du moteur physique.',
        documentTopics: [
          'https://docs.unity3d.com/6000.3/Documentation/ScriptReference/Rigidbody.AddForce.html',
        ],
        questions: [
          QuizQuestion(
            "Pousser applique une accélération de 2 m/s² vers la droite à un Rigidbody dynamique. Pour un pas physique de 0,02 s, sans freinage ni autre force horizontale, de combien augmente la vitesse sur X ?",
            ["De 2 m/s", "De 0,04 m/s", "De 0,0008 m/s"],
            1,
            "Avec ForceMode.Acceleration, Unity applique la durée du pas. On obtient 2 × 0,02 = 0,04 m/s. Multiplier aussi dans le script compterait le temps deux fois.",
          ),
        ],
      ),
      ProfessionalModule(
        'Prefabs et données',
        'Un prefab définit une composition réutilisable ; les données de configuration doivent être distinguées de l’état mutable d’une instance de jeu.',
        'using UnityEngine;\n[CreateAssetMenu]\npublic class ObjetDefinition : ScriptableObject {\n  public string identifiant;\n  public int valeur;\n}',
        'Crée une définition de clé de valeur 3 et assigne le même asset à deux instances de prefab. Ajoute un compteur propre à chacune. Collecte une clé dans A puis vérifie les compteurs 1 et 0 et la valeur commune 3. Réinstancie A et explique où initialiser son compteur.',
        'Modifier une définition partagée pour représenter l’état d’un joueur peut affecter tous les consommateurs.',
        documentTopics: [
          'https://docs.unity3d.com/6000.3/Documentation/ScriptReference/ScriptableObject.html',
          'https://docs.unity3d.com/6000.3/Documentation/Manual/Prefabs.html',
        ],
        sections: [
          LessonSection(
            'De l’asset à la partie',
            'Enregistre ObjetDefinition.cs. CreateAssetMenu ajoute une commande de création dans Assets. Crée une définition et référence-la depuis un champ public ObjetDefinition d’un MonoBehaviour porté par le prefab. Ajoute sur ce composant un champ int pour la quantité. Les deux exemplaires consultent la même définition et possèdent chacun leur quantité.',
          ),
        ],
        questions: [
          QuizQuestion(
            "A et B partagent la même définition de clé de valeur 3. Une collecte dans A augmente aussi le compteur de B. Où placer la quantité pour que chaque instance garde son propre total ?",
            [
              "Dans un champ de la définition partagée",
              "Dans un champ static du script des deux instances",
              "Dans un champ non statique du composant de chaque instance",
            ],
            2,
            "Chaque composant a alors son propre compteur. Après la collecte, A affiche 1, B affiche 0 et les deux continuent de lire la valeur 3 dans la définition.",
          ),
        ],
      ),
      ProfessionalModule(
        'États et intelligence de jeu',
        'Une machine à états explicite déplacement, attaque et attente. Les transitions demandent conditions, priorités et nettoyage des ressources de l’état précédent.',
        'switch (etat) {\n  case Etat.Attente: ChercherCible(); break;\n  case Etat.Poursuite: SuivreCible(); break;\n}',
        'Consigne chaque changement d’état pour la suite sans cible, cible visible, cible perdue, retour à l’origine. Attends Attente, Poursuite, Retour puis Attente. Maintiens la cible absente trois images et vérifie que l’entrée dans Retour ne se répète pas à chaque image.',
        'Plusieurs comportements qui écrivent la même vitesse peuvent se contredire à chaque image.',
        documentTopics: [
          'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/statements/selection-statements#the-switch-statement',
          'https://docs.unity3d.com/6000.3/Documentation/Manual/class-Transition.html',
        ],
        sections: [
          LessonSection(
            'Compléter le switch',
            'Dans un MonoBehaviour, déclare enum Etat { Attente, Poursuite, Retour } puis un champ Etat etat. Place le switch dans Update. Écris ChercherCible et SuivreCible comme deux méthodes void sans argument. Pour un premier essai, pilote la visibilité et le retour par deux booléens dans l’inspecteur. Ajoute le cas Retour et journalise seulement les changements de valeur. Le switch lit un état par appel.',
          ),
        ],
        questions: [
          QuizQuestion(
            "En Poursuite, le personnage perd sa cible. Trois images plus tard, elle reste absente et il est encore en chemin vers son point de départ. Quels changements d’état le journal doit-il montrer ?",
            [
              "Une seule entrée dans Retour",
              "Trois entrées dans Retour",
              "Une entrée dans Retour puis une dans Attente",
            ],
            0,
            "La perte de la cible déclenche une seule transition. Le personnage poursuit son retour à chaque image et repasse en Attente lorsqu’il arrive à l’origine.",
          ),
        ],
      ),
      ProfessionalModule(
        'Interface, audio et accessibilité',
        'L’interface traduit l’état de jeu sans être sa source de vérité. Les retours sonores et visuels doivent rester compréhensibles avec volumes et contrôles ajustables.',
        'scoreTexte.text = score.ToString();\n// L’UI observe le score et ne décide pas de la récompense.',
        'Avec deux boutons Pause et Reprendre, teste la sélection puis l’activation au clavier et à la manette. Compare les volumes 0 et 1 sur la même collecte. Vérifie à chaque fois la mise à jour visuelle unique du score et la conservation du total après fermeture du menu.',
        'Un texte de score affiché ne doit pas servir de stockage principal de la valeur métier.',
        documentTopics: [
          'https://docs.unity3d.com/Packages/com.unity.inputsystem@1.17/manual/UISupport.html',
          'https://docs.unity3d.com/6000.3/Documentation/ScriptReference/AudioSource-volume.html',
        ],
        sections: [
          LessonSection(
            'Raccorder le score',
            'Place le fragment dans une méthode appelée après modification du score entier. Avec une interface Canvas et TextMeshPro, déclare un champ public TMPro.TMP_Text scoreTexte et assigne le composant texte. Ajoute un EventSystem avec InputSystemUIInputModule et un premier bouton sélectionné. Un AudioSource lit le son de collecte. Son volume varie de 0 à 1 sans modifier le compteur.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le score vaut 4. Tu règles le volume de l’AudioSource à 0, ramasses un objet valant un point, puis fermes et rouvres le menu. Quel résultat doit donner le test ?",
            [
              "Le score reste à 4 jusqu’au rétablissement du son.",
              "Le score passe à 5 sans son audible et reste à 5 à la réouverture.",
              "Le score passe à 5 puis à 6 quand le menu redessine le texte.",
            ],
            1,
            "La collecte ajoute un seul point. Le texte relit le score et le volume règle le son. Rouvrir le menu ne déclenche aucune collecte.",
          ),
        ],
      ),
      ProfessionalModule(
        'Sauvegarde et changement de scène',
        'Une sauvegarde sérialise des données stables, pas des références arbitraires de scène. Version, écriture cohérente et reprise doivent être prévues. JsonUtility peut laisser un champ absent à sa valeur initiale ; un score requis absent ne doit donc pas être confondu avec zéro. On crée un candidat neuf avec sentinelles -1, puis FromJsonOverwrite ne remplace que les champs fournis. Les valeurs négatives sont hors du domaine de ce laboratoire. Après validation seulement, on publie le score ; on ne désérialise jamais directement dans l’état de la partie.',
        r'''using System;
using UnityEngine;
[Serializable]
public class DonneesSauvegarde {
  public int version;
  public int score;
}
public class VerifierSauvegarde : MonoBehaviour {
  public static bool EssayerLire(string texte, out int score) {
    score = 0; // Ignorer cette sortie si le résultat booléen vaut false.
    if (string.IsNullOrWhiteSpace(texte)) return false;
    var candidat = new DonneesSauvegarde { version = -1, score = -1 };
    try {
      JsonUtility.FromJsonOverwrite(texte, candidat);
    } catch (ArgumentException) {
      return false;
    }
    if (candidat.version != 1 || candidat.score < 0) return false;
    score = candidat.score;
    return true;
  }
  void Start() {
    int courant = 7;
    foreach (string texte in new[] {
      "{\"version\":1,\"score\":0}", "{\"version\":1}",
      "{\"version\":2,\"score\":3}"
    }) {
      if (EssayerLire(texte, out int candidat)) courant = candidat;
      else Debug.Log("Import refusé ; score conservé", this);
      Debug.Log(courant, this);
    }
  }
}''',
        'Enregistre VerifierSauvegarde.cs et attache-le à un objet actif dans Unity 6000.3. Attends score 0 accepté, puis deux refus laissant ce score à 0. Dans des tests Edit Mode séparés, démarre avec score 7 : champ score absent, version absente, version 2, score négatif, texte vide et JSON cassé doivent être refusés sans changer 7 ; score 0 reste valide. Vérifie les types incompatibles et les clés répétées dans ton éditeur avant de prétendre à un schéma JSON strict : JsonUtility est un sérialiseur de champs, ce bloc ne garantit pas leur refus. Les champs inconnus restent ignorés. Ajoute ensuite un fichier sous persistentDataPath avec écriture temporaire, précédent validé, migration et essai de redémarrage/changement de scène. L’éditeur et la cible sont nécessaires pour ces preuves.',
        'Utiliser un nom d’objet de scène comme identité durable rend la sauvegarde fragile aux réorganisations.',
        documentTopics: [
          'https://docs.unity3d.com/6000.3/Documentation/ScriptReference/JsonUtility.FromJsonOverwrite.html',
          'https://docs.unity3d.com/6000.3/Documentation/ScriptReference/JsonUtility.FromJson.html',
        ],
        sections: [
          LessonSection(
            'Une absence requise distincte de zéro',
            'FromJsonOverwrite garde inchangés les champs absents : le candidat garde score=-1 si score manque et échoue au contrôle. Un score fourni égal à zéro remplace la sentinelle et passe. Le candidat est neuf à chaque essai ; réutiliser un ancien candidat conserverait son score valide et ferait réapparaître le défaut. La sortie out vaut zéro même au refus, donc l’appelant doit tester le booléen avant publication. Cette valeur provisoire n’est pas la partie courante et ne répare aucun fichier. Conserve les octets corrompus et le précédent ; après échec de chargement, ne sauvegarde pas automatiquement une partie vide à leur place.',
          ),
          LessonSection(
            'Documentation',
            'Unity Technologies — JsonUtility.FromJsonOverwrite et FromJson, Script Reference 6000.3, consultées le 11 décembre 2026. La première précise « that field will be left unchanged » pour un champ absent. Le cours utilise cette garantie sur un objet explicitement construit. Les pages courantes FromJson indiquent aussi l’exécution des initialisateurs ; relève le correctif exact du moteur lors de l’essai. Copyright Unity Technologies, conditions documentaires Unity ; exemple original de ce cours, aucune republication de manuel. Une compilation .NET avec un faux JsonUtility ne validerait pas ce comportement Unity.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le score courant vaut 7. EssayerLire reçoit le JSON {\"version\":1} et l’appelant suit le if de l’exemple. Quels sont le booléen renvoyé, la valeur de sortie out et le score courant après l’appel ?",
            ["true, 0 et 0", "false, -1 et 7", "false, 0 et 7"],
            2,
            "Le score absent laisse le candidat à -1. La fonction renvoie false et sa sortie out reste à 0. L’appelant ignore cette sortie et conserve 7.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et performance de jeu',
        'Le profiler montre CPU, physique, rendu et allocations. Les tests edit/play mode examinent règles et interactions ; le pooling répond à un coût mesuré de création.',
        r'''// SondeCadence.cs à attacher à un objet actif.
using UnityEngine;
public class SondeCadence : MonoBehaviour {
    int images;
    float maximum;
    void Update() {
        maximum = Mathf.Max(maximum, Time.unscaledDeltaTime);
        if (++images < 120) return;
        Debug.Log($"Maximum sur 120 images : {maximum * 1000:F1} ms");
        images = 0;
        maximum = 0;
    }
}''',
        'Compare trois fenêtres de 120 images au repos puis pendant une collecte. Un maximum de 0,05 seconde donne 50 ms. Le délai entre images ne localise pas la cause. Dans le Profiler, compare CPU, rendu et allocations sur le même trajet, puis rejoue sans la sonde pour mesurer le coût du journal.',
        'Allouer dans une boucle chaude peut produire des collectes visibles même si chaque allocation est petite.',
      ),
      ProfessionalModule(
        'Build et livraison Unity',
        'Le build cible fixe plateforme, qualité et ressources. Une version jouable doit documenter contrôles, objectifs, sauvegarde et défauts connus.',
        '''// OuvrirNiveau.cs sur un objet de Menu. Relier Jouer au clic du bouton.
using UnityEngine;
using UnityEngine.SceneManagement;
public class OuvrirNiveau : MonoBehaviour {
    public void Jouer() {
        if (!Application.CanStreamedLevelBeLoaded("Niveau")) {
            Debug.LogError("Niveau indisponible");
            return;
        }
        SceneManager.LoadScene("Niveau");
    }
}''',
        'Dans le profil de construction choisi, place le menu avant le niveau et vérifie leur inclusion. Démarre le build hors éditeur avec un dossier d’essai neuf. Fais terminer le niveau puis reprendre une sauvegarde. Dans une copie, exclus le niveau et relève l’échec avant de rétablir la liste.',
        'Une scène qui fonctionne dans l’éditeur peut dépendre d’une ressource non incluse dans le build.',
        documentTopics: [
          'https://docs.unity3d.com/6000.3/Documentation/Manual/build-profile-scene-list.html',
        ],
        questions: [
          QuizQuestion(
            "Dans le profil de build, Menu précède Niveau. Tu décoches Niveau et reconstruis le jeu. Que se passe-t-il hors éditeur quand le bouton Jouer tente de charger Niveau par son nom ?",
            [
              "Le menu s’ouvre, puis le chargement de Niveau échoue.",
              "Le menu s’ouvre et le nom suffit à retrouver Niveau dans le build.",
              "Le build refuse de lancer Menu dès qu’une autre scène est décochée.",
            ],
            0,
            "Menu reste la première scène incluse. Décocher Niveau le retire du build, même si son fichier existe toujours dans le projet de l’éditeur.",
          ),
        ],
      ),
    ],
  ),
  'godot': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Godot 4.5 standard, rendu Compatibility et GDScript : conserve le correctif affiché par --version. '
        'Les premiers pas reprennent scripts, coordonnées et temps sans autre cours obligatoire. '
        'Un exemple extends s’attache au nœud de ce type, avec les enfants nommés explicitement ; '
        'les schémas d’arbres ne sont pas du code. Documente projet, scène principale, actions Input Map et export séparément.',
    reference: 'https://docs.godotengine.org/fr/stable/',
    project: 'Jeu 2D d’exploration Godot',
    requirements: [
      'Composer scènes réutilisables, contrôles et collisions.',
      'Utiliser signaux, états et UI sans dépendances circulaires.',
      'Persister la progression avec version et reprise.',
      'Livrer export jouable, tests de scénarios et mesures.',
    ],
    modules: [
      ProfessionalModule(
        'Arbres de nœuds et scènes',
        'Une scène est un arbre réutilisable ; chaque nœud a des capacités et une durée de vie. La composition évite d’entasser toute la logique dans un script unique.',
        'Joueur (CharacterBody2D)\n  Sprite2D\n  CollisionShape2D\n  Camera2D',
        'Reproduis l’arbre dans Joueur.tscn. Instancie deux joueurs dans Niveau.tscn, déplace un seul exemplaire et vérifie la position de l’autre. Modifie ensuite une propriété commune de la scène source sans surcharge locale et contrôle sa propagation aux deux instances.',
        'Un chemin absolu vers un nœud d’une autre scène rend une scène réutilisable dépendante d’un arbre précis.',
        documentTopics: [
          'godot-manual-803ef6351c00b255ecbe',
          'godot-manual-e58d7b1029d8566e7096',
        ],
        sections: [
          LessonSection(
            'Lire un arbre dans l’éditeur',
            'Le schéma décrit des nœuds à créer dans le dock Scène. Choisis CharacterBody2D comme racine et nomme-la Joueur. Ajoute les trois enfants au même niveau. Donne une texture au Sprite2D et une forme au CollisionShape2D. Pour observer deux instances ensemble, ne garde qu’une caméra active.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans Niveau.tscn, tu déplaces seulement le joueur A. Tu changes ensuite la texture du Sprite2D dans Joueur.tscn et enregistres. Ni A ni B n’a de texture personnalisée. Qu’observes-tu ?",
            [
              "A et B se déplacent et affichent la nouvelle texture.",
              "Seul A se déplace et seul B affiche la nouvelle texture.",
              "Seul A se déplace et les deux affichent la nouvelle texture.",
            ],
            2,
            "La position modifiée appartient à l’instance A. Les deux joueurs héritent encore de la texture de la scène source, donc tous deux reçoivent la modification.",
          ),
        ],
      ),
      ProfessionalModule(
        'Cycle de vie et références',
        '_ready indique que le nœud est prêt dans l’arbre. Les références différées et signaux doivent tenir compte des destructions et changements de scène.',
        'extends Node2D\n@onready var etiquette: Label = get_node("Etiquette")\nfunc _ready():\n    etiquette.text = "Prêt"',
        'Ajoute un Label enfant nommé Etiquette puis lance la scène. Attends Prêt. Renomme cet enfant pour reproduire l’erreur de chemin et corrige-la. Depuis une scène parente, libère l’instance puis crée une nouvelle copie. Vérifie que chaque copie affiche Prêt et possède sa propre référence.',
        'Une référence conservée peut désigner un objet déjà libéré après un changement de scène.',
        documentTopics: [
          'godot-manual-27c6ef6d3cd415e589f2',
          'https://docs.godotengine.org/en/4.5/classes/class_node.html#class-node-method-queue-free',
        ],
        questions: [
          QuizQuestion(
            "Le Label affiche initialement « Départ ». Son _ready() écrit « Enfant » et le _ready() du parent écrit « Prêt » dans ce même Label. Quel texte reste à la fin de l’initialisation ?",
            ["Enfant", "Prêt", "Départ"],
            1,
            "Godot appelle _ready() sur l’enfant avant le parent. Le parent a alors sa référence etiquette et remplace « Enfant » par « Prêt ».",
          ),
        ],
      ),
      ProfessionalModule(
        'Entrées et déplacement',
        'Les actions d’entrée abstraient les touches. Une vitesse en unités par seconde se compose avec le pas approprié ; CharacterBody2D fournit un contrat de mouvement avec collisions.',
        'extends CharacterBody2D\n@export var vitesse: float = 120.0\nfunc _physics_process(_delta: float) -> void:\n    velocity.x = Input.get_axis("ui_left", "ui_right") * vitesse\n    move_and_slide()',
        'Dans une nouvelle scène CharacterBody2D avec Sprite2D et CollisionShape2D munie d’une forme, utilise les actions par défaut ui_left/ui_right, puis crée et relie des actions personnalisées avant de les renommer dans le code. Compare repos, gauche/droite, mur et plusieurs fréquences ; velocity est en unités par seconde et move_and_slide applique le pas.',
        'Multiplier encore velocity par delta avant move_and_slide peut appliquer deux fois la durée selon l’API utilisée.',
        documentTopics: [
          'https://docs.godotengine.org/en/4.5/classes/class_input.html#class-input-method-get-axis',
          'https://docs.godotengine.org/en/4.5/classes/class_characterbody2d.html#class-characterbody2d-method-move-and-slide',
        ],
        questions: [
          QuizQuestion(
            "Avec vitesse = 120, ui_left à pleine intensité et ui_right au repos, le joueur avance sans obstacle pendant 0,5 seconde. Quel déplacement horizontal donne move_and_slide() ?",
            ["−60 unités", "+60 unités", "−120 unités"],
            0,
            "get_axis soustrait l’intensité de gauche à celle de droite, soit 0 − 1. La vitesse vaut −120 unités par seconde et move_and_slide() applique la durée du mouvement.",
          ),
        ],
      ),
      ProfessionalModule(
        'Physique et couches',
        'Les formes de collision, couches et masques définissent les interactions. Les zones détectent une présence tandis que les corps répondent à des règles physiques.',
        '''# Script de la zone. Assigne les couches du joueur et du mur dans l’inspecteur.
extends Area2D

func _ready() -> void:
    collision_layer = 4  # troisième bit, couche 3
    collision_mask = 1   # couche 1 uniquement
    monitoring = true
    body_entered.connect(_entree)

func _entree(corps: Node2D) -> void:
    print("Entrée : ", corps.name)''',
        'Avec joueur sur couche 1, mur sur 2 et zone sur 3, active le masque 2 du joueur et le masque 1 de la zone. Vérifie arrêt au mur et signal body_entered dans la zone. Retire seulement le masque de la zone puis refais le trajet. Compare ensuite une pente et un passage rapide.',
        'Un masque incorrect peut produire une absence de collision qui ressemble à un défaut de mouvement.',
        documentTopics: ['godot-manual-a11b44e2eb292d7fc7a2'],
        sections: [
          LessonSection(
            'Construire la matrice',
            'Une couche indique où se trouve l’objet. Un masque indique les couches qu’il examine. Utilise CharacterBody2D pour le joueur, StaticBody2D pour le mur et Area2D pour la zone. Chacun reçoit un CollisionShape2D avec une forme. Active monitoring sur la zone et relie body_entered à une méthode qui affiche le nom du corps entrant.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le joueur est sur la couche 1 et détecte le mur sur la couche 2. Tu vides seulement le masque de l’Area2D. Le joueur traverse la zone puis atteint le mur. Que constates-tu ?",
            [
              "La zone émet body_entered et le joueur traverse le mur.",
              "La zone reste silencieuse et le mur bloque le joueur.",
              "La zone reste silencieuse et le joueur traverse le mur.",
            ],
            1,
            "La zone ne surveille plus la couche 1. Le masque du joueur vise toujours la couche 2, donc le contact avec le mur fonctionne encore.",
          ),
        ],
      ),
      ProfessionalModule(
        'Signaux et découplage',
        'Un signal publie un événement sans imposer les destinataires. Les connexions doivent être créées une fois et suivre la vie des objets.',
        'signal objet_collecte(id)\nfunc collecter():\n    objet_collecte.emit(identifiant)',
        'Connecte le signal de l’objet au parent et ajoute deux récepteurs pour le compteur et le son. Appelle collecter deux fois sur la même instance. Observe le double envoi puis ajoute un booléen pour ne publier qu’une seule fois. Une nouvelle instance doit pouvoir émettre à son tour.',
        'Reconnecter un signal à chaque ouverture peut déclencher plusieurs fois la même action.',
        sections: [
          LessonSection(
            'Donner une valeur au signal',
            'Place extends Area2D puis @export var identifiant: String = "cle" avant le fragment. Le nom id dans la déclaration décrit le paramètre transmis. La valeur réellement envoyée vient de identifiant. Dans le parent, connecte objet_collecte avant d’appeler collecter. Pour empêcher la seconde émission, vérifie le booléen puis modifie-le avant emit.',
          ),
        ],
      ),
      ProfessionalModule(
        'Ressources et états',
        'Les ressources peuvent partager une configuration entre instances. L’état mutable de jeu doit être distingué de cette définition partagée.',
        'class_name ObjetDefinition\nextends Resource\n@export var identifiant: String\n@export var valeur: int',
        'Crée une définition de valeur 4 utilisée par deux adversaires. Fais passer le premier de repos à poursuite, puis à repos quand la cible disparaît. Vérifie que le second reste au repos et que la valeur du fichier de définition reste 4.',
        'Modifier une ressource partagée pour une seule instance peut changer toutes les instances qui la référencent.',
        documentTopics: [
          'godot-manual-6d28d5e61036ffdf29d5',
          'https://docs.godotengine.org/en/4.5/tutorials/scripting/resources.html',
        ],
        sections: [
          LessonSection(
            'Instancier la définition',
            'Enregistre le script de ressource séparément. Crée un fichier .tres de type ObjetDefinition dans l’éditeur. Assigne ce même fichier au champ @export var definition: ObjetDefinition de chaque adversaire. Place le champ d’état dans le script de chaque adversaire. Deux lectures du même chemin peuvent renvoyer la même ressource en mémoire.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Deux adversaires partagent la même ressource .tres en mémoire. A passe definition.valeur de 4 à 9 et se met en poursuite dans son script. Que lit B, initialement au repos ?",
            [
              "La valeur 4 et l’état repos",
              "La valeur 9 et l’état poursuite",
              "La valeur 9 et l’état repos",
            ],
            2,
            "Les deux scripts consultent la même ressource, donc B voit aussi 9. L’état de poursuite appartient au nœud A et B reste au repos.",
          ),
        ],
      ),
      ProfessionalModule(
        'UI et adaptation',
        'Les Control utilisent ancres et conteneurs pour composer des interfaces adaptatives. Le focus et les actions doivent rester utilisables au clavier et à la manette.',
        'Menu (Control)\n  MarginContainer\n    VBoxContainer\n      Button\n      Button',
        'Construis le menu Pause avec Reprendre et Options. Donne le focus à Reprendre. Vérifie le passage à Options et le retour sans souris, puis ferme et rouvre le menu. Recommence avec deux résolutions et des libellés longs. Note tout bouton coupé ou inaccessible.',
        'Positionner tous les contrôles en pixels absolus casse souvent le menu dans une autre résolution.',
        documentTopics: [
          'https://docs.godotengine.org/en/4.5/tutorials/ui/gui_containers.html',
          'https://docs.godotengine.org/en/4.5/tutorials/ui/gui_navigation.html',
        ],
        sections: [
          LessonSection(
            'Obtenir un premier focus',
            'Reproduis le schéma dans l’éditeur. Le conteneur place ses enfants automatiquement. Son bouton initial peut recevoir grab_focus() dans _ready. Règle les voisins de focus des deux boutons. Si l’arbre est mis en pause, donne au menu un mode de traitement qui reste actif pendant la pause.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le menu Pause traite les entrées, mais aucun bouton n’est sélectionné à la réouverture. Comment permettre à la manette d’activer directement Reprendre ?",
            [
              "Appeler grab_focus() sur Reprendre quand le menu redevient visible",
              "Placer Reprendre en tête du VBoxContainer à chaque ouverture",
              "Agrandir les ancres de Reprendre pour couvrir la largeur du menu",
            ],
            0,
            "grab_focus() désigne le bouton qui recevra l’action de validation. Le conteneur organise les positions et les voisins règlent les déplacements à partir du bouton choisi.",
          ),
        ],
      ),
      ProfessionalModule(
        'Sauvegarde et chargement',
        'Une sauvegarde doit contenir identités et valeurs stables avec version de format. Les erreurs de lecture et d’écriture doivent préserver une reprise compréhensible. '
            'FileAccess.open avec WRITE tronque une destination existante : n’ouvre jamais la sauvegarde officielle avant validation. '
            'Écris un fichier .tmp dans user://, vérifie les erreurs d’ouverture et d’écriture, ferme-le, puis remplace la destination selon la procédure de plateforme. '
            'Garde une copie de secours et teste l’interruption ; un fichier temporaire seul n’est pas une transaction. '
            'JSON parse la syntaxe, puis un contrôle séparé vérifie version, champs, types et domaines avant de publier l’état.',
        'extends Node\nfunc _ready() -> void:\n    var donnees := {"version": 1, "score": 3}\n    var fichier := FileAccess.open("user://sauvegarde.tmp", FileAccess.WRITE)\n    if fichier == null:\n        push_error("Ouverture refusée : " + str(FileAccess.get_open_error()))\n        return\n    fichier.store_string(JSON.stringify(donnees))\n    fichier.flush()\n    var erreur := fichier.get_error()\n    fichier.close()\n    if erreur != OK:\n        push_error("Écriture refusée : " + str(erreur))\n        return\n    print("Fichier temporaire écrit ; remplacement non encore effectué")',
        'Vérifie le .tmp sans remplacer l’ancien fichier. Implémente ensuite validation, sauvegarde précédente et remplacement avec retour Error contrôlé ; teste lecture absente, JSON cassé, version inconnue, panne d’écriture et interruption avant remplacement. Documente précisément la reprise.',
        'Sérialiser directement des chemins de nœuds rend les données dépendantes de la structure de scène.',
      ),
      ProfessionalModule(
        'Diagnostic et optimisation',
        'Le débogueur et le profiler relient un défaut à un scénario. Nombre de nœuds, traitements par image et ressources chargées doivent être mesurés.',
        '''# Sur le parent qui reste actif après fermeture du menu.
extends Node

func _ready() -> void:
    relever()

func relever() -> void:
    await get_tree().process_frame
    print("Nœuds : ", Performance.get_monitor(Performance.OBJECT_NODE_COUNT))

func fermer(menu: Node) -> void:
    menu.queue_free()
    relever()''',
        'Reproduis dix ouvertures et fermetures du même menu. Note le nombre de nœuds avant et après chaque cycle, une fois les suppressions traitées. Si le total augmente, repère le sous-arbre conservé dans l’arbre distant. Compare les temps du profileur sur le même trajet après correction.',
        'Supprimer visuellement un objet sans le libérer peut conserver des traitements et références.',
        documentTopics: [
          'godot-manual-d00f5eb345699a3568df',
          'https://docs.godotengine.org/en/4.5/classes/class_performance.html#class-performance-constant-object-node-count',
        ],
        questions: [
          QuizQuestion(
            "La scène compte 40 nœuds au départ, puis 43, 46 et 49 après trois fermetures du menu, une fois les suppressions traitées. Quel contrôle permet de savoir si d’anciens menus subsistent ?",
            [
              "Comparer le temps de rendu des trois ouvertures dans le profileur",
              "Compter les nœuds du menu dans le fichier de scène enregistré",
              "Chercher des copies du sous-arbre du menu dans l’arbre distant après fermeture",
            ],
            2,
            "Trois nœuds de plus par cycle donnent un indice. L’arbre distant montre les instances encore présentes pendant le jeu, y compris les menus simplement masqués.",
          ),
        ],
      ),
      ProfessionalModule(
        'Export et jeu terminé',
        'Un export vérifie ressources, actions, résolutions et sauvegarde sur la cible réelle. Le dossier doit permettre de reconstruire le jeu et de comprendre ses limites.',
        '''# Sur un nœud de la scène principale. Assigne le chemin de la texture à tester.
extends Node
@export var chemin: String = "res://joueur.png"

func _ready() -> void:
    if not ResourceLoader.exists(chemin):
        push_error("Ressource absente : " + chemin)
        return
    var image := ResourceLoader.load(chemin) as Texture2D
    if image == null:
        push_error("Texture illisible : " + chemin)
        return
    print("Dimensions : ", image.get_size())''',
        'Installe les modèles correspondant à la version de l’éditeur. Fixe la scène principale et un préréglage puis exporte vers un dossier vide. Lance le jeu hors éditeur, termine le niveau et vérifie la reprise après relance. Contrôle une ressource chargée par chemin. Confie ensuite le même export à une autre personne sur un profil vierge. Demande-lui de démarrer et de terminer le niveau sans aide. Note le premier point de blocage éventuel et le résultat de sa relance.',
        'Le succès dans l’éditeur ne prouve pas la présence des ressources et permissions dans l’export.',
        documentTopics: [
          'godot-manual-b38e6688e8ce4d449d66',
          'godot-manual-7b2b4b253697f29b59b5',
        ],
        questions: [
          QuizQuestion(
            "Un niveau charge une ressource par son chemin. Elle existe dans l’éditeur et manque dans le jeu exporté, qui démarre bien. Quel essai cible son inclusion dans le paquet ?",
            [
              "Réinstaller les modèles d’export et relancer la scène dans l’éditeur",
              "Inclure la ressource dans le préréglage, réexporter et rejouer le niveau hors éditeur",
              "Définir le niveau comme scène principale et le tester avec F6",
            ],
            1,
            "Le préréglage détermine les fichiers inclus. Relancer le niveau depuis un nouvel export permet de vérifier si le jeu y trouve cette ressource par son chemin.",
          ),
        ],
      ),
    ],
  ),
  'pygame': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Python 3.12 et Pygame 2.6.1 dans .venv comme les suites P1–P6 ; conserve versions et lock de dépendances. '
        'Les premiers pas enseignent Python, coordonnées et temps sans autre cours obligatoire. '
        'Les programmes marqués complets se lancent comme jeu.py ; les extraits indiquent leur emplacement dans la boucle déjà construite. '
        'Les ressources sont originales ou autorisées ; les tests de logique, un pilote SDL factice et une vraie fenêtre ne prouvent pas les mêmes comportements.',
    reference: 'https://www.pygame.org/docs/',
    project: 'Jeu d’arcade 2D Pygame',
    requirements: [
      'Créer boucle de jeu, contrôles, collisions et objectifs.',
      'Gérer états, audio, ressources et sauvegarde.',
      'Tester temps, frontières et fermeture des ressources.',
      'Livrer jeu installable avec contrôles et mesures.',
    ],
    modules: [
      ProfessionalModule(
        'Fenêtre et boucle principale',
        'La boucle traite événements, simulation et rendu. La fermeture doit arrêter proprement les ressources ; un état de jeu reste distinct de la fenêtre.',
        'pygame.init()\necran = pygame.display.set_mode((800, 600))\nhorloge = pygame.time.Clock()',
        'Réutilise la boucle des premiers pas. Affiche un fond uni, puis ferme la fenêtre pendant le jeu et pendant la pause. Vérifie que la fenêtre répond dans les deux cas, que le programme rend la main au terminal et que pygame.quit() est appelé à la sortie.',
        'Ne pas vider la file d’événements rend la fenêtre peu réactive.',
        documentTopics: [
          'https://raw.githubusercontent.com/pygame/pygame/2.6.1/docs/reST/ref/event.rst',
          'pygame-tutorial-open-a1209cc2db6b1bbcf90e',
        ],
        sections: [
          LessonSection(
            'Compléter l’initialisation',
            'Commence par import pygame. Après l’extrait, initialise en_cours à True et place le traitement de pygame.event.get() dans while en_cours. QUIT met en_cours à False. À chaque tour, remplis le fond, appelle pygame.display.flip() puis horloge.tick(60). Garde le traitement des événements actif en pause et appelle pygame.quit() après la boucle.',
          ),
        ],
        questions: [
          QuizQuestion(
            "En pause, la fenêtre reste affichée, mais cliquer sur sa croix ne rend plus la main au terminal. Où traiter pygame.QUIT pour fermer proprement le jeu dans les deux états ?",
            [
              "Dans le bloc qui fait avancer la simulation lorsque la pause est désactivée",
              "Dans la boucle des événements à chaque tour, avec pygame.quit() après la boucle principale",
              "Après la boucle principale, juste avant le dernier appel à pygame.quit()",
            ],
            1,
            "Même en pause, pygame.event.get() doit pouvoir fournir QUIT. Le traitement met en_cours à False, la boucle se termine et pygame.quit() libère les ressources.",
          ),
        ],
      ),
      ProfessionalModule(
        'Temps et simulation',
        'La durée écoulée relie vitesse et déplacement. Une simulation à pas fixe offre d’autres garanties qu’un pas variable et doit définir le traitement d’un retard important.',
        'dt = horloge.tick(60) / 1000.0\nx += vitesse * dt',
        'Compare mouvement à 30, 60 et 120 images par seconde puis simule une pause de calcul.',
        'Ajouter une distance constante par image change la vitesse selon la machine.',
      ),
      ProfessionalModule(
        'Entrées et états',
        'Les événements ponctuels et l’état maintenu des touches répondent à des besoins différents. Un mapping d’actions sépare intention de jeu et périphérique.',
        'for evenement in pygame.event.get():\n    if evenement.type == pygame.QUIT:\n        en_cours = False',
        'Maintiens la flèche droite une seconde. Vérifie un déplacement continu. Bascule la pause avec P puis relâche la flèche avant de reprendre. Vérifie que le personnage reste immobile. Ferme enfin la fenêtre en pause et contrôle que la boucle se termine.',
        'Traiter une action ponctuelle à partir d’une touche maintenue peut la déclencher à chaque image.',
        documentTopics: [
          'https://raw.githubusercontent.com/pygame/pygame/2.6.1/docs/reST/ref/key.rst',
          'pygame-tutorial-open-0ceb1985105bc5f74281',
        ],
        sections: [
          LessonSection(
            'Lire le clavier une seule fois par tour',
            'L’extrait est dans la boucle, après en_cours = True. Traite KEYDOWN pour la touche K_p en inversant un booléen de pause. Laisse la répétition automatique désactivée pour ce test. Après la boucle des événements, consulte pygame.key.get_pressed()[pygame.K_RIGHT] et applique vitesse * dt uniquement si le jeu est actif.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Sans répétition automatique, tu tiens la flèche droite, appuies sur P pour faire pause, puis relâches la flèche avant de reprendre avec P. Que fait le personnage à la reprise ?",
            [
              "Il repart à droite jusqu’au prochain événement KEYDOWN.",
              "Il avance d’un pas à droite avant de s’arrêter.",
              "Il reste immobile dès la première mise à jour.",
            ],
            2,
            "KEYDOWN sur P sert à changer d’état. Le déplacement dépend de get_pressed() à chaque tour. À la reprise, la flèche droite est déjà relâchée.",
          ),
        ],
      ),
      ProfessionalModule(
        'Surfaces et rendu',
        'Les surfaces et rectangles décrivent dessin et placement. Les ressources chargées et converties une fois évitent du travail répété dans la boucle chaude.',
        'image = pygame.image.load("joueur.png").convert_alpha()\necran.fill((20, 20, 30))\necran.blit(image, position)\npygame.display.flip()',
        'Affiche un PNG transparent à la position monde (120, 40). Déplace la caméra de (30, 0) et vérifie que le dessin commence à (90, 40) sans changer la position monde. Inverse deux dessins qui se chevauchent, puis essaie une image absente et note le chemin signalé.',
        'Recharger les images depuis le disque à chaque image provoque latences et allocations inutiles.',
        documentTopics: [
          'https://raw.githubusercontent.com/pygame/pygame/2.6.1/docs/reST/ref/surface.rst',
          'pygame-tutorial-open-cc41ed2ee02d5c8e9154',
        ],
        sections: [
          LessonSection(
            'Placer le chargement',
            'Après set_mode et avant la boucle, charge joueur.png une seule fois. convert_alpha conserve la transparence par pixel. Dans la boucle, calcule position en soustrayant les coordonnées de la caméra de celles du joueur. fill efface l’image précédente, blit dessine la surface et flip présente l’image terminée.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le joueur reste en (120, 40) dans le monde et la caméra passe en (30, 15). Quelle position faut-il transmettre à ecran.blit pour tenir compte du déplacement de la caméra ?",
            ["(90, 25)", "(150, 55)", "(90, 40)"],
            0,
            "On soustrait les deux coordonnées de la caméra à celles du joueur. Le dessin commence en (120 − 30, 40 − 15) et la position du joueur dans le monde reste intacte.",
          ),
        ],
      ),
      ProfessionalModule(
        'Collisions et déplacements',
        'Un rectangle donne une collision simple mais approximative. Un mouvement rapide peut traverser une forme entre deux pas ; la stratégie doit correspondre à la vitesse et précision requises.',
        'import pygame\ndef avancer_x(joueur, mur, distance):\n    suivant = joueur.move(distance, 0)\n    if suivant.colliderect(mur):\n        if distance > 0:\n            suivant.right = mur.left\n        elif distance < 0:\n            suivant.left = mur.right\n    return suivant\n\njoueur = pygame.Rect(0, 0, 10, 10)\nmur = pygame.Rect(12, 0, 10, 10)\nprint(avancer_x(joueur, mur, 5).x)\nprint(joueur.x)',
        'Attends 2 puis 0 : la fonction renvoie un nouveau Rect arrêté au bord sans modifier le joueur d’origine. Teste distance zéro, bord seul et mouvement négatif. Avec distance 30, démontre la traversée possible : cette résolution discrète horizontale suppose un petit pas et n’est pas une collision balayée ; implémente ensuite une stratégie adaptée aux objets rapides.',
        'Détecter un chevauchement sans résoudre la position peut maintenir un objet bloqué dans un mur.',
        documentTopics: [
          'https://raw.githubusercontent.com/pygame/pygame/2.6.1/docs/reST/ref/rect.rst',
        ],
        questions: [
          QuizQuestion(
            "Le joueur et le mur ont chacun 10 pixels de large, avec x = 0 et x = 12 sur la même ligne. Que valent avancer_x(joueur, mur, 30).x puis joueur.x dans l’exemple ?",
            ["2 puis 0", "30 puis 30", "30 puis 0"],
            2,
            "Le nouveau rectangle commence à 30, au-delà du mur qui finit à 22. colliderect ne teste que la position finale. move a laissé le rectangle initial à 0.",
          ),
        ],
      ),
      ProfessionalModule(
        'Sprites et composition',
        'Les groupes organisent mise à jour et rendu mais ne remplacent pas une séparation entre règles, données et présentation. Chaque objet a un cycle de création et retrait. '
            'Une classe regroupe des données par instance et des méthodes ; self désigne l’instance. '
            'Sprite est la classe de base : super().__init__ prépare son appartenance aux groupes. '
            'Group.draw attend image et rect ; update est appelée par Group.update avec les arguments choisis par ton programme. '
            'Conserve une position flottante puis synchronise rect pour éviter de perdre les petits déplacements.',
        'import pygame\nclass Joueur(pygame.sprite.Sprite):\n    def __init__(self):\n        super().__init__()\n        self.image = pygame.Surface((30, 30), pygame.SRCALPHA)\n        self.image.fill("gold")\n        self.rect = self.image.get_rect(topleft=(80, 160))\n        self.position = pygame.Vector2(self.rect.topleft)\n        self.vitesse = 120.0\n    def update(self, dt):\n        self.position.x += self.vitesse * dt\n        self.rect.topleft = (round(self.position.x), round(self.position.y))\n# Après set_mode : joueur = Joueur(); groupe = pygame.sprite.Group(joueur)\n# Dans la boucle : groupe.update(delta), puis groupe.draw(ecran) avant flip.',
        'Intègre ce sprite dans la boucle des premiers pas. Compare dix pas de 0.001 seconde et un pas de 0.01 avec tolérance flottante, puis retire le sprite avec kill et vérifie tous ses groupes. Crée projectile et collectable avec création/retrait explicites.',
        'Retirer un sprite d’un groupe ne garantit pas que toutes les autres références ont été supprimées.',
      ),
      ProfessionalModule(
        'Audio et interface de jeu',
        'Les sons doivent être chargés, réglables et synchronisés avec des événements métier. Les menus ont besoin de focus, états et retours lisibles.',
        'son_collecte = pygame.mixer.Sound("collecte.wav")\nson_collecte.set_volume(0.5)',
        'Charge un son autorisé et déclenche-le une seule fois quand le score passe de 0 à 1. Recommence avec volume nul puis sans fichier. Dans les trois cas, vérifie le même point gagné et un retour visuel. Le menu doit rester utilisable quand le son est indisponible.',
        'Jouer un son dans une condition vraie à chaque image le relance en boucle.',
        documentTopics: [
          'https://raw.githubusercontent.com/pygame/pygame/2.6.1/docs/reST/ref/mixer.rst',
          'pygame-tutorial-open-27d64572c97defe17abf',
        ],
        sections: [
          LessonSection(
            'Déclencher un son',
            'Le fragment prépare le son. Après l’initialisation, vérifie pygame.mixer.get_init() et charge le WAV une seule fois. En cas de fichier absent ou de pygame.error, garde une valeur None. Lors d’une collecte, mets à jour le score puis appelle son_collecte.play() seulement si le son existe. Une image redessinée sans nouvelle collecte ne doit pas rejouer ce son.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Une collecte fait passer le score de 0 à 1. Le jeu redessine ensuite ce score pendant 60 images. Si le son est chargé, où placer play() pour ne l’entendre qu’une fois ?",
            [
              "Dans le traitement de la collecte qui vient d’ajouter le point",
              "Dans le rendu du score, chaque fois que score == 1",
              "Dans la boucle principale, chaque fois que le canal audio se libère",
            ],
            0,
            "Le passage de 0 à 1 se produit une seule fois. Le dessin se répète et le canal peut redevenir libre alors qu’aucune autre collecte n’a eu lieu.",
          ),
        ],
      ),
      ProfessionalModule(
        'Niveaux et sauvegarde',
        'Les niveaux et sauvegardes sont des données externes à valider. Versionner le format permet des évolutions et une erreur de lecture ne doit pas effacer la progression.',
        'import json\ndef lire_niveau(texte):\n    donnees = json.loads(texte)\n    if type(donnees) is not dict or type(donnees.get("version")) is not int or donnees["version"] != 1:\n        raise ValueError("Version non prise en charge")\n    score = donnees.get("score")\n    if type(score) is not int or not 0 <= score <= 1000000:\n        raise ValueError("Score invalide")\n    return score\n\nprint(lire_niveau(\'{"version":1,"score":0}\'))',
        'Garde la version 1 et essaie les scores 0, 1000000, -1, 1000001, true et 1.5. Seuls les deux premiers passent. Essaie aussi une clé absente et un JSON tronqué. Pars d’un record de 7 et vérifie après chaque refus que le fichier témoin et le record restent inchangés.',
        'Utiliser pickle pour un fichier non fiable permet une exécution de contenu non prévu.',
        documentTopics: [
          'https://docs.python.org/3.12/library/json.html#json.loads',
          'https://docs.python.org/3.12/library/stdtypes.html#boolean-type-bool',
        ],
        sections: [
          LessonSection(
            'Distinguer un test de lecture d’une sauvegarde',
            'La fonction travaille sur une chaîne et renvoie un score. Elle n’écrit aucun fichier. Pour tester la conservation, ouvre un fichier témoin dans un dossier temporaire. Essaie la lecture dans un bloc try. En cas de ValueError, garde l’ancienne valeur et compare les octets du témoin. Ne passe à l’écriture que si le retour est valide.',
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et profilage Pygame',
        'Les règles pures se testent sans fenêtre. Les mesures distinguent coût de simulation, rendu et accès aux ressources ; le scénario doit rester reproductible.',
        'import unittest\ndef deplacer(position, vitesse, duree):\n    if duree < 0:\n        raise ValueError("Durée négative")\n    return position + vitesse * duree\n\nclass TempsTests(unittest.TestCase):\n    def test_distance_et_repos(self):\n        self.assertEqual(deplacer(10, 20, 0.5), 20)\n        self.assertEqual(deplacer(10, 20, 0), 10)\n    def test_refus(self):\n        with self.assertRaises(ValueError):\n            deplacer(10, 20, -0.5)\n\nif __name__ == "__main__":\n    unittest.main()',
        'Enregistre l’exemple dans test_temps.py et lance python -m unittest -v test_temps. Vérifie les deux tests puis modifie le calcul pour reproduire un échec. Après correction, ajoute le contact bord à bord du module collisions. Profile une scène reproductible avec python -m cProfile -s cumulative jeu.py et compare les appels les plus coûteux.',
        'Un test fondé sur la durée réelle peut varier selon la charge de la machine.',
        documentTopics: [
          'https://docs.python.org/3.12/library/unittest.html#unittest.TestCase.assertRaises',
          'https://docs.python.org/3.12/library/profile.html#instant-user-s-manual',
        ],
        questions: [
          QuizQuestion(
            "Tu remplaces le test duree < 0 par duree <= 0 dans deplacer. Que signale unittest pour test_distance_et_repos et test_refus ?",
            [
              "Les deux tests réussissent.",
              "test_distance_et_repos signale une erreur et test_refus réussit.",
              "test_distance_et_repos réussit et test_refus signale une erreur.",
            ],
            1,
            "Le cas de repos utilise une durée nulle et lève maintenant une ValueError inattendue. Pour la durée négative, assertRaises attend justement cette erreur.",
          ),
        ],
      ),
      ProfessionalModule(
        'Distribution du jeu',
        'La distribution fixe Python, dépendances et chemins de ressources. Le jeu doit démarrer depuis un dossier de travail différent et quitter sans processus restant.',
        'python -m venv .venv\npython -m pip install -r requirements.txt\npython -m jeu',
        'Dans une copie du projet, crée un environnement neuf, active-le et contrôle les versions avant et après installation des dépendances. Depuis la racine, lance python -m jeu. Depuis un autre dossier, lance le fichier jeu.py par son chemin absolu. Vérifie chargement des images, sauvegarde et fermeture dans les deux cas.',
        'Un chemin relatif au dossier courant peut casser lorsque le jeu est lancé depuis un raccourci.',
        documentTopics: [
          'https://docs.python.org/3.12/library/venv.html#creating-virtual-environments',
          'https://docs.python.org/3.12/library/pathlib.html#pathlib.PurePath.parent',
        ],
        sections: [
          LessonSection(
            'Préparer les chemins',
            'Les commandes de l’exemple sont destinées au terminal. Après la première, active .venv avec .\\.venv\\Scripts\\Activate.ps1 sous PowerShell ou source .venv/bin/activate sous Bash. Dans cet exercice, jeu.py et requirements.txt sont à la racine. Utilise Path(__file__).resolve().parent après from pathlib import Path pour construire les chemins des ressources à partir du fichier du jeu.',
          ),
        ],
        questions: [
          QuizQuestion(
            "joueur.png est à côté de jeu.py. Tu lances le script par son chemin absolu depuis un autre dossier. Quelle expression retrouve le PNG quel que soit le dossier de départ ?",
            [
              "Path.cwd() / \"joueur.png\"",
              "Path(\"joueur.png\").resolve()",
              "Path(__file__).resolve().parent / \"joueur.png\"",
            ],
            2,
            "__file__ désigne jeu.py. Son dossier parent contient l’image. Les deux autres chemins sont calculés à partir du dossier où le terminal a lancé le jeu.",
          ),
        ],
      ),
    ],
  ),
  'gdscript': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Godot 4.5 standard et GDScript, correctif relevé ; le cours reprend l’éditeur et les bases sans autre cours obligatoire. '
        'Les scripts extends Node se placent sur la racine Node de coffre.tscn ; les autres types et enfants sont indiqués dans le module. '
        'F6 lance la scène courante, --headless --path dossier --script tests.gd lance un banc SceneTree. '
        'Les assertions sont ignorées en export release : les validations de données restent des if avec retours explicites.',
    reference:
        'https://docs.godotengine.org/fr/stable/tutorials/scripting/gdscript/',
    project: 'Bibliothèque de logique de jeu GDScript',
    requirements: [
      'Écrire fonctions, types et états de jeu testables.',
      'Gérer nœuds, signaux et ressources sans références expirées.',
      'Traiter sauvegarde, erreurs et traitements différés.',
      'Livrer scènes de test et documentation des contrats.',
    ],
    modules: [
      ProfessionalModule(
        'Syntaxe et types',
        'L’indentation délimite les blocs ; les annotations et l’inférence rendent les contrats lisibles. Les types de moteur ont des opérations propres.',
        'var points: int = 7\nvar vitesse := 120.0\nconst LIMITE := 100',
        'Ajoute les déclarations sous extends Node et affiche les trois valeurs dans _ready. Compare points à LIMITE avec 7, 100 puis 101. Choisis si 100 est permis et teste la frontière. Affecte ensuite une chaîne à points dans une copie et relève le diagnostic.',
        'Une annotation ne valide pas à elle seule les données chargées d’un fichier.',
        documentTopics: [
          'godot-manual-dda6a9dc40611deeda22',
          'godot-manual-4f9997c910d7757de026',
        ],
        questions: [
          QuizQuestion(
            "Avec var points: int = 7 et const LIMITE := 100, quelle affectation est refusée par le typage avant même de comparer points à LIMITE ?",
            ["points = \"100\"", "points = 101", "points = 100"],
            0,
            "Les guillemets font de \"100\" une chaîne. Les nombres 100 et 101 sont tous deux des entiers. Une condition distincte doit faire respecter la limite.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions et contrats',
        'func définit une opération ; les types de paramètres et retour clarifient son interface. Les erreurs attendues doivent être représentées explicitement.',
        'extends Node\nfunc retirer(stock: int, quantite: int) -> Dictionary:\n    if stock < 0 or quantite < 0 or quantite > stock:\n        return {"ok": false, "erreur": "Quantité ou stock invalide"}\n    return {"ok": true, "reste": stock - quantite}\nfunc _ready() -> void:\n    print(retirer(3, 2))\n    print(retirer(3, 0))\n    print(retirer(3, 4))',
        'Vérifie les champs du résultat pour succès (reste 1), quantité zéro (reste 3), stock vide et refus négatif ou insuffisant. Répète la validation en export release : son comportement ne doit pas dépendre d’assert. Garde les assertions seulement dans un banc sans effets utiles.',
        'Une assertion de développement ne remplace pas une validation des entrées en production.',
      ),
      ProfessionalModule(
        'Arrays et Dictionaries',
        'Les collections peuvent partager leurs références et contenir des données de forme variable. Une copie superficielle ne duplique pas automatiquement les éléments imbriqués.',
        'extends Node\nfunc _ready() -> void:\n    var stock := {"cle": 2, "carte": 0}\n    var alias = stock\n    alias["cle"] = 3\n    print(stock["cle"])\n    for produit in ["carte", "prune"]:\n        if stock.has(produit):\n            print(produit, " : ", stock[produit])\n        else:\n            print(produit, " absent")',
        'Attends 3, carte : 0 et prune absent. Compare assignation, duplicate() et duplicate(true) avec une collection imbriquée. Refuse un mauvais type avant le calcul ; get avec repli zéro ne convient que si le contrat assimile explicitement absence et zéro.',
        'Modifier une collection via une seconde référence peut changer l’état observé ailleurs.',
        documentTopics: [
          'godot-manual-e30cfc3deed736d7ad94',
          'https://docs.godotengine.org/en/4.5/classes/class_dictionary.html#class-dictionary-method-duplicate',
        ],
        sections: [
          LessonSection(
            'Suivre une modification imbriquée',
            'Le nom alias désigne le même dictionnaire que stock. Pour la variante, utilise {"sac": [2]}. Avec duplicate(), modifier le premier élément du tableau dans la copie modifie aussi celui de l’original. Avec duplicate(true) sur une nouvelle donnée de départ, les tableaux et dictionnaires imbriqués sont dupliqués. Vérifie le contenu de chaque sac après une seule modification.',
          ),
        ],
        questions: [
          QuizQuestion(
            "On part de stock = {\"sac\": [2]}. Dans chaque essai, on met copie[\"sac\"][0] à 5. Que lit-on dans le sac d’origine avec stock.duplicate(), puis avec stock.duplicate(true) en repartant de [2] ?",
            ["2 puis 2", "5 puis 2", "5 puis 5"],
            1,
            "duplicate() partage encore le tableau du sac. Avec true, le tableau imbriqué est lui aussi copié, donc la seconde modification laisse l’original à 2.",
          ),
        ],
      ),
      ProfessionalModule(
        'Classes et ressources',
        'Un script peut définir un type réutilisable ; Resource porte des données partageables. L’état d’une instance doit être distingué de sa configuration.',
        'class_name ObjetDefinition\nextends Resource\n@export var identifiant: String',
        'Dans un script séparé, crée deux objets avec ObjetDefinition.new(). Donne le nom cle au premier et vérifie que le second garde sa chaîne vide. Affecte maintenant le premier à un troisième nom et modifie son identifiant. Explique pourquoi seuls deux noms montrent le changement.',
        'Modifier une ressource commune peut changer la configuration de plusieurs instances.',
        documentTopics: [
          'godot-manual-469ea68c3d355cb16572',
          'https://docs.godotengine.org/en/4.5/tutorials/scripting/resources.html',
        ],
        questions: [
          QuizQuestion(
            "A et B proviennent de deux appels à ObjetDefinition.new(). Tu mets A.identifiant à « cle », puis tu fais C = A et C.identifiant = \"carte\". Que contiennent A.identifiant et B.identifiant ?",
            [
              "« cle » et une chaîne vide",
              "« carte » et « carte »",
              "« carte » et une chaîne vide",
            ],
            2,
            "C et A désignent la même ressource. Le second appel à new() a créé B séparément, avec son propre identifiant initialement vide.",
          ),
        ],
      ),
      ProfessionalModule(
        'Nœuds et durée de vie',
        'Les nœuds suivent le cycle de l’arbre. @onready attend un moment adapté à la résolution des enfants et queue_free programme une destruction.',
        '@onready var etiquette = get_node("Etiquette")\nfunc _ready():\n    etiquette.text = "Prêt"',
        'Lance la scène avec l’enfant Etiquette, puis sans lui dans une copie. Traite explicitement l’absence. Avec la scène valide, appelle queue_free sur l’enfant et contrôle sa validité à l’image suivante. Recrée ensuite un Label et actualise la référence avant d’écrire Prêt.',
        'Une référence nulle et une référence vers un objet libéré nécessitent des vérifications appropriées.',
        documentTopics: [
          'godot-manual-27c6ef6d3cd415e589f2',
          'https://docs.godotengine.org/en/4.5/classes/class_node.html#class-node-method-queue-free',
        ],
        sections: [
          LessonSection(
            'Préparer une référence sûre',
            'Ajoute extends Node avant l’extrait. Crée un enfant Label nommé Etiquette, avec le même usage des majuscules. @onready diffère la recherche jusqu’à l’initialisation de la scène. Pour un enfant facultatif, utilise get_node_or_null("Etiquette") as Label et vérifie le résultat avant accès. queue_free programme la libération à la fin de l’image.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le Label Etiquette a été libéré après queue_free(). Tu ajoutes un nouveau Label du même nom à la même place. Que devient la référence @onready etiquette du parent ?",
            [
              "Elle pointe vers le nouveau Label puisque son chemin est identique.",
              "Elle désigne encore l’ancien objet et cette référence est invalide.",
              "Elle garde l’ancien Label en vie tant que le parent existe.",
            ],
            1,
            "@onready résout le chemin lors de l’initialisation du parent. Le nom réutilisé ne met pas à jour la référence. Il faut récupérer le nouveau Label avant d’écrire.",
          ),
        ],
      ),
      ProfessionalModule(
        'Signaux et callbacks',
        'Les signaux publient des événements et les Callables décrivent des fonctions appelables. Connexion et déconnexion doivent respecter le propriétaire de la relation.',
        'extends Node\nsignal score_change(valeur: int)\nvar points: int = 0\nfunc ajouter_points(n: int) -> void:\n    if n < 0:\n        push_error("Points négatifs refusés")\n        return\n    points += n\n    score_change.emit(points)\nfunc annoncer(valeur: int) -> void:\n    print("Score : ", valeur)\nfunc _ready() -> void:\n    if not score_change.is_connected(annoncer):\n        score_change.connect(annoncer)\n    ajouter_points(2)',
        'Attends Score : 2. Vérifie zéro, refus négatif et une unique connexion avec is_connected ; relie ensuite une UI sans stocker le score dans son texte. Pour une connexion volontairement répétée, examine CONNECT_REFERENCE_COUNTED et sa déconnexion.',
        'Une seconde connexion du même Callable sans option adaptée est normalement refusée ; des Callables différents ou l’option de comptage ont d’autres règles. Ne suppose pas que toute reconnexion duplique silencieusement un appel.',
      ),
      ProfessionalModule(
        'Vecteurs et repères',
        'Vector2 et Transform2D expriment des positions et transformations. Les coordonnées locales et globales doivent être distinguées dans les calculs de direction.',
        'var direction := (cible.global_position - global_position).normalized()\nvelocity = direction * vitesse',
        'Place le poursuivant à (0, 0) et la cible à (3, 4) en coordonnées globales. À vitesse 10, relève velocity avant déplacement et compare à (6, 8) avec tolérance. Recommence à vitesse nulle, avec positions confondues, puis avec la cible sous un parent décalé.',
        'Soustraire une position locale à une position globale mélange deux repères.',
        documentTopics: [
          'godot-manual-64c3b2ce5e26d7c707eb',
          'https://docs.godotengine.org/en/4.5/classes/class_characterbody2d.html#class-characterbody2d-method-move-and-slide',
        ],
        sections: [
          LessonSection(
            'Situer les deux lignes',
            'Sur un CharacterBody2D, déclare @export var cible: Node2D et @export var vitesse: float = 10.0 puis assigne la cible dans l’inspecteur. Place le fragment dans _physics_process après un contrôle is_instance_valid(cible). Si la cible manque, remets velocity à Vector2.ZERO et quitte la fonction. Sinon, appelle move_and_slide() après le calcul. Soustraire les deux positions globales donne la direction dans un repère commun.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Le poursuivant est en (10, 5) et la cible en (13, 9) dans le repère global. Avec une vitesse de 10, que vaut velocity juste avant move_and_slide() ?",
            ["(6, 8)", "(30, 40)", "(−6, −8)"],
            0,
            "La différence cible moins poursuivant vaut (3, 4), de longueur 5. Diviser par 5 puis multiplier par 10 donne (6, 8).",
          ),
        ],
      ),
      ProfessionalModule(
        'Attente et opérations différées',
        'await suspend une fonction selon un signal ou résultat ; la reprise peut survenir après un changement d’état ou de scène. Le propriétaire doit pouvoir ignorer une reprise devenue invalide.',
        'extends Node\nvar generation: int = 0\nfunc charger() -> void:\n    generation += 1\n    var demande := generation\n    await get_tree().create_timer(0.2).timeout\n    if not is_inside_tree() or demande != generation:\n        return\n    print("Résultat courant : ", demande)\nfunc _ready() -> void:\n    charger()\n    charger()\nfunc _exit_tree() -> void:\n    generation += 1',
        'Deux appels rapprochés doivent publier seulement la génération 2. Retire la scène avant la fin : aucun résultat utile ne doit être appliqué à une scène inactive. Compare annulation logique par génération, durée de vie du propriétaire et nœud libéré ; ne promets pas d’arrêter physiquement le timer.',
        'Une attente ne garantit pas que les mêmes nœuds et états existent encore à la reprise.',
      ),
      ProfessionalModule(
        'Fichiers et JSON',
        'Les formats externes demandent validation de version, forme et unités. Les erreurs de fichier ne doivent pas être remplacées silencieusement par un nouvel état vide.',
        'extends Node\nfunc lire_score(texte: String) -> Dictionary:\n    var json := JSON.new()\n    if json.parse(texte) != OK:\n        return {"ok": false, "erreur": json.get_error_message()}\n    var donnees = json.data\n    if not donnees is Dictionary or donnees.get("version") != 1:\n        return {"ok": false, "erreur": "Version refusée"}\n    var score = donnees.get("score")\n    if not (score is int or score is float):\n        return {"ok": false, "erreur": "Nombre requis"}\n    if not is_finite(float(score)) or float(score) < 0 or float(score) > 1000000 or float(score) != floor(float(score)):\n        return {"ok": false, "erreur": "Entier de 0 à 1000000 requis"}\n    return {"ok": true, "score": int(score)}\nfunc _ready() -> void:\n    print(lire_score(\'{"version":1,"score":0}\'))',
        'Distingue score zéro, fraction, texte, booléen, clé absente, JSON null et syntaxe cassée. JSON peut représenter les nombres par float : valide leur domaine avant conversion et impose aussi la borne maximale du projet. Ajoute fichier absent, version 2 et migration sans écraser la sauvegarde antérieure.',
        'Un Dictionary décodé peut manquer des champs ou contenir des types incompatibles.',
        documentTopics: [
          'https://docs.godotengine.org/en/4.5/classes/class_json.html',
          'godot-manual-1a8a985874bbba28d461',
        ],
        sections: [
          LessonSection(
            'Lire un candidat',
            'parse renvoie un code d’erreur. Après OK, json.data peut encore être null ou contenir autre chose qu’un dictionnaire. get renvoie ici null pour un champ absent. L’exemple vérifie le type, les bornes et l’absence de partie fractionnaire avant int. Compare les valeurs numériques 3 et 3.0 au texte "3". Ne convertis pas une fraction avant le contrôle.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Trois documents JSON de version 1 donnent au champ score les valeurs 3.0, 3.5 et \"3\". Quelles valeurs la fonction lire_score accepte-t-elle ?",
            ["Seulement 3.0", "3.0 et 3.5", "3.0 et \"3\""],
            0,
            "3.0 est numérique et sans partie fractionnaire. La comparaison avec floor écarte 3.5 avant conversion en entier. Le test de type écarte la chaîne \"3\".",
          ),
        ],
      ),
      ProfessionalModule(
        'Tests et qualité GDScript',
        'Une scène de test peut vérifier les règles sans niveau complet. Typage, avertissements et mesures identifient des défauts complémentaires.',
        'assert(total([2, 3]) == 5)\nassert(total([]) == 0)',
        'Dans la scène de test, lance les deux assertions en débogage puis ajoute une liste à un élément négatif. Introduis volontairement un décalage de 1 dans le calcul. Relève l’assertion en échec, corrige le calcul puis vérifie en export que la validation des entrées repose sur un if explicite.',
        'Des essais uniquement dans le niveau final rendent les défauts difficiles à isoler.',
        documentTopics: ['godot-manual-3cfae9015e772856b219'],
        sections: [
          LessonSection(
            'Fournir la fonction appelée',
            'Le fragment contient les assertions. Sous extends Node, écris func total(valeurs: Array) -> int avec une variable locale somme initialisée à zéro. Parcours les entiers avec for, ajoute chacun à somme puis renvoie somme après la boucle. Place les assertions dans _ready. Choisis ici une somme signée, donc total([-2]) doit rendre -2.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Par erreur, total initialise somme à 1. En débogage, on vérifie d’abord total([2, 3]) == 5 puis total([]) == 0 avec assert. Où apparaît le premier échec ?",
            [
              "Celle sur la liste vide, car elle seule utilise la valeur initiale",
              "Aucune, car les deux résultats restent des entiers",
              "Celle sur [2, 3], car le résultat calculé vaut 6",
            ],
            2,
            "La première assertion attend 5, mais la boucle additionne 1 + 2 + 3. Le cas vide rendrait aussi 1 au lieu de 0 s’il était testé séparément.",
          ),
        ],
      ),
    ],
  ),
  'roblox': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Les premiers pas reprennent Luau et Studio ; aucun autre cours obligatoire. '
        'Relève la version de Roblox Studio, son canal, les lieux et les packages de test. '
        'Script serveur dans ServerScriptService, LocalScript dans StarterPlayerScripts ou StarterGui selon l’exemple, '
        'ModuleScript selon le chemin indiqué. Simulation locale avec plusieurs clients ; '
        'DataStore seulement dans un lieu privé de laboratoire et une portée de données séparée, jamais une sauvegarde de production.',
    reference: 'https://create.roblox.com/docs',
    project: 'Expérience coopérative avec inventaire persistant',
    requirements: [
      'Composer monde, contrôles, objectifs et interface.',
      'Garder récompenses, inventaire et permissions sous autorité serveur.',
      'Traiter persistance, limites, erreurs et duplication de requêtes.',
      'Tester plusieurs clients, latence et reprise puis livrer un dossier de jeu.',
    ],
    modules: [
      ProfessionalModule(
        'Instances et services',
        'Le modèle de données organise des Instances et des services. Parent, propriétés et durée de vie déterminent présence dans le monde et partage.',
        'local bloc = Instance.new("Part")\nbloc.Anchored = true\nbloc.Parent = workspace',
        'Lance le Script serveur avec une Part nommée Repere et placée au-dessus du sol. Observe Workspace avant et après l’affectation de Parent. Compare les vues serveur et client, puis arrête la session et vérifie la différence avec une pièce enregistrée dans le lieu.',
        'Placer une donnée dans un conteneur répliqué peut la rendre visible aux clients.',
        documentTopics: [
          'roblox-manual-191bad4db7940f06ef24',
          'roblox-manual-e9d75afb14f893278604',
        ],
        questions: [
          QuizQuestion(
            "Un Script serveur crée une Part nommée Repere, l’ancre puis exécute bloc.Parent = workspace. À quel moment cette pièce créée pendant le test figure-t-elle dans Workspace côté serveur ?",
            [
              "Dès Instance.new, puis elle reste dans le lieu après l’arrêt du test.",
              "Dès l’affectation de Parent et jusqu’à l’arrêt du test si rien ne la retire.",
              "Dès que Anchored vaut true et jusqu’à l’arrêt du test.",
            ],
            1,
            "Instance.new crée la pièce et Anchored la fixe. C’est Parent qui la place dans Workspace. L’arrêt du test supprime cette instance créée pendant la session.",
          ),
        ],
      ),
      ProfessionalModule(
        'Luau et modules de jeu',
        'Dans Explorer, crée un ModuleScript Regles sous ServerScriptService et colle l’exemple complet. '
            'require charge une fois son résultat dans ce contexte d’exécution ; serveur et clients n’ont pas une table partagée commune par ce mécanisme. '
            'Un alias et les annotations clarifient les contrats statiques, tandis que les entrées distantes exigent une validation runtime. '
            'Teste depuis un Script frère : local regles = require(script.Parent.Regles), puis regles.total(4, 2).',
        'local M = {}\nfunction M.total(prix: number, quantite: number): number\n    return prix * quantite\nend\nreturn M',
        'Dans un Script frère, affiche total(4, 2), total(4, 0) puis total(4, -1) via le module chargé. Attends 8, 0 et -4. Décide ensuite de refuser une quantité négative avant le calcul. Ajoute un test pour ce refus et vérifie les deux cas valides.',
        'Une table mutable de module peut devenir un état commun involontaire entre consommateurs.',
        documentTopics: [
          'roblox-manual-84f3d997ba15b0d832cc',
          'roblox-manual-2571f497017ee2ecb8b7',
        ],
        questions: [
          QuizQuestion(
            "Dans le module Regles, le paramètre quantite est de type number et total renvoie prix * quantite. Qu’affiche print(regles.total(4, -1)) avant l’ajout du contrôle métier ?",
            ["0", "Une erreur de type sur quantite", "-4"],
            2,
            "-1 est un nombre accepté par l’annotation. Le module calcule donc 4 × (−1). Pour refuser cette quantité, il faut la tester avant le produit.",
          ),
        ],
      ),
      ProfessionalModule(
        'Repères et physique',
        'Vector3 exprime des composantes ; CFrame exprime position et orientation. La simulation et la propriété réseau doivent correspondre à l’autorité voulue.',
        'bloc.Size = Vector3.new(4, 1, 6)\nbloc.CFrame = CFrame.new(0, 5, 0)',
        'Reprends la Part ancrée du premier module. Vérifie sa taille (4, 1, 6) et la position de son centre (0, 5, 0). Tourne-la de 90 degrés autour de Y sans déplacer son centre. Compare un décalage local et un décalage monde, puis désactive Anchored et observe la simulation.',
        'Accepter une position envoyée par le client comme preuve de réussite permet de falsifier un objectif.',
        documentTopics: [
          'https://create.roblox.com/docs/workspace/cframes',
          'roblox-tutorial-180d3f3fb1ae2a1a2172',
        ],
        sections: [
          LessonSection(
            'Préparer le bloc',
            'Place l’extrait dans le Script du premier module, après la création de bloc. Size contient trois longueurs en studs. CFrame.new(0, 5, 0) place le centre sans rotation. Pour le second essai, multiplie ce repère par CFrame.Angles(0, math.rad(90), 0). Compare ensuite le déplacement obtenu par multiplication à droite avec une translation selon l’axe du monde.',
          ),
        ],
        questions: [
          QuizQuestion(
            "La Part a une Size de (4, 1, 6) et un centre en (0, 5, 0). Tu multiplies son CFrame à droite par CFrame.Angles(0, math.rad(90), 0). Que lis-tu dans Position et Size ?",
            [
              "Position (0, 5, 0) et Size (4, 1, 6)",
              "Position (0, 5, 0) et Size (6, 1, 4)",
              "Position (0, 0, 0) et Size (4, 1, 6)",
            ],
            0,
            "La rotation fait pivoter les axes locaux autour du centre de la pièce. Ses dimensions le long de ces axes et son centre restent identiques.",
          ),
        ],
      ),
      ProfessionalModule(
        'Événements et durée de vie',
        'Les connexions réagissent aux événements et doivent être nettoyées avec leurs objets. Les callbacks partagés demandent contrôle des répétitions et des états.',
        'local connexion = bouton.Activated:Connect(function()\n    ouvrirMenu()\nend)\n-- Déconnecter lorsque le propriétaire du menu est détruit.',
        'Ouvre et ferme trois fois le panneau. Un appui doit toujours produire un seul message dans Output. Déconnecte le gestionnaire et vérifie qu’un appui supplémentaire reste sans effet. Réinstancie le panneau après une réapparition et contrôle la nouvelle connexion.',
        'Une connexion recréée sans nettoyage peut déclencher plusieurs récompenses pour un seul événement.',
        documentTopics: [
          'roblox-manual-4413645bab87e6bf9a1a',
          'https://create.roblox.com/docs/reference/engine/classes/GuiButton#Activated',
        ],
        sections: [
          LessonSection(
            'Placer le gestionnaire',
            'Dans StarterGui, ajoute un ScreenGui contenant un TextButton. Place un LocalScript sous ce bouton, commence par local bouton = script.Parent et définis local function ouvrirMenu() print("Ouvert") end. Connect renvoie une connexion. Conserve-la et appelle connexion:Disconnect() au retrait du panneau avant de refaire le raccordement.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Deux connexions à bouton.Activated affichent chacune « Ouvert ». Tu cliques, déconnectes la seconde puis cliques à nouveau. Combien de messages produit chaque clic ?",
            ["Un puis un", "Deux puis zéro", "Deux puis un"],
            2,
            "La première activation appelle les deux fonctions connectées. Disconnect() retire uniquement la connexion sur laquelle il est appelé. La première fonctionne encore.",
          ),
        ],
      ),
      ProfessionalModule(
        'Client et autorité serveur',
        'Crée un RemoteEvent DemanderCle dans ReplicatedStorage. Le client ne transmet qu’une intention, ici l’identifiant cle. '
            'Le serveur reçoit automatiquement le Player en premier paramètre ; il ne doit pas accepter un autre joueur revendiqué par le client. '
            'L’exemple serveur ci-dessous borne type et taille, vérifie vie et proximité d’une Part Balise, limite la fréquence et garde la récompense unique. '
            'Il ne démontre pas à lui seul une validation de tous les déplacements répliqués : ajoute les contraintes propres au jeu.',
        r'''-- Script dans ServerScriptService ; Part Balise ancrée dans Workspace.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local remote = ReplicatedStorage:WaitForChild("DemanderCle", 5)
local balise = workspace:WaitForChild("Balise", 5)
assert(remote and remote:IsA("RemoteEvent"), "RemoteEvent DemanderCle requis")
assert(balise and balise:IsA("BasePart"), "Part Balise requise")
local dernier = {}
local obtenu = {}
remote.OnServerEvent:Connect(function(joueur, objetId)
    local maintenant = os.clock()
    if maintenant - (dernier[joueur] or -math.huge) < 0.5 then return end
    dernier[joueur] = maintenant
    if type(objetId) ~= "string" or #objetId > 32 or objetId ~= "cle" then return end
    local personnage = joueur.Character
    if not personnage then return end
    local racine = personnage:FindFirstChild("HumanoidRootPart")
    local humain = personnage:FindFirstChildOfClass("Humanoid")
    if not racine or not racine:IsA("BasePart") or not humain or humain.Health <= 0 then return end
    local distance = (racine.Position - balise.Position).Magnitude
    if distance ~= distance or distance > 12 or obtenu[joueur] then return end
    obtenu[joueur] = true
    print("Clé accordée par le serveur", joueur.UserId)
end)
Players.PlayerRemoving:Connect(function(joueur)
    dernier[joueur] = nil
    obtenu[joueur] = nil
end)''',
        'LocalScript dans StarterPlayerScripts : récupère DemanderCle avec délai et IsA, puis FireServer("cle"). Teste joueur proche, loin, mort, argument nombre/table/texte trop long, rafale et demande répétée avec deux clients. Attends une seule récompense par joueur vivant et proche dans la session ; cette mémoire n’est pas une sauvegarde.',
        'Un montant de récompense envoyé par le client ne constitue pas une donnée fiable.',
      ),
      ProfessionalModule(
        'Interface et contrôles',
        'Les contrôles doivent supporter les périphériques ciblés et les tailles d’écran. L’interface affiche l’état confirmé plutôt que de décider seule des effets métier.',
        '''-- LocalScript sous un TextLabel. Rejouer les états sans réseau.
local etiquette = script.Parent
local cles = 2
local function afficher(etat, totalConfirme)
    if etat == "Confirmé" then cles = totalConfirme end
    etiquette.Text = etat .. " / clés : " .. cles
    print(etiquette.Text)
end
afficher("Attente")
afficher("Refus")
afficher("Confirmé", 3)''',
        'Affiche le menu d’inventaire au clavier, à la manette puis dans le simulateur de petit écran. Pendant une demande, indique Attente sans ajouter de clé. Fais répondre le serveur une fois par refus puis par confirmation. Vérifie que le compteur ne change qu’après la confirmation.',
        'Une mise à jour optimiste sans réconciliation peut afficher un inventaire refusé par le serveur.',
        documentTopics: [
          'roblox-tutorial-6a0710c4ca3e25c5d64b',
          'roblox-manual-9df90ceefa8dc5a49dde',
        ],
        questions: [
          QuizQuestion(
            "Le menu affiche 2 clés. Le serveur refuse un ajout, puis confirme l’ajout d’une clé. Qu’indique le compteur pendant la première attente, après le refus et après la confirmation ?",
            ["3, 2, 3", "2, 2, 3", "2, 1, 2"],
            1,
            "L’interface peut afficher « Attente » ou « Refus » tout en gardant les 2 clés confirmées. Le compteur passe à 3 à la confirmation du second ajout.",
          ),
        ],
      ),
      ProfessionalModule(
        'Inventaire et économie simulée',
        'Les objets ont des identifiants stables et transitions vérifiées. Les opérations doivent éviter doubles dépenses et récompenses répétées sous concurrence.',
        '''-- Script serveur, un seul joueur et un article de prix fixe.
local solde, objets = 5, 0
local decisions = {}
local function acheter(id)
    if decisions[id] ~= nil then return decisions[id] end
    local accepte = solde >= 3
    if accepte then
        solde -= 3
        objets += 1
    end
    decisions[id] = accepte
    return accepte
end
for _, id in ipairs({"A", "A", "B"}) do
    local ok = acheter(id)
    print(id, ok, solde, objets)
end''',
        'Dans le laboratoire, pars de 5 pièces et d’un objet de prix 3. Accepte une demande A, rejoue A, puis envoie une demande B distincte. Attends un objet et un solde de 2 après chaque étape. Vérifie séparément deux joueurs et un échange refusé sans perte pour l’un ou l’autre.',
        'Deux validations séparées de la même ressource peuvent toutes réussir avant une écriture non coordonnée.',
        documentTopics: [
          'roblox-manual-54a0c8a162a3c9bfe1da',
          'roblox-manual-2ed024ce1aaded9d0e24',
        ],
        sections: [
          LessonSection(
            'Identifier un achat',
            'Attribue à chaque demande un identifiant distinct de l’identifiant du produit. Dans le serveur de test, conserve le résultat par joueur et par identifiant de demande. Pour un même achat rejoué, retrouve le résultat déjà produit. Pour une demande neuve, vérifie le solde et modifie ensemble solde, inventaire et résultat sans attente intermédiaire. Ce premier contrat se limite à la session en cours.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Un joueur a 5 pièces et achète un objet à 3 pièces par la demande A. Le serveur reçoit de nouveau A, puis une demande B pour un autre objet à 3 pièces. Quel bilan obtient le joueur ?",
            [
              "Un objet et 2 pièces, car A est déjà traitée et B dépasse le solde",
              "Deux objets et 2 pièces, car rejouer A redonne l’objet sans débiter",
              "Deux objets et −1 pièce, car B utilise le solde de départ",
            ],
            0,
            "Le serveur retrouve le résultat de A sans ajouter un second objet. Pour B, il relit le solde actuel de 2 pièces, insuffisant pour payer 3.",
          ),
        ],
      ),
      ProfessionalModule(
        'DataStore et reprise',
        'DataStoreService fournit un magasin persistant côté serveur. GetDataStore choisit nom et portée ; utilise une portée de laboratoire séparée. '
            'pcall reçoit la fonction à exécuter et retourne un statut puis résultat ou erreur. '
            'UpdateAsync peut réexécuter sa fonction de transformation en cas de conflit : elle ne doit ni yield, ni récompenser, ni modifier un état extérieur. '
            'Retourner nil annule cette mise à jour. Distingue absence initiale et échec de chargement ; '
            'une politique bornée de tentatives, les budgets, l’autosave, PlayerRemoving et BindToClose doivent être testés.',
        'local ok, resultat = pcall(function()\n    return stockage:UpdateAsync(cle, transformer)\nend)',
        'Teste d’abord transformer sans réseau avec nil, le nombre 9 et le texte "9". Attends respectivement 0, 9 et nil. Répète le même appel en conservant l’entrée et vérifie l’absence d’effet extérieur. Dans le lieu privé de test, confronte ensuite deux écritures et une lecture en erreur. Compare la dernière valeur relue à la valeur attendue. Pour le cas d’une version inconnue, utilise ensuite la structure versionnée de la leçon « Écrire une transformation persistante réexécutable ».',
        'Écraser un état chargé plus ancien peut perdre une mise à jour faite par une autre session.',
        documentTopics: [
          'https://create.roblox.com/docs/cloud-services/data-stores',
          'https://raw.githubusercontent.com/Roblox/creator-docs/15274606f14d3fdbd5536f1f482ab31ab2318a69/content/en-us/reference/engine/classes/GlobalDataStore.yaml',
        ],
        sections: [
          LessonSection(
            'Préparer les trois arguments',
            'Dans un Script serveur du lieu privé, obtiens game:GetService("DataStoreService") puis un magasin avec GetDataStore("InventaireEssai", "atelier"). Appelle-le stockage. Choisis une cle de test fixe. Définis local function transformer(ancien) avant le fragment. Pour un premier record numérique, rends 0 si ancien vaut nil, refuse un type inattendu en renvoyant nil et sinon rends le plus grand de ancien et 7. Le premier nil signifie absence, le second annule l’écriture. Si ok est faux, resultat décrit l’erreur.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Avec la variante numérique de transformer, tu appelles UpdateAsync sur une clé absente puis sur une autre contenant la chaîne \"9\". Que contient le magasin après ces deux appels sans erreur de service ?",
            [
              "La première clé reste absente et la seconde devient le nombre 9.",
              "La première clé reçoit 0 et la seconde conserve la chaîne \"9\".",
              "La première clé reçoit 7 et la seconde est supprimée.",
            ],
            1,
            "Un ancien état nil indique une absence et transformer propose 0. Pour la chaîne, transformer renvoie nil, ce qui annule l’écriture et préserve la valeur existante.",
          ),
        ],
      ),
      ProfessionalModule(
        'Multijoueur et performance',
        'La latence et la réplication font partie du comportement. Les mesures doivent examiner serveur et clients, fréquence des événements et nombre d’objets.',
        '''-- Script serveur. Créer un RemoteEvent nommé Collecte dans ReplicatedStorage.
local evenement = game:GetService("ReplicatedStorage"):WaitForChild("Collecte")
local comptes = {}
evenement.OnServerEvent:Connect(function(joueur)
    local id = joueur.UserId
    comptes[id] = (comptes[id] or 0) + 1
    print(id, comptes[id]) -- messages reçus, même si la collecte est refusée
end)
game:GetService("Players").PlayerRemoving:Connect(function(joueur)
    comptes[joueur.UserId] = nil
end)''',
        'Lance un serveur et deux clients. Pour dix collectes identiques, compte les messages et note le temps entre demande et réponse sur chaque client. Rejoue avec latence simulée. Supprime les envois répétés à chaque image, puis compare volume, délais et inventaires à scénario constant.',
        'Envoyer chaque détail à chaque image peut saturer le réseau et ralentir tous les joueurs.',
        documentTopics: [
          'roblox-manual-ef64671c336e8d02e714',
          'roblox-manual-90d239797c4447fe52d3',
        ],
        questions: [
          QuizQuestion(
            "Deux clients font chacun dix collectes avant et après la suppression des envois à chaque image. À latence identique, quel relevé montre moins de messages sans perte de collecte ?",
            [
              "Le délai moyen baisse, mais les messages et les inventaires ne sont pas comptés.",
              "Le serveur reçoit moins de messages et le second client perd une collecte sur dix.",
              "Le serveur reçoit moins de messages et chaque inventaire correspond aux dix collectes attendues.",
            ],
            2,
            "Le nombre de messages mesure les envois évités. Comparer les inventaires au résultat attendu vérifie que les deux clients retrouvent toutes leurs collectes.",
          ),
        ],
      ),
      ProfessionalModule(
        'Livraison d’une expérience Roblox',
        'Une expérience terminée comprend boucle de jeu, accueil, erreurs, reprise et essais multijoueurs. Versions et données de test doivent rester distinguées du jeu publié.',
        '''-- Comparateur local. Remplacer les relevés par ceux de deux comptes de test.
local function verifier(releves)
    for compte, attendu in pairs({A = 1, B = 3}) do
        if releves[compte] ~= attendu then
            return false
        end
    end
    return true
end
print(verifier({A = 1, B = 3})) -- true
print(verifier({A = 3, B = 1})) -- false malgré un total de 4
print(verifier({A = 1})) -- false''',
        'Publie une version de démonstration à accès restreint. Vérifie avec deux comptes de test autorisés l’entrée, la collecte, la sortie puis la reprise. Contrôle les réglages d’accès et la séparation des données de test. Consigne la version, les résultats de chaque joueur et un défaut reproductible.',
        'Une partie réussie en mode solo ne valide pas les autorisations ni les conflits multijoueurs.',
        documentTopics: [
          'roblox-tutorial-0a0cb1c58e27e1d63b77',
          'https://create.roblox.com/docs/production/publishing/publish-experiences-and-places',
        ],
        questions: [
          QuizQuestion(
            "Deux comptes autorisés commencent la démonstration sans clé. Quel essai permet de repérer une inversion de leurs sauvegardes après reconnexion ?",
            [
              "Faire gagner 1 clé à A et 3 à B, quitter, puis vérifier 1 pour A et 3 pour B au retour.",
              "Faire gagner 2 clés à chaque compte, quitter, puis vérifier que chacun retrouve 2 clés.",
              "Faire gagner 1 clé à A et 3 à B, quitter, puis vérifier un total de 4 clés entre les comptes.",
            ],
            0,
            "Deux valeurs distinctes vérifiées par compte révèlent un échange de sauvegardes. Un total commun de 4 resterait juste même si A et B récupéraient les clés de l’autre.",
          ),
        ],
      ),
    ],
  ),
  'luau': ProfessionalProgram(
    prerequisites: [],
    environment:
        'Luau autonome : relève release ou commit et empreinte des exécutables luau et luau-analyze, puis analyse --!strict et exécute séparément. '
        'Les premiers pas reprennent toutes les bases sans autre cours obligatoire. '
        'Roblox Instance, task et DataStore appartiennent à l’hôte ; io, dofile et les accès système de Lua ne font pas partie de cette bibliothèque. '
        'Les ajouts récents du manuel doivent être confrontés à la release réellement utilisée.',
    reference: 'https://luau.org/',
    project: 'Bibliothèque typée de règles et inventaire Luau',
    requirements: [
      'Définir types, tables, unions et contrats de fonctions.',
      'Valider les données externes à l’exécution.',
      'Tester partage de tables, erreurs et logique de jeu.',
      'Livrer modules réutilisables, tests et documentation des dépendances hôtes.',
    ],
    modules: [
      ProfessionalModule(
        'Mode strict et annotations',
        'Les annotations rendent visibles des incompatibilités avant exécution. Le mode strict améliore les contrôles sans transformer les données externes en valeurs validées.',
        '--!strict\nlocal function double(n: number): number\n    return n * 2\nend',
        'Ajoute print(double(4)) puis print(double(0)). Analyse le fichier en mode strict et exécute-le pour observer 8 puis 0. Dans une copie, appelle double(false). Relève séparément le diagnostic statique et l’erreur de multiplication à l’exécution.',
        'Une annotation number n’empêche pas une donnée non fiable d’atteindre un programme non vérifié.',
        documentTopics: [
          'luau-manual-7b861b12260016edb7a3',
          'luau-manual-05a2d703b09833316e89',
        ],
        questions: [
          QuizQuestion(
            "En mode --!strict, double attend un number et renvoie n * 2. Tu écris double(false), puis tu lances séparément luau-analyze et luau. Qu’observes-tu ?",
            [
              "L’analyse accepte l’appel et l’exécution renvoie 0.",
              "L’analyse signale le booléen et l’exécution échoue à la multiplication.",
              "L’analyse signale le booléen et l’exécution le convertit en 0.",
            ],
            1,
            "L’analyse compare false au type number attendu. Si tu exécutes quand même le fichier, la multiplication reçoit un booléen et échoue.",
          ),
        ],
      ),
      ProfessionalModule(
        'Tables et alias de types',
        'Un alias décrit la forme d’une table ; les champs et leur mutabilité doivent correspondre au contrat. Le partage de référence reste réel à l’exécution.',
        'type Article = { id: string, stock: number }\nlocal article: Article = { id = "cle", stock = 2 }',
        'Ajoute local alias = article puis local copie = table.clone(article). Passe alias.stock à 5. Affiche article.stock et copie.stock et attends 5 puis 2. Recommence avec un champ contenant une table et explique ce qui reste partagé.',
        'Copier une table superficiellement ne duplique pas ses tables imbriquées.',
        documentTopics: [
          'https://luau.org/types/tables/',
          'luau-manual-ddb54666d80546d3503b',
        ],
        questions: [
          QuizQuestion(
            "article contient stock = 2 et une table details avec prix = 4. Après local copie = table.clone(article), tu fixes copie.stock à 5 et copie.details.prix à 7. Que lit-on dans article ?",
            [
              "stock = 2 et prix = 7",
              "stock = 5 et prix = 7",
              "stock = 2 et prix = 4",
            ],
            0,
            "table.clone crée une nouvelle table pour les champs directs. Changer stock ne touche que la copie. La table details reste partagée, donc son prix change aussi dans article.",
          ),
        ],
      ),
      ProfessionalModule(
        'Unions et réduction',
        'Une union représente plusieurs formes possibles. Un discriminant et des tests de type permettent de traiter chaque cas avec des opérations compatibles.',
        'type Resultat = { ok: true, valeur: number } | { ok: false, erreur: string }',
        'Écris une fonction qui renvoie Resultat. Pour un stock de 2, demande 1 puis 2 puis 3 en repartant de 2 à chaque essai. Vérifie des succès de reste 1 et 0 puis un refus. Dans une copie, lis erreur dans la branche de succès et relève le diagnostic strict.',
        'Une assertion de type peut masquer une donnée qui ne possède pas la forme annoncée.',
        documentTopics: [
          'https://luau.org/types/unions-and-intersections/',
          'luau-manual-a142265ba0c8bf6a4a27',
        ],
        sections: [
          LessonSection(
            'Lire la branche de l’union',
            'Dans le type Resultat, true et false sont des valeurs précises du champ ok. Le test if resultat.ok then autorise valeur dans cette branche. Dans else, lis erreur. Le type seul ne fabrique aucun résultat. La fonction doit construire une table avec les deux champs de la branche choisie.',
          ),
        ],
        questions: [
          QuizQuestion(
            "La fonction de retrait renvoie un Resultat dont valeur représente le stock restant en cas de succès. Avec 2 objets en stock et une demande de 2, quelle table respecte le contrat ?",
            [
              "{ok = false, erreur = \"Stock vide\"}",
              "{ok = true, valeur = 2}",
              "{ok = true, valeur = 0}",
            ],
            2,
            "La demande utilise exactement le stock disponible. Elle réussit et la branche ok = true contient le reste, soit 2 − 2 = 0.",
          ),
        ],
      ),
      ProfessionalModule(
        'Fonctions et génériques',
        'Les génériques relient les types d’entrée et sortie. Une fonction peut préserver le type d’un élément sans l’effacer en any.',
        'local function premier<T>(valeurs: {T}): T?\n    return valeurs[1]\nend',
        'Teste premier avec {4, 7}, {"cle"} et une liste vide annotée {number}. Attends 4, cle et nil. Analyse ensuite une copie qui affecte directement le résultat optionnel numérique à une variable number et corrige-la avec un test explicite de nil.',
        'Un tableau typé ne garantit pas qu’il contient un premier élément.',
        documentTopics: ['https://luau.org/types/generics/'],
        sections: [
          LessonSection(
            'Comprendre le point d’interrogation',
            'T désigne le type des éléments pour cet appel. Le premier indice d’une séquence Luau est 1. Si la séquence est vide, la lecture rend nil. T? représente donc T ou nil. Une liste de chaînes et une liste de nombres réutilisent la même fonction avec deux types de retour différents.',
          ),
        ],
        questions: [
          QuizQuestion(
            "On appelle premier<T> avec une liste vide annotée {number}. Quel est le type de retour prévu par la signature T? et quelle valeur obtient-on à l’exécution ?",
            ["number et 0", "number? et nil", "number? et 0"],
            1,
            "Pour cette liste, T vaut number. Le point d’interrogation autorise nil, qui est justement la valeur lue à l’indice 1 quand la liste est vide.",
          ),
        ],
      ),
      ProfessionalModule(
        'Parcours et séquences',
        'Une séquence dense et un dictionnaire ont des contrats différents. Les trous et l’ordre de parcours doivent être explicités selon la construction utilisée.',
        'local total = 0\nfor _, n in ipairs({2, 4, 6}) do\n    total += n\nend',
        'Affiche total et vérifie 12. Retire l’élément d’indice 2 en lui donnant nil sans déplacer le troisième. Compare les clés vues par ipairs puis pairs. Attends seulement 1 pour le premier parcours et les clés 1 et 3 pour le second, sans imposer leur ordre.',
        'Déduire un ordre métier d’un parcours de dictionnaire rend les résultats fragiles.',
        documentTopics: [
          'luau-manual-5a13aa6ab57721f1e986',
          'luau-manual-5d45b9de18e4721c6a98',
        ],
        sections: [
          LessonSection(
            'Observer un trou',
            'Pour pouvoir retirer une entrée, remplace la table écrite directement dans ipairs par une variable locale initialisée à {2, 4, 6}. Dans une variante strictement typée, déclare un dictionnaire à clés numériques et valeurs optionnelles, puis vérifie n avant de l’ajouter. ipairs s’arrête au premier indice absent. pairs parcourt les clés présentes sans garantir leur ordre.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans {2, 4, 6}, tu mets l’entrée d’indice 2 à nil sans déplacer le 6. En repartant de zéro pour chaque somme, quels totaux donnent ipairs puis pairs ?",
            ["2 puis 8", "8 puis 8", "2 puis 2"],
            0,
            "ipairs lit 2 puis s’arrête au premier trou. pairs atteint aussi l’indice 3, donc la somme vaut 2 + 6 quel que soit l’ordre des clés.",
          ),
        ],
      ),
      ProfessionalModule(
        'Closures et modules',
        'Une closure conserve des variables de sa portée ; un module peut partager son état. Une fabrique crée des instances logiques distinctes si ses données sont locales.',
        'local function creerCompteur()\n    local n = 0\n    return function() n += 1; return n end\nend',
        'Crée a et b par deux appels de creerCompteur, puis c par simple affectation de a. Appelle a, c, b, a dans cet ordre et affiche chaque résultat séparément. Attends 1, 2, 1, 3. Transpose cette fabrique à deux inventaires et vérifie leur indépendance.',
        'Une variable placée hors de la fabrique reste partagée par toutes les instances.',
        documentTopics: ['luau-manual-967c948e0561f7fc4eb9'],
        questions: [
          QuizQuestion(
            "a et b sont créés par deux appels à creerCompteur(). Après local c = a, tu appelles dans l’ordre c(), b(), a(), c(). Quelles valeurs obtiens-tu ?",
            ["1, 1, 1, 2", "1, 1, 2, 3", "1, 2, 3, 4"],
            1,
            "c et a désignent la même closure. Leurs trois appels font progresser le même n de 1 à 3. L’appel de b incrémente son propre compteur.",
          ),
        ],
      ),
      ProfessionalModule(
        'Validation et erreurs',
        'Les données reçues doivent être contrôlées pour type, forme, domaine et taille. pcall capture une erreur mais ne choisit pas la politique de reprise.',
        r'''--!strict
local function valide(quantite: unknown): boolean
    if type(quantite) ~= "number" then return false end
    return quantite == quantite and quantite > 0 and quantite <= 1000
        and quantite % 1 == 0
end
assert(valide(1))
assert(valide(1000))
assert(not valide(0))
assert(not valide(1.5))
assert(not valide(math.huge))
assert(not valide(0 / 0))
assert(not valide("1"))
print("Validation contrôlée")''',
        'Valide un message externe avec cas NaN, infini, champ absent et quantité hors domaine.',
        'Vérifier seulement type number n’exclut ni les fractions ni toutes les valeurs numériques non souhaitées.',
      ),
      ProfessionalModule(
        'Métatables et abstractions',
        'Les métatables définissent des comportements de recherche et opérations. Leur combinaison avec le typage doit garder une interface compréhensible et des invariants visibles.',
        r'''--!strict
local prototype = {}
function prototype.lire(self: {stock: number}): number
    return self.stock
end
local objet = setmetatable({stock = 2}, {__index = prototype})
print(objet:lire())
-- __index est consulté pour lire une clé absente de la table objet.''',
        'Attends 2 et compare objet:lire() avec objet.lire(objet). Ajoute un champ lire à l’instance et observe qu’il masque __index. Compare ensuite une fabrique à état capturé privé, puis teste les refus par l’analyseur et par le runtime sans cast any qui masque le contrat.',
        'Une abstraction dont les champs sont modifiables librement peut contourner les méthodes de validation.',
      ),
      ProfessionalModule(
        'Performance et environnement hôte',
        'Les coûts dépendent des allocations, collections et appels à l’hôte. Une coroutine coopère mais ne garantit pas l’exécution parallèle ni le temps réel.',
        r'''--!strict
local travail = coroutine.create(function()
    for lot = 1, 2 do
        coroutine.yield(lot)
    end
    return "fini"
end)
for _ = 1, 3 do
    local ok, valeur = coroutine.resume(travail)
    assert(ok)
    print(valeur)
end
print(coroutine.status(travail))''',
        'Mesure une transformation et borne le travail effectué dans une mise à jour.',
        'Un traitement sans point de coopération peut bloquer le thread hôte malgré son emballage en coroutine.',
      ),
      ProfessionalModule(
        'Tests et livraison Luau',
        'Les tests statiques et runtime se complètent. Les doubles d’API hôte doivent être distingués d’un essai réel dans le moteur cible.',
        'assert(double(4) == 8)\nassert(premier({}) == nil)',
        'Dans tests.luau en mode strict, réunis double, premier et les assertions. Vérifie qu’un passage complet atteint un print final. Inverse une attente et observe l’arrêt avant ce message. Dans un second fichier, passe false à double et conserve le diagnostic séparé de luau-analyze.',
        'Un test avec une API simulée ne prouve pas tous les comportements du moteur réel.',
        documentTopics: [
          'luau-manual-ea93f4d0f267b21dab05',
          'luau-manual-5a13aa6ab57721f1e986',
        ],
        sections: [
          LessonSection(
            'Réunir les définitions',
            'Les assertions sont un extrait à placer après les fonctions des modules 1 et 4, dans la même portée. Une fonction local d’un autre fichier est invisible ici. En tête du fichier, écris --!strict. Lance luau-analyze tests.luau pour les types puis luau tests.luau pour les résultats. L’analyse seule n’exécute aucune assertion.',
          ),
        ],
        questions: [
          QuizQuestion(
            "Dans tests.luau, tu remplaces la première attente par assert(double(4) == 9). Les types restent corrects. Que se passe-t-il lors de l’analyse puis de l’exécution ?",
            [
              "luau-analyze signale le résultat incorrect et luau atteint le print final.",
              "luau-analyze accepte les types et luau atteint le print final.",
              "luau-analyze accepte les types et luau s’arrête à la première assertion.",
            ],
            2,
            "L’analyse autorise la comparaison de deux nombres. À l’exécution, double(4) vaut 8. L’assertion échoue et le message final n’apparaît pas.",
          ),
        ],
      ),
    ],
  ),
});

// Supplemental teaching data is applied without changing module order or the
// historical lesson IDs derived from it. Keys are course IDs and module titles.
Map<String, ProfessionalProgram> _withMobileTeachingSupport(
  Map<String, ProfessionalProgram> programs,
) => {
  for (final entry in programs.entries)
    entry.key: ProfessionalProgram(
      prerequisites: entry.value.prerequisites,
      environment: entry.value.environment,
      reference: entry.value.reference,
      project: entry.value.project,
      requirements: entry.value.requirements,
      modules: [
        for (final module in entry.value.modules)
          if (_mobileTeachingSupport['${entry.key}/${module.title}']
              case final support?)
            ProfessionalModule(
              module.title,
              module.principle,
              module.example,
              module.assignment,
              module.pitfall,
              documentTopics: [...module.documentTopics, ...support.sources],
              sections: [
                ...module.sections,
                LessonSection('Raisonner et vérifier', support.walkthrough),
              ],
              questions: [...module.questions, support.question],
            )
          else
            module,
      ],
    ),
};

class _MobileTeachingSupport {
  const _MobileTeachingSupport(this.sources, this.walkthrough, this.question);
  final List<String> sources;
  final String walkthrough;
  final QuizQuestion question;
}

const _mobileTeachingSupport = <String, _MobileTeachingSupport>{
  'unity/Scènes et composants': _MobileTeachingSupport(
    [
      'unity-official-original-ncnd-ee11c9a7b1c5eb7d36ce',
      'unity-official-original-ncnd-eaea0212c6e8179a1f62',
    ],
    'Crée Depart.cs dans Assets et attache-le à un cube visible hors Play. '
    'Le fichier, la classe et le composant doivent correspondre. '
    'Compare le Transform avant Play et la position monde zéro après Start ; arrête puis vérifie la scène enregistrée. '
    'La référence documentaire originale est de l’édition 6.6 : relève les différences dans l’éditeur 6.3 ciblé.',
    QuizQuestion(
      'Le script est compilé mais aucun objet ne bouge. Quel raccordement vérifier en premier ?',
      [
        'La présence du composant Depart sur un GameObject actif',
        'La couleur de la Console',
        'Le seul nom du dossier Builds',
      ],
      0,
      'Une classe MonoBehaviour compilée n’est pas une instance de scène. Elle doit être attachée et active pour recevoir Start.',
    ),
  ),
  'unity/Tests et performance de jeu': _MobileTeachingSupport(
    [
      'unity-official-original-ncnd-cb5a92c3638fcdafd30f',
      'unity-official-original-ncnd-fa3b021f7a7a1337d4f9',
      'unity-official-original-ncnd-0842cb39ad2ce75def0b',
    ],
    'Choisis une scène et un trajet reproductibles, puis capture temps CPU, physique, rendu et allocations. '
    'Une baisse de FPS seule n’identifie pas sa cause. Mesure avant/après avec les mêmes paramètres. '
    'Les allocations du code managé et les objets Unity ont des durées de vie différentes ; '
    'ne déplace pas les accès GameObject sur un thread de fond pour contourner une mesure.',
    QuizQuestion(
      'Une saccade apparaît pendant une collecte. Quelle preuve permet de choisir une correction ?',
      [
        'Un compteur total de leçons',
        'La capture du profiler sur le scénario et les allocations associées',
        'La seule taille du fichier C#',
      ],
      1,
      'Le profiler relie la saccade à une charge mesurée. Ensuite, une comparaison contrôlée vérifie si la correction vise la cause.',
    ),
  ),
  'pygame/Temps et simulation': _MobileTeachingSupport(
    [
      'pygame-tutorial-open-1097919fb70e6701f30e',
      'pygame-tutorial-open-a268648f730fa6acc2c6',
    ],
    'tick donne des millisecondes ; diviser par 1000 produit des secondes en Python 3. '
    'À 120 pixels/seconde, deux secondes de simulation totalisent 240 pixels quelle que soit leur partition. '
    'Un grand pas peut néanmoins rater un contact : vitesse temporelle et précision de collision sont deux garanties différentes.',
    QuizQuestion(
      'Pourquoi conserver x en nombre flottant plutôt que d’arrondir après chaque ajout ?',
      [
        'Pour éviter de perdre les petites fractions de déplacement',
        'Pour doubler toujours la vitesse',
        'Pour supprimer le besoin de traiter QUIT',
      ],
      0,
      'Des petits pas peuvent être inférieurs à un pixel. L’arrondi de l’état à chaque image accumulerait une perte ; on arrondit seulement le rectangle présenté.',
    ),
  ),
  'pygame/Sprites et composition': _MobileTeachingSupport(
    [
      'pygame-tutorial-open-423b6566eb4343062246',
      'pygame-tutorial-open-e666fedbbb4b1cf83613',
    ],
    'La classe de base est initialisée avant l’image et le rectangle. '
    'Chaque instance possède sa position ; le groupe transmet delta à update puis dessine image avec rect. '
    'kill retire l’appartenance aux groupes ; une variable qui désigne encore le sprite le garde accessible. '
    'Le tutoriel historique présente aussi des défauts de code conservés : utilise l’exemple pédagogique autonome de ce module.',
    QuizQuestion(
      'Group.draw ne déplace pas le personnage malgré position.x modifié. Que faut-il synchroniser ?',
      [
        'Le nom de la classe uniquement',
        'Le Rect utilisé pour placer image',
        'Le nombre de groupes dans le manuel',
      ],
      1,
      'Le groupe dessine avec rect. position garde les fractions pour les calculs et doit être reportée dans ce rectangle.',
    ),
  ),
  'pygame/Niveaux et sauvegarde': _MobileTeachingSupport(
    [],
    'L’exemple est une adaptation originale Python : sa validation JSON s’appuie aussi sur le module sauvegarde.py des premiers pas. '
    'Le test type(score) is int exclut bool, contrairement à isinstance(True, int). '
    'N’appelle l’écriture qu’après validation et conserve le fichier refusé ; '
    'le tutoriel de mouvement cité ne constitue pas une référence pour le contrat JSON.',
    QuizQuestion(
      'Pourquoi le contrat refuse-t-il true comme score ?',
      [
        'Parce que JSON ne sait pas lire de booléen',
        'Parce que tout nombre doit être du texte',
        'Parce que le domaine exige un entier de score et non un booléen',
      ],
      2,
      'Python distingue ici les types exacts. Une syntaxe JSON valide peut contenir une valeur d’un domaine inadéquat.',
    ),
  ),
  'swift/Protocoles et génériques': _MobileTeachingSupport(
    ['swift-book-25cfa85655f325dbc79b', 'swift-book-3599739c7c3b7f290f7b'],
    'Lis la signature avant le corps : lire peut lever une erreur et somme la propage. '
    'Le dépôt mémoire remplit le contrat sans lecture disque. Les cas vide et refusé sont distincts : '
    'le premier totalise zéro, le second doit arriver au catch. Ajoute un dépôt refusant la lecture pour vérifier cette différence.',
    QuizQuestion(
      'Un dépôt lève une erreur de lecture. Quel résultat doit produire somme selon sa signature ?',
      [
        'Zéro automatiquement',
        'La même erreur propagée à l’appelant',
        'Une liste vide convertie en texte',
      ],
      1,
      'somme est throws et ne capture pas l’erreur : le catch de l’appelant la reçoit. Zéro correspond à une lecture réussie sans montants.',
    ),
  ),
  'swift/Concurrence structurée et acteurs': _MobileTeachingSupport(
    [
      'swift-book-ac793219911d7e89992c',
      'swift-book-73c3a6e3b71fa0bedee6',
      'swift-book-c2e6b61f39e48146a0f4',
      'swift-book-fbd89c729f436b45d385',
    ],
    'Les deux tâches utilisent le même acteur. ajouter ne contient aucun await : lire puis incrémenter '
    'reste une opération isolée jusqu’au retour. L’ordre de a et b peut varier ; trier les résultats rend '
    'l’attente [1, 2] indépendante de cet ordre. Un acteur ne transforme pas une vérification séparée par await en transaction.',
    QuizQuestion(
      'Deux appels ajouter simultanés rendent quels résultats avant le tri ?',
      [
        'Toujours [1, 2] dans cet ordre',
        '[1, 1] car chaque tâche copie l’acteur',
        '[1, 2] ou [2, 1]',
      ],
      2,
      'Les tâches partagent le même acteur et ses incréments synchrones sont isolés. Leur attribution à a et b n’est pas ordonnée.',
    ),
  ),
  'dart/Null safety et motifs': _MobileTeachingSupport(
    [
      'dart-language-a783173bcfc9acf0bc88',
      'dart-language-062d0bd9a323d7a4bc32',
    ],
    'La conversion et le motif sont deux opérations : tryParse examine une chaîne ; '
    'case int n examine une valeur déjà construite. Teste séparément texte zéro, texte invalide et un objet int. '
    'Les deux refus de conversion ne doivent pas devenir des zéros valides.',
    QuizQuestion(
      'Quel objet correspond à case int n sans conversion préalable ?',
      ['La chaîne "3"', 'L’entier 3', 'Le booléen true'],
      1,
      'Le motif vérifie le type existant. Il ne fait pas le travail de int.tryParse sur une chaîne.',
    ),
  ),
  'dart/Collections et généricité': _MobileTeachingSupport(
    [
      'dart-language-af0d932ae1572ddee725',
      'dart-language-934ad3763dc4fdaa5332',
    ],
    'La copie est matérialisée avant source.add(4), alors que vue conserve une recette de parcours. '
    'La lecture ultérieure de vue voit donc 4. Répète avec une source vide et avec un élément impair ajouté : '
    'les résultats doivent suivre le filtre et l’instant de matérialisation.',
    QuizQuestion(
      'Pourquoi copie ne contient-elle pas 4 après l’ajout à source ?',
      [
        'toList a matérialisé le résultat avant l’ajout',
        'where supprime tous les nombres ajoutés après compilation',
        'final rend source immuable',
      ],
      0,
      'toList a créé une liste à cet instant. La variable final reste liée à une source mutable et la vue paresseuse sera recalculée.',
    ),
  ),
  'dart/Classes et types fermés': _MobileTeachingSupport(
    [
      'dart-language-ae6082a197bb1b8b7243',
      'dart-language-9f28672d25ec264a2d2d',
    ],
    'Lis chaque variante et son champ avant le switch. Un succès vide reste une réussite. '
    'L’analyse doit refuser une branche manquante ; le runtime vérifie ensuite les trois sorties. '
    'Modifier la liste source après Succes ne doit pas modifier valeurs.',
    QuizQuestion(
      'Pourquoi retirer Echec du switch est-il refusé ?',
      [
        'Tout switch doit posséder exactement trois branches',
        'Chargement est sealed et Echec est un sous-type possible non traité',
        'Les chaînes ne peuvent pas être renvoyées par switch',
      ],
      1,
      'L’exhaustivité dépend des sous-types connus, pas d’un nombre de branches imposé. Un nouvel état doit recevoir un traitement.',
    ),
  ),
  'dart/Erreurs et données externes': _MobileTeachingSupport(
    [
      'dart-language-37f22cfa9e304e202d1a',
      'dart-language-b8540fa6d02776180e3e',
    ],
    'jsonDecode vérifie d’abord la syntaxe. Les motifs int version et int montant vérifient ensuite le type int selon la cible ; '
    'when exige la valeur 1 pour version et un montant positif ou nul. Sur la VM native desktop/Android, version: 1.0 et centimes: 0.0 sont refusés, même si 1 == 1.0. '
    'Sur JavaScript, ces deux valeurs sans partie fractionnaire peuvent satisfaire int et être acceptées. Compare les résultats du même code sur chaque cible, sans présenter cette différence comme un défaut du motif. '
    'Le décodage ne garantit donc pas de distinguer les écritures JSON 1 et 1.0 sur JavaScript : une exigence lexicale stricte demande un contrat séparé et une analyse structurée avant conversion. '
    'Une clé supplémentaire ne fait pas échouer ce motif de Map. '
    'Explique cette politique avant d’utiliser le parseur pour un format strict.',
    QuizQuestion(
      'Quel document passe la validation de lireMontant ?',
      [
        '{"version":1,"centimes":false}',
        '{"version":1,"centimes":0}',
        '{"version":2,"centimes":0}',
      ],
      1,
      'Zéro satisfait int et version doit satisfaire int avec la valeur 1 ; un booléen ou la version 2 est refusé. La VM native refuse aussi version: 1.0, tandis qu’une cible JavaScript peut l’accepter. Le test de type ne garantit pas la forme lexicale du nombre JSON sur toutes les cibles.',
    ),
  ),
  'dart/Future et coordination': _MobileTeachingSupport(
    [
      'dart-language-6f31c340b2403648f829',
      'dart-language-cd5a7a844c7e50c48cb8',
    ],
    'Future.wait conserve l’ordre des entrées dans sa liste de résultats, même si elles se terminent dans un autre ordre. '
    'Un timeout termine l’attente dérivée avec une erreur ; il ne sait pas arrêter arbitrairement le producteur. '
    'Teste cette distinction avec un indicateur modifié par la source une fois son délai écoulé.',
    QuizQuestion(
      'Après timeout, quel effet est garanti sur la Future source ?',
      [
        'Son travail est arrêté de force',
        'Elle est recréée automatiquement',
        'Aucune annulation universelle de son travail',
      ],
      2,
      'timeout change le résultat de l’attente. Arrêter une source exige un mécanisme qu’elle prend en charge ou une annulation logique.',
    ),
  ),
  'dart/Streams et durée de vie': _MobileTeachingSupport(
    [
      'dart-language-db5a5cea6f8f57e391b2',
      'dart-language-393e15f6404a1ed6674e',
    ],
    'Prédis l’ordre des trois messages avant de lancer. break quitte await for et attend la fin de son abonnement ; '
    'le finally du générateur précède donc Après annulation. Ne mesure pas ce contrat avec une attente arbitraire. '
    'Pour le tester, observe une valeur de nettoyage après la fin de la boucle.',
    QuizQuestion(
      'Quel ordre décrit l’exemple avec break ?',
      [
        '2, Fermé, Après annulation',
        '2, 4, Après annulation, Fermé',
        'Après annulation, 2, 4',
      ],
      0,
      'La sortie anticipée annule la consommation et déclenche le nettoyage avant que la boucle rende la main.',
    ),
  ),
  'dart/Isolates et fichiers': _MobileTeachingSupport(
    [
      'dart-language-f3a48d81b22bed5e648c',
      'dart-language-4232f26f23a7d6878139',
      'dart-language-7179570ad924a20e09d8',
    ],
    'Le calcul reçoit uniquement une liste de nombres et rend un entier. Compare le coût total avec le calcul local '
    'sur les mêmes données ; le transfert et le démarrage font partie de la mesure. '
    'Les fichiers et messages ne deviennent pas fiables parce qu’ils proviennent d’un autre isolate.',
    QuizQuestion(
      'Une fonction async contenant un gros calcul synchrone le déplace-t-elle dans un isolate distinct ?',
      [
        'Oui, chaque async crée une mémoire séparée',
        'Non, un isolate doit être créé ou utilisé explicitement',
        'Oui, uniquement si le résultat est int',
      ],
      1,
      'async organise l’attente. Isolate.run ou un protocole par ports établit une autre unité de mémoire et d’exécution.',
    ),
  ),
  'swiftui/État et liaisons': _MobileTeachingSupport(
    [
      'swiftui-manual-21a4b6e7117be796b430',
      'swiftui-manual-86c3a91db61506df482b',
    ],
    'ContentView possède nom et Editeur reçoit seulement sa liaison. '
    'Tape, efface puis recrée le sous-composant : une seule valeur doit expliquer champ et texte. '
    'State suit l’identité de la vue ; il ne remplace pas un fichier de sauvegarde.',
    QuizQuestion(
      'Qui possède le stockage du nom dans cet exemple ?',
      [
        'Editeur grâce à Binding',
        'Les deux vues avec des copies indépendantes',
        'ContentView grâce à State',
      ],
      2,
      'Binding fournit un accès à une valeur possédée ailleurs. Le parent possède ici State et le transmet avec le préfixe dollar.',
    ),
  ),
  'swiftui/Navigation et présentation': _MobileTeachingSupport(
    [
      'swiftui-manual-925e54c4951ce4d9eec9',
      'swiftui-manual-9df2e7993319d1411774',
    ],
    'Route porte des valeurs Hashable, dont un identifiant de détail. '
    'Le NavigationLink transmet la route et navigationDestination la traduit en vue. '
    'Les Text sont des destinations pédagogiques, à remplacer par des écrans seulement après avoir testé les deux routes et le retour.',
    QuizQuestion(
      'Où le sens de Route.detail(1) est-il traduit en écran ?',
      [
        'Dans navigationDestination et son switch',
        'Dans le nom du fichier Swift',
        'Dans Hashable qui génère tout l’écran',
      ],
      0,
      'Hashable permet d’identifier la valeur. Le bloc de destination choisit le contenu et traite la donnée associée.',
    ),
  ),
  'flutter/Contraintes et disposition': _MobileTeachingSupport(
    [
      'flutter-manual-a7471d142e0a7395183c',
      'flutter-manual-dc1c26049eb811cf3f27',
      'flutter-manual-ab75571af1da3dc0da80',
    ],
    'Scaffold borne la hauteur de la Column ; son Expanded reçoit la place restante et borne ListView. '
    'Déplace volontairement cette Column dans un défilement vertical non borné et relève le diagnostic : '
    'Expanded ne peut pas partager un reste infini. Corrige les contraintes avant de modifier arbitrairement les tailles.',
    QuizQuestion(
      'Pourquoi Expanded convient-il ici sous la Column du Scaffold ?',
      [
        'Il supprime tout besoin de contrainte',
        'La hauteur disponible est bornée et peut être partagée',
        'Il rend chaque ligne haute de 100 pixels',
      ],
      1,
      'Expanded utilise le reste d’un axe borné. Une Column placée dans un défilement vertical illimité demande une autre organisation.',
    ),
  ),
  'flutter/Formulaires et focus': _MobileTeachingSupport(
    ['flutter-manual-61094d1273503ececc6a'],
    'La GlobalKey appartient à cet état et donne accès au Form monté au moment du clic. '
    'Le point d’exclamation de currentState repose sur cet invariant, pas sur la validité du texte. '
    'Controller et FocusNode sont créés une seule fois et libérés dans dispose ; tester un refus doit conserver le texte à corriger.',
    QuizQuestion(
      'Que valide currentState!.validate() ?',
      [
        'Les validateurs des champs du Form monté',
        'L’écriture certaine de toutes les données sur disque',
        'La présence de tous les plugins natifs',
      ],
      0,
      'validate appelle les validateurs et affiche leurs erreurs. La sauvegarde doit avoir son propre contrat et résultat.',
    ),
  ),
  'flutter/Accessibilité et plateforme': _MobileTeachingSupport(
    [
      'flutter-manual-61094d1273503ececc6a',
      'flutter-manual-bdb728f27bbcd8367d43',
      'flutter-manual-72494c3a7a1d3a197bcd',
    ],
    'Observe l’arbre sémantique et écoute le bouton avec le lecteur d’écran. '
    'Son nom doit être annoncé une fois avec son rôle. Vérifie grand texte, navigation de focus et activation, '
    'puis les dimensions avec les Guideline APIs ; un test de label ne remplace pas une tâche accomplie avec un lecteur réel.',
    QuizQuestion(
      'Le test labeledTapTargetGuideline passe. Que reste-t-il à vérifier ?',
      [
        'Rien, tous les parcours utilisateur sont prouvés',
        'Seulement le nom du fichier APK',
        'Compréhension, ordre de focus et action réelle avec lecteur d’écran',
      ],
      2,
      'Le contrôle automatique vérifie une propriété ciblée des nœuds. L’usage complet demande encore l’essai du parcours et des retours.',
    ),
  ),
  'godot/Signaux et découplage': _MobileTeachingSupport(
    ['godot-manual-e73752edccfe05c3b806', 'godot-manual-c5a84376c5d50d936880'],
    'Le producteur publie un identifiant ; le parent choisit qui observe. '
    'Connecte au montage et garde le même Callable pour interroger ou retirer la connexion. '
    'Teste réinstanciation et libération : plusieurs objets émetteurs sont différents d’une connexion répétée du même Callable.',
    QuizQuestion(
      'Quel lien le signal permet-il d’éviter dans le collectable ?',
      [
        'La connaissance de tous ses récepteurs UI et audio',
        'Toute déclaration d’événement',
        'Toute durée de vie du nœud',
      ],
      0,
      'Le signal publie un fait ; les connexions établies par la composition choisissent ses consommateurs.',
    ),
  ),
  'godot/Sauvegarde et chargement': _MobileTeachingSupport(
    [
      'godot-manual-a3b57f67bdcd3d89aa06',
      'godot-manual-38a87a75e5da02c41b2b',
      'godot-manual-1a8a985874bbba28d461',
    ],
    'Le tutoriel original montre un mécanisme de sérialisation ; sa lecture n’établit pas une transaction sûre. '
    'Notre adaptation écrit d’abord un fichier temporaire et laisse le remplacement explicitement à construire et éprouver. '
    'Ne libère pas les objets du jeu avant d’avoir validé tout l’état à restaurer.',
    QuizQuestion(
      'Un fichier JSON se décode, mais son score est négatif. Quand remplacer l’état courant ?',
      [
        'Dès que le parseur a accepté la syntaxe',
        'Après validation du domaine ; ici il faut refuser et conserver l’état',
        'Après effacement de la sauvegarde précédente',
      ],
      1,
      'La syntaxe et la validité du jeu sont deux contrôles séparés. Un score refusé ne doit remplacer ni mémoire ni sauvegarde.',
    ),
  ),
  'gdscript/Fonctions et contrats': _MobileTeachingSupport(
    ['godot-manual-0fbeba6da0ef579167d1', 'godot-manual-3cfae9015e772856b219'],
    'Le retour contient ok et un champ propre au chemin choisi. Vérifie ok avant de lire reste ou erreur. '
    'La validation ne dépend pas des assertions : celles-ci servent aux tests en débogage et peuvent être désactivées. '
    'Un stock zéro avec quantité zéro est ici accepté ; un stock négatif est toujours refusé.',
    QuizQuestion(
      'En export release, qu’est-ce qui refuse une quantité supérieure au stock ?',
      [
        'Une assertion implicitement ajoutée par int',
        'Le if explicite dans retirer',
        'Le texte de push_error dans une autre scène',
      ],
      1,
      'Le if et le retour s’exécutent dans tous les modes. Les assertions de débogage ne constituent pas la validation de production.',
    ),
  ),
  'gdscript/Signaux et callbacks': _MobileTeachingSupport(
    ['godot-manual-a0a7056ee27fe5700a6e', 'godot-manual-479315d21bd602f99635'],
    'Le même Callable annoncer est testé par is_connected puis connecté une seule fois. '
    'Les données sont changées avant émission ; le récepteur lit donc le nouveau total. '
    'Compare un appel direct, la connexion et le passage du Callable sans parenthèses.',
    QuizQuestion(
      'Que transmet score_change.connect(annoncer) ?',
      [
        'Le résultat d’un appel immédiat à annoncer',
        'Une chaîne recherchée dans tous les scripts',
        'Le Callable à appeler lors du signal',
      ],
      2,
      'Sans parenthèses, annoncer désigne la fonction. Son paramètre sera fourni par l’émission du signal.',
    ),
  ),
  'gdscript/Attente et opérations différées': _MobileTeachingSupport(
    ['godot-manual-6d4d8c4d9436d4f975ae', 'godot-manual-ed89ebfc53dd9a604ccb'],
    'Chaque appel conserve sa génération avant await. La reprise compare ce numéro à l’état courant. '
    'Cette décision ignore un résultat obsolète ; elle ne supprime pas le timer. '
    'Une référence vers un autre nœud libéré exige is_instance_valid avant son usage.',
    QuizQuestion(
      'Pourquoi le premier des deux chargements ne publie-t-il pas son résultat ?',
      [
        'Sa génération diffère de la génération courante',
        'await supprime toujours les premiers appels',
        'Le premier timer ne démarre jamais',
      ],
      0,
      'Le second appel a changé generation. Le contrôle explicite après la suspension écarte donc la première reprise.',
    ),
  ),
  'roblox/Client et autorité serveur': _MobileTeachingSupport(
    [
      'roblox-manual-f18e31d99cdfe4c4c686',
      'roblox-manual-2ed024ce1aaded9d0e24',
      'roblox-manual-10ea009b8325d91536e5',
    ],
    'L’identité joueur vient de OnServerEvent. Les tables dernier et obtenu appartiennent au serveur, '
    'le contrôle et l’affectation de obtenu ne contiennent aucune attente. '
    'Teste séparément fréquence, forme et contexte ; chaque refus doit conserver l’inventaire. '
    'La suppression des clés au départ du joueur borne la mémoire de session.',
    QuizQuestion(
      'Le client transmet FireServer("cle", autreJoueur). Qui OnServerEvent identifie-t-il en premier ?',
      [
        'Le joueur réellement émetteur fourni par Roblox',
        'Le dernier argument choisi par le client',
        'Le propriétaire du lieu dans tous les cas',
      ],
      0,
      'Roblox fournit l’émetteur en premier ; les arguments du client viennent ensuite et ne choisissent pas l’identité autorisée.',
    ),
  ),
  'luau/Validation et erreurs': _MobileTeachingSupport(
    ['luau-manual-5a13aa6ab57721f1e986', 'luau-manual-eddfd1d228fcceb45637'],
    'unknown oblige à préciser la valeur avant de calculer. Le test number précède les opérations. '
    'NaN est différent de lui-même ; la borne supérieure refuse les infinis ; le modulo refuse les fractions. '
    'Garde ces vérifications runtime même si tous les appels locaux semblent bien typés.',
    QuizQuestion(
      'Quelle valeur doit être refusée malgré son type number ?',
      [
        'Le nombre entier 1',
        'Le nombre entier 1000',
        'NaN, obtenu ici par 0 / 0',
      ],
      2,
      'number comprend NaN, infinis et fractions. Le domaine du message est plus étroit que ce seul type.',
    ),
  ),
  'luau/Métatables et abstractions': _MobileTeachingSupport(
    ['luau-manual-5a13aa6ab57721f1e986'],
    'objet ne contient pas lire : la lecture suit __index vers prototype. '
    'Le deux-points passe objet comme self ; il ne copie pas ses champs. '
    'La donnée stock reste publique : cette abstraction ne garantit pas encore son invariant.',
    QuizQuestion(
      'À quel appel explicite objet:lire() correspond-il ?',
      [
        'prototype.lire() sans argument',
        'objet.lire(objet)',
        'objet.lire(prototype)',
      ],
      1,
      'La syntaxe avec deux-points transmet l’objet comme premier argument self à la fonction trouvée.',
    ),
  ),
  'luau/Performance et environnement hôte': _MobileTeachingSupport(
    ['luau-manual-4d718321d25c836e1492', 'luau-manual-9c04cf01948f1da7756c'],
    'resume fait avancer la coroutine jusqu’au prochain yield ou return. '
    'Les trois reprises obtiennent 1, 2 puis fini ; status devient dead. '
    'Aucun thread parallèle n’est créé et le travail entre deux yield reste à borner.',
    QuizQuestion(
      'Quand l’appelant récupère-t-il la main lors des deux premières reprises ?',
      [
        'Au coroutine.yield explicite',
        'À chaque instruction automatiquement',
        'Seulement lorsque tout le système redémarre',
      ],
      0,
      'Cette coopération dépend d’un point de suspension. Un grand calcul sans yield peut monopoliser le contexte hôte.',
    ),
  ),
};
