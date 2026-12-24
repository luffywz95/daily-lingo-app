import 'dart:convert';

import '../../core/models/dialogue_line.dart';
import '../../core/models/enums.dart';
import '../db/app_database.dart';

class LlmParseException implements Exception {
  const LlmParseException(this.message);
  final String message;

  @override
  String toString() => 'LlmParseException: $message';
}

class LlmResponseParser {
  const LlmResponseParser._();

  static List<NewLearningItemDraft> parseItems(
    String rawText, {
    LearningContext fallbackContext = LearningContext.workplace,
    String fallbackTopic = '實用會話',
  }) {
    final jsonString = extractJsonPayload(rawText);
    dynamic decoded;
    try {
      decoded = jsonDecode(jsonString);
    } catch (e) {
      throw LlmParseException('無法解析模型回傳的 JSON：$e');
    }

    final List<dynamic> rawItems;
    if (decoded is Map<String, dynamic> && decoded['items'] is List) {
      rawItems = decoded['items'] as List<dynamic>;
    } else if (decoded is List) {
      rawItems = decoded;
    } else {
      throw const LlmParseException('回傳 JSON 缺少 "items" 陣列');
    }

    final results = <NewLearningItemDraft>[];
    for (final entry in rawItems) {
      if (entry is! Map<String, dynamic>) continue;
      final phrase = (entry['phrase'] as String? ?? '').trim();
      final zhMeaning = (entry['zh_meaning'] as String? ?? '').trim();
      final usageScene = (entry['usage_scene'] as String? ?? '').trim();
      if (phrase.isEmpty || zhMeaning.isEmpty || usageScene.isEmpty) continue;

      final headword = (entry['headword'] as String? ?? '').trim();
      final rawDialogues = (entry['dialogues'] as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(DialogueLine.fromJson)
          .where((d) => d.english.isNotEmpty)
          .toList();

      final dialogues = rawDialogues.isNotEmpty
          ? rawDialogues
          : [
              DialogueLine(
                speaker: 'A',
                english: phrase,
                zhTraditional: zhMeaning,
              ),
            ];

      final rawCategory = (entry['core_category'] as String? ?? '').trim();
      final rawContext = (entry['context_tag'] as String? ?? '').trim();
      final topicTag = (entry['topic_tag'] as String? ?? '').trim();
      final registerTag = (entry['register_tag'] as String? ?? '實用會話').trim();

      results.add(
        NewLearningItemDraft(
          phrase: phrase,
          headword: headword.isNotEmpty ? headword : phrase,
          zhMeaning: zhMeaning,
          usageScene: usageScene,
          dialogues: dialogues,
          registerTag: registerTag.isEmpty ? '實用會話' : registerTag,
          coreCategory: CoreCategory.fromCode(rawCategory),
          context: rawContext.isEmpty
              ? fallbackContext
              : LearningContext.fromCode(rawContext),
          topicTag: topicTag.isEmpty ? fallbackTopic : topicTag,
          source: 'llm',
        ),
      );
    }

    if (results.isEmpty) {
      throw const LlmParseException('模型回傳內容中沒有有效的學習項目');
    }
    return results;
  }

  /// Strips optional markdown fences and extracts the outermost JSON object/array.
  static String extractJsonPayload(String raw) {
    var text = raw.trim();
    final fenceMatch =
        RegExp(r'```(?:json)?\s*([\s\S]*?)```', multiLine: true)
            .firstMatch(text);
    if (fenceMatch != null) {
      text = fenceMatch.group(1)!.trim();
    }

    final firstBrace = text.indexOf('{');
    final firstBracket = text.indexOf('[');
    int start = -1;
    String endChar = '}';

    if (firstBrace != -1 &&
        (firstBracket == -1 || firstBrace < firstBracket)) {
      start = firstBrace;
      endChar = '}';
    } else if (firstBracket != -1) {
      start = firstBracket;
      endChar = ']';
    }

    if (start == -1) return text;
    final end = text.lastIndexOf(endChar);
    if (end <= start) return text.substring(start);
    return text.substring(start, end + 1);
  }
}
