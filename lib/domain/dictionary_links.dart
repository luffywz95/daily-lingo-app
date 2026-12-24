import '../core/models/enums.dart';

class DictionaryLink {
  const DictionaryLink({
    required this.providerName,
    required this.displayLabel,
    required this.uri,
  });

  final String providerName;
  final String displayLabel;
  final Uri uri;
}

/// Deterministic dictionary URL builder so AI-hallucinated URLs never break.
class DictionaryLinkBuilder {
  const DictionaryLinkBuilder._();

  static List<DictionaryLink> buildLinks({
    required String headword,
    required String fallbackPhrase,
    TargetLanguage targetLanguage = TargetLanguage.english,
  }) {
    final cleaned = sanitizeHeadword(
      headword.trim().isNotEmpty ? headword : fallbackPhrase,
    );
    final encoded = Uri.encodeQueryComponent(cleaned);

    switch (targetLanguage) {
      case TargetLanguage.english:
        return [
          DictionaryLink(
            providerName: 'Cambridge',
            displayLabel: 'Cambridge Dictionary: $cleaned',
            uri: Uri.parse(
              'https://dictionary.cambridge.org/zht/search/direct/?datasetsearch=english-chinese-traditional&q=$encoded',
            ),
          ),
          DictionaryLink(
            providerName: 'Oxford',
            displayLabel: 'Oxford Learner\'s',
            uri: Uri.parse(
              'https://www.oxfordlearnersdictionaries.com/search/english/?q=$encoded',
            ),
          ),
          DictionaryLink(
            providerName: 'YouGlish',
            displayLabel: 'YouGlish 真人發音',
            uri: Uri.parse(
              'https://youglish.com/pronounce/${Uri.encodeComponent(cleaned)}/english',
            ),
          ),
        ];
    }
  }

  static String sanitizeHeadword(String raw) {
    final stripped = raw
        .replaceAll(RegExp(r'^\d+\.\s*'), '')
        .replaceAll(RegExp(r'[.?!,;:"()]+'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return stripped.isEmpty ? raw.trim() : stripped;
  }
}
