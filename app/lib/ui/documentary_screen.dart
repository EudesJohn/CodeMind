import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/catalog.dart';
import '../data/documentary.dart';
import '../data/progress.dart';
import 'theme.dart';

String _date(String? value) {
  final date = value == null ? null : DateTime.tryParse(value)?.toLocal();
  return date == null
      ? 'Non établie'
      : '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
}

Future<void> _open(BuildContext context, String url) async {
  try {
    await openOriginal(url);
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Ouverture impossible. Tu peux copier le lien et l’ouvrir dans ton navigateur.',
          ),
          action: SnackBarAction(
            label: 'COPIER',
            onPressed: () => Clipboard.setData(ClipboardData(text: url)),
          ),
        ),
      );
    }
  }
}

Widget _originalButton(BuildContext context, String url) => FilledButton.icon(
  key: const Key('open-original'),
  onPressed: () => _open(context, url),
  icon: const Icon(Icons.open_in_browser),
  label: const Text('OUVRIR L’ORIGINAL'),
);

void openDocumentaryLibrary(
  BuildContext context,
  LearningController controller, {
  String? courseId,
}) {
  Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) =>
          DocumentaryScreen(controller: controller, courseId: courseId),
    ),
  );
}

class DocumentaryScreen extends StatefulWidget {
  const DocumentaryScreen({
    super.key,
    required this.controller,
    this.courseId,
    this.loadLibrary,
  });
  final LearningController controller;
  final String? courseId;
  final Future<DocumentLibrary> Function()? loadLibrary;
  @override
  State<DocumentaryScreen> createState() => _DocumentaryScreenState();
}

class _DocumentaryScreenState extends State<DocumentaryScreen> {
  late Future<DocumentLibrary> library;
  late String? courseId;
  final search = TextEditingController();
  String query = '';
  bool references = false, favorites = false;

