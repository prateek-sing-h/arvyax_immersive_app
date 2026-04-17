import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/ambience_model.dart';

class AmbienceRepository {
  Future<List<AmbienceModel>> loadAmbiences() async {
    try {
      final String data = await rootBundle.loadString('assets/ambiences.json');
      final List<dynamic> decoded = jsonDecode(data) as List<dynamic>;
      return decoded
          .map((dynamic item) => AmbienceModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      // Fallback guarantees the user can use the app even if asset loading fails.
      return const <AmbienceModel>[
        AmbienceModel(
          id: 'fallback_forest',
          title: 'Forest Breath',
          tag: 'Nature',
          durationMinutes: 15,
          imageUrl:
              'https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=1200&q=80',
          audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
          description: 'Grounding wind and birdsong for calm concentration.',
          sensoryTags: <String>['Airy', 'Organic', 'Balanced'],
        ),
        AmbienceModel(
          id: 'fallback_ocean',
          title: 'Ocean Drift',
          tag: 'Water',
          durationMinutes: 20,
          imageUrl:
              'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1200&q=80',
          audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
          description: 'Slow wave patterns that help settle mental noise.',
          sensoryTags: <String>['Fluid', 'Deep', 'Immersive'],
        ),
      ];
    }
  }
}
