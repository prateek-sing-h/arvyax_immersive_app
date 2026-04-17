import 'package:hive/hive.dart';

import '../models/journal_entry_model.dart';

class JournalRepository {
  JournalRepository(this._box);

  final Box<dynamic> _box;
  static const String _entriesKey = 'journal_entries';

  List<JournalEntryModel> getEntries() {
    final List<dynamic> rawEntries =
        List<dynamic>.from(_box.get(_entriesKey, defaultValue: <dynamic>[]) as List<dynamic>);

    return rawEntries
        .map((dynamic item) => JournalEntryModel.fromMap(Map<dynamic, dynamic>.from(item as Map)))
        .toList()
      ..sort((JournalEntryModel a, JournalEntryModel b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> addEntry(JournalEntryModel entry) async {
    final List<dynamic> current = List<dynamic>.from(
      _box.get(_entriesKey, defaultValue: <dynamic>[]) as List<dynamic>,
    );
    current.add(entry.toMap());
    await _box.put(_entriesKey, current);
  }
}
