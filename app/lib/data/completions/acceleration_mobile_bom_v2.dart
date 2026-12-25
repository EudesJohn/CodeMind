part of '../catalog.dart';

final _mobileBomReplacementLessons = <String, List<Lesson>>{
  "dart": [
    Lesson(
      id: "dart-accel-schema-migration-strict",
      title: "Migrer un JSON sans perdre les champs inconnus en silence",
      body:
          "Ce programme appartient au projet Carnet révisé fourni dans l’atelier : conserver le fichier examples/json_migration.dart et projects/dart-ledger/lib/ledger.dart avec leurs chemins relatifs. Un import relatif sélectionne une autre bibliothèque ; il n’installe aucun package. jsonDecode produit une donnée extérieure sans contrat de domaine. Le décodeur conserve cette donnée sous Object?, vérifie objet, clés, types puis valeurs. Les clés inconnues sont refusées par ce format. La version v1 contient entries avec id et cents ; ces cents désignaient déjà des centimes EUR. V2 ajoute currency et revision. La migration en mémoire attribue EUR et la révision 0, sans lire ni écrire de fichier. Le record nommé de retour garde la version d’origine pour le diagnostic. Encoder produit toujours v2. Un numéro JSON 1.0, un booléen ou une version future est refusé au lieu d’être converti arbitrairement. Pour un fichier, conserver d’abord les octets bornés ; utf8.decode fournit seulement une vue texte. Le BOM UTF-8 est le marqueur initial EF BB BF : le décodeur peut le retirer sans changer le budget. La copie précédente doit donc être écrite depuis les octets originaux avec writeAsBytes, jamais depuis le texte réencodé.",
      example:
          "import '../projects/dart-ledger/lib/ledger.dart';\n\nvoid main() {\n  for (final text in [\n    '{\"version\":1,\"entries\":[{\"id\":\"repas\",\"cents\":1200}]}',\n    '{\"version\":2,\"currency\":\"EUR\",\"revision\":2,\"entries\":[]}',\n    '{\"version\":1.0,\"entries\":[]}',\n    '{\"version\":1,\"entries\":[],\"unknown\":0}',\n    '{\"version\":2,\"currency\":\"USD\",\"revision\":0,\"entries\":[]}',\n  ]) {\n    try {\n      final decoded = decodeLedger(text);\n      print('v\${decoded.originalVersion} -> \${decoded.ledger.encode()}');\n    } on FormatException { print('Refus'); }\n  }\n}\n",
      starter:
          "import '../projects/dart-ledger/lib/ledger.dart';\n\nvoid main() {\n  for (final text in [\n    '{\"version\":1,\"entries\":[{\"id\":\"repas\",\"cents\":1200}]}',\n    '{\"version\":2,\"currency\":\"EUR\",\"revision\":2,\"entries\":[]}',\n    '{\"version\":1.0,\"entries\":[]}',\n    '{\"version\":1,\"entries\":[],\"unknown\":0}',\n    '{\"version\":2,\"currency\":\"USD\",\"revision\":0,\"entries\":[]}',\n  ]) {\n    try {\n      final decoded = decodeLedger(text);\n      print('v\${decoded.originalVersion} -> \${decoded.ledger.encode()}');\n    } on FormatException { print('Refus'); }\n  }\n}\n",
      solution:
          "import '../projects/dart-ledger/lib/ledger.dart';\n\nvoid main() {\n  for (final text in [\n    '{\"version\":1,\"entries\":[{\"id\":\"repas\",\"cents\":1200}]}',\n    '{\"version\":2,\"currency\":\"EUR\",\"revision\":2,\"entries\":[]}',\n    '{\"version\":1.0,\"entries\":[]}',\n    '{\"version\":1,\"entries\":[],\"unknown\":0}',\n    '{\"version\":2,\"currency\":\"USD\",\"revision\":0,\"entries\":[]}',\n  ]) {\n    try {\n      final decoded = decodeLedger(text);\n      print('v\${decoded.originalVersion} -> \${decoded.ledger.encode()}');\n    } on FormatException { print('Refus'); }\n  }\n}\n",
      task:
          "Copie le dossier d’atelier complet et lance examples/json_migration.dart depuis sa racine. Lis aussi les définitions Entry, Ledger, exactKeys et decodeLedger dans lib/ledger.dart avant de modifier le programme. Compare les cinq sorties exactes ; aucune migration de ce programme ne change les octets d’un fichier. Lance aussi examples/bom_bytes.dart puis checks/bom_probe.dart dans le projet : le précédent exact doit garder les 56 octets avec le BOM.",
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
        "https://api.dart.dev/dart-convert/Utf8Decoder/convert.html",
        "https://api.dart.dev/dart-io/File/writeAsBytes.html",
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
        LessonSection(
          "Octets et texte : deux contrats",
          "L’exemple affiche 56 octets source, 53 réencodés et un total validé de 1200. La valeur métier est intacte ; la copie réencodée a pourtant perdu le BOM. Le dépôt corrigé conserve et compare les octets originaux avant de promouvoir le précédent.",
          code:
              "import 'dart:convert';\nimport '../projects/dart-ledger/lib/ledger.dart';\n\nvoid main() {\n  const text = '{\"version\":1,\"entries\":[{\"id\":\"repas\",\"cents\":1200}]}';\n  final originalBytes = <int>[0xef, 0xbb, 0xbf, ...utf8.encode(text)];\n  final validationText = utf8.decode(originalBytes);\n  final candidate = decodeLedger(validationText);\n  print('Octets source : \${originalBytes.length}');\n  print('Octets réencodés : \${utf8.encode(validationText).length}');\n  print('Total validé : \${candidate.ledger.total}');\n  // Re-encoding preserves the domain value but loses the BOM. A previous file\n  // must use originalBytes, not utf8.encode(validationText).\n}\n",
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
          "Dans le projet réel, provoque une erreur à after-commit puis vérifie que load rapproche fichier et mémoire avant un nouvel ajout. Garde un identifiant stable pour la même action. Teste qu’un retry avec le même id est refusé ; un autre id ne prouve pas qu’il s’agit d’une nouvelle dépense. Avec un v1 préfixé par EF BB BF, compare aussi les bytes de .previous : 56 avant et après, pas seulement le total métier.",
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
        "https://api.dart.dev/dart-convert/Utf8Decoder/convert.html",
        "https://api.dart.dev/dart-io/File/writeAsBytes.html",
      ],
      correct: 0,
      estimatedMinutes: 30,
      requiresPractice: true,
      supplementaryPractice: false,
      additionalQuestions: [],
      sections: [
        LessonSection(
          "Le projet de fichier réel",
          "save lit les octets bornés du principal, valide une vue UTF-8/JSON séparée, écrit le candidat fermé puis copie les octets originaux vers le précédent avec writeAsBytes. La copie relue doit être identique avant promotion ; le principal peut ensuite être remplacé. Un BOM accepté reste dans le précédent exact. Le service reçoit une erreur même après commit et active needsReload. Un .pending ne devient jamais valide par sa seule présence ; il bloque la prochaine écriture et reste à examiner.",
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
          "Le cours a expliqué Future, await et les erreurs avant cet écran. Un import relatif lit un autre fichier de la même application. Le projet fournit LedgerService, son modèle et son dépôt fichier ; les lire avant de brancher l’écran, sans supposer un cours Dart extérieur. late final reçoit une valeur dans initState avant la première lecture. Le State possède cette instance pour un fichier fixe. Le modèle joint reste local à cet atelier : Entry possède un id textuel stable et des cents entiers validés par son constructeur ; Ledger protège sa List<Entry> par une copie non modifiable et refuse les ids dupliqués. Une Map JSON associe des clés String à Object?, une valeur de type inconnu ou absente ; is vérifie son type avant la lecture. Un record nommé garde budget et version d’origine. La v1 signifiait déjà des centimes EUR, v2 ajoute devise EUR et révision 0 ; decodeLedger prépare ce candidat sans écrire. Le dépôt lit par blocs bornés, écrit un candidat fermé et un précédent validé avant rename. Une révision compte les ajouts de ce service, sans verrou optimiste entre plusieurs écrivains. requestActive protège les interactions d’écran ; la réserve du service protège aussi les appels concurrents directs. await peut finir après dispose, donc mounted précède les mutations d’écran. L’effet de stockage reste indépendant de cette durée de vie. Une erreur active needsReload : le bouton de relecture reste disponible et un ajout demeure interdit jusqu’à un principal valide relu. Un temporaire orphelin exige encore une décision de récupération. La copie exacte est un contrat distinct du JSON valide : le lecteur garde les bytes bruts, BOM UTF-8 compris, et valide leur vue texte séparément. writeAsBytes copie ces bytes dans le précédent ; une comparaison byte à byte précède sa promotion. Décoder puis réencoder ferait perdre un BOM accepté.",
      example:
          "// Copy dart-ledger/lib/ledger.dart beside this file in a native Flutter project.\nimport 'dart:io';\nimport 'package:flutter/material.dart';\nimport 'ledger.dart';\n\n// Pass an existing writable application data directory supplied by the host.\n// No portable directory is guessed here; web cannot use dart:io.\nclass LedgerScreen extends StatefulWidget {\n  const LedgerScreen({super.key, required this.file});\n  final File file;\n  @override State<LedgerScreen> createState() => _LedgerScreenState();\n}\n\nclass _LedgerScreenState extends State<LedgerScreen> {\n  late final LedgerService service;\n  bool requestActive = false;\n  String message = 'Chargement requis';\n  @override void initState() {\n    super.initState();\n    service = LedgerService(LedgerFile(widget.file));\n  }\n\n  Future<void> perform(Future<void> Function() operation, String success) async {\n    if (requestActive) return;\n    setState(() { requestActive = true; message = 'Opération en cours'; });\n    try {\n      await operation();\n      if (!mounted) return;\n      setState(() { message = success; });\n    } catch (error) {\n      if (!mounted) return;\n      setState(() { message = 'Échec ou confirmation incertaine ; recharger : \$error'; });\n    } finally {\n      if (mounted) setState(() { requestActive = false; });\n    }\n  }\n\n  @override Widget build(BuildContext context) => Scaffold(\n    appBar: AppBar(title: const Text('Carnet révisé')),\n    body: SafeArea(child: ListView(padding: const EdgeInsets.all(16), children: [\n      Text('Total confirmé : \${service.current?.total ?? \"non chargé\"}'),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive ? null : () => perform(service.load, 'Principal relu'),\n        child: const Text('Charger / réconcilier')),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive || service.current == null || service.needsReload\n        ? null : () => perform(() => service.add(Entry('transport', 800)), 'Écriture confirmée'),\n        child: const Text('Ajouter transport 800 une fois')),\n      const SizedBox(height: 12),\n      Semantics(liveRegion: true, child: Text(message)),\n    ])),\n  );\n}\n",
      starter:
          "// Copy dart-ledger/lib/ledger.dart beside this file in a native Flutter project.\nimport 'dart:io';\nimport 'package:flutter/material.dart';\nimport 'ledger.dart';\n\n// Pass an existing writable application data directory supplied by the host.\n// No portable directory is guessed here; web cannot use dart:io.\nclass LedgerScreen extends StatefulWidget {\n  const LedgerScreen({super.key, required this.file});\n  final File file;\n  @override State<LedgerScreen> createState() => _LedgerScreenState();\n}\n\nclass _LedgerScreenState extends State<LedgerScreen> {\n  late final LedgerService service;\n  bool requestActive = false;\n  String message = 'Chargement requis';\n  @override void initState() {\n    super.initState();\n    service = LedgerService(LedgerFile(widget.file));\n  }\n\n  Future<void> perform(Future<void> Function() operation, String success) async {\n    if (requestActive) return;\n    setState(() { requestActive = true; message = 'Opération en cours'; });\n    try {\n      await operation();\n      if (!mounted) return;\n      setState(() { message = success; });\n    } catch (error) {\n      if (!mounted) return;\n      setState(() { message = 'Échec ou confirmation incertaine ; recharger : \$error'; });\n    } finally {\n      if (mounted) setState(() { requestActive = false; });\n    }\n  }\n\n  @override Widget build(BuildContext context) => Scaffold(\n    appBar: AppBar(title: const Text('Carnet révisé')),\n    body: SafeArea(child: ListView(padding: const EdgeInsets.all(16), children: [\n      Text('Total confirmé : \${service.current?.total ?? \"non chargé\"}'),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive ? null : () => perform(service.load, 'Principal relu'),\n        child: const Text('Charger / réconcilier')),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive || service.current == null || service.needsReload\n        ? null : () => perform(() => service.add(Entry('transport', 800)), 'Écriture confirmée'),\n        child: const Text('Ajouter transport 800 une fois')),\n      const SizedBox(height: 12),\n      Semantics(liveRegion: true, child: Text(message)),\n    ])),\n  );\n}\n",
      solution:
          "// Copy dart-ledger/lib/ledger.dart beside this file in a native Flutter project.\nimport 'dart:io';\nimport 'package:flutter/material.dart';\nimport 'ledger.dart';\n\n// Pass an existing writable application data directory supplied by the host.\n// No portable directory is guessed here; web cannot use dart:io.\nclass LedgerScreen extends StatefulWidget {\n  const LedgerScreen({super.key, required this.file});\n  final File file;\n  @override State<LedgerScreen> createState() => _LedgerScreenState();\n}\n\nclass _LedgerScreenState extends State<LedgerScreen> {\n  late final LedgerService service;\n  bool requestActive = false;\n  String message = 'Chargement requis';\n  @override void initState() {\n    super.initState();\n    service = LedgerService(LedgerFile(widget.file));\n  }\n\n  Future<void> perform(Future<void> Function() operation, String success) async {\n    if (requestActive) return;\n    setState(() { requestActive = true; message = 'Opération en cours'; });\n    try {\n      await operation();\n      if (!mounted) return;\n      setState(() { message = success; });\n    } catch (error) {\n      if (!mounted) return;\n      setState(() { message = 'Échec ou confirmation incertaine ; recharger : \$error'; });\n    } finally {\n      if (mounted) setState(() { requestActive = false; });\n    }\n  }\n\n  @override Widget build(BuildContext context) => Scaffold(\n    appBar: AppBar(title: const Text('Carnet révisé')),\n    body: SafeArea(child: ListView(padding: const EdgeInsets.all(16), children: [\n      Text('Total confirmé : \${service.current?.total ?? \"non chargé\"}'),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive ? null : () => perform(service.load, 'Principal relu'),\n        child: const Text('Charger / réconcilier')),\n      const SizedBox(height: 12),\n      FilledButton(onPressed: requestActive || service.current == null || service.needsReload\n        ? null : () => perform(() => service.add(Entry('transport', 800)), 'Écriture confirmée'),\n        child: const Text('Ajouter transport 800 une fois')),\n      const SizedBox(height: 12),\n      Semantics(liveRegion: true, child: Text(message)),\n    ])),\n  );\n}\n",
      task:
          "Dans un projet Flutter natif réservé à l’intégrateur, copie ce fichier comme lib/ledger_screen.dart et le lib/ledger.dart du projet fourni comme lib/ledger.dart. Présente LedgerScreen(file: fichier) dans MaterialApp avec un fichier réel du répertoire d’application. Le README décrit l’initialisation v1 et le raccord hôte ; aucun emplacement mobile n’est deviné. Utilise la révision corrigée V2 du compagnon dart-ledger fournie dans cet atelier ; l’écran conserve son code et ses essais natifs restent à réaliser.",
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
        "https://api.dart.dev/dart-convert/Utf8Decoder/convert.html",
        "https://api.dart.dev/dart-io/File/writeAsBytes.html",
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
        LessonSection(
          "Vérifier les octets avant le raccord écran",
          "Le probe Dart pur part d’un JSON v1 avec BOM de 56 octets. Il attend previousByteIdentical true, previousHasBom true, 56 octets conservés et total 1200 après migration. Ce résultat du dépôt ne constitue pas un test widget Flutter.",
          code: "",
        ),
      ],
    ),
  ],
};
