import 'dart:convert';

import 'dialogue_line.dart';
import 'enums.dart';

class ReviewStateSnapshot {
  const ReviewStateSnapshot({
    required this.itemId,
    required this.masteryStatus,
    required this.easeFactor,
    required this.intervalDays,
    required this.repetitions,
    this.nextReviewAt,
    this.lastReviewedAt,
  });

  final String itemId;
  final MasteryStatus masteryStatus;
  final double easeFactor;
  final int intervalDays;
  final int repetitions;
  final DateTime? nextReviewAt;
  final DateTime? lastReviewedAt;

  factory ReviewStateSnapshot.initial(String itemId) {
    return ReviewStateSnapshot(
      itemId: itemId,
      masteryStatus: MasteryStatus.unreviewed,
      easeFactor: 2.5,
      intervalDays: 0,
      repetitions: 0,
    );
  }
}

class LearningEntry {
  const LearningEntry({
    required this.id,
    required this.targetLanguage,
    required this.phrase,
    required this.normalizedPhrase,
    required this.headword,
    required this.zhMeaning,
    required this.usageScene,
    required this.dialogues,
    required this.registerTag,
    required this.coreCategory,
    required this.context,
    required this.topicTag,
    required this.pushedDate,
    required this.pushedAt,
    required this.source,
    required this.isBookmarked,
    required this.reviewState,
  });

  final String id;
  final TargetLanguage targetLanguage;
  final String phrase;
  final String normalizedPhrase;
  final String headword;
  final String zhMeaning;
  final String usageScene;
  final List<DialogueLine> dialogues;
  final String registerTag;
  final CoreCategory coreCategory;
  final LearningContext context;
  final String topicTag;
  final String pushedDate;
  final DateTime pushedAt;
  final String source;
  final bool isBookmarked;
  final ReviewStateSnapshot reviewState;

  static List<DialogueLine> decodeDialogues(String rawJson) {
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is List) {
        return decoded
            .whereType<Map<String, dynamic>>()
            .map(DialogueLine.fromJson)
            .toList();
      }
    } catch (_) {}
    return const [];
  }

  static String encodeDialogues(List<DialogueLine> lines) {
    return jsonEncode(lines.map((e) => e.toJson()).toList());
  }

  static String normalizePhrase(String input) {
    return input
        .toLowerCase()
        .replaceAll(RegExp(r"[^a-z0-9'\s]"), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}
