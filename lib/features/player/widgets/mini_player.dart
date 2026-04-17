import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller/player_controller.dart';
import '../screens/session_player_screen.dart';

class MiniPlayer extends ConsumerWidget {
  const MiniPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(playerControllerProvider);
    if (session == null) {
      return const SizedBox.shrink();
    }

    final double progress =
        session.totalSeconds == 0 ? 0 : session.elapsedSeconds / session.totalSeconds;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SessionPlayerScreen()),
            );
          },
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: const Color(0xFF1B2448),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(child: Text(session.ambienceTitle)),
                      IconButton(
                        onPressed: () =>
                            ref.read(playerControllerProvider.notifier).togglePlayPause(),
                        icon: Icon(session.isPlaying ? Icons.pause_circle : Icons.play_circle),
                      ),
                    ],
                  ),
                  LinearProgressIndicator(
                    borderRadius: BorderRadius.circular(99),
                    value: progress.clamp(0, 1),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
