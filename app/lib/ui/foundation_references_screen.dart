import 'package:flutter/material.dart';
import '../data/catalog.dart';
import '../data/documentary.dart'
    show DocumentLibrary, documentSearchKey, openOriginal;
import '../data/foundation_references.dart';
import '../data/manuals.dart';
import '../data/progress.dart';
import '../data/supplied_documents.dart';
import 'documentary_screen.dart';
import 'manuals_screen.dart';
import 'supplied_documents_screen.dart';
import 'theme.dart';

class FoundationReferencesScreen extends StatefulWidget {
  const FoundationReferencesScreen({
    super.key,
    required this.course,
    required this.controller,
  });
  final Course course;
  final LearningController controller;

  @override
  State<FoundationReferencesScreen> createState() =>
      _FoundationReferencesScreenState();
}

class _FoundationReferencesScreenState
    extends State<FoundationReferencesScreen> {
  late Future<FoundationReferences> loading = load();
  String query = '';

  Future<FoundationReferences> load() async {
    final results = await Future.wait<Object>([
      SuppliedDocuments.load(),
      // A cached catalogue is a SynchronousFuture. Future.wait requires its
      // callbacks to run asynchronously, after it initializes its result list.
      Future<ManualCatalog>.value(ManualCatalog.load()),
    ]);
    return FoundationReferences(
      results[0] as SuppliedDocuments,
      results[1] as ManualCatalog,
    );
  }

  void open(FoundationPassage passage) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => passage.document != null
            ? SuppliedDocumentReader(
                document: passage.document!,
                pageNumber: passage.page!,
                controller: widget.controller,
              )
            : ManualReadingScreen(
                manual: passage.manual!,
                section: passage.section!,
                sequence: [passage.section!],
                courseId: widget.course.id,
                controller: widget.controller,
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Sources des leçons')),
    body: FutureBuilder<FoundationReferences>(
      future: loading,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: FilledButton(
              onPressed: () => setState(() => loading = load()),
              child: const Text('Recharger les repères'),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final matches = widget.course.learningLessons
            .where((lesson) {
              if (FoundationReferences.forLesson(lesson).isEmpty &&
                  lesson.reading == null) {
                return false;
              }
              return query.isEmpty ||
                  documentSearchKey(
                    '${lesson.title} ${lesson.chapter}',
                  ).contains(query);
            })
            .toList(growable: false);
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: ListView.builder(
              key: const Key('foundation-references-content'),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.all(20),
              itemCount: matches.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SectionTitle(widget.course.name),
                      TextField(
                        key: const Key('lesson-reference-search'),
                        onChanged: (value) => setState(
                          () => query = documentSearchKey(value.trim()),
                        ),
                        decoration: const InputDecoration(
                          labelText: 'Leçon ou chapitre',
                          prefixIcon: Icon(Icons.search),
                        ),
                      ),
                      const SizedBox(height: 20),
                      if (matches.isEmpty)
                        const Text(
                          'Aucune leçon trouvée. Essaie un autre mot.',
                        ),
                    ],
                  );
                }
                final lesson = matches[index - 1];
                return Padding(
                  key: ValueKey(lesson.id),
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Panel(
                    padding: 0,
                    child: ExpansionTile(
                      key: Key('references-${lesson.id}'),
                      tilePadding: const EdgeInsets.all(16),
                      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                      title: Text(lesson.title),
                      subtitle: lesson.chapter.isEmpty
                          ? null
                          : Text(lesson.chapter),
                      children: [
                        if (lesson.reading case final reading?)
                          _ReadingLinks(
                            reading: reading,
                            controller: widget.controller,
                          ),
                        for (final locator in FoundationReferences.forLesson(
                          lesson,
                        ))
                          _PassageLink(
                            key: ValueKey('${lesson.id}:$locator'),
                            resolve: () => snapshot.data!.resolve(
                              widget.course.id,
                              locator,
                            ),
                            locator: locator,
                            onOpen: open,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    ),
  );
}

class _ReadingLinks extends StatefulWidget {
  const _ReadingLinks({required this.reading, required this.controller});
  final LessonReading reading;
  final LearningController controller;

  @override
  State<_ReadingLinks> createState() => _ReadingLinksState();
}

class _ReadingLinksState extends State<_ReadingLinks> {
  late final loading = DocumentLibrary.load().then(
    (library) =>
        (library: library, excerpts: library.resolveReading(widget.reading)),
  );

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: loading,
    builder: (context, snapshot) {
      if (snapshot.hasError) return const Text('Lecture indisponible.');
      final data = snapshot.data;
      if (data == null) return const LinearProgressIndicator();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final excerpt in data.excerpts)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: OutlinedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => DocumentReaderScreen(
                      library: data.library,
                      controller: widget.controller,
                      document: excerpt.document,
                      initialBlockId: excerpt.blocks.first.id,
                    ),
                  ),
                ),
                child: Text(excerpt.document.title),
              ),
            ),
        ],
      );
    },
  );
}

class _PassageLink extends StatefulWidget {
  const _PassageLink({
    super.key,
    required this.resolve,
    required this.locator,
    required this.onOpen,
  });
  final Future<List<FoundationPassage>> Function() resolve;
  final String locator;
  final void Function(FoundationPassage) onOpen;

  @override
  State<_PassageLink> createState() => _PassageLinkState();
}

class _PassageLinkState extends State<_PassageLink> {
  late final loading = widget.resolve();

  @override
  Widget build(BuildContext context) => FutureBuilder<List<FoundationPassage>>(
    future: loading,
    builder: (context, snapshot) {
      if (!snapshot.hasData && !snapshot.hasError) {
        return const LinearProgressIndicator();
      }
      final passages = snapshot.data ?? const <FoundationPassage>[];
      final originals = FoundationReferences.originalsFor(widget.locator).where(
        (original) => !passages.any(
          (passage) =>
              passage.section != null && original.matches(passage.section!.url),
        ),
      );
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (snapshot.hasError)
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: Text('Ce passage ne peut pas être chargé pour le moment.'),
            ),
          if (passages.isEmpty && originals.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: SelectableText(widget.locator),
            ),
          for (final passage in passages)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: OutlinedButton(
                onPressed: () => widget.onOpen(passage),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(passage.title),
                    const SizedBox(height: 8),
                    Text(
                      passage.detail,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          for (final original in originals)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (original.title.isNotEmpty) ...[
                    Text(original.title),
                    const SizedBox(height: 8),
                  ],
                  SelectableText(
                    original.url,
                    key: ValueKey('foundation-original-url-${original.url}'),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    key: ValueKey('foundation-open-original-${original.url}'),
                    onPressed: () =>
                        reportAction(context, () => openOriginal(original.url)),
                    icon: const Icon(Icons.open_in_new),
                    label: const Text('Consulter la source originale en ligne'),
                  ),
                ],
              ),
            ),
        ],
      );
    },
  );
}
