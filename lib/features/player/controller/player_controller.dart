import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';

import '../../../data/models/ambience_model.dart';
import '../../../data/models/session_state_model.dart';
import '../../../data/repositories/session_repository.dart';
import 'voice_guide_service.dart';

final sessionRepositoryProvider = Provider<SessionRepository>((ref) {
  throw UnimplementedError('sessionRepositoryProvider must be overridden in main.dart');
});

final audioPlayerProvider = Provider<AudioPlayer>((ref) {
  final AudioPlayer player = AudioPlayer();
  ref.onDispose(player.dispose);
  return player;
});

final voiceGuideServiceProvider = Provider<VoiceGuideService>((ref) {
  final VoiceGuideService service = VoiceGuideService();
  ref.onDispose(() {
    service.stop();
  });
  return service;
});

final playerControllerProvider =
    StateNotifierProvider<PlayerController, SessionStateModel?>((ref) {
  final PlayerController controller = PlayerController(
    ref.read(audioPlayerProvider),
    ref.read(sessionRepositoryProvider),
    ref.read(voiceGuideServiceProvider),
  );
  controller.restoreIfAny();
  ref.onDispose(controller.dispose);
  return controller;
});

class PlayerController extends StateNotifier<SessionStateModel?> {
  PlayerController(this._audioPlayer, this._repository, this._voiceGuideService) : super(null) {
    _audioPlayer.setLoopMode(LoopMode.one);
    _audioPlayer.positionStream.listen(_syncFromAudioPosition);
  }

  final AudioPlayer _audioPlayer;
  final SessionRepository _repository;
  final VoiceGuideService _voiceGuideService;
  Timer? _sessionTimer;

  Future<void> restoreIfAny() async {
    final SessionStateModel? stored = _repository.getActiveSession();
    if (stored == null) {
      return;
    }
    state = stored;
    await _audioPlayer.setUrl(stored.audioUrl);
    if (stored.isPlaying) {
      await _audioPlayer.play();
      _startTimer();
    }
  }

  Future<void> startSession(AmbienceModel ambience) async {
    final SessionStateModel session = SessionStateModel(
      ambienceId: ambience.id,
      ambienceTitle: ambience.title,
      audioUrl: ambience.audioUrl,
      totalSeconds: ambience.durationMinutes * 60,
      elapsedSeconds: 0,
      isPlaying: true,
    );
    state = session;
    await _audioPlayer.setUrl(ambience.audioUrl);
    await _audioPlayer.seek(Duration.zero);
    await _audioPlayer.play();
    await _voiceGuideService.speakIntro(ambience.title, ambience.durationMinutes);
    _startTimer();
    await _repository.saveActiveSession(session);
  }

  Future<void> togglePlayPause() async {
    final SessionStateModel? current = state;
    if (current == null) {
      return;
    }
    HapticFeedback.selectionClick();
    if (current.isPlaying) {
      await _audioPlayer.pause();
      _sessionTimer?.cancel();
      await _voiceGuideService.stop();
      state = current.copyWith(isPlaying: false);
    } else {
      await _audioPlayer.play();
      await _voiceGuideService.speakCheckpoint((current.elapsedSeconds ~/ 60) + 1);
      _startTimer();
      state = current.copyWith(isPlaying: true);
    }
    if (state != null) {
      await _repository.saveActiveSession(state!);
    }
  }

  Future<void> seekTo(int seconds) async {
    final SessionStateModel? current = state;
    if (current == null) {
      return;
    }
    final int safeSeconds = seconds.clamp(0, current.totalSeconds);
    await _audioPlayer.seek(Duration(seconds: safeSeconds));
    state = current.copyWith(elapsedSeconds: safeSeconds);
    await _repository.saveActiveSession(state!);
  }

  Future<void> endSession() async {
    _sessionTimer?.cancel();
    await _audioPlayer.stop();
    await _voiceGuideService.speakEnding();
    state = null;
    await _repository.clearActiveSession();
  }

  void _syncFromAudioPosition(Duration position) {
    final SessionStateModel? current = state;
    if (current == null) {
      return;
    }
    final int next = position.inSeconds.clamp(0, current.totalSeconds);
    if (next == current.elapsedSeconds) {
      return;
    }
    state = current.copyWith(elapsedSeconds: next);
  }

  void _startTimer() {
    _sessionTimer?.cancel();
    _sessionTimer = Timer.periodic(const Duration(seconds: 1), (_) async {
      final SessionStateModel? current = state;
      if (current == null || !current.isPlaying) {
        return;
      }
      final int nextElapsed = current.elapsedSeconds + 1;
      if (nextElapsed >= current.totalSeconds) {
        await endSession();
      } else {
        if (nextElapsed > 0 && nextElapsed % 60 == 0) {
          await _voiceGuideService.speakCheckpoint(nextElapsed ~/ 60);
        }
        state = current.copyWith(elapsedSeconds: nextElapsed);
        await _repository.saveActiveSession(state!);
      }
    });
  }

  @override
  void dispose() {
    _sessionTimer?.cancel();
    _voiceGuideService.stop();
    super.dispose();
  }
}
