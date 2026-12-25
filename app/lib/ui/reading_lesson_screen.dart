import 'package:flutter/material.dart';
import '../data/catalog.dart';
import '../data/documentary.dart';
import '../data/progress.dart';
import 'lesson_screen.dart';
import 'example_workbench.dart';
import 'theme.dart';

class ReadingLessonScreen extends StatefulWidget {
  const ReadingLessonScreen({
    super.key,
    required this.lesson,
    required this.controller,
  });
  final Lesson lesson;
  final LearningController controller;

  @override
  State<ReadingLessonScreen> createState() => _ReadingLessonScreenState();
}

class _ReadingLessonScreenState extends State<ReadingLessonScreen> {
  late Future<DocumentLibrary> library = _load();
  bool saving = false;

  Future<DocumentLibrary> _load({bool reload = false}) async {
    final data = await DocumentLibrary.load(reload: reload);
    data.resolveReading(widget.lesson.reading!);
    return data;
  }

  Future<void> _continue() async {
    if (saving) return;
    setState(() => saving = true);
    final saved = await reportAction(
      context,
      () => widget.controller.complete(widget.lesson.id),
    );
    if (!mounted) return;
    if (!saved) {
      setState(() => saving = false);
      return;
    }
    final next = widget.controller.nextLessonAfter(widget.lesson.id);
    if (next == null) {
      Navigator.pop(context);
      return;
    }
    final selected = await reportAction(
      context,
      () => widget.controller.selectCourse(
        next.course.id,
        pathId:
            widget.controller.learningPath?.courseIds.contains(
                  next.course.id,
                ) ==
                true
            ? widget.controller.learningPath!.id
            : null,
      ),
    );
    if (selected && mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (_) =>
              LessonScreen(lesson: next.lesson, controller: widget.controller),
        ),
      );
    } else if (mounted) {
      setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.lesson.title, style: const TextStyle(fontSize: 17)),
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
                    'Les explications ne sont pas disponibles. Ta progression est conservée.',
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () =>
                        setState(() => library = _load(reload: true)),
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
        final data = snapshot.data!;
        final excerpts = data.resolveReading(widget.lesson.reading!);
        return LayoutBuilder(
          builder: (context, constraints) => ListView(
            key: const Key('reading-lesson-content'),
            padding: EdgeInsets.symmetric(
              horizontal: constraints.maxWidth > 840
                  ? (constraints.maxWidth - 800) / 2
                  : 20,
              vertical: 24,
            ),
            children: [
              Text(widget.lesson.chapter, style: const TextStyle(color: muted)),
              const SizedBox(height: 12),
              Text(
                widget.lesson.title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 12),
              const Text(
                'Lis les explications, prends le temps de comprendre les exemples, puis poursuis à ton rythme.',
              ),
              const SizedBox(height: 24),
              for (final excerpt in excerpts) ...[
                for (final block in excerpt.blocks)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: block.kind == 'code'
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Panel(
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: SelectableText(
                                    block.text,
                                    key: Key('reading-block-${block.id}'),
                                    style: const TextStyle(
                                      fontFamily: 'monospace',
                                      fontSize: 14,
                                      height: 1.6,
                                    ),
                                  ),
                                ),
                              ),
                              if (block.explanation.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Text(block.explanation),
                              ],
                              const SizedBox(height: 16),
                              OutlinedButton.icon(
                                key: Key('reading-try-code-${block.id}'),
                                onPressed: () => Navigator.push(
                                  context,
                                  MaterialPageRoute<void>(
                                    builder: (_) => ExampleWorkbench(
                                      title: widget.lesson.title,
                                      studyId: 'reading-code:${block.id}',
                                      initialCode: block.text,
                                      courseId: excerpt.document.courseId,
                                      language: exampleLanguage(
                                        excerpt.document.courseId,
                                        block.text,
                                      ),
                                      controller: widget.controller,
                                    ),
                                  ),
                                ),
                                icon: const Icon(Icons.code_rounded),
                                label: const Text('Essayer cet exemple'),
                              ),
                            ],
                          )
                        : SelectableText(
                            block.text,
                            key: Key('reading-block-${block.id}'),
                            style: block.kind == 'heading'
                                ? Theme.of(context).textTheme.titleLarge
                                : Theme.of(context).textTheme.bodyLarge,
                          ),
                  ),
              ],
              const Text(
                'Cette étape enregistre ta lecture, sans XP. Les exercices suivent dans le parcours.',
                style: TextStyle(color: muted),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                key: const Key('continue-reading-lesson'),
                onPressed: saving ? null : _continue,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('J’ai lu, continuer'),
              ),
            ],
          ),
        );
      },
    ),
  );
}
