import 'package:flutter/material.dart';

class MoodSelector extends StatelessWidget {
  const MoodSelector({
    super.key,
    required this.selectedMood,
    required this.onSelect,
  });

  final String selectedMood;
  final ValueChanged<String> onSelect;

  static const List<String> moods = <String>['Calm', 'Focused', 'Grateful', 'Tired', 'Energized'];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: moods
          .map(
            (String mood) => ChoiceChip(
              label: Text(mood),
              selected: mood == selectedMood,
              onSelected: (_) => onSelect(mood),
            ),
          )
          .toList(),
    );
  }
}
