import 'package:flutter_tts/flutter_tts.dart';

import '../../core/models/dialogue_line.dart';
import '../../core/models/enums.dart';
import '../../core/models/user_settings.dart';

class TtsVoiceOption {
  const TtsVoiceOption({
    required this.name,
    required this.locale,
    this.genderHint,
  });

  final String name;
  final String locale;
  final String? genderHint;

  String get displayLabel => '$name ($locale)';
}

/// Offline on-device TTS service supporting independent voice selection
/// with automatic default matching to the user's gender setting.
class TtsService {
  TtsService([FlutterTts? tts]) : _tts = tts ?? FlutterTts();

  final FlutterTts _tts;
  bool _initialized = false;

  Future<void> _ensureInit() async {
    if (_initialized) return;
    try {
      await _tts.setSharedInstance(true);
      await _tts.awaitSpeakCompletion(true);
    } catch (_) {
      // Ignore on unsupported platforms/tests.
    }
    _initialized = true;
  }

  Future<List<TtsVoiceOption>> getEnglishVoices() async {
    await _ensureInit();
    try {
      final raw = await _tts.getVoices;
      if (raw is! List) return const [];
      final options = <TtsVoiceOption>[];
      for (final item in raw) {
        if (item is Map) {
          final name = (item['name'] ?? '').toString().trim();
          final locale = (item['locale'] ?? '').toString().trim();
          if (name.isEmpty || !locale.toLowerCase().startsWith('en')) continue;
          final gender = item['gender']?.toString().toLowerCase();
          options.add(
            TtsVoiceOption(
              name: name,
              locale: locale,
              genderHint: gender,
            ),
          );
        }
      }
      options.sort((a, b) => a.displayLabel.compareTo(b.displayLabel));
      return options;
    } catch (_) {
      return const [];
    }
  }

  Future<void> applyVoiceSettings(UserSettings settings) async {
    await _ensureInit();
    try {
      await _tts.setSpeechRate(settings.ttsSpeechRate);
      if (settings.ttsVoiceName != null &&
          settings.ttsVoiceName!.isNotEmpty &&
          settings.ttsVoiceLocale != null &&
          settings.ttsVoiceLocale!.isNotEmpty) {
        await _tts.setVoice({
          'name': settings.ttsVoiceName!,
          'locale': settings.ttsVoiceLocale!,
        });
        return;
      }

      // Default to a device voice matching gender preference if available
      final voices = await getEnglishVoices();
      final preferred = _pickDefaultVoice(voices, settings.gender);
      if (preferred != null) {
        await _tts.setVoice({
          'name': preferred.name,
          'locale': preferred.locale,
        });
      } else {
        await _tts.setLanguage(settings.targetLanguage.defaultLocale);
      }
    } catch (_) {
      // Safe no-op on platforms without TTS engine
    }
  }

  TtsVoiceOption? _pickDefaultVoice(
    List<TtsVoiceOption> voices,
    SuitableGender gender,
  ) {
    if (voices.isEmpty) return null;
    final target = gender == SuitableGender.male ? 'male' : 'female';
    final byGender = voices.where((v) => v.genderHint == target).toList();
    if (byGender.isNotEmpty) return byGender.first;

    final keywords = gender == SuitableGender.male
        ? ['daniel', 'alex', 'aaron', 'arthur', 'male', 'man']
        : ['samantha', 'karen', 'victoria', 'ava', 'female', 'woman'];
    for (final v in voices) {
      final lower = v.name.toLowerCase();
      if (keywords.any(lower.contains)) return v;
    }
    return voices.first;
  }

  Future<void> speakPhrase(String phrase, UserSettings settings) async {
    await stop();
    await applyVoiceSettings(settings);
    try {
      await _tts.speak(phrase);
    } catch (_) {}
  }

  Future<void> speakDialogue(
    List<DialogueLine> lines,
    UserSettings settings,
  ) async {
    await stop();
    await applyVoiceSettings(settings);
    try {
      for (final line in lines) {
        if (line.english.trim().isEmpty) continue;
        await _tts.speak(line.english);
      }
    } catch (_) {}
  }

  Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }
}
