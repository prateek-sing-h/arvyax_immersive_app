import 'package:flutter/material.dart';

class FilterChipsBar extends StatelessWidget {
  const FilterChipsBar({
    super.key,
    required this.tags,
    required this.selectedTag,
    required this.onSelect,
  });

  final List<String> tags;
  final String selectedTag;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: tags
            .map(
              (String tag) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(tag),
                  selected: tag == selectedTag,
                  onSelected: (_) => onSelect(tag),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
