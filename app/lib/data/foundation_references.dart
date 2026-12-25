import 'catalog.dart' show Lesson;
import 'foundation_passages.dart';
import 'manuals.dart';
import 'supplied_documents.dart';
import 'documentary.dart' show isOriginalUrl;

/// A precise original, which may also identify a passage in a bundled manual.
class FoundationOriginal {
  const FoundationOriginal(this.url, this.title);
  final String url, title;

  bool matches(String candidate) {
    final original = Uri.parse(url);
    final section = Uri.tryParse(candidate);
    return original.fragment.isNotEmpty
        ? section == original
        : section?.removeFragment() == original.removeFragment();
  }
}

const _icarusGettingStarted =
    'iverilog-manual: Getting Started With Icarus Verilog — ';
const _icarusSimulation = 'iverilog-manual: Simulation Using Icarus Verilog — ';
const _icarusExamples =
    'https://steveicarus.github.io/iverilog/usage/getting_started.html#getting-started-with-icarus-verilog';
const _icarusModels =
    'https://steveicarus.github.io/iverilog/usage/simulation.html#simulation-using-icarus-verilog';
const _icarusCompilation =
    'https://steveicarus.github.io/iverilog/usage/simulation.html#compilation-and-elaboration';
const _solidityIntro = 'solidity-manual: Introduction to Smart Contracts — ';
const _solidityTypes = 'solidity-manual: Types — ';
const _solidityBase = 'https://docs.soliditylang.org/en/v0.8.30/';
const _solidityStorage =
    '${_solidityBase}introduction-to-smart-contracts.html#storage-example';
const _solidityTransactions =
    '${_solidityBase}introduction-to-smart-contracts.html#transactions';
const _powerBiIntro = 'powerbi-start: Bien démarrer avec Power BI Desktop / ';
const _powerBiDax =
    'powerbi-manual: Découvrir les principes fondamentaux de DAX dans Power BI Desktop / ';
const _powerBiBase =
    'https://github.com/RuiRomano/powerbi-docs/blob/033c5c3e3f0e167ff390fad1f94aac0de06e0343/powerbi-docs/';
const _powerBiDesktop =
    '${_powerBiBase}fundamentals/desktop-what-is-desktop.md';
const _powerBiDaxPage =
    '${_powerBiBase}transform-model/desktop-quickstart-learn-dax-basics.md';
const _dockerRun = 'docker-manual: docker container run / ';
const _dockerRunPage =
    'https://docs.docker.com/reference/cli/docker/container/run/';
const _dockerConcept = 'docker-start: What is a container? / ';
const _dockerConceptPage =
    'https://docs.docker.com/learn/content/what-is-a-container/';

