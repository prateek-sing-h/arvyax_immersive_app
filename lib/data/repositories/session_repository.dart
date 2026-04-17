import 'package:hive/hive.dart';

import '../models/session_state_model.dart';

class SessionRepository {
  SessionRepository(this._box);

  final Box<dynamic> _box;
  static const String _activeSessionKey = 'active_session';

  SessionStateModel? getActiveSession() {
    final dynamic raw = _box.get(_activeSessionKey);
    if (raw == null) {
      return null;
    }
    return SessionStateModel.fromMap(Map<dynamic, dynamic>.from(raw as Map));
  }

  Future<void> saveActiveSession(SessionStateModel session) async {
    await _box.put(_activeSessionKey, session.toMap());
  }

  Future<void> clearActiveSession() async {
    await _box.delete(_activeSessionKey);
  }
}
