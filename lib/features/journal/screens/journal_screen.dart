import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller/journal_controller.dart';
import '../widgets/mood_selector.dart';

class JournalScreen extends ConsumerStatefulWidget {
  const JournalScreen({super.key});

  @override
  ConsumerState<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends ConsumerState<JournalScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  String _selectedMood = MoodSelector.moods.first;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          'Prompt: What did you notice in your mind and body during this session?',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _titleController,
          decoration: const InputDecoration(labelText: 'Title'),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _contentController,
          minLines: 5,
          maxLines: 8,
          decoration: const InputDecoration(labelText: 'Write your reflection...'),
        ),
        const SizedBox(height: 12),
        MoodSelector(
          selectedMood: _selectedMood,
          onSelect: (String mood) => setState(() => _selectedMood = mood),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () async {
            if (_titleController.text.trim().isEmpty || _contentController.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please add a title and reflection content.')),
              );
              return;
            }
            await ref.read(journalControllerProvider.notifier).addEntry(
                  title: _titleController.text,
                  content: _contentController.text,
                  mood: _selectedMood,
                );
            HapticFeedback.mediumImpact();
            _titleController.clear();
            _contentController.clear();
            if (context.mounted) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Journal saved')));
            }
          },
          child: const Text('Save Reflection'),
        ),
      ],
    );
  }
}
