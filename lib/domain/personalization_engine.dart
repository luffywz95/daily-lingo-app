import 'dart:math';

import '../core/models/enums.dart';
import '../core/models/user_settings.dart';

class DailyCountValidation {
  const DailyCountValidation({
    required this.isValid,
    this.value,
    this.errorMessage,
    this.warningMessage,
  });

  final bool isValid;
  final int? value;
  final String? errorMessage;
  final String? warningMessage;
}

class ResolvedPersonalization {
  const ResolvedPersonalization({
    required this.activeContexts,
    required this.isContextRandom,
    required this.activeTopics,
    required this.isTopicRandom,
    required this.recommendedCategories,
    required this.gender,
  });

  final List<LearningContext> activeContexts;
  final bool isContextRandom;
  final List<String> activeTopics;
  final bool isTopicRandom;
  final List<CoreCategory> recommendedCategories;
  final SuitableGender gender;
}

/// Resolves mutually exclusive Random rules, curated sub-topic rotation,
/// daily count validation (1-30, warning >20), and LLM batch chunking.
class PersonalizationEngine {
  const PersonalizationEngine._();

  static const int minDailyCount = 1;
  static const int maxDailyCount = 30;
  static const int softWarningThreshold = 20;
  static const int maxItemsPerLlmCall = 10;
  static const List<int> quickPresets = [5, 10, 15, 20];

  static const Map<LearningContext, List<String>> curatedTopicsByContext = {
    LearningContext.workplace: [
      '商務談判與讓步',
      '專案排程與優先級調整',
      'IT/營運突發排查',
      '預算管控與資源權衡',
      '跨部門對齊與回報',
      '婉拒超負荷與設定邊界',
      '團隊擔當與肯定夥伴',
    ],
    LearningContext.dailyLife: [
      '日常寒暄與近況交流',
      '聚會邀約與禮貌婉拒',
      '消費與理財閒聊',
      '意見不同時的委婉表達',
      '生活臨時變故與應變',
      '客觀評價他人與建議',
    ],
    LearningContext.travel: [
      '行程臨時變更與應變',
      '飯店、餐廳與交通溝通',
      '出發與道別寒暄',
      '旅遊預算與消費討論',
      '突發狀況求助與協調',
    ],
  };

  static DailyCountValidation validateDailyCount(String rawInput) {
    final trimmed = rawInput.trim();
    final parsed = int.tryParse(trimmed);
    if (parsed == null) {
      return const DailyCountValidation(
        isValid: false,
        errorMessage: '請輸入有效整數（1–30）',
      );
    }
    if (parsed < minDailyCount || parsed > maxDailyCount) {
      return const DailyCountValidation(
        isValid: false,
        errorMessage: '每日推送數量需介於 1 至 30 之間',
      );
    }
    final warning = parsed > softWarningThreshold
        ? '超過 20 則會增加 API Token 消耗與通知頻率，建議分段生成'
        : null;
    return DailyCountValidation(
      isValid: true,
      value: parsed,
      warningMessage: warning,
    );
  }

  /// Splits a daily count into safe LLM batch sizes (<= 10 per call).
  static List<int> computeBatchChunks(int totalCount) {
    final clamped = totalCount.clamp(minDailyCount, maxDailyCount);
    final chunks = <int>[];
    var remaining = clamped;
    while (remaining > 0) {
      final size =
          remaining > maxItemsPerLlmCall ? maxItemsPerLlmCall : remaining;
      chunks.add(size);
      remaining -= size;
    }
    return chunks;
  }

  /// Resolves mutually exclusive Random settings into concrete generation targets.
  static ResolvedPersonalization resolve(
    UserSettings settings, {
    Random? random,
  }) {
    final rng = random ?? Random();

    final List<LearningContext> activeContexts;
    if (settings.isContextRandom || settings.selectedContexts.isEmpty) {
      activeContexts = List<LearningContext>.from(LearningContext.values);
    } else {
      activeContexts = settings.selectedContexts.toList();
    }

    final categories = <CoreCategory>{};
    for (final ctx in activeContexts) {
      switch (ctx) {
        case LearningContext.workplace:
          categories.addAll([
            CoreCategory.negotiation,
            CoreCategory.projectExecution,
            CoreCategory.riskAndResources,
            CoreCategory.leadershipAndTeam,
          ]);
        case LearningContext.dailyLife:
        case LearningContext.travel:
          categories.add(CoreCategory.socialAndTravel);
          categories.add(CoreCategory.riskAndResources);
      }
    }

    final List<String> activeTopics;
    final trimmedTopic = settings.customTopic.trim();
    if (settings.isTopicRandom || trimmedTopic.isEmpty) {
      final pool = <String>[
        for (final ctx in activeContexts)
          ...(curatedTopicsByContext[ctx] ?? const <String>[]),
      ];
      pool.shuffle(rng);
      activeTopics = pool.take(min(4, pool.length)).toList();
    } else {
      activeTopics = [trimmedTopic];
    }

    return ResolvedPersonalization(
      activeContexts: activeContexts,
      isContextRandom: settings.isContextRandom,
      activeTopics: activeTopics,
      isTopicRandom: settings.isTopicRandom || trimmedTopic.isEmpty,
      recommendedCategories: categories.toList(),
      gender: settings.gender,
    );
  }
}
