import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

import '../../core/models/dialogue_line.dart';
import '../../core/models/enums.dart';
import '../../core/models/learning_entry.dart';
import '../../domain/srs_engine.dart';
import '../seed/starter_pack.dart';

part 'app_database.g.dart';

class LearningItems extends Table {
  TextColumn get id => text()();
  TextColumn get targetLanguage => text().withDefault(const Constant('en'))();
  TextColumn get phrase => text()();
  TextColumn get normalizedPhrase => text().unique()();
  TextColumn get headword => text()();
  TextColumn get zhMeaning => text()();
  TextColumn get usageScene => text()();
  TextColumn get dialogueJson => text()();
  TextColumn get registerTag => text()();
  TextColumn get coreCategory => text()();
  TextColumn get contextTag => text()();
  TextColumn get topicTag => text()();
  TextColumn get pushedDate => text()(); // YYYY-MM-DD
  DateTimeColumn get pushedAt => dateTime()();
  TextColumn get source => text().withDefault(const Constant('llm'))();
  BoolColumn get isBookmarked => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class ReviewStates extends Table {
  TextColumn get itemId =>
      text().references(LearningItems, #id, onDelete: KeyAction.cascade)();
  TextColumn get masteryStatus => text().withDefault(const Constant('new'))();
  RealColumn get easeFactor => real().withDefault(const Constant(2.5))();
  IntColumn get intervalDays => integer().withDefault(const Constant(0))();
  IntColumn get repetitions => integer().withDefault(const Constant(0))();
  DateTimeColumn get nextReviewAt => dateTime().nullable()();
  DateTimeColumn get lastReviewedAt => dateTime().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {itemId};
}

class HistoryFilter {
  const HistoryFilter({
    this.query = '',
    this.context,
    this.topicQuery = '',
    this.category,
    this.startDate,
    this.endDate,
    this.masteryStatus,
    this.bookmarkedOnly = false,
  });

  final String query;
  final LearningContext? context;
  final String topicQuery;
  final CoreCategory? category;
  final String? startDate; // YYYY-MM-DD
  final String? endDate; // YYYY-MM-DD
  final MasteryStatus? masteryStatus;
  final bool bookmarkedOnly;

  HistoryFilter copyWith({
    String? query,
    LearningContext? context,
    bool clearContext = false,
    String? topicQuery,
    CoreCategory? category,
    bool clearCategory = false,
    String? startDate,
    bool clearStartDate = false,
    String? endDate,
    bool clearEndDate = false,
    MasteryStatus? masteryStatus,
    bool clearMasteryStatus = false,
    bool? bookmarkedOnly,
  }) {
    return HistoryFilter(
      query: query ?? this.query,
      context: clearContext ? null : (context ?? this.context),
      topicQuery: topicQuery ?? this.topicQuery,
      category: clearCategory ? null : (category ?? this.category),
      startDate: clearStartDate ? null : (startDate ?? this.startDate),
      endDate: clearEndDate ? null : (endDate ?? this.endDate),
      masteryStatus:
          clearMasteryStatus ? null : (masteryStatus ?? this.masteryStatus),
      bookmarkedOnly: bookmarkedOnly ?? this.bookmarkedOnly,
    );
  }
}

class NewLearningItemDraft {
  const NewLearningItemDraft({
    required this.phrase,
    required this.headword,
    required this.zhMeaning,
    required this.usageScene,
    required this.dialogues,
    required this.registerTag,
    required this.coreCategory,
    required this.context,
    required this.topicTag,
    this.targetLanguage = TargetLanguage.english,
    this.source = 'llm',
  });

  final String phrase;
  final String headword;
  final String zhMeaning;
  final String usageScene;
  final List<DialogueLine> dialogues;
  final String registerTag;
  final CoreCategory coreCategory;
  final LearningContext context;
  final String topicTag;
  final TargetLanguage targetLanguage;
  final String source;
}

@DriftDatabase(tables: [LearningItems, ReviewStates])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  static const _uuid = Uuid();
  static final _dateFmt = DateFormat('yyyy-MM-dd');

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createIndexesAndFts();
        },
      );

  Future<void> _createIndexesAndFts() async {
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_learning_items_pushed_date ON learning_items (pushed_date DESC);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_learning_items_context ON learning_items (context_tag);',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_review_states_next_review ON review_states (next_review_at);',
    );
    await customStatement('''
      CREATE VIRTUAL TABLE IF NOT EXISTS learning_items_fts USING fts5(
        item_id UNINDEXED,
        phrase,
        zh_meaning,
        usage_scene,
        dialogue_json,
        topic_tag,
        context_tag,
        core_category
      );
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS learning_items_ai AFTER INSERT ON learning_items BEGIN
        INSERT INTO learning_items_fts(item_id, phrase, zh_meaning, usage_scene, dialogue_json, topic_tag, context_tag, core_category)
        VALUES (new.id, new.phrase, new.zh_meaning, new.usage_scene, new.dialogue_json, new.topic_tag, new.context_tag, new.core_category);
      END;
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS learning_items_ad AFTER DELETE ON learning_items BEGIN
        DELETE FROM learning_items_fts WHERE item_id = old.id;
      END;
    ''');
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS learning_items_au AFTER UPDATE ON learning_items BEGIN
        DELETE FROM learning_items_fts WHERE item_id = old.id;
        INSERT INTO learning_items_fts(item_id, phrase, zh_meaning, usage_scene, dialogue_json, topic_tag, context_tag, core_category)
        VALUES (new.id, new.phrase, new.zh_meaning, new.usage_scene, new.dialogue_json, new.topic_tag, new.context_tag, new.core_category);
      END;
    ''');
  }

  static String formatDate(DateTime date) => _dateFmt.format(date);

  Future<void> seedStarterPackIfEmpty({DateTime? now}) async {
    final existingCount = await (select(learningItems)..limit(1)).get();
    if (existingCount.isNotEmpty) return;

    final timestamp = now ?? DateTime.now();
    final todayStr = formatDate(timestamp);
    final drafts = kStarterPackItems
        .map(
          (item) => NewLearningItemDraft(
            phrase: item.phrase,
            headword: item.headword,
            zhMeaning: item.zhMeaning,
            usageScene: item.usageScene,
            dialogues: item.dialogues,
            registerTag: item.registerTag,
            coreCategory: item.coreCategory,
            context: item.context,
            topicTag: item.topicTag,
            source: 'starter_pack',
          ),
        )
        .toList();

    await insertUniqueItems(
      drafts,
      pushedDate: todayStr,
      pushedAt: timestamp,
    );
  }

  Future<List<String>> getRecentNormalizedPhrases({int limit = 150}) async {
    final rows = await (select(learningItems)
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.pushedAt)])
          ..limit(limit))
        .get();
    return rows.map((e) => e.normalizedPhrase).toList();
  }

  Future<int> insertUniqueItems(
    List<NewLearningItemDraft> drafts, {
    String? pushedDate,
    DateTime? pushedAt,
  }) async {
    final now = pushedAt ?? DateTime.now();
    final dateStr = pushedDate ?? formatDate(now);
    var inserted = 0;

    await transaction(() async {
      for (final draft in drafts) {
        final normalized = LearningEntry.normalizePhrase(draft.phrase);
        if (normalized.isEmpty) continue;

        final exists = await (select(learningItems)
              ..where((t) => t.normalizedPhrase.equals(normalized)))
            .getSingleOrNull();
        if (exists != null) continue;

        final id = _uuid.v4();
        await into(learningItems).insert(
          LearningItemsCompanion.insert(
            id: id,
            targetLanguage: Value(draft.targetLanguage.code),
            phrase: draft.phrase.trim(),
            normalizedPhrase: normalized,
            headword: draft.headword.trim().isNotEmpty
                ? draft.headword.trim()
                : draft.phrase.trim(),
            zhMeaning: draft.zhMeaning.trim(),
            usageScene: draft.usageScene.trim(),
            dialogueJson: LearningEntry.encodeDialogues(draft.dialogues),
            registerTag: draft.registerTag.trim(),
            coreCategory: draft.coreCategory.code,
            contextTag: draft.context.code,
            topicTag: draft.topicTag.trim(),
            pushedDate: dateStr,
            pushedAt: now,
            source: Value(draft.source),
            createdAt: now,
            updatedAt: now,
          ),
        );
        await into(reviewStates).insert(
          ReviewStatesCompanion.insert(
            itemId: id,
            nextReviewAt: Value(now),
            updatedAt: now,
          ),
        );
        inserted += 1;
      }
    });

    return inserted;
  }

  Stream<List<LearningEntry>> watchEntriesForDate(String pushedDate) {
    final query = select(learningItems).join([
      leftOuterJoin(
        reviewStates,
        reviewStates.itemId.equalsExp(learningItems.id),
      ),
    ])
      ..where(
        learningItems.pushedDate.equals(pushedDate) &
            learningItems.deletedAt.isNull(),
      )
      ..orderBy([OrderingTerm.asc(learningItems.createdAt)]);

    return query.watch().map((rows) => rows.map(_mapJoinedRow).toList());
  }

  Future<List<LearningEntry>> searchHistory(HistoryFilter filter) async {
    final whereClauses = <String>['li.deleted_at IS NULL'];
    final variables = <Variable<Object>>[];

    final trimmedQuery = filter.query.trim();
    if (trimmedQuery.isNotEmpty) {
      final ftsTerms = _buildFtsQuery(trimmedQuery);
      final likePattern = '%$trimmedQuery%';
      if (ftsTerms != null) {
        whereClauses.add(
          '(li.id IN (SELECT item_id FROM learning_items_fts WHERE learning_items_fts MATCH ?) '
          'OR li.phrase LIKE ? OR li.zh_meaning LIKE ? OR li.usage_scene LIKE ? OR li.dialogue_json LIKE ? OR li.topic_tag LIKE ?)',
        );
        variables.addAll([
          Variable.withString(ftsTerms),
          Variable.withString(likePattern),
          Variable.withString(likePattern),
          Variable.withString(likePattern),
          Variable.withString(likePattern),
          Variable.withString(likePattern),
        ]);
      } else {
        whereClauses.add(
          '(li.phrase LIKE ? OR li.zh_meaning LIKE ? OR li.usage_scene LIKE ? OR li.dialogue_json LIKE ? OR li.topic_tag LIKE ?)',
        );
        variables.addAll([
          Variable.withString(likePattern),
          Variable.withString(likePattern),
          Variable.withString(likePattern),
          Variable.withString(likePattern),
          Variable.withString(likePattern),
        ]);
      }
    }

    if (filter.context != null) {
      whereClauses.add('li.context_tag = ?');
      variables.add(Variable.withString(filter.context!.code));
    }

    if (filter.topicQuery.trim().isNotEmpty) {
      whereClauses.add('li.topic_tag LIKE ?');
      variables.add(Variable.withString('%${filter.topicQuery.trim()}%'));
    }

    if (filter.category != null) {
      whereClauses.add('li.core_category = ?');
      variables.add(Variable.withString(filter.category!.code));
    }

    if (filter.startDate != null && filter.startDate!.isNotEmpty) {
      whereClauses.add('li.pushed_date >= ?');
      variables.add(Variable.withString(filter.startDate!));
    }

    if (filter.endDate != null && filter.endDate!.isNotEmpty) {
      whereClauses.add('li.pushed_date <= ?');
      variables.add(Variable.withString(filter.endDate!));
    }

    if (filter.masteryStatus != null) {
      whereClauses.add("COALESCE(rs.mastery_status, 'new') = ?");
      variables.add(Variable.withString(filter.masteryStatus!.code));
    }

    if (filter.bookmarkedOnly) {
      whereClauses.add('li.is_bookmarked = 1');
    }

    final sql = '''
      SELECT li.*,
             rs.item_id AS rs_item_id,
             rs.mastery_status AS rs_mastery_status,
             rs.ease_factor AS rs_ease_factor,
             rs.interval_days AS rs_interval_days,
             rs.repetitions AS rs_repetitions,
             rs.next_review_at AS rs_next_review_at,
             rs.last_reviewed_at AS rs_last_reviewed_at
      FROM learning_items li
      LEFT JOIN review_states rs ON rs.item_id = li.id
      WHERE ${whereClauses.join(' AND ')}
      ORDER BY li.pushed_date DESC, li.pushed_at DESC
    ''';

    final rows = await customSelect(
      sql,
      variables: variables,
      readsFrom: {learningItems, reviewStates},
    ).get();

    return rows.map(_mapRawRow).toList();
  }

  Future<List<LearningEntry>> getRevisionQueue({
    required String mode, // 'due' | 'unmastered' | 'bookmarked' | 'all'
    LearningContext? context,
    String? topicQuery,
    DateTime? now,
  }) async {
    final current = now ?? DateTime.now();
    final all = await searchHistory(
      HistoryFilter(
        context: context,
        topicQuery: topicQuery ?? '',
        bookmarkedOnly: mode == 'bookmarked',
      ),
    );

    switch (mode) {
      case 'due':
        return all.where((entry) {
          final next = entry.reviewState.nextReviewAt;
          return next == null || !next.isAfter(current);
        }).toList();
      case 'unmastered':
        return all
            .where((e) => e.reviewState.masteryStatus != MasteryStatus.mastered)
            .toList();
      case 'bookmarked':
      case 'all':
      default:
        return all;
    }
  }

  Future<List<String>> getDistinctTopics() async {
    final rows = await customSelect(
      'SELECT DISTINCT topic_tag FROM learning_items WHERE deleted_at IS NULL AND topic_tag != "" ORDER BY topic_tag ASC',
      readsFrom: {learningItems},
    ).get();
    return rows.map((r) => r.read<String>('topic_tag')).toList();
  }

  Future<void> toggleBookmark(String itemId, bool isBookmarked) async {
    await (update(learningItems)..where((t) => t.id.equals(itemId))).write(
      LearningItemsCompanion(
        isBookmarked: Value(isBookmarked),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<ReviewStateSnapshot> recordReview(
    String itemId,
    ReviewRating rating, {
    DateTime? now,
  }) async {
    final existing = await (select(reviewStates)
          ..where((t) => t.itemId.equals(itemId)))
        .getSingleOrNull();
    final currentSnapshot = existing == null
        ? ReviewStateSnapshot.initial(itemId)
        : ReviewStateSnapshot(
            itemId: existing.itemId,
            masteryStatus: MasteryStatus.fromCode(existing.masteryStatus),
            easeFactor: existing.easeFactor,
            intervalDays: existing.intervalDays,
            repetitions: existing.repetitions,
            nextReviewAt: existing.nextReviewAt,
            lastReviewedAt: existing.lastReviewedAt,
          );

    final next = SrsEngine.calculateNextReview(
      current: currentSnapshot,
      rating: rating,
      now: now,
    );

    final timestamp = now ?? DateTime.now();
    await into(reviewStates).insertOnConflictUpdate(
      ReviewStatesCompanion(
        itemId: Value(itemId),
        masteryStatus: Value(next.masteryStatus.code),
        easeFactor: Value(next.easeFactor),
        intervalDays: Value(next.intervalDays),
        repetitions: Value(next.repetitions),
        nextReviewAt: Value(next.nextReviewAt),
        lastReviewedAt: Value(next.lastReviewedAt),
        updatedAt: Value(timestamp),
      ),
    );
    return next;
  }

  /// Sync-ready JSON export for backup / migration.
  Future<String> exportBackupJson() async {
    final items = await select(learningItems).get();
    final reviews = await select(reviewStates).get();
    final payload = {
      'schema_version': schemaVersion,
      'exported_at': DateTime.now().toIso8601String(),
      'learning_items': items.map((e) => e.toJson()).toList(),
      'review_states': reviews.map((e) => e.toJson()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<int> importBackupJson(String jsonString) async {
    final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
    final rawItems = (decoded['learning_items'] as List? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();
    final rawReviews = (decoded['review_states'] as List? ?? const [])
        .whereType<Map<String, dynamic>>()
        .toList();

    var imported = 0;
    await transaction(() async {
      for (final itemJson in rawItems) {
        final item = LearningItem.fromJson(itemJson);
        await into(learningItems).insertOnConflictUpdate(item.toCompanion(true));
        imported += 1;
      }
      for (final reviewJson in rawReviews) {
        final review = ReviewState.fromJson(reviewJson);
        await into(reviewStates)
            .insertOnConflictUpdate(review.toCompanion(true));
      }
    });
    return imported;
  }

  String? _buildFtsQuery(String input) {
    final tokens = input
        .replaceAll(RegExp(r'[^\w\s]'), ' ')
        .split(RegExp(r'\s+'))
        .where((t) => t.length >= 2)
        .toList();
    if (tokens.isEmpty) return null;
    return tokens.map((t) => '$t*').join(' AND ');
  }

  LearningEntry _mapJoinedRow(TypedResult row) {
    final item = row.readTable(learningItems);
    final review = row.readTableOrNull(reviewStates);
    return LearningEntry(
      id: item.id,
      targetLanguage: TargetLanguage.fromCode(item.targetLanguage),
      phrase: item.phrase,
      normalizedPhrase: item.normalizedPhrase,
      headword: item.headword,
      zhMeaning: item.zhMeaning,
      usageScene: item.usageScene,
      dialogues: LearningEntry.decodeDialogues(item.dialogueJson),
      registerTag: item.registerTag,
      coreCategory: CoreCategory.fromCode(item.coreCategory),
      context: LearningContext.fromCode(item.contextTag),
      topicTag: item.topicTag,
      pushedDate: item.pushedDate,
      pushedAt: item.pushedAt,
      source: item.source,
      isBookmarked: item.isBookmarked,
      reviewState: review == null
          ? ReviewStateSnapshot.initial(item.id)
          : ReviewStateSnapshot(
              itemId: review.itemId,
              masteryStatus: MasteryStatus.fromCode(review.masteryStatus),
              easeFactor: review.easeFactor,
              intervalDays: review.intervalDays,
              repetitions: review.repetitions,
              nextReviewAt: review.nextReviewAt,
              lastReviewedAt: review.lastReviewedAt,
            ),
    );
  }

  LearningEntry _mapRawRow(QueryRow row) {
    final id = row.read<String>('id');
    return LearningEntry(
      id: id,
      targetLanguage: TargetLanguage.fromCode(row.read<String>('target_language')),
      phrase: row.read<String>('phrase'),
      normalizedPhrase: row.read<String>('normalized_phrase'),
      headword: row.read<String>('headword'),
      zhMeaning: row.read<String>('zh_meaning'),
      usageScene: row.read<String>('usage_scene'),
      dialogues: LearningEntry.decodeDialogues(row.read<String>('dialogue_json')),
      registerTag: row.read<String>('register_tag'),
      coreCategory: CoreCategory.fromCode(row.read<String>('core_category')),
      context: LearningContext.fromCode(row.read<String>('context_tag')),
      topicTag: row.read<String>('topic_tag'),
      pushedDate: row.read<String>('pushed_date'),
      pushedAt: row.read<DateTime>('pushed_at'),
      source: row.read<String>('source'),
      isBookmarked: row.read<bool>('is_bookmarked'),
      reviewState: ReviewStateSnapshot(
        itemId: id,
        masteryStatus: MasteryStatus.fromCode(
          row.readNullable<String>('rs_mastery_status') ?? 'new',
        ),
        easeFactor: row.readNullable<double>('rs_ease_factor') ?? 2.5,
        intervalDays: row.readNullable<int>('rs_interval_days') ?? 0,
        repetitions: row.readNullable<int>('rs_repetitions') ?? 0,
        nextReviewAt: row.readNullable<DateTime>('rs_next_review_at'),
        lastReviewedAt: row.readNullable<DateTime>('rs_last_reviewed_at'),
      ),
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'daily_lingo.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
