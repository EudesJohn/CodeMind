import 'package:flutter/material.dart';
import 'dart:typed_data';
import '../data/progress.dart';
import '../data/supplied_documents.dart';
import 'example_workbench.dart';
import 'theme.dart';

class SuppliedDocumentsSection extends StatefulWidget {
  const SuppliedDocumentsSection({
    super.key,
    required this.courseId,
    required this.controller,
  });
  final String courseId;
  final LearningController controller;
  @override
  State<SuppliedDocumentsSection> createState() =>
      _SuppliedDocumentsSectionState();
}

class _SuppliedDocumentsSectionState extends State<SuppliedDocumentsSection> {
  late final loading = SuppliedDocuments.load();
  @override
  Widget build(BuildContext context) => FutureBuilder<SuppliedDocuments>(
    future: loading,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return const Text(
          'Les documents fournis ne sont pas disponibles pour le moment.',
        );
      }
      if (!snapshot.hasData) return const LinearProgressIndicator();
      final documents = snapshot.data!.forCourse(widget.courseId);
      if (documents.isEmpty) return const SizedBox.shrink();
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Les documents de ton cours',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          const Text(
            'Retrouve les chapitres des documents fournis, page par page, sans connexion.',
          ),
          const SizedBox(height: 16),
          for (final document in documents) ...[
            Panel(
              key: Key('supplied-document-${document.id}'),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => SuppliedDocumentOutline(
                    document: document,
                    controller: widget.controller,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.menu_book_outlined),
                  const SizedBox(height: 12),
                  Text(
                    document.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    document.courseIds.contains(widget.courseId)
                        ? '${document.pageCount} pages · lecture hors connexion'
                        : 'Rappels utiles à ce parcours · lecture hors connexion',
                    style: const TextStyle(color: muted),
                  ),
                  if (!document.courseIds.contains(widget.courseId)) ...[
                    const SizedBox(height: 12),
                    for (final reference
                        in snapshot.data!.supportMappings[widget.courseId] ??
                            <String>[])
                      if (snapshot.data!.passage(reference) case final passage?)
                        if (passage.document.id == document.id)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: OutlinedButton(
                              key: Key('support-passage-$reference'),
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => SuppliedDocumentReader(
                                    document: document,
                                    pageNumber: passage.page,
                                    controller: widget.controller,
                                  ),
                                ),
                              ),
                              child: Text(
                                '${passage.title} · page ${passage.page}',
                              ),
                            ),
                          ),
                  ],
                  const SizedBox(height: 12),
                  const Text('Ouvrir le document →'),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ],
      );
    },
  );
}

class SuppliedDocumentOutline extends StatelessWidget {
  const SuppliedDocumentOutline({
    super.key,
    required this.document,
    required this.controller,
  });
  final SuppliedDocument document;
  final LearningController controller;
  void open(BuildContext context, int number) => Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => SuppliedDocumentReader(
        document: document,
        pageNumber: number,
        controller: controller,
      ),
    ),
  );
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(document.title)),
    body: AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final unread =
            Iterable<int>.generate(document.pageCount, (index) => index + 1)
                .where(
                  (page) => !controller.data.documentReads.contains(
                    document.readingKey(page),
                  ),
                )
                .firstOrNull;
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            SectionTitle(
              document.title,
              subtitle:
                  '${document.pageCount} pages. Commence au début, puis retrouve les notions par chapitre.',
            ),
            FilledButton.icon(
              key: const Key('resume-supplied-document'),
              onPressed: () => open(context, unread ?? 1),
              icon: const Icon(Icons.play_arrow),
              label: Text(
                unread == null
                    ? 'Relire le document'
                    : 'Lire depuis la page $unread',
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Chapitre par chapitre',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            for (final chapter in document.chapters)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                leading: const Icon(Icons.bookmark_outline),
                title: Text(chapter.title),
                subtitle: Text('Page ${chapter.page}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => open(context, chapter.page),
              ),
          ],
        );
      },
    ),
  );
}

class SuppliedDocumentReader extends StatefulWidget {
  const SuppliedDocumentReader({
    super.key,
    required this.document,
    required this.pageNumber,
    required this.controller,
  });
  final SuppliedDocument document;
  final int pageNumber;
  final LearningController controller;
  @override
  State<SuppliedDocumentReader> createState() => _SuppliedDocumentReaderState();
}

