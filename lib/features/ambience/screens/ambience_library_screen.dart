import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/ambience_model.dart';
import '../../../shared/widgets/empty_state.dart';
import '../controller/ambience_controller.dart';
import '../widgets/ambience_card.dart';
import '../widgets/filter_chips_bar.dart';
import 'ambience_detail_screen.dart';

class AmbienceLibraryScreen extends ConsumerStatefulWidget {
  const AmbienceLibraryScreen({super.key});

  @override
  ConsumerState<AmbienceLibraryScreen> createState() => _AmbienceLibraryScreenState();
}

class _AmbienceLibraryScreenState extends ConsumerState<AmbienceLibraryScreen> {
  String _search = '';
  String _selectedTag = 'All';

  @override
  Widget build(BuildContext context) {
    final AsyncValue<List<AmbienceModel>> asyncAmbiences = ref.watch(ambienceControllerProvider);
    return asyncAmbiences.when(
      loading: () => const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text(
              'Loading ambience library...',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
      error: (Object error, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(Icons.error_outline_rounded, size: 42, color: Colors.redAccent),
              const SizedBox(height: 10),
              const Text(
                'Could not load ambience data',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Text(
                '$error',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: () => ref.read(ambienceControllerProvider.notifier).load(),
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
      data: (List<AmbienceModel> all) {
        final Set<String> uniqueTags = all.map((AmbienceModel e) => e.tag).toSet();
        final List<String> tags = <String>['All', ...uniqueTags];
        final List<AmbienceModel> filtered = all.where((AmbienceModel item) {
          final bool matchesSearch =
              item.title.toLowerCase().contains(_search.toLowerCase()) ||
              item.tag.toLowerCase().contains(_search.toLowerCase());
          final bool matchesTag = _selectedTag == 'All' || item.tag == _selectedTag;
          return matchesSearch && matchesTag;
        }).toList();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: <Widget>[
              const SizedBox(height: 16),
              TextField(
                onChanged: (String value) => setState(() => _search = value),
                decoration: const InputDecoration(
                  hintText: 'Search ambience...',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 14),
              FilterChipsBar(
                tags: tags,
                selectedTag: _selectedTag,
                onSelect: (String tag) => setState(() => _selectedTag = tag),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: filtered.isEmpty
                    ? const EmptyState(
                        title: 'No ambiences found',
                        message: 'Try another keyword or select a different filter.',
                        icon: Icons.self_improvement_rounded,
                      )
                    : ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (BuildContext context, int index) {
                          final AmbienceModel ambience = filtered[index];
                          return AmbienceCard(
                            ambience: ambience,
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => AmbienceDetailScreen(ambience: ambience),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