  @override
  void initState() {
    super.initState();
    courseId = widget.courseId;
    library = widget.loadLibrary?.call() ?? DocumentLibrary.load();
  }

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Documentation'),
      actions: [
        IconButton(
          tooltip: 'Sources, réseau et proxy',
          icon: const Icon(Icons.help_outline),
          onPressed: () => showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Lire les sources'),
              content: const SingleChildScrollView(
                child: Text(
                  'Les documents embarqués se lisent et se recherchent sans connexion. '
                  'Ils conservent leur version, leurs sections et leurs notices de licence. '
                  'Leur présence ne constitue pas une validation pédagogique des anciens cours.\n\n'
                  'Les originaux s’ouvrent dans le navigateur de ton appareil et utilisent sa configuration réseau et proxy. '
                  'Le proxy de ton PC ne se transmet pas automatiquement au téléphone. '
                  'Aucune adresse de proxy ni aucun identifiant réseau n’est intégré à l’application.\n\n'
                  'La recherche retourne des passages exacts. Elle ne produit pas de réponse IA et n’envoie pas tes notes à un service.',
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('COMPRIS'),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
    body: FutureBuilder<DocumentLibrary>(
      future: library,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Bibliothèque indisponible ou altérée. Ta progression est conservée.',
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () => setState(() {
                      library =
                          widget.loadLibrary?.call() ??
                          DocumentLibrary.load(reload: true);
                    }),
                    child: const Text('RÉESSAYER'),
                  ),
                ],
              ),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return AnimatedBuilder(
          animation: widget.controller,
          builder: (context, _) => _content(snapshot.data!),
        );
      },
    ),
  );

  Widget _content(DocumentLibrary data) {
    final documents = data.documents
        .where(
          (d) =>
              (courseId == null || d.courseId == courseId) &&
              (!favorites ||
                  widget.controller.data.sourceBookmarks.contains(d.id)),
        )
        .toList();
    final sourceList = data.sources
        .where(
          (s) =>
              (courseId == null || s.courseId == courseId) &&
              (!favorites ||
                  widget.controller.data.sourceBookmarks.contains(s.id)) &&
              documentSearchKey(
                '${s.courseName} ${s.title} ${s.domain} ${s.url}',
              ).contains(documentSearchKey(query)),
        )
        .toList();
    final hits = query.trim().isEmpty
        ? <DocumentHit>[]
        : data
              .search(query, courseId: courseId)
              .where(
                (h) =>
                    !favorites ||
                    widget.controller.data.sourceBookmarks.contains(
                      h.document.id,
                    ),
              )
              .toList();
    final count = references
        ? sourceList.length
        : query.isEmpty
        ? documents.length
        : hits.length;
    return CustomScrollView(
      key: const Key('documentary-content'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SectionTitle(
                  'Pour aller plus loin',
                  subtitle:
                      'Retrouve les manuels, les documents de référence et leurs informations de publication.',
                ),
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(
                      value: false,
                      label: Text('Documents'),
                      icon: Icon(Icons.offline_pin_outlined),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text('Références'),
                      icon: Icon(Icons.link),
                    ),
                  ],
                  selected: {references},
                  onSelectionChanged: (value) =>
                      setState(() => references = value.single),
                ),
                const SizedBox(height: 16),
                TextField(
                  key: const Key('documentary-search'),
                  controller: search,
                  onChanged: (value) => setState(() => query = value.trim()),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: references
                        ? 'Cours, organisme, adresse…'
                        : 'Rechercher un passage exact…',
                    suffixIcon: query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Effacer la recherche',
                            onPressed: () {
                              search.clear();
                              setState(() => query = '');
                            },
                            icon: const Icon(Icons.close),
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  key: const Key('documentary-course'),
                  initialValue: courseId,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Cours'),
                  items: [
                    const DropdownMenuItem(
                      value: null,
                      child: Text('Tous les cours'),
                    ),
                    for (final course in courses)
                      DropdownMenuItem(
                        value: course.id,
                        child: Text(course.name),
                      ),
                  ],
                  onChanged: (value) => setState(() => courseId = value),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: FilterChip(
                    key: const Key('documentary-favorites'),
                    avatar: const Icon(Icons.bookmark_outline, size: 18),
                    label: const Text('Mes favoris'),
                    selected: favorites,
                    onSelected: (value) => setState(() => favorites = value),
                  ),
                ),
                Text(
                  '$count ${references
                      ? "référence(s)"
                      : query.isEmpty
                      ? "document(s) hors connexion"
                      : "passage(s) retrouvé(s)"}',
                  key: const Key('documentary-count'),
                  style: const TextStyle(color: muted),
                ),
                const SizedBox(height: 12),
                if (!references && query.isNotEmpty)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text(
                      'Extraits exacts du corpus embarqué, classés par mots clés. Ouvre un résultat pour lire son contexte.',
                      style: TextStyle(color: muted),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (count == 0)
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverToBoxAdapter(
              child: Column(
                children: [
                  const Icon(
                    Icons.find_in_page_outlined,
                    size: 40,
                    color: muted,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    favorites
                        ? 'Aucun favori ne correspond à ces filtres.'
                        : references
                        ? 'Aucune référence ne correspond à ces filtres.'
                        : query.isEmpty
                        ? 'Aucun document embarqué pour ce cours. Sa référence originale reste consultable.'
                        : 'Aucun passage ne soutient cette recherche dans le corpus disponible. Essaie des mots clés plus précis.',
                    key: const Key('documentary-empty'),
                  ),
                  if (!references && !favorites)
                    TextButton(
                      onPressed: () => setState(() {
                        references = true;
                        query = '';
                        search.clear();
                      }),
                      child: const Text('CONSULTER LES RÉFÉRENCES'),
                    ),
                ],
              ),
            ),
          ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 24),
          sliver: SliverList.builder(
            itemCount: count,
            itemBuilder: (context, index) {
              if (references) {
                final source = sourceList[index];
                return ListTile(
                  key: Key('source-${source.id}'),
                  leading: const Icon(Icons.link, color: muted),
                  title: Text(source.courseName),
                  subtitle: Text(
                    '${Uri.parse(source.url).host}\nRéférence déclarée · contenu à examiner',
                  ),
                  isThreeLine: true,
                  trailing: BookmarkButton(
                    controller: widget.controller,
                    id: source.id,
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => SourceDetailScreen(
                        source: source,
                        library: data,
                        controller: widget.controller,
                      ),
                    ),
                  ),
                );
              }
              if (query.isNotEmpty) {
                final hit = hits[index];
                return ListTile(
                  key: Key('passage-${hit.block.id}'),
                  leading: const Icon(Icons.format_quote, color: green),
                  title: Text(
                    '${hit.document.title} · ${hit.block.heading}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    hit.block.text,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => _read(data, hit.document, hit.block.id),
                );
              }
              final document = documents[index];
              final read = widget.controller.data.documentReads.contains(
                document.id,
              );
              return ListTile(
                key: Key('document-${document.id}'),
                leading: Icon(
                  read ? Icons.check_circle_outline : Icons.menu_book_outlined,
                  color: green,
                ),
                title: Text(document.title),
                subtitle: Text(
                  '${document.publisher}\n${document.versionLabel} · ${read ? "Lecture marquée terminée" : "Original hors connexion"}',
                ),
                isThreeLine: true,
                trailing: BookmarkButton(
                  controller: widget.controller,
                  id: document.id,
                ),
                onTap: () => _read(data, document),
              );
            },
          ),
        ),
      ],
    );
  }

  void _read(
    DocumentLibrary library,
    OriginalDocument document, [
    String? blockId,
  ]) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => DocumentReaderScreen(
          library: library,
          document: document,
          controller: widget.controller,
          initialBlockId: blockId,
        ),
      ),
    );
  }
}

