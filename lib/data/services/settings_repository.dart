import 'package:shared_preferences/shared_preferences.dart';

import '../../core/models/enums.dart';
import '../../core/models/user_settings.dart';

class SettingsRepository {
  SettingsRepository([SharedPreferences? prefs]) : _prefs = prefs;

  SharedPreferences? _prefs;

  Future<SharedPreferences> _getPrefs() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<UserSettings> load() async {
    final p = await _getPrefs();
    final contextCodes = p.getStringList('selected_contexts') ?? const [];
    final selectedContexts =
        contextCodes.map(LearningContext.fromCode).toSet();

    final provider =
        LlmProviderType.fromCode(p.getString('llm_provider') ?? 'openai');
    return UserSettings(
      targetLanguage:
          TargetLanguage.fromCode(p.getString('target_language') ?? 'en'),
      dailyPushCount: (p.getInt('daily_push_count') ?? 10).clamp(1, 30),
      gender: SuitableGender.fromCode(p.getString('gender') ?? 'male'),
      ttsVoiceName: p.getString('tts_voice_name'),
      ttsVoiceLocale: p.getString('tts_voice_locale'),
      ttsSpeechRate: (p.getDouble('tts_speech_rate') ?? 0.48).clamp(0.25, 0.8),
      selectedContexts: selectedContexts,
      isContextRandom: p.getBool('is_context_random') ?? true,
      customTopic: p.getString('custom_topic') ?? '',
      isTopicRandom: p.getBool('is_topic_random') ?? true,
      pushMode: PushMode.fromCode(p.getString('push_mode') ?? 'daily_digest'),
      digestHour: (p.getInt('digest_hour') ?? 9).clamp(0, 23),
      digestMinute: (p.getInt('digest_minute') ?? 0).clamp(0, 59),
      dripStartHour: (p.getInt('drip_start_hour') ?? 9).clamp(0, 22),
      dripEndHour: (p.getInt('drip_end_hour') ?? 21).clamp(1, 23),
      notificationsEnabled: p.getBool('notifications_enabled') ?? true,
      llmProvider: provider,
      llmModel: p.getString('llm_model') ?? provider.defaultModel,
      customBaseUrl: p.getString('custom_base_url') ?? '',
      themePreference:
          ThemePreference.fromCode(p.getString('theme_preference') ?? 'dark'),
    );
  }

  Future<void> save(UserSettings settings) async {
    final p = await _getPrefs();
    await Future.wait([
      p.setString('target_language', settings.targetLanguage.code),
      p.setInt('daily_push_count', settings.dailyPushCount),
      p.setString('gender', settings.gender.code),
      if (settings.ttsVoiceName != null)
        p.setString('tts_voice_name', settings.ttsVoiceName!)
      else
        p.remove('tts_voice_name'),
      if (settings.ttsVoiceLocale != null)
        p.setString('tts_voice_locale', settings.ttsVoiceLocale!)
      else
        p.remove('tts_voice_locale'),
      p.setDouble('tts_speech_rate', settings.ttsSpeechRate),
      p.setStringList(
        'selected_contexts',
        settings.selectedContexts.map((e) => e.code).toList(),
      ),
      p.setBool('is_context_random', settings.isContextRandom),
      p.setString('custom_topic', settings.customTopic),
      p.setBool('is_topic_random', settings.isTopicRandom),
      p.setString('push_mode', settings.pushMode.code),
      p.setInt('digest_hour', settings.digestHour),
      p.setInt('digest_minute', settings.digestMinute),
      p.setInt('drip_start_hour', settings.dripStartHour),
      p.setInt('drip_end_hour', settings.dripEndHour),
      p.setBool('notifications_enabled', settings.notificationsEnabled),
      p.setString('llm_provider', settings.llmProvider.code),
      p.setString('llm_model', settings.llmModel),
      p.setString('custom_base_url', settings.customBaseUrl),
      p.setString('theme_preference', settings.themePreference.code),
    ]);
  }
}
