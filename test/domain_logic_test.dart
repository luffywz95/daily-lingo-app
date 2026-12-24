import 'dart:math';

import 'package:daily_lingo_app/core/models/enums.dart';
import 'package:daily_lingo_app/core/models/learning_entry.dart';
import 'package:daily_lingo_app/core/models/user_settings.dart';
import 'package:daily_lingo_app/data/llm/llm_response_parser.dart';
import 'package:daily_lingo_app/data/services/notification_service.dart';
import 'package:daily_lingo_app/domain/dictionary_links.dart';
import 'package:daily_lingo_app/domain/personalization_engine.dart';
import 'package:daily_lingo_app/domain/srs_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SrsEngine', () {
    test('progresses intervals and mastery across good/easy/hard ratings', () {
      final now = DateTime(2026, 12, 24, 9, 0);
      var state = ReviewStateSnapshot.initial('item-1');

      state = SrsEngine.calculateNextReview(
        current: state,
        rating: ReviewRating.good,
        now: now,
      );
      expect(state.intervalDays, 1);
      expect(state.repetitions, 1);
      expect(state.masteryStatus, MasteryStatus.learning);

      state = SrsEngine.calculateNextReview(
        current: state,
        rating: ReviewRating.good,
        now: now,
      );
      expect(state.intervalDays, 4);
      expect(state.repetitions, 2);

      state = SrsEngine.calculateNextReview(
        current: state,
        rating: ReviewRating.easy,
        now: now,
      );
      expect(state.masteryStatus, MasteryStatus.mastered);
      expect(state.intervalDays, greaterThanOrEqualTo(7));

      state = SrsEngine.calculateNextReview(
        current: state,
        rating: ReviewRating.hard,
        now: now,
      );
      expect(state.repetitions, 0);
      expect(state.intervalDays, 1);
      expect(state.masteryStatus, MasteryStatus.learning);
    });
  });

  group('DictionaryLinkBuilder', () {
    test('constructs deterministic Cambridge, Oxford, and YouGlish URLs', () {
      final links = DictionaryLinkBuilder.buildLinks(
        headword: '021. hit the road!',
        fallbackPhrase: "Let's hit the road.",
      );
      expect(links.length, 3);
      expect(
        links[0].uri.toString(),
        contains('dictionary.cambridge.org/zht/search/direct/'),
      );
      expect(links[0].uri.toString(), contains('hit+the+road'));
      expect(links[1].uri.toString(), contains('oxfordlearnersdictionaries.com'));
      expect(links[2].uri.toString(), contains('youglish.com/pronounce/'));
    });
  });

  group('PersonalizationEngine', () {
    test('validates daily push count 1-30 with warning above 20', () {
      expect(PersonalizationEngine.validateDailyCount('0').isValid, isFalse);
      expect(PersonalizationEngine.validateDailyCount('31').isValid, isFalse);
      expect(PersonalizationEngine.validateDailyCount('abc').isValid, isFalse);

      final v10 = PersonalizationEngine.validateDailyCount('10');
      expect(v10.isValid, isTrue);
      expect(v10.value, 10);
      expect(v10.warningMessage, isNull);

      final v25 = PersonalizationEngine.validateDailyCount('25');
      expect(v25.isValid, isTrue);
      expect(v25.value, 25);
      expect(v25.warningMessage, isNotNull);
    });

    test('chunks daily counts into safe LLM batches <= 10', () {
      expect(PersonalizationEngine.computeBatchChunks(5), [5]);
      expect(PersonalizationEngine.computeBatchChunks(15), [10, 5]);
      expect(PersonalizationEngine.computeBatchChunks(25), [10, 10, 5]);
    });

    test('enforces mutually exclusive Random rules for 情境 and 主題', () {
      const randomSettings = UserSettings(
        isContextRandom: true,
        selectedContexts: {LearningContext.travel},
        isTopicRandom: true,
        customTopic: '預算控制',
      );
      final resolvedRandom = PersonalizationEngine.resolve(
        randomSettings,
        random: Random(42),
      );
      expect(resolvedRandom.activeContexts.length, 3);
      expect(resolvedRandom.isTopicRandom, isTrue);
      expect(resolvedRandom.activeTopics, isNot(equals(['預算控制'])));

      const pinnedSettings = UserSettings(
        isContextRandom: false,
        selectedContexts: {LearningContext.workplace},
        isTopicRandom: false,
        customTopic: 'IT 營運排查',
      );
      final resolvedPinned = PersonalizationEngine.resolve(pinnedSettings);
      expect(resolvedPinned.activeContexts, [LearningContext.workplace]);
      expect(resolvedPinned.isTopicRandom, isFalse);
      expect(resolvedPinned.activeTopics, ['IT 營運排查']);
    });
  });

  group('LlmResponseParser', () {
    test('parses fenced JSON response cleanly', () {
      const raw = '''
```json
{
  "items": [
    {
      "phrase": "Let's circle back on this.",
      "headword": "circle back",
      "zh_meaning": "我們稍後再回頭討論這件事。",
      "usage_scene": "會議中暫時無法定案時，禮貌延後再追蹤。",
      "dialogues": [
        {"speaker": "A", "english": "Do we have the legal sign-off?", "zh_traditional": "法務簽核了嗎？"},
        {"speaker": "B", "english": "Not yet. Let's circle back on this tomorrow.", "zh_traditional": "還沒，我們明天再回頭討論這件事。"}
      ],
      "register_tag": "職場商務",
      "core_category": "project_execution",
      "context_tag": "workplace",
      "topic_tag": "跨部門對齊與回報"
    }
  ]
}
```
''';
      final items = LlmResponseParser.parseItems(raw);
      expect(items.length, 1);
      expect(items.first.headword, 'circle back');
      expect(items.first.coreCategory, CoreCategory.projectExecution);
      expect(items.first.context, LearningContext.workplace);
      expect(items.first.dialogues.length, 2);
    });
  });

  group('NotificationService.computeDripSchedule', () {
    test('distributes spaced drip slots across waking window', () {
      final slots = NotificationService.computeDripSchedule(
        baseDate: DateTime(2026, 12, 24),
        count: 5,
        startHour: 9,
        endHour: 21,
      );
      expect(slots.length, 5);
      expect(slots.first.hour, 9);
      expect(slots.last.hour, 21);
      expect(slots[2].hour, 15);
    });
  });
}
