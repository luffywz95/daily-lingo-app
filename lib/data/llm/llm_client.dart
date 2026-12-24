import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/models/enums.dart';

class LlmApiException implements Exception {
  const LlmApiException(this.message, {this.statusCode});
  final String message;
  final int? statusCode;

  @override
  String toString() => statusCode != null
      ? 'LlmApiException($statusCode): $message'
      : 'LlmApiException: $message';
}

class LlmRequestConfig {
  const LlmRequestConfig({
    required this.provider,
    required this.apiKey,
    required this.model,
    this.customBaseUrl = '',
  });

  final LlmProviderType provider;
  final String apiKey;
  final String model;
  final String customBaseUrl;

  String get effectiveModel =>
      model.trim().isNotEmpty ? model.trim() : provider.defaultModel;

  String get effectiveBaseUrl {
    final raw = customBaseUrl.trim().isNotEmpty
        ? customBaseUrl.trim()
        : provider.defaultBaseUrl;
    return raw.endsWith('/') ? raw.substring(0, raw.length - 1) : raw;
  }
}

class LlmClient {
  LlmClient({http.Client? httpClient}) : _http = httpClient ?? http.Client();

  final http.Client _http;

  Future<String> completeJson({
    required LlmRequestConfig config,
    required String systemPrompt,
    required String userPrompt,
    Duration timeout = const Duration(seconds: 60),
  }) async {
    if (config.apiKey.trim().isEmpty) {
      throw const LlmApiException('尚未設定 API 金鑰，請先至「設定」頁面輸入。');
    }

    switch (config.provider) {
      case LlmProviderType.openai:
      case LlmProviderType.customOpenAi:
        return _callOpenAiCompatible(
          config: config,
          systemPrompt: systemPrompt,
          userPrompt: userPrompt,
          timeout: timeout,
        );
      case LlmProviderType.gemini:
        return _callGemini(
          config: config,
          systemPrompt: systemPrompt,
          userPrompt: userPrompt,
          timeout: timeout,
        );
      case LlmProviderType.anthropic:
        return _callAnthropic(
          config: config,
          systemPrompt: systemPrompt,
          userPrompt: userPrompt,
          timeout: timeout,
        );
    }
  }

  Future<String> testConnection(LlmRequestConfig config) async {
    final reply = await completeJson(
      config: config,
      systemPrompt: 'Reply with a tiny JSON object: {"status":"ok"}',
      userPrompt: 'Ping',
      timeout: const Duration(seconds: 20),
    );
    if (reply.trim().isEmpty) {
      throw const LlmApiException('連線成功但模型未回傳內容');
    }
    return '連線驗證成功（${config.provider.label} / ${config.effectiveModel}）';
  }

  Future<String> _callOpenAiCompatible({
    required LlmRequestConfig config,
    required String systemPrompt,
    required String userPrompt,
    required Duration timeout,
  }) async {
    final uri = Uri.parse('${config.effectiveBaseUrl}/chat/completions');
    final body = <String, dynamic>{
      'model': config.effectiveModel,
      'temperature': 0.7,
      'messages': [
        {'role': 'system', 'content': systemPrompt},
        {'role': 'user', 'content': userPrompt},
      ],
      if (config.provider == LlmProviderType.openai)
        'response_format': {'type': 'json_object'},
    };

    final response = await _http
        .post(
          uri,
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer ${config.apiKey}',
          },
          body: jsonEncode(body),
        )
        .timeout(timeout);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw LlmApiException(
        _extractErrorMessage(response.body),
        statusCode: response.statusCode,
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final choices = decoded['choices'] as List?;
    if (choices == null || choices.isEmpty) {
      throw const LlmApiException('OpenAI 回傳格式異常（缺少 choices）');
    }
    final content =
        (choices.first as Map<String, dynamic>)['message']?['content'];
    if (content is! String || content.trim().isEmpty) {
      throw const LlmApiException('模型回傳空白內容');
    }
    return content;
  }

  Future<String> _callGemini({
    required LlmRequestConfig config,
    required String systemPrompt,
    required String userPrompt,
    required Duration timeout,
  }) async {
    final uri = Uri.parse(
      '${config.effectiveBaseUrl}/models/${config.effectiveModel}:generateContent?key=${Uri.encodeQueryComponent(config.apiKey)}',
    );
    final body = {
      'systemInstruction': {
        'parts': [
          {'text': systemPrompt},
        ],
      },
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': userPrompt},
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.7,
        'responseMimeType': 'application/json',
      },
    };

    final response = await _http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(body),
        )
        .timeout(timeout);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw LlmApiException(
        _extractErrorMessage(response.body),
        statusCode: response.statusCode,
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final candidates = decoded['candidates'] as List?;
    if (candidates == null || candidates.isEmpty) {
      throw const LlmApiException('Gemini 回傳格式異常（缺少 candidates）');
    }
    final parts =
        (candidates.first as Map<String, dynamic>)['content']?['parts'] as List?;
    if (parts == null || parts.isEmpty) {
      throw const LlmApiException('Gemini 回傳空白內容');
    }
    return parts
        .whereType<Map<String, dynamic>>()
        .map((p) => p['text'] as String? ?? '')
        .join('\n');
  }

  Future<String> _callAnthropic({
    required LlmRequestConfig config,
    required String systemPrompt,
    required String userPrompt,
    required Duration timeout,
  }) async {
    final uri = Uri.parse('${config.effectiveBaseUrl}/messages');
    final body = {
      'model': config.effectiveModel,
      'max_tokens': 4096,
      'temperature': 0.7,
      'system': systemPrompt,
      'messages': [
        {'role': 'user', 'content': userPrompt},
      ],
    };

    final response = await _http
        .post(
          uri,
          headers: {
            'Content-Type': 'application/json',
            'x-api-key': config.apiKey,
            'anthropic-version': '2023-06-01',
          },
          body: jsonEncode(body),
        )
        .timeout(timeout);

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw LlmApiException(
        _extractErrorMessage(response.body),
        statusCode: response.statusCode,
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final content = decoded['content'] as List?;
    if (content == null || content.isEmpty) {
      throw const LlmApiException('Anthropic 回傳格式異常（缺少 content）');
    }
    return content
        .whereType<Map<String, dynamic>>()
        .map((b) => b['text'] as String? ?? '')
        .join('\n');
  }

  String _extractErrorMessage(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        final err = decoded['error'];
        if (err is Map<String, dynamic> && err['message'] is String) {
          return err['message'] as String;
        }
        if (err is String) return err;
        if (decoded['message'] is String) return decoded['message'] as String;
      }
    } catch (_) {}
    return body.length > 200 ? '${body.substring(0, 200)}...' : body;
  }
}
