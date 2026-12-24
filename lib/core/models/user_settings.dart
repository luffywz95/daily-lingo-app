import 'enums.dart';

class UserSettings {
  const UserSettings({
    this.targetLanguage = TargetLanguage.english,
    this.dailyPushCount = 10,
    this.gender = SuitableGender.male,
    this.ttsVoiceName,
    this.ttsVoiceLocale,
    this.ttsSpeechRate = 0.48,
    this.selectedContexts = const {},
    this.isContextRandom = true,
    this.customTopic = '',
    this.isTopicRandom = true,
    this.pushMode = PushMode.dailyDigest,
    this.digestHour = 9,
    this.digestMinute = 0,
    this.dripStartHour = 9,
    this.dripEndHour = 21,
    this.notificationsEnabled = true,
    this.llmProvider = LlmProviderType.openai,
    this.llmModel = 'gpt-4o-mini',
    this.customBaseUrl = '',
    this.themePreference = ThemePreference.dark,
  });

  final TargetLanguage targetLanguage;
  final int dailyPushCount;
  final SuitableGender gender;
  final String? ttsVoiceName;
  final String? ttsVoiceLocale;
  final double ttsSpeechRate;
  final Set<LearningContext> selectedContexts;
  final bool isContextRandom;
  final String customTopic;
  final bool isTopicRandom;
  final PushMode pushMode;
  final int digestHour;
  final int digestMinute;
  final int dripStartHour;
  final int dripEndHour;
  final bool notificationsEnabled;
  final LlmProviderType llmProvider;
  final String llmModel;
  final String customBaseUrl;
  final ThemePreference themePreference;

  UserSettings copyWith({
    TargetLanguage? targetLanguage,
    int? dailyPushCount,
    SuitableGender? gender,
    String? ttsVoiceName,
    bool clearTtsVoice = false,
    String? ttsVoiceLocale,
    double? ttsSpeechRate,
    Set<LearningContext>? selectedContexts,
    bool? isContextRandom,
    String? customTopic,
    bool? isTopicRandom,
    PushMode? pushMode,
    int? digestHour,
    int? digestMinute,
    int? dripStartHour,
    int? dripEndHour,
    bool? notificationsEnabled,
    LlmProviderType? llmProvider,
    String? llmModel,
    String? customBaseUrl,
    ThemePreference? themePreference,
  }) {
    return UserSettings(
      targetLanguage: targetLanguage ?? this.targetLanguage,
      dailyPushCount: dailyPushCount ?? this.dailyPushCount,
      gender: gender ?? this.gender,
      ttsVoiceName: clearTtsVoice ? null : (ttsVoiceName ?? this.ttsVoiceName),
      ttsVoiceLocale:
          clearTtsVoice ? null : (ttsVoiceLocale ?? this.ttsVoiceLocale),
      ttsSpeechRate: ttsSpeechRate ?? this.ttsSpeechRate,
      selectedContexts: selectedContexts ?? this.selectedContexts,
      isContextRandom: isContextRandom ?? this.isContextRandom,
      customTopic: customTopic ?? this.customTopic,
      isTopicRandom: isTopicRandom ?? this.isTopicRandom,
      pushMode: pushMode ?? this.pushMode,
      digestHour: digestHour ?? this.digestHour,
      digestMinute: digestMinute ?? this.digestMinute,
      dripStartHour: dripStartHour ?? this.dripStartHour,
      dripEndHour: dripEndHour ?? this.dripEndHour,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      llmProvider: llmProvider ?? this.llmProvider,
      llmModel: llmModel ?? this.llmModel,
      customBaseUrl: customBaseUrl ?? this.customBaseUrl,
      themePreference: themePreference ?? this.themePreference,
    );
  }
}
