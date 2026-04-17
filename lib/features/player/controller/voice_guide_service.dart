import 'package:flutter_tts/flutter_tts.dart';

class VoiceGuideService {
  VoiceGuideService() {
    _setup();
  }

  final FlutterTts _tts = FlutterTts();

  Future<void> _setup() async {
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.0);
    await _tts.setVolume(1.0);
  }

  Future<void> speakIntro(String ambienceTitle, int durationMinutes) async {
    await stop();
    await _tts.speak(
      'Starting $ambienceTitle session for $durationMinutes minutes. '
      'Relax your shoulders, soften your jaw, and breathe slowly.',
    );
  }

  Future<void> speakCheckpoint(int minute) async {
    await _tts.speak(
      '$minute minutes completed. Stay present with each inhale and exhale.',
    );
  }

  Future<void> speakEnding() async {
    await _tts.speak(
      'Session complete. Notice how your body feels, then journal one reflection.',
    );
  }

  Future<void> stop() async {
    await _tts.stop();
  }
}