class BookmarkButton extends StatelessWidget {
  const BookmarkButton({super.key, required this.controller, required this.id});
  final LearningController controller;
  final String id;
  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: controller,
    builder: (context, _) {
      final saved = controller.data.sourceBookmarks.contains(id);
      return IconButton(
        key: Key('bookmark-$id'),
        tooltip: saved ? 'Retirer des favoris' : 'Ajouter aux favoris',
        isSelected: saved,
        icon: Icon(saved ? Icons.bookmark : Icons.bookmark_outline),
        onPressed: () =>
            reportAction(context, () => controller.bookmarkSource(id, !saved)),
      );
    },
  );
}

class SourceDetailScreen extends StatelessWidget {
  const SourceDetailScreen({
    super.key,
    required this.source,
    required this.library,
    required this.controller,
  });
  final DocumentarySource source;
  final DocumentLibrary library;
  final LearningController controller;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('Source · ${source.courseName}'),
      actions: [BookmarkButton(controller: controller, id: source.id)],
    ),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionTitle(source.courseName, subtitle: source.title),
        const Panel(
          child: Text(
            'Référence déclarée, à examiner. Ce lien général ne démontre pas la provenance des leçons historiques.',
          ),
        ),
        const SizedBox(height: 20),
        _metadata('Domaine du catalogue', source.domain),
        _metadata(
          'Consultation technique',
          '${_date(source.accessedAt)} · ${source.accessed ? "accès observé" : "accès incomplet ou impossible"}',
        ),
        _metadata('Auteur ou organisme', 'Non établi par cet inventaire'),
        _metadata('Publication et édition', 'Non établies'),
        _metadata(
          'Licence et usages de reproduction',
          'Non évalués · aucun texte de cette référence n’est importé à partir de ce seul lien',
        ),
        _metadata('Validation pédagogique', 'Non réalisée'),
        SelectableText(source.url),
        const SizedBox(height: 16),
        _originalButton(context, source.url),
        TextButton.icon(
          onPressed: () => Clipboard.setData(ClipboardData(text: source.url)),
          icon: const Icon(Icons.copy),
          label: const Text('COPIER LE LIEN'),
        ),
        if (source.data['evidenceSha256'] case final String digest)
          _metadata('Empreinte de la réponse observée', digest),
        for (final document in library.documents.where(
          (d) => d.sourceId == source.id,
        ))
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.offline_pin_outlined, color: green),
            title: Text(document.title),
            subtitle: const Text(
              'Document original capturé séparément avec sa licence',
            ),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => DocumentReaderScreen(
                  library: library,
                  document: document,
                  controller: controller,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

Widget _metadata(String title, String value) => Padding(
  padding: const EdgeInsets.only(bottom: 18),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      const SizedBox(height: 4),
      SelectableText(value, style: const TextStyle(color: muted)),
    ],
  ),
);

class DocumentReaderScreen extends StatefulWidget {
  const DocumentReaderScreen({
    super.key,
    required this.library,
    required this.document,
    required this.controller,
    this.initialBlockId,
  });
  final DocumentLibrary library;
  final OriginalDocument document;
  final LearningController controller;
  final String? initialBlockId;
  @override
  State<DocumentReaderScreen> createState() => _DocumentReaderScreenState();
}

