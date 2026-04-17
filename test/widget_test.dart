import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:arvyax_immersive_app/features/journal/widgets/mood_selector.dart';

void main() {
  testWidgets('Mood selector renders all moods', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MoodSelector(
            selectedMood: MoodSelector.moods.first,
            onSelect: (_) {},
          ),
        ),
      ),
    );

    for (final String mood in MoodSelector.moods) {
      expect(find.text(mood), findsOneWidget);
    }
  });
}
