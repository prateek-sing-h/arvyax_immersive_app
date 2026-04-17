import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/ambience_model.dart';
import '../../player/controller/player_controller.dart';
import '../../player/screens/session_player_screen.dart';

class AmbienceDetailScreen extends ConsumerWidget {
  const AmbienceDetailScreen({super.key, required this.ambience});

  final AmbienceModel ambience;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ambience Details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          Hero(
            tag: 'hero-${ambience.id}',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.network(ambience.imageUrl, height: 240, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 18),
          Text(ambience.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Chip(label: Text(ambience.tag)),
              const SizedBox(width: 8),
              Chip(label: Text('${ambience.durationMinutes} min')),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            ambience.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ambience.sensoryTags.map((String tag) => Chip(label: Text(tag))).toList(),
          ),
          const SizedBox(height: 28),
          FilledButton(
            onPressed: () async {
              await ref.read(playerControllerProvider.notifier).startSession(ambience);
              if (context.mounted) {
                await Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => const SessionPlayerScreen()),
                );
              }
            },
            child: const Text('Start Session'),
          ),
        ],
      ),
    );
  }
}