class _SuppliedDocumentReaderState extends State<SuppliedDocumentReader> {
  late int number = widget.pageNumber;
  late Future<SuppliedPage> loading = widget.document.page(number);
  final scroll = ScrollController();
  bool busy = false;
  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  void go(int target) {
    if (busy || target < 1 || target > widget.document.pageCount) return;
    setState(() {
      number = target;
      loading = widget.document.page(number);
    });
    if (scroll.hasClients) scroll.jumpTo(0);
  }

  Future<void> next() async {
    if (busy) return;
    setState(() => busy = true);
    final saved = await reportAction(
      context,
      () => widget.controller.markDocumentRead(
        widget.document.readingKey(number),
        true,
      ),
    );
    if (!mounted) return;
    setState(() => busy = false);
    if (!saved) return;
    if (number < widget.document.pageCount) {
      go(number + 1);
    } else {
      Navigator.pop(context);
    }
  }

  void experiment() {
    final document = widget.document;
    final selected = widget.controller.data.course;
    final courseId = document.courseIds.contains(selected)
        ? selected
        : document.courseIds.first;
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ExampleWorkbench(
          title: '${document.title} · page $number',
          studyId:
              'supplied-code:${document.snapshot.substring(0, 16)}:$courseId:$number',
          initialCode: document.learningNote(number)?.code ?? '',
          courseId: courseId,
          language: exampleLanguage(courseId, ''),
          controller: widget.controller,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('Page $number sur ${widget.document.pageCount}'),
    ),
    body: FutureBuilder<SuppliedPage>(
      future: loading,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: FilledButton(
              onPressed: () =>
                  setState(() => loading = widget.document.page(number)),
              child: const Text('Réessayer le chargement'),
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 850),
            child: ListView(
              key: const Key('supplied-document-reading'),
              controller: scroll,
              padding: const EdgeInsets.all(24),
              children: [
                Text(
                  widget.document.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 24),
                if (widget.document.learningNote(number) case final note?) ...[
                  Panel(
                    key: const Key('supplied-learning-note'),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          note.title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 12),
                        Text(note.text),
                        if (note.code.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: SelectableText(
                              note.code,
                              key: const Key('supplied-note-code'),
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                height: 1.6,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                if (snapshot.data!.render != null) ...[
                  FutureBuilder<Uint8List>(
                    future: snapshot.data!.image(),
                    builder: (context, image) {
                      if (image.hasError) {
                        return const Text(
                          'Le rendu de la page est indisponible. Son texte reste lisible ci-dessous.',
                        );
                      }
                      if (!image.hasData) {
                        return const SizedBox(
                          height: 240,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      return Container(
                        color: Colors.white,
                        height: (MediaQuery.sizeOf(context).height * .75).clamp(
                          320,
                          800,
                        ),
                        child: InteractiveViewer(
                          key: ValueKey('page-render-$number'),
                          minScale: 1,
                          maxScale: 7,
                          child: Image.memory(
                            image.data!,
                            fit: BoxFit.contain,
                            semanticLabel:
                                'Page $number, texte et illustrations du document',
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Agrandis la page avec deux doigts pour lire les exemples et les illustrations.',
                    style: TextStyle(color: muted),
                  ),
                  const SizedBox(height: 20),
                ],
                if (snapshot.data!.render != null)
                  ExpansionTile(
                    key: const Key('supplied-extracted-text'),
                    title: const Text('Lire et sélectionner le texte'),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: SelectableText(
                          snapshot.data!.text,
                          key: const Key('supplied-page-text'),
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  )
                else
                  SelectableText(
                    snapshot.data!.text.trim().isEmpty
                        ? 'Cette page ne contient pas de texte extractible. Continue à la page suivante pour poursuivre la lecture.'
                        : snapshot.data!.text,
                    key: const Key('supplied-page-text'),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(height: 1.7),
                  ),
                const SizedBox(height: 32),
                Panel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'À toi d’expérimenter',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Quand la page présente du code, reprends un petit exemple dans le laboratoire. Prédis son résultat, essaie-le puis change une seule valeur. Ton brouillon reste lié à cette page.',
                      ),
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        key: const Key('practice-supplied-page'),
                        onPressed: busy ? null : experiment,
                        icon: const Icon(Icons.code_rounded),
                        label: const Text('Expérimenter cette page'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  key: const Key('continue-supplied-page'),
                  onPressed: busy ? null : next,
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(
                    number == widget.document.pageCount
                        ? 'Terminer la lecture'
                        : 'J’ai lu, page suivante',
                  ),
                ),
                const SizedBox(height: 16),
                if (number > 1)
                  OutlinedButton.icon(
                    onPressed: busy ? null : () => go(number - 1),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Page précédente'),
                  ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
