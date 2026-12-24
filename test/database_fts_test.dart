import 'package:daily_lingo_app/core/models/enums.dart';
import 'package:daily_lingo_app/data/db/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.seedStarterPackIfEmpty(now: DateTime(2026, 12, 24, 9, 0));
  });

  tearDown(() async {
    await db.close();
  });

  test('seeds starter pack idempotently with 15 items', () async {
    await db.seedStarterPackIfEmpty(now: DateTime(2026, 12, 24, 10, 0));
    final all = await db.searchHistory(const HistoryFilter());
    expect(all.length, 15);
  });

  test('searches via FTS5 for English phrases and Traditional Chinese',
      () async {
    final englishMatches =
        await db.searchHistory(const HistoryFilter(query: 'hit the road'));
    expect(englishMatches.length, 1);
    expect(englishMatches.first.headword, 'hit the road');

    final zhMatches =
        await db.searchHistory(const HistoryFilter(query: '預算'));
    expect(zhMatches.length, greaterThanOrEqualTo(2));
  });

  test('filters history by 情境, 核心分類, date pushed, and bookmarks', () async {
    final travelItems = await db.searchHistory(
      const HistoryFilter(context: LearningContext.travel),
    );
    expect(travelItems.length, 2);

    final negotiationItems = await db.searchHistory(
      const HistoryFilter(category: CoreCategory.negotiation),
    );
    expect(negotiationItems.length, 3);

    final wrongDate = await db.searchHistory(
      const HistoryFilter(startDate: '2026-12-25', endDate: '2026-12-25'),
    );
    expect(wrongDate, isEmpty);

    final firstId = travelItems.first.id;
    await db.toggleBookmark(firstId, true);
    final bookmarked = await db.searchHistory(
      const HistoryFilter(bookmarkedOnly: true),
    );
    expect(bookmarked.length, 1);
    expect(bookmarked.first.id, firstId);
  });

  test('records SM-2 review and updates mastery & due queue', () async {
    final all = await db.searchHistory(const HistoryFilter());
    final target = all.first;

    final next = await db.recordReview(
      target.id,
      ReviewRating.easy,
      now: DateTime(2026, 12, 24, 9, 0),
    );
    expect(next.masteryStatus, MasteryStatus.mastered);

    final mastered = await db.searchHistory(
      const HistoryFilter(masteryStatus: MasteryStatus.mastered),
    );
    expect(mastered.length, 1);
    expect(mastered.first.id, target.id);
  });

  test('exports and imports JSON backup cleanly', () async {
    final exported = await db.exportBackupJson();
    final db2 = AppDatabase(NativeDatabase.memory());
    addTearDown(db2.close);

    final importedCount = await db2.importBackupJson(exported);
    expect(importedCount, 15);
    final restored = await db2.searchHistory(const HistoryFilter());
    expect(restored.length, 15);
  });
}
