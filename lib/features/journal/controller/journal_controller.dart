import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/journal_entry_model.dart';
import '../../../data/repositories/journal_repository.dart';

final journalRepositoryProvider = Provider<JournalRepository>((ref) {
  throw UnimplementedError('journalRepositoryProvider must be overridden in main.dart');
});

final journalControllerProvider =
    StateNotifierProvider<JournalController, List<JournalEntryModel>>((ref) {
  return JournalController(ref.read(journalRepositoryProvider))..load();
});

class JournalController extends StateNotifier<List<JournalEntryModel>> {
  JournalController(this._repository) : super(const <JournalEntryModel>[]);

  final JournalRepository _repository;

  void load() {
    state = _repository.getEntries();
  }

  Future<void> addEntry({
    required String title,
    required String content,
    required String mood,
  }) async {
    final JournalEntryModel entry = JournalEntryModel(
      id: '${DateTime.now().microsecondsSinceEpoch}-${Random().nextInt(9999)}',
      createdAt: DateTime.now(),
      title: title.trim(),
      content: content.trim(),
      mood: mood,
    );
    await _repository.addEntry(entry);
    load();
  }
}
