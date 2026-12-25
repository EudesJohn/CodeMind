import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../platform/preview_view.dart';
import '../data/catalog.dart';
import '../data/progress.dart';
import 'theme.dart';
import 'professional_portfolio.dart';
import 'reading_lesson_screen.dart';
import 'code_runner_panel.dart';
import 'lesson_project_button.dart';

class HtmlPreview extends StatelessWidget {
  const HtmlPreview(this.source, {super.key});
  final String source;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      const Padding(
        padding: EdgeInsets.all(12),
        child: Text(
          'Aperçu local · JavaScript et chargements réseau désactivés',
          style: TextStyle(color: muted, fontSize: 12),
        ),
      ),
      Expanded(child: LocalHtmlView(source)),
    ],
  );
}

class LessonScreen extends StatefulWidget {
  const LessonScreen({
    super.key,
    required this.lesson,
    required this.controller,
  });
  final Lesson lesson;
  final LearningController controller;
  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen>
    with WidgetsBindingObserver {
  late final TextEditingController editor;
  late final TextEditingController exerciseInput;
  late final TextEditingController practiceNotes;
  TabController? lessonTabs;
  final quizScroll = ScrollController();
  int questionIndex = 0;
  int? selected;
  bool checked = false, quizPassed = false, busy = false, finished = false;
  bool exercisePassed = false;
  bool practiceRecorded = false;
  bool? exerciseCorrect;
  List<bool>? results;
  String? lastSaved;
  String? lastExerciseSaved;
  Timer? draftTimer;
  bool autosaving = false, autosaveFailed = false;
  Lesson get lesson => widget.lesson;
  late final Course? workspaceCourse = courses
      .where((course) => course.lessons.any((item) => item.id == lesson.id))
      .firstOrNull;
  String get initialCode =>
      lesson.starter.isNotEmpty ? lesson.starter : lesson.example;
  String get workspaceLanguage {
    if (lesson.challenge != null) return lesson.challenge!.language;
    if (lesson.hasHtmlPreview) return 'HTML';
    if (lesson.codeLanguage.isNotEmpty) return lesson.codeLanguage;
    if (lesson.id.contains('-zero-')) return 'Texte';
    return const {
          'terminal': 'Bash',
          'sqlite': 'SQLite',
        }[workspaceCourse?.id] ??
        workspaceCourse?.name ??
        'Texte';
  }

  bool get hasLivePreview =>
      lesson.hasHtmlPreview ||
      workspaceLanguage == 'HTML' ||
      workspaceLanguage == 'CSS';
  String previewSource(String code) => workspaceLanguage == 'CSS'
      ? '<!doctype html><html lang="fr"><head><meta charset="utf-8">'
            '<style>$code</style></head><body>'
            '${lesson.browserExercise?.fixture.isNotEmpty == true ? lesson.browserExercise!.fixture : '<main class="carte"><h1>Mon atelier</h1><p>Voici le texte à mettre en forme.</p><button>Bouton</button><ul><li>Premier élément</li><li>Deuxième élément</li></ul></main>'}'
            '</body></html>'
      : code;
  QuizQuestion get activeQuestion => lesson.questions[questionIndex];
  bool get answerPassed => checked && selected == activeQuestion.correct;
  bool get readyForCompletion =>
      quizPassed &&
      (!lesson.hasCode ||
          (results != null &&
              results!.isNotEmpty &&
              !results!.contains(false))) &&
      (lesson.exercise == null || exercisePassed) &&
      (!lesson.requiresPractice || practiceRecorded);

  @override
  void initState() {
    super.initState();
    lastSaved = widget.controller.data.drafts[lesson.id];
    editor = TextEditingController(text: lastSaved ?? initialCode);
    lastExerciseSaved = widget.controller.data.drafts['${lesson.id}:exercise'];
    exerciseInput = TextEditingController(text: lastExerciseSaved ?? '');
    practiceNotes = TextEditingController(
      text: widget.controller.data.drafts['${lesson.id}:practice'] ?? '',
    );
    editor.addListener(scheduleDraft);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    draftTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    editor.removeListener(scheduleDraft);
    editor.dispose();
    exerciseInput.dispose();
    practiceNotes.dispose();
    quizScroll.dispose();
    super.dispose();
  }

  void scheduleDraft() {
    if (!lesson.hasWorkspace || editor.text == (lastSaved ?? initialCode)) {
      draftTimer?.cancel();
      return;
    }
    draftTimer?.cancel();
    draftTimer = Timer(
      const Duration(milliseconds: 650),
      saveDraftAutomatically,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      draftTimer?.cancel();
      unawaited(saveDraftAutomatically());
    }
  }

  Future<void> saveDraftAutomatically() async {
    if (!mounted || busy || autosaving || !lesson.hasWorkspace) return;
    final source = editor.text;
    if (source == (lastSaved ?? initialCode)) return;
    setState(() => autosaving = true);
    var saved = false;
    try {
      await widget.controller.draft(lesson.id, source);
      saved = true;
      if (!mounted) return;
      lastSaved = source;
      autosaveFailed = false;
    } catch (_) {
      if (mounted) autosaveFailed = true;
    } finally {
      if (mounted) {
        setState(() => autosaving = false);
        // A slow write must never mark later typing as already saved.
        if (saved && editor.text != source) scheduleDraft();
      }
    }
  }

  Future<void> checkQuiz() async {
    if (selected == null || busy) return;
    final correct = selected == activeQuestion.correct;
    setState(() => busy = true);
    final saved =
        correct ||
        await reportAction(context, () => widget.controller.wrong(lesson.id));
    if (!mounted) return;
    setState(() {
      busy = false;
      checked = saved;
      quizPassed = correct && questionIndex == lesson.questions.length - 1;
    });
    if (saved && correct && readyForCompletion) await finish();
  }

  Future<void> checkExercise() async {
    if (busy || finished) return;
    FocusScope.of(context).unfocus();
    final correct = lesson.exercise!.check(exerciseInput.text);
    setState(() => busy = true);
    final saved = await reportAction(context, () async {
      await widget.controller.draft(
        '${lesson.id}:exercise',
        exerciseInput.text,
      );
      if (!correct) await widget.controller.wrong(lesson.id);
    });
    if (!mounted) return;
    setState(() {
      busy = false;
      if (saved) {
        lastExerciseSaved = exerciseInput.text;
        exerciseCorrect = correct;
        exercisePassed = correct;
      }
    });
    if (saved && readyForCompletion) await finish();
  }

  Future<void> checkCode() async {
    if (busy) return;
    draftTimer?.cancel();
    FocusScope.of(context).unfocus();
    final source = editor.text;
    setState(() => busy = true);
    final output = lesson.check(source);
    final saved = await reportAction(context, () async {
      await widget.controller.draft(lesson.id, source);
      if (output.contains(false)) await widget.controller.wrong(lesson.id);
    });
    if (!mounted) return;
    setState(() {
      busy = false;
      if (saved) {
        results = output;
        lastSaved = source;
        autosaveFailed = false;
      }
    });
    if (saved && !finished && readyForCompletion) await finish();
  }

  Future<void> saveWorkspace() async {
    if (busy) return;
    draftTimer?.cancel();
    FocusScope.of(context).unfocus();
    final source = editor.text;
    setState(() => busy = true);
    final saved = await reportAction(
      context,
      () => widget.controller.draft(lesson.id, source),
    );
    if (!mounted) return;
    setState(() {
      busy = false;
      if (saved) {
        lastSaved = source;
        autosaveFailed = false;
      }
    });
    if (saved) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Ton code est enregistré.')));
    }
  }

