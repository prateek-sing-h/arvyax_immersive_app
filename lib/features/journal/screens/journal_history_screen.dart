import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/journal_entry_model.dart';
import '../../../shared/widgets/empty_state.dart';
import '../controller/journal_controller.dart';
import '../widgets/journal_entry_tile.dart';

class JournalHistoryScreen extends ConsumerWidget {
  const JournalHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<JournalEntryModel> entries = ref.watch(journalControllerProvider);
    if (entries.isEmpty) {
      return const EmptyState(
        title: 'No journal history yet',
        message: 'Your saved reflections will appear here.',
        icon: Icons.history_edu_rounded,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: entries.length,
      itemBuilder: (BuildContext context, int index) {
        return JournalEntryTile(entry: entries[index]);
      },
    );
  }
}
