import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../core/models/enums.dart';

/// Stores BYOK API keys exclusively in OS Keychain / Keystore.
class SecureKeyStore {
  SecureKeyStore([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  String _keyFor(LlmProviderType provider) => 'byok_api_key_${provider.code}';

  Future<String?> readApiKey(LlmProviderType provider) async {
    try {
      final value = await _storage.read(key: _keyFor(provider));
      final trimmed = value?.trim();
      return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
    } catch (_) {
      return null;
    }
  }

  Future<void> saveApiKey(LlmProviderType provider, String apiKey) async {
    final trimmed = apiKey.trim();
    if (trimmed.isEmpty) {
      await deleteApiKey(provider);
      return;
    }
    await _storage.write(key: _keyFor(provider), value: trimmed);
  }

  Future<void> deleteApiKey(LlmProviderType provider) async {
    await _storage.delete(key: _keyFor(provider));
  }
}
