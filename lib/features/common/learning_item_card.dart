import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/models/dialogue_line.dart';
import '../../core/models/enums.dart';
import '../../core/models/learning_entry.dart';
import '../../core/models/user_settings.dart';
import '../../domain/dictionary_links.dart';
import '../../state/providers.dart';

class LearningItemCard extends ConsumerWidget {
  const LearningItemCard({
    super.key,
    required this.entry,
    this.indexNumber,
    this.onBookmarkToggled,
  });

  final LearningEntry entry;
  final int? indexNumber;
  final VoidCallback? onBookmarkToggled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final settings = ref.watch(settingsProvider).value ?? const UserSettings();
    final tts = ref.read(ttsServiceProvider);
    final links = DictionaryLinkBuilder.buildLinks(
      headword: entry.headword,
      fallbackPhrase: entry.phrase,
      targetLanguage: entry.targetLanguage,
    );

    final prefix =
        indexNumber != null ? '${indexNumber.toString().padLeft(3, '0')}. ' : '';

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title row + TTS + Bookmark
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    '$prefix${entry.phrase}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                      height: 1.3,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: '朗讀句子',
                  visualDensity: VisualDensity.compact,
                  onPressed: () => tts.speakPhrase(entry.phrase, settings),
                  icon: const Icon(Icons.volume_up_rounded, size: 20),
                ),
                IconButton(
                  tooltip: entry.isBookmarked ? '取消收藏' : '加入收藏',
                  visualDensity: VisualDensity.compact,
                  onPressed: () async {
                    await ref
                        .read(databaseProvider)
                        .toggleBookmark(entry.id, !entry.isBookmarked);
                    ref.read(historyRefreshTickProvider.notifier).bump();
                    onBookmarkToggled?.call();
                  },
                  icon: Icon(
                    entry.isBookmarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    size: 20,
                    color: entry.isBookmarked
                        ? theme.colorScheme.primary
                        : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Metadata badges
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                _BadgeChip(
                  label: entry.context.label,
                  color: theme.colorScheme.primaryContainer,
                  textColor: theme.colorScheme.onPrimaryContainer,
                ),
                _BadgeChip(
                  label: entry.registerTag,
                  color: theme.colorScheme.secondaryContainer,
                  textColor: theme.colorScheme.onSecondaryContainer,
                ),
                if (entry.topicTag.isNotEmpty)
                  _BadgeChip(
                    label: '#${entry.topicTag}',
                    color: isDark
                        ? const Color(0xFF282D3B)
                        : const Color(0xFFECEFF6),
                    textColor: theme.colorScheme.onSurfaceVariant,
                  ),
                _BadgeChip(
                  label: entry.reviewState.masteryStatus.label,
                  color: _masteryColor(entry.reviewState.masteryStatus, isDark),
                  textColor: theme.colorScheme.onSurface,
                ),
              ],
            ),
            const SizedBox(height: 14),

            // 中文意思
            _BulletRow(
              label: '中文意思',
              content: entry.zhMeaning,
            ),
            const SizedBox(height: 8),

            // 使用場景
            _BulletRow(
              label: '使用場景',
              content: entry.usageScene,
            ),
            const SizedBox(height: 10),

            // 對話用例 header + play dialogue button
            Row(
              children: [
                Text(
                  '•  對話用例：',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  onPressed: () =>
                      tts.speakDialogue(entry.dialogues, settings),
                  icon: const Icon(Icons.play_circle_outline_rounded, size: 17),
                  label: const Text('朗讀對話', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
            const SizedBox(height: 4),

            // Dialogue inset box matching reference screenshot
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF282C37)
                    : const Color(0xFFF1F4FA),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < entry.dialogues.length; i++) ...[
                    if (i > 0) const SizedBox(height: 8),
                    _DialogueLineView(
                      line: entry.dialogues[i],
                      highlightPhrase: entry.phrase,
                      highlightHeadword: entry.headword,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),

            // 參考連結 (Deterministic dictionary links)
            Text(
              '•  參考連結：',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: links.map((link) {
                return ActionChip(
                  avatar: const Icon(Icons.menu_book_rounded, size: 16),
                  label: Text(
                    link.displayLabel,
                    style: const TextStyle(fontSize: 12),
                  ),
                  onPressed: () => _openInAppBrowser(context, link.uri),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),

            // Footer metadata (core category + date pushed)
            Row(
              children: [
                Expanded(
                  child: Text(
                    entry.coreCategory.label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  entry.pushedDate,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openInAppBrowser(BuildContext context, Uri uri) async {
    try {
      final ok = await launchUrl(
        uri,
        mode: LaunchMode.inAppBrowserView,
      );
      if (!ok && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('無法開啟連結：$uri')),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('開啟詞典失敗：$uri')),
        );
      }
    }
  }

  Color _masteryColor(MasteryStatus status, bool isDark) {
    switch (status) {
      case MasteryStatus.unreviewed:
        return isDark ? const Color(0xFF313542) : const Color(0xFFE9ECF2);
      case MasteryStatus.learning:
        return isDark ? const Color(0xFF473A22) : const Color(0xFFFFF0D4);
      case MasteryStatus.mastered:
        return isDark ? const Color(0xFF1F3D2F) : const Color(0xFFD8F3E5);
    }
  }
}

class _BulletRow extends StatelessWidget {
  const _BulletRow({required this.label, required this.content});

  final String label;
  final String content;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RichText(
      text: TextSpan(
        style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
        children: [
          TextSpan(
            text: '•  $label：',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          TextSpan(text: content),
        ],
      ),
    );
  }
}

class _DialogueLineView extends StatelessWidget {
  const _DialogueLineView({
    required this.line,
    required this.highlightPhrase,
    required this.highlightHeadword,
  });

  final DialogueLine line;
  final String highlightPhrase;
  final String highlightHeadword;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseStyle = theme.textTheme.bodyMedium?.copyWith(height: 1.45);
    final spans = _buildHighlightedSpans(line.english, baseStyle);

    return RichText(
      text: TextSpan(
        style: baseStyle,
        children: [
          TextSpan(
            text: '${line.speaker}: ',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          ...spans,
          if (line.zhTraditional.isNotEmpty)
            TextSpan(
              text: '（${line.zhTraditional}）',
              style: baseStyle?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    );
  }

  List<TextSpan> _buildHighlightedSpans(String text, TextStyle? baseStyle) {
    final targets = [
      highlightPhrase.trim(),
      highlightHeadword.trim(),
    ].where((t) => t.length >= 3).toList();

    for (final target in targets) {
      final lowerText = text.toLowerCase();
      final lowerTarget = target.toLowerCase();
      final idx = lowerText.indexOf(lowerTarget);
      if (idx != -1) {
        return [
          if (idx > 0) TextSpan(text: text.substring(0, idx)),
          TextSpan(
            text: text.substring(idx, idx + target.length),
            style: baseStyle?.copyWith(fontWeight: FontWeight.w800),
          ),
          if (idx + target.length < text.length)
            TextSpan(text: text.substring(idx + target.length)),
        ];
      }
    }
    return [TextSpan(text: text)];
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({
    required this.label,
    required this.color,
    required this.textColor,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}
