class AmbienceModel {
  const AmbienceModel({
    required this.id,
    required this.title,
    required this.tag,
    required this.durationMinutes,
    required this.imageUrl,
    required this.audioUrl,
    required this.description,
    required this.sensoryTags,
  });

  final String id;
  final String title;
  final String tag;
  final int durationMinutes;
  final String imageUrl;
  final String audioUrl;
  final String description;
  final List<String> sensoryTags;

  factory AmbienceModel.fromJson(Map<String, dynamic> json) {
    return AmbienceModel(
      id: json['id'] as String,
      title: json['title'] as String,
      tag: json['tag'] as String,
      durationMinutes: json['durationMinutes'] as int,
      imageUrl: json['imageUrl'] as String,
      audioUrl: json['audioUrl'] as String,
      description: json['description'] as String,
      sensoryTags: List<String>.from(json['sensoryTags'] as List<dynamic>),
    );
  }
}
