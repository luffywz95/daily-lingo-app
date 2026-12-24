import '../../core/models/learning_entry.dart';
import '../../core/models/user_settings.dart';
import '../../domain/personalization_engine.dart';
import '../db/app_database.dart';
import 'llm_client.dart';
import 'llm_response_parser.dart';
import 'prompt_builder.dart';
import 'secure_key_store.dart';

class GenerationResult {
  const GenerationResult({
    required this.insertedCount,
    required this.requestedCount,
    this.errorMessage,
  });

  final int insertedCount;
  final int requestedCount;
  final String? errorMessage;

  bool get isSuccess => errorMessage == null && insertedCount > 0;
}

class ContentGenerationService {
  ContentGenerationService({
    required AppDatabase database,
    required LlmClient llmClient,
    required SecureKeyStore keyStore,
  })  : _db = database,
        _llm = llmClient,
        _keyStore = keyStore;

  final AppDatabase _db;
  final LlmClient _llm;
  final SecureKeyStore _keyStore;

  Future<GenerationResult> generateDailyBatch({
    required UserSettings settings,
    DateTime? now,
  }) async {
    final targetCount = settings.dailyPushCount.clamp(
      PersonalizationEngine.minDailyCount,
      PersonalizationEngine.maxDailyCount,
    );

    final apiKey = await _keyStore.readApiKey(settings.llmProvider);
    if (apiKey == null || apiKey.isEmpty) {
      return GenerationResult(
        insertedCount: 0,
        requestedCount: targetCount,
        errorMessage: '尚未設定 ${settings.llmProvider.label} API 金鑰。目前可使用內建精選包，或至「設定」填入金鑰以生成每日專屬內容。',
      );
    }

    final config = LlmRequestConfig(
      provider: settings.llmProvider,
      apiKey: apiKey,
      model: settings.llmModel,
      customBaseUrl: settings.customBaseUrl,
    );

    final timestamp = now ?? DateTime.now();
    final todayStr = AppDatabase.formatDate(timestamp);
    final chunks = PersonalizationEngine.computeBatchChunks(targetCount);
    final recentPhrases = await _db.getRecentNormalizedPhrases(limit: 150);
    final exclusionSet = recentPhrases.toSet();
    var totalInserted = 0;

    try {
      for (final chunkSize in chunks) {
        final personalization = PersonalizationEngine.resolve(settings);
        final drafts = await _requestAndParseChunk(
          config: config,
          count: chunkSize,
          personalization: personalization,
          exclusionList: exclusionSet.toList(),
        );

        final uniqueDrafts = <NewLearningItemDraft>[];
        for (final d in drafts) {
          final norm = LearningEntry.normalizePhrase(d.phrase);
          if (norm.isNotEmpty && !exclusionSet.contains(norm)) {
            exclusionSet.add(norm);
            uniqueDrafts.add(d);
          }
        }

        if (uniqueDrafts.isNotEmpty) {
          totalInserted += await _db.insertUniqueItems(
            uniqueDrafts,
            pushedDate: todayStr,
            pushedAt: timestamp,
          );
        }
      }

      // Single backfill attempt if deduplication trimmed the batch
      final missing = targetCount - totalInserted;
      if (missing > 0 && missing <= 10) {
        final personalization = PersonalizationEngine.resolve(settings);
        final backfill = await _requestAndParseChunk(
          config: config,
          count: missing,
          personalization: personalization,
          exclusionList: exclusionSet.toList(),
        );
        totalInserted += await _db.insertUniqueItems(
          backfill,
          pushedDate: todayStr,
          pushedAt: timestamp,
        );
      }

      return GenerationResult(
        insertedCount: totalInserted,
        requestedCount: targetCount,
      );
    } on LlmApiException catch (e) {
      return GenerationResult(
        insertedCount: totalInserted,
        requestedCount: targetCount,
        errorMessage: 'API 呼叫失敗：${e.message}',
      );
    } on LlmParseException catch (e) {
      return GenerationResult(
        insertedCount: totalInserted,
        requestedCount: targetCount,
        errorMessage: '內容格式解析失敗：${e.message}',
      );
    } catch (e) {
      return GenerationResult(
        insertedCount: totalInserted,
        requestedCount: targetCount,
        errorMessage: '生成內容時發生錯誤（可能處於離線狀態）：$e',
      );
    }
  }

  Future<List<NewLearningItemDraft>> _requestAndParseChunk({
    required LlmRequestConfig config,
    required int count,
    required ResolvedPersonalization personalization,
    required List<String> exclusionList,
  }) async {
    final systemPrompt = PromptBuilder.buildSystemPrompt();
    final userPrompt = PromptBuilder.buildUserPrompt(
      count: count,
      personalization: personalization,
      recentNormalizedPhrases: exclusionList,
    );

    final raw = await _llm.completeJson(
      config: config,
      systemPrompt: systemPrompt,
      userPrompt: userPrompt,
    );

    try {
      return LlmResponseParser.parseItems(
        raw,
        fallbackContext: personalization.activeContexts.first,
        fallbackTopic: personalization.activeTopics.first,
      );
    } on LlmParseException {
      // Single retry on malformed JSON
      final retryRaw = await _llm.completeJson(
        config: config,
        systemPrompt: systemPrompt,
        userPrompt: '$userPrompt\n\n注意：請務必僅回傳合法 JSON。',
      );
      return LlmResponseParser.parseItems(
        retryRaw,
        fallbackContext: personalization.activeContexts.first,
        fallbackTopic: personalization.activeTopics.first,
      );
    }
  }
}
