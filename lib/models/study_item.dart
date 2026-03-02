import 'package:uuid/uuid.dart';

enum StudyType { vocab, grammar, listening, shadowing }

class StudyItem {
  final String id;
  final StudyType type;
  final String title;
  final String kana;
  final String meaning;
  final String example;
  final DateTime createdAt;

  StudyItem({
    String? id,
    required this.type,
    required this.title,
    this.kana = '',
    required this.meaning,
    this.example = '',
    DateTime? createdAt,
  }) : id = id ?? const Uuid().v4(),
       createdAt = createdAt ?? DateTime.now();

  StudyItem copyWith({
    StudyType? type,
    String? title,
    String? kana,
    String? meaning,
    String? example,
    DateTime? createdAt,
  }) {
    return StudyItem(
      id: id,
      type: type ?? this.type,
      title: title ?? this.title,
      kana: kana ?? this.kana,
      meaning: meaning ?? this.meaning,
      example: example ?? this.example,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'title': title,
      'kana': kana,
      'meaning': meaning,
      'example': example,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory StudyItem.fromJson(Map<String, dynamic> json) {
    return StudyItem(
      id: json['id'] as String?,
      type: _studyTypeFromName(json['type'] as String?),
      title: (json['title'] as String?) ?? '',
      kana: (json['kana'] as String?) ?? '',
      meaning: (json['meaning'] as String?) ?? '',
      example: (json['example'] as String?) ?? '',
      createdAt:
          DateTime.tryParse((json['createdAt'] as String?) ?? '') ??
          DateTime.now(),
    );
  }
}

class ReviewProgress {
  final String itemId;
  final int intervalDays;
  final DateTime nextReviewAt;
  final int correctCount;
  final int wrongCount;

  const ReviewProgress({
    required this.itemId,
    required this.intervalDays,
    required this.nextReviewAt,
    required this.correctCount,
    required this.wrongCount,
  });

  ReviewProgress copyWith({
    int? intervalDays,
    DateTime? nextReviewAt,
    int? correctCount,
    int? wrongCount,
  }) {
    return ReviewProgress(
      itemId: itemId,
      intervalDays: intervalDays ?? this.intervalDays,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
      correctCount: correctCount ?? this.correctCount,
      wrongCount: wrongCount ?? this.wrongCount,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'itemId': itemId,
      'intervalDays': intervalDays,
      'nextReviewAt': nextReviewAt.toIso8601String(),
      'correctCount': correctCount,
      'wrongCount': wrongCount,
    };
  }

  factory ReviewProgress.fromJson(Map<String, dynamic> json) {
    return ReviewProgress(
      itemId: (json['itemId'] as String?) ?? '',
      intervalDays: (json['intervalDays'] as int?) ?? 1,
      nextReviewAt:
          DateTime.tryParse((json['nextReviewAt'] as String?) ?? '') ??
          DateTime.now(),
      correctCount: (json['correctCount'] as int?) ?? 0,
      wrongCount: (json['wrongCount'] as int?) ?? 0,
    );
  }
}

StudyType _studyTypeFromName(String? name) {
  for (final value in StudyType.values) {
    if (value.name == name) return value;
  }
  return StudyType.vocab;
}
