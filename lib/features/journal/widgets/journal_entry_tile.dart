import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../data/models/journal_entry_model.dart';

class JournalEntryTile extends StatelessWidget {
  const JournalEntryTile({super.key, required this.entry});

  final JournalEntryModel entry;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(entry.title),
        subtitle: Text(
          '${DateFormat.yMMMd().add_jm().format(entry.createdAt)}\n${entry.content}',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Chip(label: Text(entry.mood)),
      ),
    );
  }
}