// Exact compatibility entries reviewed against original bodies, not inferred
// from similar headings. Versioned URLs retain their publisher and snapshot.
// Docker CLI/concepts and OpenPLC remain external to the imported selections.
const _legacyOriginals = <String, List<String>>{
  '${_icarusGettingStarted}Hello, World': [_icarusExamples],
  '${_icarusGettingStarted}compilation and vvp': [_icarusExamples],
  '${_icarusGettingStarted}counter WIDTH and vector signals': [_icarusExamples],
  '${_icarusGettingStarted}counter_tb initial blocks': [_icarusExamples],
  '${_icarusGettingStarted}counter and counter_tb': [_icarusExamples],
  '${_icarusGettingStarted}counter reset if/else': [_icarusExamples],
  '${_icarusGettingStarted}counter clock and reset': [_icarusExamples],
  '${_icarusSimulation}Compilation and Elaboration': [_icarusCompilation],
  '${_icarusSimulation}test benches': [_icarusModels],
  '${_icarusSimulation}concurrent model and nets': [
    _icarusModels,
    _icarusCompilation,
  ],
  '${_solidityIntro}A Simple Smart Contract; Transactions; Storage Example': [
    _solidityStorage,
    _solidityTransactions,
  ],
  '${_solidityIntro}Storage Example; open in Remix; The Ethereum Virtual Machine':
      [
        _solidityStorage,
        '${_solidityBase}introduction-to-smart-contracts.html#overview',
      ],
  '${_solidityIntro}clients and transactions': [
    '${_solidityBase}introduction-to-smart-contracts.html#subcurrency-example',
    _solidityTransactions,
  ],
  '${_solidityIntro}Storage Example; Transactions': [
    _solidityStorage,
    _solidityTransactions,
  ],
  '${_solidityIntro}Storage Example; Gas': [
    _solidityStorage,
    '${_solidityBase}introduction-to-smart-contracts.html#gas',
  ],
  '${_solidityIntro}require and reverting changes': [
    '${_solidityBase}introduction-to-smart-contracts.html#subcurrency-example',
    '${_solidityBase}control-structures.html#error-handling-assert-require-revert-and-exceptions',
  ],
  '${_solidityIntro}Subcurrency Example, constructor and msg.sender': [
    '${_solidityBase}introduction-to-smart-contracts.html#subcurrency-example',
  ],
  '${_solidityTypes}Booleans; Integers; String Literals and Types; default values':
      [
        '${_solidityBase}types.html#booleans',
        '${_solidityBase}types.html#integers',
        '${_solidityBase}types.html#string-literals-and-types',
        '${_solidityBase}types.html#delete',
      ],
  '${_solidityTypes}Function Types, state mutability': [
    '${_solidityBase}types.html#function-types',
    '${_solidityBase}types.html#declaration-syntax',
    '${_solidityBase}contracts.html#view-functions',
    '${_solidityBase}contracts.html#pure-functions',
  ],
  '${_solidityTypes}Integers, Comparisons': [
    '${_solidityBase}types.html#integers',
    '${_solidityBase}types.html#comparisons',
  ],
  '${_solidityTypes}Address': ['${_solidityBase}types.html#address'],
  '${_powerBiIntro}Qu’est-ce que Power BI Desktop ?': [
    '$_powerBiDesktop#what-is-power-bi-desktop',
  ],
  '${_powerBiIntro}Installer Power BI Desktop': [
    '${_powerBiBase}fundamentals/desktop-getting-started.md#install-and-run-power-bi-desktop',
  ],
  '${_powerBiIntro}Explorer l’interface Power BI Desktop': [
    '$_powerBiDesktop#what-is-power-bi-desktop',
  ],
  '${_powerBiIntro}Transformer et nettoyer vos données': [
    '$_powerBiDesktop#transform-and-clean-data-create-a-model',
  ],
  '${_powerBiIntro}Créer vos premières visualisations': [
    '$_powerBiDesktop#create-visuals',
  ],
  'powerbi-manual: Découvrez le schéma en étoile et son importance pour Power BI / Vue d’ensemble du schéma en étoile':
      ['${_powerBiBase}guidance/star-schema.md#star-schema-overview'],
  '${_powerBiDax}Syntaxe': ['$_powerBiDaxPage#syntax'],
  '${_powerBiDax}Fonctions': ['$_powerBiDaxPage#functions'],
  '${_powerBiDax}Contexte de filtre': ['$_powerBiDaxPage#filter-context'],
  '${_dockerConcept}What a container is': [
    '$_dockerConceptPage#what-a-container-is',
  ],
  '${_dockerConcept}What an image is': ['$_dockerConceptPage#what-an-image-is'],
  '${_dockerConcept}Where images come from': [
    '$_dockerConceptPage#where-images-come-from',
  ],
  '${_dockerRun}Description': ['$_dockerRunPage#description'],
  '${_dockerRun}Options': ['$_dockerRunPage#options'],
  '${_dockerRun}Assign name (--name)': ['$_dockerRunPage#name'],
  '${_dockerRun}Publish or expose port (-p, --expose)': [
    '$_dockerRunPage#publish',
  ],
  '${_dockerRun}Detached mode (-d, --detach)': ['$_dockerRunPage#detach'],
  '${_dockerRun}Add bind mounts or volumes using the --mount flag': [
    '$_dockerRunPage#mount',
  ],
  'docker-manual: Dockerfile reference / Overview': [
    'https://docs.docker.com/reference/dockerfile/#overview',
  ],
  'docker-manual: Dockerfile reference / Format': [
    'https://docs.docker.com/reference/dockerfile/#format',
  ],
  'plc-manual: Autonomy Edge Documentation / OpenPLC Editor': [
    'https://edge.autonomylogic.com/docs/#openplc-editor',
  ],
};