class _DocumentReaderScreenState extends State<DocumentReaderScreen> {
  late int section;
  final targetPassage = GlobalKey();
  bool saving = false;
  OriginalDocument get document => widget.document;
  @override
  void initState() {
    super.initState();
    final found = document.sections.indexWhere(
      (s) => s.blocks.any((b) => b.id == widget.initialBlockId),
    );
    section = found < 0 ? 0 : found;
    if (widget.initialBlockId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final target = targetPassage.currentContext;
        if (mounted && target != null) {
          Scrollable.ensureVisible(target, alignment: .1);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Lecture documentaire'),
      actions: [
        BookmarkButton(controller: widget.controller, id: document.id),
        IconButton(
          key: const Key('document-info'),
          tooltip: 'Provenance et licence',
          icon: const Icon(Icons.info_outline),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => DocumentInfoScreen(
                document: document,
                library: widget.library,
              ),
            ),
          ),
        ),
        IconButton(
          key: const Key('document-notes'),
          tooltip: 'Mes notes de lecture',
          icon: const Icon(Icons.edit_note),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => DocumentNotesScreen(
                document: document,
                controller: widget.controller,
              ),
            ),
          ),
        ),
      ],
    ),
    body: SingleChildScrollView(
      key: ValueKey('reading-$section'),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionTitle(
            document.title,
            subtitle: '${document.publisher} · ${document.versionLabel}',
          ),
          const Text(
            'Document original · revue pédagogique non réalisée',
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int>(
            key: Key('document-section-$section'),
            initialValue: section,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Section de l’original',
            ),
            items: [
              for (var i = 0; i < document.sections.length; i++)
                DropdownMenuItem(
                  value: i,
                  child: Text(
                    document.sections[i].title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (value) {
              if (value != null) setState(() => section = value);
            },
          ),
          const SizedBox(height: 24),
          for (final block in document.sections[section].blocks)
            Padding(
              key: block.id == widget.initialBlockId ? targetPassage : null,
              padding: const EdgeInsets.only(bottom: 18),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: block.id == widget.initialBlockId
                      ? Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: .10)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: block.kind == 'code'
                      ? Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: surface,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: SelectableText(
                              block.text,
                              key: Key('block-${block.id}'),
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 14,
                                height: 1.6,
                              ),
                            ),
                          ),
                        )
                      : SelectableText(
                          block.text,
                          key: Key('block-${block.id}'),
                          style: block.kind == 'heading'
                              ? Theme.of(context).textTheme.titleLarge
                              : Theme.of(context).textTheme.bodyLarge,
                        ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          _originalButton(
            context,
            document.originalFor(document.sections[section].blocks.first),
          ),
          const SizedBox(height: 16),
          AnimatedBuilder(
            animation: widget.controller,
            builder: (context, _) => CheckboxListTile(
              key: const Key('document-read'),
              contentPadding: EdgeInsets.zero,
              title: const Text('Marquer ma lecture terminée'),
              subtitle: const Text(
                'Suivi personnel de cette version, sans XP ni verdict de compétence.',
              ),
              value: widget.controller.data.documentReads.contains(document.id),
              onChanged: saving
                  ? null
                  : (value) async {
                      setState(() => saving = true);
                      await reportAction(
                        context,
                        () => widget.controller.markDocumentRead(
                          document.id,
                          value ?? false,
                        ),
                      );
                      if (mounted) setState(() => saving = false);
                    },
            ),
          ),
        ],
      ),
    ),
    bottomNavigationBar: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        child: Row(
          children: [
            IconButton(
              key: const Key('previous-section'),
              tooltip: 'Section précédente',
              onPressed: section == 0 ? null : () => setState(() => section--),
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Text(
                'Section ${section + 1}/${document.sections.length}',
                textAlign: TextAlign.center,
              ),
            ),
            IconButton(
              key: const Key('next-section'),
              tooltip: 'Section suivante',
              onPressed: section + 1 == document.sections.length
                  ? null
                  : () => setState(() => section++),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    ),
  );
}

