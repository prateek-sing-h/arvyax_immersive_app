class SessionStateModel {
  const SessionStateModel({
    required this.ambienceId,
    required this.ambienceTitle,
    required this.audioUrl,
    required this.totalSeconds,
    required this.elapsedSeconds,
    required this.isPlaying,
  });

  final String ambienceId;
  final String ambienceTitle;
  final String audioUrl;
  final int totalSeconds;
  final int elapsedSeconds;
  final bool isPlaying;

  SessionStateModel copyWith({
    String? ambienceId,
    String? ambienceTitle,
    String? audioUrl,
    int? totalSeconds,
    int? elapsedSeconds,
    bool? isPlaying,
  }) {
    return SessionStateModel(
      ambienceId: ambienceId ?? this.ambienceId,
      ambienceTitle: ambienceTitle ?? this.ambienceTitle,
      audioUrl: audioUrl ?? this.audioUrl,
      totalSeconds: totalSeconds ?? this.totalSeconds,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ambienceId': ambienceId,
      'ambienceTitle': ambienceTitle,
      'audioUrl': audioUrl,
      'totalSeconds': totalSeconds,
      'elapsedSeconds': elapsedSeconds,
      'isPlaying': isPlaying,
    };
  }

  factory SessionStateModel.fromMap(Map<dynamic, dynamic> map) {
    return SessionStateModel(
      ambienceId: map['ambienceId'] as String,
      ambienceTitle: map['ambienceTitle'] as String,
      audioUrl: map['audioUrl'] as String,
      totalSeconds: map['totalSeconds'] as int,
      elapsedSeconds: map['elapsedSeconds'] as int,
      isPlaying: map['isPlaying'] as bool,
    );
  }
}
