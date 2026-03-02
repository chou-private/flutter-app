import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/study_item.dart';

class StudyService {
  static const String _itemsKey = 'study_items';
  static const String _progressKey = 'review_progress';
  static const List<int> _correctIntervals = [1, 3, 7, 14, 30];

  final SharedPreferences _prefs;

  StudyService(this._prefs);

  Future<List<StudyItem>> getItems() async {
    final String? itemsJson = _prefs.getString(_itemsKey);
    if (itemsJson == null) return [];

    final List<dynamic> decoded = jsonDecode(itemsJson) as List<dynamic>;
    return decoded
        .map((json) => StudyItem.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveItems(List<StudyItem> items) async {
    final encoded = jsonEncode(
      items.map((item) => item.toJson()).toList(growable: false),
    );
    await _prefs.setString(_itemsKey, encoded);
  }

  Future<void> addItem(StudyItem item) async {
    final items = await getItems();
    items.add(item);
    await saveItems(items);

    final progressMap = await _getProgressMap();
    progressMap[item.id] = ReviewProgress(
      itemId: item.id,
      intervalDays: 1,
      nextReviewAt: DateTime.now(),
      correctCount: 0,
      wrongCount: 0,
    );
    await _saveProgressMap(progressMap);
  }

  Future<void> deleteItem(String itemId) async {
    final items = await getItems();
    items.removeWhere((item) => item.id == itemId);
    await saveItems(items);

    final progressMap = await _getProgressMap();
    progressMap.remove(itemId);
    await _saveProgressMap(progressMap);
  }

  Future<List<StudyItem>> getTodayReviews() async {
    final items = await getItems();
    final progressMap = await _getProgressMap();
    final now = DateTime.now();

    return items.where((item) {
      final progress = progressMap[item.id];
      if (progress == null) return true;
      return !progress.nextReviewAt.isAfter(now);
    }).toList();
  }

  Future<ReviewProgress?> getProgress(String itemId) async {
    final progressMap = await _getProgressMap();
    return progressMap[itemId];
  }

  Future<void> markReviewResult({
    required String itemId,
    required bool remembered,
  }) async {
    final progressMap = await _getProgressMap();
    final current =
        progressMap[itemId] ??
        ReviewProgress(
          itemId: itemId,
          intervalDays: 1,
          nextReviewAt: DateTime.now(),
          correctCount: 0,
          wrongCount: 0,
        );

    final nextInterval = remembered
        ? _nextCorrectInterval(current.intervalDays)
        : _correctIntervals.first;
    final nextReviewAt = DateTime.now().add(Duration(days: nextInterval));

    progressMap[itemId] = current.copyWith(
      intervalDays: nextInterval,
      nextReviewAt: nextReviewAt,
      correctCount: remembered
          ? current.correctCount + 1
          : current.correctCount,
      wrongCount: remembered ? current.wrongCount : current.wrongCount + 1,
    );

    await _saveProgressMap(progressMap);
  }

  int _nextCorrectInterval(int currentDays) {
    final index = _correctIntervals.indexOf(currentDays);
    if (index < 0) return _correctIntervals.first;
    if (index >= _correctIntervals.length - 1) return _correctIntervals.last;
    return _correctIntervals[index + 1];
  }

  Future<Map<String, ReviewProgress>> _getProgressMap() async {
    final String? progressJson = _prefs.getString(_progressKey);
    if (progressJson == null) return {};

    final List<dynamic> decoded = jsonDecode(progressJson) as List<dynamic>;
    final entries = decoded.map(
      (json) => ReviewProgress.fromJson(json as Map<String, dynamic>),
    );
    return {for (final progress in entries) progress.itemId: progress};
  }

  Future<void> _saveProgressMap(Map<String, ReviewProgress> progressMap) async {
    final encoded = jsonEncode(
      progressMap.values.map((progress) => progress.toJson()).toList(),
    );
    await _prefs.setString(_progressKey, encoded);
  }
}
