import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller/player_controller.dart';

class SessionPlayerScreen extends ConsumerWidget {
  const SessionPlayerScreen({super.key});

  String _format(int seconds) {
    final int minutes = seconds ~/ 60;
    final int remaining = seconds % 60;
    return '$minutes:${remaining.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(playerControllerProvider);
    if (session == null) {
      return const Scaffold(body: Center(child: Text('No active session')));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Session Player')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(session.ambienceTitle, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            const Text(
              'Voice guidance is enabled during this session.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            Slider(
              value: session.elapsedSeconds.toDouble().clamp(0, session.totalSeconds.toDouble()),
              min: 0,
              max: session.totalSeconds.toDouble(),
              onChanged: (double value) {
                ref.read(playerControllerProvider.notifier).seekTo(value.round());
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(_format(session.elapsedSeconds)),
                Text(_format(session.totalSeconds)),
              ],
            ),
            const SizedBox(height: 20),
            FilledButton.tonalIcon(
              onPressed: () => ref.read(playerControllerProvider.notifier).togglePlayPause(),
              icon: Icon(session.isPlaying ? Icons.pause : Icons.play_arrow),
              label: Text(session.isPlaying ? 'Pause' : 'Play'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () async {
                final bool? shouldEnd = await showDialog<bool>(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text('End session?'),
                      content: const Text('Your active timer and playback will stop.'),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          child: const Text('Cancel'),
                        ),
                        FilledButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          child: const Text('End'),
                        ),
                      ],
                    );
                  },
                );
                if (shouldEnd == true) {
                  await ref.read(playerControllerProvider.notifier).endSession();
                  if (context.mounted) {
                    Navigator.of(context).pop();
                  }
                }
              },
              icon: const Icon(Icons.stop_circle_outlined),
              label: const Text('End Session'),
            ),
          ],
        ),
      ),
    );
  }
}
