import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/models/enums.dart';
import '../core/models/learning_entry.dart';
import '../core/models/user_settings.dart';
import '../data/db/app_database.dart';
import '../data/llm/content_generation_service.dart';
import '../data/llm/llm_client.dart';
import '../data/llm/secure_key_store.dart';
import '../data/services/notification_service.dart';
import '../data/services/settings_repository.dart';
import '../data/services/tts_service.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository();
});

final secureKeyStoreProvider = Provider<SecureKeyStore>((ref) {
  return SecureKeyStore();
});

final llmClientProvider = Provider<LlmClient>((ref) {
  return LlmClient();
});

final ttsServiceProvider = Provider<TtsService>((ref) {
  return TtsService();
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

final contentGenerationServiceProvider =
    Provider<ContentGenerationService>((ref) {
  return ContentGenerationService(
    database: ref.watch(databaseProvider),
    llmClient: ref.watch(llmClientProvider),
    keyStore: ref.watch(secureKeyStoreProvider),
  );
});

class SettingsNotifier extends AsyncNotifier<UserSettings> {
  @override
  Future<UserSettings> build() async {
    return ref.read(settingsRepositoryProvider).load();
  }

  Future<void> updateSettings(UserSettings next) async {
    state = AsyncData(next);
    await ref.read(settingsRepositoryProvider).save(next);
    await ref.read(notificationServiceProvider).rescheduleAll(settings: next);
  }
}

final settingsProvider =
    AsyncNotifierProvider<SettingsNotifier, UserSettings>(SettingsNotifier.new);

class GenerationUiState {
  const GenerationUiState({
    this.isGenerating = false,
    this.lastError,
    this.lastSuccessMessage,
  });

  final bool isGenerating;
  final String? lastError;
  final String? lastSuccessMessage;
}

class GenerationController extends Notifier<GenerationUiState> {
  @override
  GenerationUiState build() => const GenerationUiState();

  Future<void> generateToday() async {
    if (state.isGenerating) return;
    state = const GenerationUiState(isGenerating: true);

    final settings =
        ref.read(settingsProvider).value ?? const UserSettings();
    final service = ref.read(contentGenerationServiceProvider);
    final result = await service.generateDailyBatch(settings: settings);

    if (result.errorMessage != null) {
      state = GenerationUiState(
        isGenerating: false,
        lastError: result.errorMessage,
      );
    } else {
      state = GenerationUiState(
        isGenerating: false,
        lastSuccessMessage: '已成功生成 ${result.insertedCount} 則今日實用會話！',
      );
      final todayStr = AppDatabase.formatDate(DateTime.now());
      final todayItems = await ref
          .read(databaseProvider)
          .searchHistory(HistoryFilter(startDate: todayStr, endDate: todayStr));
      await ref.read(notificationServiceProvider).rescheduleAll(
            settings: settings,
            todayEntries: todayItems,
          );
    }
  }

  void clearMessages() {
    state = const GenerationUiState();
  }
}

final generationControllerProvider =
    NotifierProvider<GenerationController, GenerationUiState>(
  GenerationController.new,
);

final todayEntriesProvider = StreamProvider<List<LearningEntry>>((ref) {
  final db = ref.watch(databaseProvider);
  final todayStr = AppDatabase.formatDate(DateTime.now());
  return db.watchEntriesForDate(todayStr);
});

class HistoryFilterNotifier extends Notifier<HistoryFilter> {
  @override
  HistoryFilter build() => const HistoryFilter();

  void update(HistoryFilter next) => state = next;

  void reset() => state = const HistoryFilter();
}

final historyFilterProvider =
    NotifierProvider<HistoryFilterNotifier, HistoryFilter>(
  HistoryFilterNotifier.new,
);

final historyRefreshTickProvider =
    NotifierProvider<_TickNotifier, int>(_TickNotifier.new);

class _TickNotifier extends Notifier<int> {
  @override
  int build() => 0;
  void bump() => state = state + 1;
}

final historyEntriesProvider = FutureProvider<List<LearningEntry>>((ref) async {
  ref.watch(historyRefreshTickProvider);
  final db = ref.watch(databaseProvider);
  final filter = ref.watch(historyFilterProvider);
  return db.searchHistory(filter);
});

final distinctTopicsProvider = FutureProvider<List<String>>((ref) async {
  ref.watch(historyRefreshTickProvider);
  return ref.watch(databaseProvider).getDistinctTopics();
});

class RevisionFilterState {
  const RevisionFilterState({
    this.mode = 'due',
    this.context,
    this.topicQuery = '',
  });

  final String mode; // 'due' | 'unmastered' | 'bookmarked' | 'all'
  final LearningContext? context;
  final String topicQuery;

  RevisionFilterState copyWith({
    String? mode,
    LearningContext? context,
    bool clearContext = false,
    String? topicQuery,
  }) {
    return RevisionFilterState(
      mode: mode ?? this.mode,
      context: clearContext ? null : (context ?? this.context),
      topicQuery: topicQuery ?? this.topicQuery,
    );
  }
}

class RevisionFilterNotifier extends Notifier<RevisionFilterState> {
  @override
  RevisionFilterState build() => const RevisionFilterState();

  void update(RevisionFilterState next) => state = next;
}

final revisionFilterProvider =
    NotifierProvider<RevisionFilterNotifier, RevisionFilterState>(
  RevisionFilterNotifier.new,
);

final revisionQueueProvider = FutureProvider<List<LearningEntry>>((ref) async {
  ref.watch(historyRefreshTickProvider);
  final db = ref.watch(databaseProvider);
  final filter = ref.watch(revisionFilterProvider);
  return db.getRevisionQueue(
    mode: filter.mode,
    context: filter.context,
    topicQuery: filter.topicQuery,
  );
});

final availableTtsVoicesProvider = FutureProvider<List<TtsVoiceOption>>((ref) {
  return ref.watch(ttsServiceProvider).getEnglishVoices();
});
