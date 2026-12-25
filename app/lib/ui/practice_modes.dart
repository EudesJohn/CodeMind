import 'dart:async';
import 'package:flutter/material.dart';
import '../data/catalog.dart';
import '../data/progress.dart';
import '../data/terminal_practice.dart';
import '../platform/code_runner.dart';
import 'lesson_screen.dart';
import 'theme.dart';

class DailyChallenge extends StatelessWidget {
  const DailyChallenge({super.key, required this.controller});
  final LearningController controller;

  @override
  Widget build(BuildContext context) {
    final exercises = controller.course.learningLessons
        .where((l) => l.reading == null)
        .toList();
    if (exercises.isEmpty) return const SizedBox.shrink();
    final date = controller.clock();
    final day =
        DateTime.utc(date.year, date.month, date.day).millisecondsSinceEpoch ~/
        Duration.millisecondsPerDay;
    final lesson = exercises[day % exercises.length];
    final done =
        controller.data.daily[controller.today]?.contains(lesson.id) ?? false;
    return Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Défi du jour · ${controller.course.name}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(lesson.title),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: Icon(done ? Icons.check_circle : Icons.bolt),
            label: Text(done ? 'Défi réussi · Rejouer' : 'Relever le défi'),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) =>
                    LessonScreen(lesson: lesson, controller: controller),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PracticeModes extends StatelessWidget {
  const PracticeModes({super.key, required this.controller});
  final LearningController controller;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      OutlinedButton.icon(
        icon: const Icon(Icons.terminal),
        label: const Text('Terminal · Chasse au trésor'),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => TerminalScreen(controller: controller),
          ),
        ),
      ),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        icon: const Icon(Icons.code),
        label: const Text('Entretien de code'),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => InterviewScreen(controller: controller),
          ),
        ),
      ),
    ],
  );
}

class TerminalScreen extends StatefulWidget {
  const TerminalScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  State<TerminalScreen> createState() => _TerminalScreenState();
}

class _TerminalScreenState extends State<TerminalScreen> {
  static const saveKey = 'terminal:chasse:v1';
  final input = TextEditingController();
  var game = TerminalPractice();
  final history = <String>[];
  String? error;
  bool busy = false, hint = false;

  @override
  void initState() {
    super.initState();
    final count =
        int.tryParse(widget.controller.data.drafts[saveKey] ?? '') ?? 0;
    for (var i = 0; i < count && !game.finished; i++) {
      play(TerminalPractice.goals[i].$2);
    }
  }

  void play(String command) {
    final here = game.directory;
    final output = game.submit(command);
    history.insert(0, '$here \$ $command\n$output'.trimRight());
  }

