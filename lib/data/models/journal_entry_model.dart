class JournalEntryModel {
  const JournalEntryModel({
    required this.id,
    required this.createdAt,
    required this.title,
    required this.content,
    required this.mood,
  });

  final String id;
  final DateTime createdAt;
  final String title;
  final String content;
  final String mood;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'createdAt': createdAt.toIso8601String(),
      'title': title,
      'content': content,
      'mood': mood,
    };
  }

  factory JournalEntryModel.fromMap(Map<dynamic, dynamic> map) {
    return JournalEntryModel(
      id: map['id'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      title: map['title'] as String,
      content: map['content'] as String,
      mood: map['mood'] as String,
    );
  }
}