class DocumentInfoScreen extends StatelessWidget {
  const DocumentInfoScreen({
    super.key,
    required this.document,
    required this.library,
  });
  final OriginalDocument document;
  final DocumentLibrary library;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Provenance et licence')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionTitle(document.title),
        _metadata('Organisme indiqué par l’original', document.publisher),
        _metadata('Version observée', document.versionLabel),
        _metadata('Consultation', _date(document.accessedAt)),
        _metadata(
          'Publication',
          document.data['publicationUnknownReason'] as String,
        ),
        _metadata(
          'État',
          'Copie documentaire. Aucune validation disciplinaire ni pédagogique revendiquée.',
        ),
        _metadata(
          'Présentation dans cette application',
          document.transformation,
        ),
        _metadata('Empreinte SHA-256 du HTML original', document.rawSha256),
        _metadata('Licence du texte', document.license),
        _metadata(
          'Usages actifs',
          'Conservation, lecture hors connexion et recherche lexicale. Aucun envoi à un modèle IA.',
        ),
        for (final id in document.noticeIds)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(library.notices[id]!.title),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => NoticeScreen(notice: library.notices[id]!),
              ),
            ),
          ),
        const SizedBox(height: 16),
        SelectableText(document.url),
        const SizedBox(height: 16),
        _originalButton(context, document.url),
      ],
    ),
  );
}

class NoticeScreen extends StatelessWidget {
  const NoticeScreen({super.key, required this.notice});
  final DocumentNotice notice;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Notice originale')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        SectionTitle(notice.title),
        _originalButton(context, notice.url),
        const SizedBox(height: 24),
        SelectableText(notice.text),
      ],
    ),
  );
}

class DocumentNotesScreen extends StatefulWidget {
  const DocumentNotesScreen({
    super.key,
    required this.document,
    required this.controller,
  });
  final OriginalDocument document;
  final LearningController controller;
  @override
  State<DocumentNotesScreen> createState() => _DocumentNotesScreenState();
}

class _DocumentNotesScreenState extends State<DocumentNotesScreen> {
  late final TextEditingController editor;
  bool busy = false;
  @override
  void initState() {
    super.initState();
    editor = TextEditingController(
      text: widget.controller.data.sourceNotes[widget.document.id] ?? '',
    );
  }

  @override
  void dispose() {
    editor.dispose();
    super.dispose();
  }

  Future<bool> save() async {
    if (busy) return false;
    setState(() => busy = true);
    final saved = await reportAction(
      context,
      () => widget.controller.noteSource(widget.document.id, editor.text),
    );
    if (mounted) setState(() => busy = false);
    return saved;
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) async {
      if (didPop || busy) return;
      if (editor.text ==
              (widget.controller.data.sourceNotes[widget.document.id] ?? '') ||
          await save()) {
        if (context.mounted) Navigator.of(context).pop();
      }
    },
    child: Scaffold(
      appBar: AppBar(
        title: const Text('Mes notes de lecture'),
        leading: IconButton(
          tooltip: 'Fermer et enregistrer mes notes',
          icon: const Icon(Icons.arrow_back),
          onPressed: busy
              ? null
              : () async {
                  if (await save() && context.mounted) Navigator.pop(context);
                },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SectionTitle(
            widget.document.title,
            subtitle:
                'Notes personnelles attachées à cette version. Incluses dans ta sauvegarde.',
          ),
          TextField(
            key: const Key('source-notes-editor'),
            controller: editor,
            minLines: 10,
            maxLines: 24,
            maxLength: 100000,
            decoration: const InputDecoration(
              labelText: 'Mes observations, essais et questions',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            key: const Key('save-source-notes'),
            onPressed: busy
                ? null
                : () async {
                    final saved = await save();
                    if (saved && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Notes de lecture enregistrées.'),
                        ),
                      );
                    }
                  },
            child: const Text('ENREGISTRER MES NOTES'),
          ),
        ],
      ),
    ),
  );
}

class LegacySourcesNotice extends StatelessWidget {
  const LegacySourcesNotice({
    super.key,
    required this.controller,
    this.courseId,
  });
  final LearningController controller;
  final String? courseId;
  @override
  Widget build(BuildContext context) => Panel(
    padding: 12,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Contenu hérité · provenance à documenter',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        const Text(
          'Cette activité n’a pas encore de sources vérifiées passage par passage.',
          style: TextStyle(color: muted, fontSize: 13),
        ),
        TextButton.icon(
          onPressed: () =>
              openDocumentaryLibrary(context, controller, courseId: courseId),
          icon: const Icon(Icons.source_outlined),
          label: const Text('VOIR LES SOURCES'),
        ),
      ],
    ),
  );
}