  Future<void> submit({bool reset = false}) async {
    if (busy) return;
    if (reset &&
        await showDialog<bool>(
              context: context,
              builder: (ctx) => AlertDialog(
                title: const Text('Recommencer la chasse ?'),
                content: const Text(
                  'Les indices et les fichiers virtuels seront effacés.',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    child: const Text('Annuler'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    child: const Text('Recommencer'),
                  ),
                ],
              ),
            ) !=
            true) {
      return;
    }
    if (!mounted) return;
    final previous = game.step;
    try {
      if (!reset) play(input.text.trim());
    } on FormatException catch (e) {
      setState(() => error = e.message);
      return;
    }
    setState(() => busy = true);
    final saved = await reportAction(
      context,
      () => widget.controller.draft(saveKey, reset ? '0' : '${game.step}'),
    );
    if (!mounted) return;
    setState(() {
      if (!saved || reset) {
        game = TerminalPractice();
        history.clear();
        if (!saved) {
          for (var i = 0; i < previous; i++) {
            play(TerminalPractice.goals[i].$2);
          }
        }
      }
      if (saved) input.clear();
      busy = false;
      hint = false;
      error = null;
    });
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final goals = TerminalPractice.goals;
    return PopScope(
      canPop: !busy,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Terminal'),
          actions: [
            IconButton(
              tooltip: 'Recommencer',
              onPressed: busy ? null : () => submit(reset: true),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Chasse au trésor · ${game.step}/${goals.length}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(value: game.step / goals.length),
              const SizedBox(height: 12),
              const Text(
                'Simulation guidée hors ligne avec des fichiers virtuels. Chaque étape réussie est enregistrée.',
                style: TextStyle(color: muted),
              ),
              const SizedBox(height: 16),
              if (game.finished) ...[
                const Icon(Icons.emoji_events, color: green, size: 56),
                const Text('Coffre retrouvé ! Les dix étapes sont réussies.'),
                FilledButton(
                  onPressed: busy ? null : () => Navigator.pop(context),
                  child: const Text('Terminer'),
                ),
              ] else ...[
                Text(
                  goals[game.step].$1,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton(
                  onPressed: () => setState(() => hint = !hint),
                  child: Text(hint ? 'Masquer l’indice' : 'Voir un indice'),
                ),
                if (hint) SelectableText(goals[game.step].$2),
                Text(game.directory, style: const TextStyle(color: green)),
                TextField(
                  controller: input,
                  enabled: !busy,
                  autocorrect: false,
                  enableSuggestions: false,
                  smartQuotesType: SmartQuotesType.disabled,
                  maxLength: 256,
                  decoration: InputDecoration(
                    labelText: 'Commande',
                    prefixText: r'$ ',
                    errorText: error,
                    errorMaxLines: 5,
                  ),
                  onSubmitted: (_) => submit(),
                ),
                FilledButton(
                  onPressed: busy ? null : () => submit(),
                  child: const Text('Vérifier la commande'),
                ),
              ],
              for (final entry in history)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: SelectableText(
                    entry,
                    style: const TextStyle(fontFamily: 'monospace'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

const interviewSeries = {
  'Python': ['py-variable', 'py-deep-variables', 'py-arithmetic'],
  'JavaScript': ['js-const', 'js-types', 'js-coercion'],
  'TypeScript': ['ts-types', 'ts-inference', 'ts-string'],
};

String interviewProgram(Lesson lesson, String source) {
  final challenge = lesson.challenge!;
  return [
    source,
    for (final c in challenge.examples)
      challenge.language == 'Python'
          ? 'print(repr(${c.input}))'
          : ';console.log(JSON.stringify(${c.input}));',
  ].join('\n');
}

class InterviewScreen extends StatefulWidget {
  const InterviewScreen({super.key, required this.controller, this.runner});
  final LearningController controller;
  final CodeRunner? runner;
  @override
  State<InterviewScreen> createState() => _InterviewScreenState();
}

class _InterviewScreenState extends State<InterviewScreen> {
  late final runner = widget.runner ?? createCodeRunner();
  final editor = TextEditingController();
  final timer = Stopwatch();
  Timer? autosave;
  late final AppLifecycleListener lifecycle;

  @override
  void initState() {
    super.initState();
    lifecycle = AppLifecycleListener(onInactive: flushDraft);
  }

  void flushDraft() {
    autosave?.cancel();
    if (language == null || index >= series.length || busy) return;
    final text = editor.text;
    final key = draftKey;
    if (text == (widget.controller.data.drafts[key] ?? lesson.starter)) return;
    unawaited(reportAction(context, () => widget.controller.draft(key, text)));
  }

  String? language;
  int index = 0;
  bool busy = false,
      running = false,
      hint = false,
      solution = false,
      passed = false;
  String? diagnostic;
  List<String>? actual;
  List<String> get series => interviewSeries[language]!;
  Lesson get lesson => lessonsById[series[index]]!;
  String get draftKey => 'interview:v1:${lesson.id}';
  String get progressKey => 'interview:v1:$language';
  int progress(String name) =>
      (int.tryParse(
                widget.controller.data.drafts['interview:v1:$name'] ?? '',
              ) ??
              0)
          .clamp(0, interviewSeries[name]!.length);

  void start(String name, {int? at}) {
    setState(() {
      language = name;
      index = at ?? progress(name);
      if (index < series.length) {
        editor.text = widget.controller.data.drafts[draftKey] ?? lesson.starter;
      }
      hint = solution = passed = false;
      actual = null;
      diagnostic = null;
      timer
        ..reset()
        ..start();
    });
  }

  Future<void> save({bool leave = false, bool advance = false}) async {
    if (busy || running) return;
    autosave?.cancel();
    setState(() => busy = true);
    final saved = await reportAction(
      context,
      () => widget.controller.change((data) {
        data.drafts[draftKey] = editor.text;
        if (passed && index >= progress(language!)) {
          data.drafts[progressKey] = '${index + 1}';
        }
      }),
    );
    if (!mounted) return;
    setState(() => busy = false);
    if (!saved) return;
    if (leave) {
      Navigator.pop(context);
      return;
    }
    if (advance) start(language!, at: index + 1);
  }

  Future<void> run() async {
    if (busy || running) return;
    flushDraft();
    final source = editor.text;
    setState(() {
      running = true;
      diagnostic = null;
      actual = null;
      passed = false;
    });
    try {
      final result = await runner.run(
        interviewProgram(lesson, source),
        language!,
      );
      if (!mounted) return;
      if (result.status != CodeRunStatus.success) {
        diagnostic = [
          result.error,
          result.stderr,
          result.stdout,
        ].where((s) => s.isNotEmpty).join('\n');
        if (diagnostic!.isEmpty) diagnostic = 'Exécution interrompue.';
        return;
      }
      final lines = result.stdout.replaceAll('\r\n', '\n').split('\n');
      if (lines.last.isEmpty) lines.removeLast();
      actual = lines;
      final cases = lesson.challenge!.examples;
      passed =
          cases.isNotEmpty &&
          lines.length == cases.length &&
          cases.indexed.every((c) => lines[c.$1] == c.$2.expected);
      if (passed) timer.stop();
      diagnostic = passed
          ? 'Tous les cas publics réussis · ${timer.elapsed.inSeconds} s'
          : 'Résultat différent. Vérifie aussi les affichages supplémentaires.';
    } catch (_) {
      diagnostic = 'Exécution impossible. Réessaie.';
    } finally {
      if (mounted) setState(() => running = false);
    }
  }

  @override
  void dispose() {
    autosave?.cancel();
    lifecycle.dispose();
    runner.dispose();
    editor.dispose();
    timer.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final name = language;
    final active = name != null && index < series.length;
    final locked = busy || running;
    return PopScope(
      canPop: !active,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && active) {
          if (running) {
            runner.cancel();
          } else {
            save(leave: true);
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Entretien de code')),
        body: SafeArea(
          child: ListView(
            key: ValueKey('$name-$index'),
            padding: const EdgeInsets.all(18),
            children: [
              if (name == null) ...[
                const SectionTitle(
                  'Choisis ta série',
                  subtitle:
                      'Trois problèmes par langage. Le temps démarre à l’ouverture du problème. Les cas publics sont exécutés sur ton appareil.',
                ),
                for (final option in interviewSeries.keys)
                  Panel(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          '$option · ${progress(option)}/${interviewSeries[option]!.length}',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(runner.supports(option).description),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () => start(option),
                          child: Text(
                            progress(option) == 3
                                ? 'Voir le bilan'
                                : progress(option) == 0
                                ? 'Commencer en $option'
                                : 'Reprendre en $option',
                          ),
                        ),
                      ],
                    ),
                  ),
              ] else if (!active) ...[
                const Icon(Icons.emoji_events, size: 64, color: green),
                SectionTitle(
                  'Série $name terminée',
                  subtitle:
                      'Les ${series.length} problèmes ont passé leurs cas publics.',
                ),
                for (final (i, id) in series.indexed)
                  ListTile(
                    leading: const Icon(Icons.check, color: green),
                    title: Text(lessonsById[id]!.title),
                    onTap: () => start(name, at: i),
                  ),
                FilledButton(
                  onPressed: () => setState(() => language = null),
                  child: const Text('Choisir une autre série'),
                ),
              ] else ...[
                Text(
                  '$name · Problème ${index + 1}/${series.length}',
                  style: const TextStyle(color: green),
                ),
                Text(
                  lesson.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(lesson.task.split('\n\n').first),
                const Text(
                  'Renvoie les valeurs demandées sans affichage supplémentaire.',
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: editor,
                  enabled: !locked,
                  minLines: 6,
                  maxLines: 16,
                  maxLength: 16000,
                  autocorrect: false,
                  enableSuggestions: false,
                  smartQuotesType: SmartQuotesType.disabled,
                  style: const TextStyle(fontFamily: 'monospace'),
                  decoration: const InputDecoration(labelText: 'Ton code'),
                  onChanged: (_) {
                    autosave?.cancel();
                    autosave = Timer(
                      const Duration(milliseconds: 650),
                      flushDraft,
                    );
                    setState(() {
                      actual = null;
                      diagnostic = null;
                      passed = false;
                      timer.start();
                    });
                  },
                ),
                if (running)
                  OutlinedButton(
                    onPressed: runner.cancel,
                    child: const Text('Arrêter'),
                  )
                else
                  FilledButton(
                    onPressed: busy
                        ? null
                        : passed
                        ? () => save(advance: true)
                        : run,
                    child: Text(
                      passed
                          ? (index + 1 == series.length
                                ? 'Voir le bilan'
                                : 'Problème suivant')
                          : 'Tester mon code',
                    ),
                  ),
                if (diagnostic != null)
                  SelectableText(
                    diagnostic!,
                    style: TextStyle(color: passed ? green : null),
                  ),
                for (final (i, c) in lesson.challenge!.examples.indexed)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(c.input),
                    subtitle: Text(
                      'Attendu • ${c.expected}${actual == null ? '' : '\nObtenu • ${i < actual!.length ? actual![i] : 'aucune sortie'}'}',
                    ),
                  ),
                TextButton(
                  onPressed: () => setState(() => hint = !hint),
                  child: const Text('Indice'),
                ),
                if (hint) Text(lesson.challenge!.hint),
                TextButton(
                  onPressed: () => setState(() => solution = !solution),
                  child: const Text('Voir une solution'),
                ),
                if (solution) SelectableText(lesson.solution),
                OutlinedButton(
                  onPressed: locked ? null : () => save(leave: true),
                  child: const Text('Enregistrer et quitter'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
