import 'package:flutter/material.dart';

import '../data/documentary.dart' show isOriginalUrl;

/// Attribution and reuse conditions belong with the document's source notice.
class ManualProvenance extends StatelessWidget {
  const ManualProvenance({
    super.key,
    required this.data,
    required this.onOpenOriginal,
  });

  final Map<String, dynamic> data;
  final ValueChanged<String> onOpenOriginal;

  @override
  Widget build(BuildContext context) {
    final notices = <(String, String)>[
      for (final (field, label) in [
        ('version', 'Édition consultée'),
        ('attribution', 'Auteurs et attribution'),
        ('modifications', 'Présentation de cette copie'),
      ])
        if (data[field] case final String text when text.trim().isNotEmpty)
          (label, text),
    ];
    final rights = data['rightsRestrictions'];
    final conditions = <String>[
      if (rights is Map) ...[
        if (rights['nonCommercialOnly'] == true)
          'Diffusion non commerciale uniquement.',
        if (rights['distributedAdaptationsAllowed'] == false)
          'La licence ne permet pas de distribuer des adaptations.',
        if (rights['distributedTranslationsAllowed'] == false)
          'La licence ne permet pas de distribuer des traductions.',
      ],
    ];
    final histories = <String, Map>{};
    final inventory = data['pageInventory'];
    if (inventory is List) {
      for (final row in inventory.whereType<Map>()) {
        final history = row['historyUrl'];
        if (history is String && isOriginalUrl(history)) {
          histories.putIfAbsent(history, () => row);
        }
      }
    }
    if (notices.isEmpty && conditions.isEmpty && histories.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      key: const Key('manual-provenance'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (label, text) in notices) ...[
          const SizedBox(height: 24),
          Text(label, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SelectableText(text),
        ],
        if (conditions.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text(
            'Conditions de réutilisation',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          for (final condition in conditions)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(condition),
            ),
        ],
        if (histories.isNotEmpty) ...[
          const SizedBox(height: 24),
          ExpansionTile(
            key: const Key('manual-page-histories'),
            tilePadding: EdgeInsets.zero,
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            title: Text(
              histories.length == 1
                  ? 'Source et auteurs de la page'
                  : 'Sources et auteurs des ${histories.length} pages',
            ),
            children: [
              for (final entry in histories.entries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        entry.value['title'] as String? ?? 'Page originale',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      if (entry.value['sourceUrl'] case final String original
                          when isOriginalUrl(original)) ...[
                        SelectableText(original),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: () => onOpenOriginal(original),
                          icon: const Icon(Icons.open_in_new),
                          label: const Text('Ouvrir cette édition'),
                        ),
                        const SizedBox(height: 8),
                      ],
                      SelectableText(entry.key),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: () => onOpenOriginal(entry.key),
                        icon: const Icon(Icons.history),
                        label: const Text('Historique des auteurs'),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
