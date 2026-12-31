import 'dart:convert';

class DreamEntry {
  const DreamEntry({
    required this.id,
    required this.title,
    required this.description,
    required this.mood,
    required this.createdAt,
    this.isLucid = false,
  });

  final String id;
  final String title;
  final String description;
  final String mood;
  final DateTime createdAt;
  final bool isLucid;

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'description': description,
        'mood': mood,
        'createdAt': createdAt.toIso8601String(),
        'isLucid': isLucid,
      };

  factory DreamEntry.fromMap(Map<String, dynamic> map) {
    return DreamEntry(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      mood: map['mood'] as String? ?? 'Calm',
      createdAt: DateTime.tryParse(map['createdAt'] as String? ?? '') ?? DateTime.now(),
      isLucid: map['isLucid'] as bool? ?? false,
    );
  }

  String toJson() => jsonEncode(toMap());

  factory DreamEntry.fromJson(String source) =>
      DreamEntry.fromMap(jsonDecode(source) as Map<String, dynamic>);
}

const List<String> kDreamMoods = [
  'Calm',
  'Happy',
  'Wonder',
  'Mysterious',
  'Vivid',
];
