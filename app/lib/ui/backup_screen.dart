import 'package:flutter/material.dart';
import '../data/progress.dart';
import 'theme.dart';

class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key, required this.controller});
  final LearningController controller;
  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  bool busy = false;
  bool confirmingRestore = false;
  String? message;

  Future<void> export() async {
    setState(() {
      busy = true;
      message = null;
    });
    try {
      final saved = await BackupFiles.export(widget.controller.data.encode());
      if (!mounted) return;
      setState(
        () => message = saved
            ? 'Sauvegarde écrite dans le fichier choisi.'
            : 'Export annulé.',
      );
    } catch (_) {
      if (mounted) {
        setState(
          () => message =
              'Export impossible. Tes données locales sont conservées.',
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> import() async {
    setState(() {
      busy = true;
      message = null;
    });
    try {
      final source = await BackupFiles.pick();
      if (source == null || !mounted) return;
      final incoming = ProgressData.decode(source);
      if (incoming.xp < 0) throw const FormatException('XP invalides');
      setState(() => confirmingRestore = true);
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Fusionner cette sauvegarde ?'),
          content: Text(
            '${incoming.completed.length} étapes, ${incoming.projects.length} projets libres '
            'et ${incoming.portfolios.length} dossiers. '
            '${incoming.documentReads.length} lectures, ${incoming.sourceBookmarks.length} favoris et ${incoming.sourceNotes.length} notes documentaires.\n\n'
            'Les notes locales sont prioritaires. Un projet libre différent qui porte '
            'le même nom est conservé sous un nom « restauré ». Les réglages actuels restent actifs.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('ANNULER'),
            ),
            FilledButton(
              key: const Key('confirm-restore'),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('FUSIONNER'),
            ),
          ],
        ),
      );
      if (mounted) setState(() => confirmingRestore = false);
      if (confirmed != true) return;
      await widget.controller.mergeBackup(source);
      if (mounted) {
        setState(
          () =>
              message = 'Sauvegarde fusionnée et enregistrée sur ce téléphone.',
        );
      }
    } catch (_) {
      if (mounted) {
        setState(
          () => message =
              'Import impossible : fichier invalide ou stockage indisponible. Tes données locales sont conservées.',
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
          confirmingRestore = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !busy,
    child: Scaffold(
      appBar: AppBar(title: const Text('Sauvegarde et restauration')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SectionTitle(
            'Garder ton travail',
            subtitle:
                'Progression, code, projets, lectures, favoris et notes de sources.',
          ),
          const Text(
            'Exporte un fichier pour conserver une copie en dehors de l’application. '
            'Ton appareil te laisse choisir son emplacement. Le fichier contient '
            'tes notes et tes projets en clair : choisis un emplacement qui te convient.',
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            key: const Key('export-backup'),
            onPressed: busy ? null : export,
            icon: const Icon(Icons.save_alt),
            label: const Text('EXPORTER UN FICHIER'),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            key: const Key('import-backup'),
            onPressed: busy ? null : import,
            icon: const Icon(Icons.upload_file),
            label: const Text('RESTAURER UN FICHIER'),
          ),
          const SizedBox(height: 24),
          if (busy && !confirmingRestore) const LinearProgressIndicator(),
          if (message != null)
            Text(message!, key: const Key('backup-feedback')),
          const SizedBox(height: 24),
          const Text(
            'Après un export, essaie une restauration pour vérifier ta copie. '
            'Une désinstallation peut effacer les données conservées uniquement dans l’application. '
            'Une sauvegarde contient des activités déclarées et ne constitue pas une certification.',
          ),
        ],
      ),
    ),
  );
}