/// One verified navigation target, kept out of the learning explanations.
class FoundationPassage {
  const FoundationPassage.pdf(this.document, this.page, this.title)
    : manual = null,
      section = null;
  const FoundationPassage.manual(this.manual, this.section, this.title)
    : document = null,
      page = null;

  final SuppliedDocument? document;
  final int? page;
  final ManualDocument? manual;
  final ManualSection? section;
  final String title;
  String get detail =>
      document != null ? '${document!.title} · page $page' : manual!.title;
}

class FoundationReferences {
  FoundationReferences(this.documents, this.catalog);
  final SuppliedDocuments documents;
  final ManualCatalog catalog;

  /// Early editions used prose descriptions instead of stable passage IDs.
  /// Only replace descriptions for which the exact lesson was reviewed.
  static List<String> forLesson(Lesson lesson) =>
      reviewedFoundationPassages[lesson.id] ?? lesson.documentTopics;

  static List<FoundationOriginal> originalsFor(String locator) {
    if (locator.contains(RegExp(r'[\x00-\x1f\x7f]'))) return const [];
    final retained = _legacyOriginals[locator];
    if (retained != null) {
      return [for (final url in retained) FoundationOriginal(url, locator)];
    }
    try {
      if (isOriginalUrl(locator)) {
        return [FoundationOriginal(locator, '')];
      }
      final labeled = RegExp(
        r'^(.+?)(?:\s+[—–-]\s+|:\s+)(https://\S+)$',
      ).firstMatch(locator);
      if (labeled == null ||
          labeled[1]!.contains('://') ||
          !isOriginalUrl(labeled[2]!)) {
        return const [];
      }
      return [FoundationOriginal(labeled[2]!, labeled[1]!.trim())];
    } on FormatException {
      return const [];
    }
  }

  Future<List<FoundationPassage>> resolve(
    String courseId,
    String locator,
  ) async {
    final pdf = documents.passage(locator);
    if (pdf != null) {
      return [FoundationPassage.pdf(pdf.document, pdf.page, pdf.title)];
    }

    final sourceIds = <String>{};
    final originals = originalsFor(locator);
    for (final source in catalog.sources.values) {
      final id = source['id'] as String;
      if (source['offline'] == true &&
          (locator.startsWith('$id-') || locator.startsWith('$id: '))) {
        sourceIds.add(id);
      }
    }
    // Legacy exact headings can have more than one match. Keep all matches,
    // never silently resolve a similar or ambiguous heading to one passage.
    if (sourceIds.isEmpty) {
      sourceIds.addAll(
        (catalog.courses[courseId]?['sources'] as List? ?? const [])
            .cast<String>()
            .where((id) => catalog.sources[id]?['offline'] == true),
      );
    }
    final matches = <FoundationPassage>[];
    final seen = <String>{};
    for (final id in sourceIds) {
      final manual = await catalog.document(id);
      final title = locator.startsWith('$id: ')
          ? locator.substring(id.length + 2)
          : locator;
      for (final section in manual.sections) {
        final isMatch = originals.isEmpty
            ? section.id == locator || section.title == title
            : originals.any((original) => original.matches(section.url));
        if (isMatch && seen.add('${manual.id}:${section.id}')) {
          matches.add(FoundationPassage.manual(manual, section, section.title));
        }
      }
    }
    return matches;
  }
}
