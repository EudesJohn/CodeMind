import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/progress.dart';
import 'data/font_licenses.dart';
import 'ui/home.dart';
import 'ui/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  registerFontLicenses();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: background,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  runApp(CodeLibreApp(controller: LearningController(DeviceStorage())));
}

class CodeLibreApp extends StatefulWidget {
  const CodeLibreApp({super.key, required this.controller});
  final LearningController controller;
  @override
  State<CodeLibreApp> createState() => _CodeLibreAppState();
}

class _CodeLibreAppState extends State<CodeLibreApp> {
  late Future<void> loading;
  bool recoveryBusy = false;
  String? recoveryMessage;

  Future<void> exportRecovery() async {
    setState(() {
      recoveryBusy = true;
      recoveryMessage = null;
    });
    try {
      final raw = await widget.controller.storage.read();
      if (raw == null) throw StateError('Données absentes');
      final exported = await BackupFiles.export(raw);
      if (mounted) {
        setState(
          () => recoveryMessage = exported
              ? 'Copie de récupération exportée sans modifier les données locales.'
              : 'Export annulé. Les données locales sont conservées.',
        );
      }
    } catch (_) {
      if (mounted) {
        setState(
          () => recoveryMessage =
              'Lecture ou export impossible. Les données locales sont conservées.',
        );
      }
    } finally {
      if (mounted) setState(() => recoveryBusy = false);
    }
  }

  @override
  void initState() {
    super.initState();
    loading = widget.controller.load();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: widget.controller,
    builder: (context, _) => MaterialApp(
      title: 'Code Libre Dev',
      debugShowCheckedModeBanner: false,
      theme: learningTheme(widget.controller.data.accent),
      home: FutureBuilder<void>(
        future: loading,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Scaffold(
              body: SafeArea(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.sd_storage_outlined, size: 48),
                        const SizedBox(height: 20),
                        const Text(
                          'Impossible de lire la progression locale. Tes données n’ont pas été remplacées.',
                        ),
                        const SizedBox(height: 20),
                        FilledButton(
                          onPressed: recoveryBusy
                              ? null
                              : () => setState(
                                  () => loading = widget.controller.load(),
                                ),
                          child: const Text('RÉESSAYER'),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          key: const Key('export-raw-recovery'),
                          onPressed: recoveryBusy ? null : exportRecovery,
                          icon: const Icon(Icons.save_alt),
                          label: const Text('EXPORTER LES DONNÉES BRUTES'),
                        ),
                        if (recoveryMessage != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 16),
                            child: Text(recoveryMessage!),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }
          if (snapshot.connectionState != ConnectionState.done) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return LearningHome(controller: widget.controller);
        },
      ),
    ),
  );
}