  void indentCode() {
    if (busy) return;
    final selection = editor.selection;
    final start = selection.isValid ? selection.start : editor.text.length;
    final end = selection.isValid ? selection.end : start;
    final spaces = workspaceLanguage == 'Python' ? '    ' : '  ';
    editor.value = TextEditingValue(
      text: editor.text.replaceRange(
        start,
        end,
        '$spaces${editor.text.substring(start, end)}',
      ),
      selection: TextSelection.collapsed(offset: start + spaces.length),
    );
    setState(() => results = null);
  }

  Future<void> copyWorkspace() async {
    try {
      await Clipboard.setData(ClipboardData(text: editor.text));
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Code copié.')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Copie indisponible. Tu peux sélectionner ton code dans l’éditeur.',
          ),
        ),
      );
    }
  }

  Future<void> finish() async {
    draftTimer?.cancel();
    setState(() => busy = true);
    final saved = await reportAction(context, () async {
      if (lesson.hasWorkspace && editor.text != (lastSaved ?? initialCode)) {
        await widget.controller.draft(lesson.id, editor.text);
        lastSaved = editor.text;
      }
      await widget.controller.complete(lesson.id);
    });
    if (!mounted) return;
    setState(() {
      busy = false;
      finished = saved;
    });
    if (saved) {
      final next = widget.controller.nextLessonAfter(lesson.id);
      final owner = courses
          .where((course) => course.learningLessons.last.id == lesson.id)
          .firstOrNull;
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          actionsOverflowButtonSpacing: 12,
          icon: const Icon(Icons.verified_rounded, color: green, size: 56),
          title: Text(
            lesson.requiresPractice
                ? 'Activité enregistrée'
                : lesson.challenge == null
                ? 'Leçon validée !'
                : 'Atelier terminé',
          ),
          content: Text(
            lesson.requiresPractice
                ? 'Tes réponses et ton carnet sont enregistrés sur ce téléphone. '
                      'Cette étape suit le travail déclaré ; sa qualité reste à vérifier '
                      'avec les essais et la revue demandés dans la consigne.'
                : lesson.challenge == null
                ? 'Ta progression est enregistrée sur ce téléphone. Tu peux refaire cette leçon sans limite.'
                : 'Tes réponses et les critères guidés sont enregistrés. Poursuis avec la pratique autonome et exécute tes cas de test dans ton environnement de travail.',
          ),
          actions: [
            if (owner != null)
              TextButton(
                key: const Key('lesson-to-portfolio'),
                onPressed: () async {
                  Navigator.pop(dialogContext);
                  if (!await savePractice() || !mounted) return;
                  if (!context.mounted) return;
                  await Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => ProfessionalPortfolioScreen(
                        course: owner,
                        controller: widget.controller,
                      ),
                    ),
                  );
                },
                child: const Text('PROJETS ET SOUTENANCE'),
              ),
            if (next != null)
              FilledButton(
                key: const Key('next-lesson'),
                onPressed: () async {
                  final navigator = Navigator.of(context);
                  Navigator.pop(dialogContext);
                  if (!await savePractice()) return;
                  if (!mounted) return;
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
                    navigator.pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (_) => LessonScreen(
                          lesson: next.lesson,
                          controller: widget.controller,
                        ),
                      ),
                    );
                  }
                },
                child: Text(
                  lesson.supplementaryPractice
                      ? 'REPRENDRE LES LEÇONS GUIDÉES'
                      : 'LEÇON SUIVANTE',
                ),
              ),
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);
                await leave();
              },
              child: const Text('RETOUR AU PARCOURS'),
            ),
            if (lesson.independentPractice.isNotEmpty)
              TextButton(
                key: const Key('continue-practice'),
                onPressed: () {
                  Navigator.pop(dialogContext);
                  final tabs = lessonTabs!;
                  tabs.animateTo(tabs.length - 1);
                },
                child: const Text('FAIRE LA PRATIQUE AUTONOME'),
              ),
          ],
        ),
      );
    }
  }

  Future<bool> savePractice() async {
    if (lesson.independentPractice.isEmpty ||
        practiceNotes.text ==
            (widget.controller.data.drafts['${lesson.id}:practice'] ?? '')) {
      return true;
    }
    return reportAction(
      context,
      () =>
          widget.controller.draft('${lesson.id}:practice', practiceNotes.text),
    );
  }

  Future<void> leave() async {
    if (busy) return;
    draftTimer?.cancel();
    FocusScope.of(context).unfocus();
    setState(() => busy = true);
    var closed = false;
    try {
      final changed =
          lesson.hasWorkspace && editor.text != (lastSaved ?? initialCode);
      if (changed &&
          !await reportAction(
            context,
            () => widget.controller.draft(lesson.id, editor.text),
          )) {
        return;
      }
      if (!mounted) return;
      if (!await savePractice()) return;
      if (!mounted) return;
      final exerciseChanged =
          lesson.exercise != null &&
          exerciseInput.text != (lastExerciseSaved ?? '');
      if (exerciseChanged &&
          !await reportAction(
            context,
            () => widget.controller.draft(
              '${lesson.id}:exercise',
              exerciseInput.text,
            ),
          )) {
        return;
      }
      if (mounted) {
        closed = true;
        Navigator.pop(context);
      }
    } finally {
      if (mounted && !closed) setState(() => busy = false);
    }
  }

  Future<void> recordPractice() async {
    if (busy) return;
    FocusScope.of(context).unfocus();
    final notes = practiceNotes.text;
    setState(() => busy = true);
    final saved = await reportAction(
      context,
      () => widget.controller.draft('${lesson.id}:practice', notes),
    );
    if (!mounted) return;
    setState(() {
      busy = false;
      practiceRecorded = saved && notes.trim().isNotEmpty;
    });
    if (!saved) return;
    if (lesson.requiresPractice && !finished && readyForCompletion) {
      await finish();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Carnet de pratique enregistré.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) => lesson.reading != null
      ? Column(
          children: [
            Expanded(
              child: ReadingLessonScreen(
                lesson: lesson,
                controller: widget.controller,
              ),
            ),
            LessonProjectButton(lessonId: lesson.id, asBottomBar: true),
          ],
        )
      : DefaultTabController(
          length:
              (lesson.hasWorkspace ? 4 : 2) +
              (lesson.exercise != null ? 1 : 0) +
              (lesson.independentPractice.isNotEmpty ? 1 : 0),
          child: Builder(
            builder: (context) {
              lessonTabs = DefaultTabController.of(context);
              return PopScope(
                canPop: false,
                onPopInvokedWithResult: (didPop, result) {
                  if (!didPop) leave();
                },
                child: Scaffold(
                  appBar: AppBar(
                    leading: IconButton(
                      onPressed: busy ? null : leave,
                      tooltip: 'Fermer et sauvegarder le brouillon',
                      icon: const Icon(Icons.close),
                    ),
                    title: Text(
                      lesson.title,
                      style: const TextStyle(fontSize: 17),
                    ),
                    bottom: TabBar(
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      tabs: [
                        Tab(text: lesson.sections.isEmpty ? 'Défi' : 'Cours'),
                        const Tab(text: 'Quiz'),
                        if (lesson.hasWorkspace) ...[
                          const Tab(text: 'Code'),
                          Tab(text: hasLivePreview ? 'Vue web' : 'Exemples'),
                        ],
                        if (lesson.exercise != null)
                          const Tab(text: 'Exercice'),
                        if (lesson.independentPractice.isNotEmpty)
                          const Tab(text: 'Pratique'),
                      ],
                    ),
                  ),
                  body: Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1040),
                      child: TabBarView(
                        children: [
                          ListView(
                            key: const Key('lesson-course-content'),
                            padding: const EdgeInsets.all(20),
                            children: [
                              Text(
                                lesson.title,
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium,
                              ),
                              const SizedBox(height: 20),
                              if (lesson.chapter.isNotEmpty) ...[
                                Text(
                                  '${lesson.chapter} · environ ${lesson.estimatedMinutes} min',
                                  style: const TextStyle(color: muted),
                                ),
                                const SizedBox(height: 16),
                              ],
                              if (lesson.supplementaryPractice) ...[
                                const Text(
                                  'Pratique complémentaire · activité facultative',
                                  key: Key('lesson-supplementary'),
                                  style: TextStyle(color: muted),
                                ),
                                const SizedBox(height: 16),
                              ],
                              if (lesson.objectives.isNotEmpty) ...[
                                Text(
                                  'Ce que tu sauras faire',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.titleMedium,
                                ),
                                const SizedBox(height: 8),
                                for (final objective in lesson.objectives)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Text('• $objective'),
                                  ),
                                const SizedBox(height: 16),
                              ],
                              Text(
                                lesson.body,
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              LessonProjectButton(lessonId: lesson.id),
                              if (lesson.example.isNotEmpty) ...[
                                const SizedBox(height: 20),
                                const Text(
                                  'Exemple à comprendre',
                                  style: TextStyle(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 10),
                                Panel(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: SelectableText(
                                      lesson.example,
                                      style: const TextStyle(
                                        fontFamily: 'monospace',
                                        fontSize: 15,
                                        height: 1.6,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                              for (final section in lesson.sections) ...[
                                const SizedBox(height: 24),
                                Text(
                                  section.title,
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  section.text,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                if (section.code.isNotEmpty) ...[
                                  const SizedBox(height: 12),
                                  Panel(
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: SelectableText(
                                        section.code,
                                        style: const TextStyle(
                                          fontFamily: 'monospace',
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                              const SizedBox(height: 24),
                              if (lesson.hasCode) ...[
                                const Divider(),
                                const SizedBox(height: 16),
                                Text(
                                  'À toi de coder',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  lesson.task,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  lesson.hasHtmlPreview
                                      ? 'Valide le quiz, puis écris et vérifie ton code. Le correcteur analyse le document HTML ; il ne lance pas de programme.'
                                      : 'Essaie ton programme dans Code, puis vérifie les critères de l’exercice. Le quiz t’aide à expliquer ce que tu as observé.',
                                ),
                              ] else if (lesson.exercise == null)
                                const Text(
                                  'Lis l’exemple, prédis ce qui va se passer, puis change une seule chose. Le quiz t’aide à vérifier ce que tu as compris.',
                                  style: TextStyle(color: muted),
                                ),
                              const SizedBox(height: 24),
                              if (lesson.hasWorkspace) ...[
                                Builder(
                                  builder: (context) => FilledButton.icon(
                                    key: const Key('course-to-code'),
                                    onPressed: () => DefaultTabController.of(
                                      context,
                                    ).animateTo(2),
                                    icon: const Icon(Icons.code_rounded),
                                    label: const Text('ESSAYER DANS CODE'),
                                  ),
                                ),
                                const SizedBox(height: 16),
                              ],
                              Builder(
                                builder: (context) => OutlinedButton(
                                  onPressed: () => DefaultTabController.of(
                                    context,
                                  ).animateTo(1),
                                  child: const Text('PASSER AU QUIZ'),
                                ),
                              ),
                            ],
                          ),
                          ListView(
                            key: const Key('quiz-workspace'),
                            controller: quizScroll,
                            padding: const EdgeInsets.all(20),
                            children: [
                              if (lesson.questions.length > 1) ...[
                                Text(
                                  'Question ${questionIndex + 1} sur ${lesson.questions.length}',
                                  key: const Key('quiz-progress'),
                                  style: const TextStyle(color: muted),
                                ),
                                const SizedBox(height: 8),
                                LinearProgressIndicator(
                                  value:
                                      (questionIndex + (answerPassed ? 1 : 0)) /
                                      lesson.questions.length,
                                ),
                                const SizedBox(height: 20),
                              ],
                              Text(
                                activeQuestion.prompt,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const SizedBox(height: 24),
                              for (
                                var i = 0;
                                i < activeQuestion.answers.length;
                                i++
                              )
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      alignment: Alignment.centerLeft,
                                      padding: const EdgeInsets.all(18),
                                      backgroundColor: selected == i
                                          ? Theme.of(context)
                                                .colorScheme
                                                .primary
                                                .withValues(alpha: .18)
                                          : null,
                                      side: BorderSide(
                                        color: selected == i
                                            ? Theme.of(
                                                context,
                                              ).colorScheme.primary
                                            : outline,
                                        width: 2,
                                      ),
                                    ),
                                    onPressed: busy || answerPassed || finished
                                        ? null
                                        : () => setState(() {
                                            selected = i;
                                            checked = false;
                                          }),
                                    child: Text(
                                      activeQuestion.answers[i],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              if (checked) ...[
                                const SizedBox(height: 12),
                                Panel(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        answerPassed
                                            ? 'Bonne réponse !'
                                            : 'Essaie encore',
                                        style: TextStyle(
                                          color: answerPassed
                                              ? green
                                              : Colors.orange,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(activeQuestion.explanation),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 20),
                              ],
                              if (answerPassed && !quizPassed)
                                FilledButton(
                                  key: const Key('next-question'),
                                  onPressed: busy
                                      ? null
                                      : () => setState(() {
                                          questionIndex++;
                                          selected = null;
                                          checked = false;
                                          quizScroll.jumpTo(0);
                                        }),
                                  child: const Text('QUESTION SUIVANTE'),
                                )
                              else if (quizPassed && lesson.requiresPractice)
                                FilledButton(
                                  key: const Key('quiz-to-practice'),
                                  onPressed: busy
                                      ? null
                                      : () => lessonTabs!.animateTo(
                                          lessonTabs!.length - 1,
                                        ),
                                  child: const Text('PASSER À LA PRATIQUE'),
                                )
                              else if (quizPassed && lesson.hasCode)
                                Builder(
                                  builder: (context) => FilledButton(
                                    onPressed: () => DefaultTabController.of(
                                      context,
                                    ).animateTo(2),
                                    child: const Text('ÉCRIRE MON CODE'),
                                  ),
                                )
                              else if (quizPassed && lesson.exercise != null)
                                Builder(
                                  builder: (context) => FilledButton(
                                    onPressed: () => DefaultTabController.of(
                                      context,
                                    ).animateTo(lesson.hasWorkspace ? 4 : 2),
                                    child: const Text('PASSER À L’EXERCICE'),
                                  ),
                                )
                              else
                                FilledButton(
                                  onPressed:
                                      selected == null || busy || finished
                                      ? null
                                      : checkQuiz,
                                  child: Text(
                                    busy ? 'ENREGISTREMENT…' : 'VÉRIFIER',
                                  ),
                                ),
                            ],
                          ),
                          if (lesson.hasWorkspace) ...[
                            LayoutBuilder(
                              builder: (context, constraints) => ListView(
                                key: const Key('code-workspace'),
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      16,
                                      12,
                                      8,
                                      8,
                                    ),
                                    child: Wrap(
                                      alignment: WrapAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      spacing: 12,
                                      runSpacing: 12,
                                      children: [
                                        Text(
                                          workspaceLanguage,
                                          style: const TextStyle(color: muted),
                                        ),
                                        TextButton.icon(
                                          key: const Key('indent-workspace'),
                                          onPressed: busy ? null : indentCode,
                                          icon: const Icon(
                                            Icons.format_indent_increase,
                                          ),
                                          label: const Text('Indenter'),
                                        ),
                                        TextButton(
                                          onPressed: busy
                                              ? null
                                              : () async {
                                                  final confirmed = await showDialog<bool>(
                                                    context: context,
                                                    builder: (context) => AlertDialog(
                                                      actionsOverflowButtonSpacing:
                                                          12,
                                                      title: const Text(
                                                        'Réinitialiser le code ?',
                                                      ),
                                                      content: const Text(
                                                        'Le code saisi pour cette leçon sera remplacé par le modèle de départ.',
                                                      ),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                context,
                                                                false,
                                                              ),
                                                          child: const Text(
                                                            'ANNULER',
                                                          ),
                                                        ),
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                context,
                                                                true,
                                                              ),
                                                          child: const Text(
                                                            'RÉINITIALISER',
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                  if (confirmed == true &&
                                                      mounted) {
                                                    setState(() {
                                                      editor.text = initialCode;
                                                      results = null;
                                                    });
                                                  }
                                                },
                                          child: const Text('Réinitialiser'),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: (constraints.maxHeight - 260).clamp(
                                      180.0,
                                      600.0,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                      ),
                                      child: TextField(
                                        key: const Key('code-editor'),
                                        controller: editor,
                                        expands: true,
                                        maxLines: null,
                                        minLines: null,
                                        keyboardType: TextInputType.multiline,
                                        autocorrect: false,
                                        enableSuggestions: false,
                                        smartDashesType:
                                            SmartDashesType.disabled,
                                        smartQuotesType:
                                            SmartQuotesType.disabled,
                                        readOnly: busy,
                                        textAlignVertical:
                                            TextAlignVertical.top,
                                        style: const TextStyle(
                                          fontFamily: 'monospace',
                                          fontSize: 15,
                                          height: 1.6,
                                        ),
                                        onChanged: (_) =>
                                            setState(() => results = null),
                                        decoration: InputDecoration(
                                          labelText:
                                              'Ton code $workspaceLanguage',
                                          alignLabelWithHint: true,
                                          hintText: lesson.hasHtmlPreview
                                              ? 'Écris ton HTML ici…'
                                              : 'Écris ton code $workspaceLanguage ici…',
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      16,
                                      16,
                                      16,
                                      0,
                                    ),
                                    child: Wrap(
                                      spacing: 12,
                                      runSpacing: 12,
                                      children: [
                                        OutlinedButton.icon(
                                          key: const Key('save-workspace'),
                                          onPressed: busy
                                              ? null
                                              : saveWorkspace,
                                          icon: const Icon(Icons.save_outlined),
                                          label: const Text('Enregistrer'),
                                        ),
                                        OutlinedButton.icon(
                                          key: const Key('copy-workspace'),
                                          onPressed: busy
                                              ? null
                                              : copyWorkspace,
                                          icon: const Icon(Icons.copy_outlined),
                                          label: const Text('Copier'),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      16,
                                      12,
                                      16,
                                      0,
                                    ),
                                    child: Text(
                                      autosaveFailed
                                          ? 'Brouillon non enregistré. Utilise Enregistrer pour réessayer.'
                                          : autosaving
                                          ? 'Enregistrement du brouillon…'
                                          : editor.text ==
                                                (lastSaved ?? initialCode)
                                          ? 'Ton brouillon est conservé automatiquement après la saisie.'
                                          : 'Modifications en attente d’enregistrement…',
                                      key: const Key('workspace-save-status'),
                                      style: TextStyle(
                                        color: autosaveFailed
                                            ? Colors.orange
                                            : muted,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                  if (!hasLivePreview)
                                    Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: CodeRunnerPanel(
                                        controller: editor,
                                        language: workspaceLanguage,
                                        courseId: workspaceCourse?.id ?? '',
                                        enabled: !busy,
                                        showCopyAction: false,
                                      ),
                                    ),
                                  if (results != null)
                                    Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Panel(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Text(
                                              'Les objectifs du défi',
                                              style: Theme.of(
                                                context,
                                              ).textTheme.titleMedium,
                                            ),
                                            const SizedBox(height: 16),
                                            for (
                                              var i = 0;
                                              i < results!.length;
                                              i++
                                            )
                                              ListTile(
                                                dense: true,
                                                leading: Icon(
                                                  results![i]
                                                      ? Icons.check_circle
                                                      : Icons.cancel_outlined,
                                                  color: results![i]
                                                      ? green
                                                      : Colors.orange,
                                                ),
                                                title: Text(
                                                  lesson.checkLabels[i],
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  if (lesson.hasCode)
                                    Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Wrap(
                                        spacing: 12,
                                        runSpacing: 12,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          if (lesson.challenge != null)
                                            IconButton(
                                              tooltip: 'Voir un indice',
                                              icon: const Icon(
                                                Icons.help_outline,
                                              ),
                                              onPressed: () => showDialog<void>(
                                                context: context,
                                                builder: (context) =>
                                                    AlertDialog(
                                                      title: const Text(
                                                        'Un indice pour avancer',
                                                      ),
                                                      content: Text(
                                                        lesson.challenge!.hint,
                                                      ),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                context,
                                                              ),
                                                          child: const Text(
                                                            'FERMER',
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                              ),
                                            ),
                                          IconButton(
                                            tooltip: 'Voir une solution',
                                            icon: const Icon(
                                              Icons.lightbulb_outline,
                                            ),
                                            onPressed: () => showDialog<void>(
                                              context: context,
                                              builder: (context) => AlertDialog(
                                                scrollable: true,
                                                title: const Text(
                                                  'Une solution possible',
                                                ),
                                                content: SelectableText(
                                                  lesson.solution,
                                                  style: const TextStyle(
                                                    fontFamily: 'monospace',
                                                  ),
                                                ),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () =>
                                                        Navigator.pop(context),
                                                    child: const Text('FERMER'),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: double.infinity,
                                            child: FilledButton.icon(
                                              key: const Key('check-code'),
                                              style: FilledButton.styleFrom(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                    ),
                                              ),
                                              onPressed: busy
                                                  ? null
                                                  : checkCode,
                                              icon: const Icon(
                                                Icons.fact_check_outlined,
                                              ),
                                              label: Text(
                                                busy
                                                    ? 'VÉRIFICATION…'
                                                    : lesson.challenge == null
                                                    ? 'VÉRIFIER LE CODE'
                                                    : 'VÉRIFIER',
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  if (!quizPassed &&
                                      results != null &&
                                      !results!.contains(false))
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(
                                        16,
                                        0,
                                        16,
                                        16,
                                      ),
                                      child: Text(
                                        lesson.hasHtmlPreview
                                            ? 'Éléments HTML demandés trouvés. Valide aussi le quiz pour terminer.'
                                            : 'Critères guidés validés. Valide aussi le quiz pour terminer.',
                                        style: const TextStyle(color: muted),
                                      ),
                                    ),
                                  if (quizPassed &&
                                      lesson.requiresPractice &&
                                      !practiceRecorded &&
                                      results != null &&
                                      !results!.contains(false))
                                    Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: FilledButton(
                                        key: const Key('code-to-practice'),
                                        onPressed: () => lessonTabs!.animateTo(
                                          lessonTabs!.length - 1,
                                        ),
                                        child: const Text(
                                          'CONSIGNER MES ESSAIS',
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            if (hasLivePreview)
                              ValueListenableBuilder<TextEditingValue>(
                                valueListenable: editor,
                                builder: (context, value, _) =>
                                    HtmlPreview(previewSource(value.text)),
                              )
                            else
                              buildCodeExamples(context),
                          ],
                          if (lesson.exercise != null)
                            Builder(builder: buildExercise),
                          if (lesson.independentPractice.isNotEmpty)
                            buildIndependentPractice(context),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );

  Widget buildIndependentPractice(BuildContext context) => ListView(
    key: const Key('practice-workspace'),
    padding: const EdgeInsets.all(20),
    children: [
      Text(
        'Construire sans modèle',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 16),
      Text(
        lesson.independentPractice,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      const SizedBox(height: 20),
      const Text(
        'Ton carnet de pratique',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 8),
      const Text(
        'Garde ici ton code, tes essais, les résultats obtenus et les points à revoir. '
        'Ce travail ouvert est à vérifier avec les critères de la consigne ; il ne reçoit pas de validation automatique.',
      ),
      const SizedBox(height: 12),
      TextField(
        key: const Key('practice-notes'),
        controller: practiceNotes,
        readOnly: busy,
        minLines: 10,
        maxLines: null,
        autocorrect: false,
        enableSuggestions: false,
        onChanged: (_) => setState(() => practiceRecorded = false),
        decoration: const InputDecoration(
          labelText: 'Code et notes de pratique',
        ),
        style: const TextStyle(fontFamily: 'monospace', fontSize: 15),
      ),
      const SizedBox(height: 16),
      FilledButton.icon(
        key: const Key('save-practice'),
        onPressed: busy ? null : recordPractice,
        icon: const Icon(Icons.save_outlined),
        label: Text(
          lesson.requiresPractice && quizPassed && !finished
              ? 'ENREGISTRER ET TERMINER L’ACTIVITÉ'
              : 'ENREGISTRER MON TRAVAIL',
        ),
      ),
      if (lesson.requiresPractice) ...[
        const SizedBox(height: 12),
        Text(
          practiceNotes.text.trim().isEmpty
              ? 'Consigne tes essais et leurs résultats avant de terminer cette activité.'
              : !quizPassed
              ? 'Valide aussi le quiz pour terminer cette activité.'
              : 'L’enregistrement suit ton travail déclaré ; il ne corrige pas automatiquement ta production.',
          style: const TextStyle(color: muted),
        ),
      ],
      const SizedBox(height: 24),
      const Text(
        'Avant de passer à la suite : explique la solution sans lire le cours, '
        'essaie une entrée ordinaire et deux cas limites, puis reconstruis une variante le lendemain.',
      ),
    ],
  );

  Widget buildCodeExamples(BuildContext context) => ListView(
    key: const Key('code-examples'),
    padding: const EdgeInsets.all(20),
    children: [
      Text(
        'Comprendre la correction',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      const SizedBox(height: 12),
      Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pourquoi cette pratique compte',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(lesson.challenge?.review ?? lesson.explanation),
          ],
        ),
      ),
      const SizedBox(height: 16),
      const Text(
        'Exemples à vérifier toi-même',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 8),
      const Text(
        'Prédis le résultat, puis compare-le à ton essai dans Code ou dans l’environnement présenté par le cours. Pour TypeScript, distingue la vérification des types de l’exécution du programme.',
        style: TextStyle(color: muted),
      ),
      if (lesson.challenge?.examples.isNotEmpty == true &&
          const [
            'Python',
            'JavaScript',
            'TypeScript',
          ].contains(workspaceLanguage)) ...[
        const SizedBox(height: 12),
        Text(
          workspaceLanguage == 'Python'
              ? 'Définir une fonction ne l’appelle pas. Dans Code, ajoute print(appel) après ta fonction, en remplaçant appel par un cas ci-dessous, puis choisis Exécuter pour voir son résultat.'
              : 'Définir une fonction ne l’appelle pas. Dans Code, ajoute console.log(appel) après ta fonction, en remplaçant appel par un cas ci-dessous, puis choisis Exécuter pour voir son résultat.',
        ),
      ],
      const SizedBox(height: 12),
      for (final example in lesson.challenge?.examples ?? <CodeExample>[])
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Appel', style: TextStyle(color: muted)),
                const SizedBox(height: 8),
                SelectableText(
                  example.input,
                  style: const TextStyle(fontFamily: 'monospace'),
                ),
                const SizedBox(height: 16),
                const Text('Résultat attendu', style: TextStyle(color: muted)),
                const SizedBox(height: 8),
                SelectableText(
                  example.expected,
                  style: const TextStyle(fontFamily: 'monospace', color: green),
                ),
              ],
            ),
          ),
        ),
      if (lesson.typeChecks.isNotEmpty) ...[
        const SizedBox(height: 20),
        Text(
          'Vérifier aussi les types',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        const Text(
          'Dans un fichier de test TypeScript, ajoute ces lignes après la solution '
          'et lance le compilateur en mode strict. @ts-expect-error exige une erreur sur la ligne suivante : '
          'une interdiction qui disparaît doit faire échouer le test. Ces lignes ne font pas partie du programme à exécuter.',
        ),
        const SizedBox(height: 12),
        Panel(
          child: SelectableText(
            lesson.typeChecks,
            style: const TextStyle(fontFamily: 'monospace', fontSize: 15),
          ),
        ),
      ],
      if (lesson.challenge == null) ...[
        Panel(
          child: SelectableText(
            lesson.example,
            style: const TextStyle(fontFamily: 'monospace', height: 1.6),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          lesson.task.isEmpty
              ? 'Modifie une valeur et explique ce qui change.'
              : lesson.task,
        ),
      ] else if (lesson.challenge!.examples.isEmpty)
        const Panel(
          child: Text(
            'Prépare un cas courant et un cas limite. Compare le résultat attendu à celui de ton programme, puis explique la différence.',
          ),
        ),
    ],
  );

  Widget buildExercise(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text(
        'À toi de compléter',
        style: Theme.of(context).textTheme.headlineSmall,
      ),
      const SizedBox(height: 16),
      Text(
        lesson.exercise!.prompt,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      const SizedBox(height: 16),
      Panel(
        child: SelectableText(
          lesson.exercise!.template,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 16,
            height: 1.6,
          ),
        ),
      ),
      const SizedBox(height: 18),
      TextField(
        key: const Key('exercise-answer'),
        controller: exerciseInput,
        autocorrect: false,
        enableSuggestions: false,
        textCapitalization: TextCapitalization.none,
        readOnly: busy || exercisePassed || finished,
        decoration: const InputDecoration(
          labelText: 'Ta réponse pour ____',
          hintText: 'Saisis uniquement le remplacement',
        ),
        onChanged: (_) => setState(() => exerciseCorrect = null),
        onSubmitted: (_) => checkExercise(),
      ),
      const SizedBox(height: 16),
      if (exerciseCorrect != null) ...[
        Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exerciseCorrect! ? 'Exercice réussi !' : 'À corriger',
                style: TextStyle(
                  color: exerciseCorrect! ? green : Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                exerciseCorrect! ? lesson.explanation : lesson.exercise!.hint,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
      FilledButton(
        key: const Key('check-exercise'),
        onPressed: busy || exercisePassed || finished ? null : checkExercise,
        child: Text(busy ? 'ENREGISTREMENT…' : 'VÉRIFIER L’EXERCICE'),
      ),
      if (exercisePassed && !quizPassed) ...[
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: () => DefaultTabController.of(context).animateTo(1),
          child: const Text('VALIDER AUSSI LE QUIZ'),
        ),
      ],
      const SizedBox(height: 12),
      TextButton(
        onPressed: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Correction de l’exercice'),
            content: SelectableText(
              '${lesson.exercise!.accepted.first}\n\n${lesson.exercise!.hint}',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('FERMER'),
              ),
            ],
          ),
        ),
        child: const Text('VOIR LA CORRECTION'),
      ),
      const SizedBox(height: 12),
      const Text(
        'Valide le quiz et cet exercice pour terminer la leçon. Le correcteur vérifie la réponse indiquée ; il ne compile pas un programme et ne pilote aucun équipement.',
        style: TextStyle(color: muted, fontSize: 13),
      ),
    ],
  );
}

class ProjectEditor extends StatefulWidget {
  const ProjectEditor({
    super.key,
    required this.name,
    required this.controller,
  });
  final String name;
  final LearningController controller;
  @override
  State<ProjectEditor> createState() => _ProjectEditorState();
}

class _ProjectEditorState extends State<ProjectEditor> {
  late final TextEditingController editor;
  bool busy = false;
  @override
  void initState() {
    super.initState();
    editor = TextEditingController(
      text:
          widget.controller.data.projects[widget.name] ??
          '<!doctype html>\n<html lang="fr">\n<body>\n  <h1>Mon projet</h1>\n</body>\n</html>',
    );
  }

  @override
  void dispose() {
    editor.dispose();
    super.dispose();
  }

  Future<void> save({bool close = false}) async {
    if (busy) return;
    setState(() => busy = true);
    final saved = await reportAction(
      context,
      () => widget.controller.project(widget.name, editor.text),
    );
    if (!mounted) return;
    setState(() => busy = false);
    if (saved && close) {
      Navigator.pop(context);
    } else if (saved) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Projet enregistré sur le téléphone.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 2,
    child: PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) save(close: true);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.name),
          leading: IconButton(
            tooltip: 'Sauvegarder et fermer',
            onPressed: busy ? null : () => save(close: true),
            icon: const Icon(Icons.arrow_back),
          ),
          actions: [
            IconButton(
              tooltip: 'Enregistrer',
              onPressed: busy ? null : save,
              icon: const Icon(Icons.save_outlined),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Code HTML / CSS'),
              Tab(text: 'Vue web'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: editor,
                readOnly: busy,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                keyboardType: TextInputType.multiline,
                autocorrect: false,
                enableSuggestions: false,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
            ),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: editor,
              builder: (context, value, _) => HtmlPreview(value.text),
            ),
          ],
        ),
      ),
    ),
  );
}
