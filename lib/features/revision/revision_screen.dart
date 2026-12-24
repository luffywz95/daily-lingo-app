import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/enums.dart';
import '../../core/models/learning_entry.dart';
import '../../core/models/user_settings.dart';
import '../../state/providers.dart';
import '../common/learning_item_card.dart';

class RevisionScreen extends ConsumerStatefulWidget {
  const RevisionScreen({super.key});

  @override
  ConsumerState<RevisionScreen> createState() => _RevisionScreenState();
}

class _RevisionScreenState extends ConsumerState<RevisionScreen> {
  bool _isFlipped = false;
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filter = ref.watch(revisionFilterProvider);
    final queueAsync = ref.watch(revisionQueueProvider);
    final settings = ref.watch(settingsProvider).value ?? const UserSettings();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '複習卡片',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: Column(
        children: [
          // Mode & Context filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _modeChip('due', '今日到期', filter),
                const SizedBox(width: 8),
                _modeChip('unmastered', '未掌握', filter),
                const SizedBox(width: 8),
                _modeChip('bookmarked', '已收藏', filter),
                const SizedBox(width: 8),
                _modeChip('all', '全部項目', filter),
                const SizedBox(width: 12),
                for (final ctx in LearningContext.values) ...[
                  FilterChip(
                    label: Text(ctx.label),
                    selected: filter.context == ctx,
                    onSelected: (selected) {
                      setState(() {
                        _currentIndex = 0;
                        _isFlipped = false;
                      });
                      ref.read(revisionFilterProvider.notifier).update(
                            selected
                                ? filter.copyWith(context: ctx)
                                : filter.copyWith(clearContext: true),
                          );
                    },
                  ),
                  const SizedBox(width: 6),
                ],
              ],
            ),
          ),

          Expanded(
            child: queueAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(child: Text('載入複習佇列失敗：$err')),
              data: (queue) {
                if (queue.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.verified_rounded,
                            size: 56,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '目前此篩選條件下沒有待複習項目！',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '可以切換至「全部項目」或「已收藏」持續強化記憶。',
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final safeIndex = _currentIndex.clamp(0, queue.length - 1);
                final entry = queue[safeIndex];

                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  children: [
                    Row(
                      children: [
                        Text(
                          '進度：${safeIndex + 1} / ${queue.length}',
                          style: theme.textTheme.labelLarge,
                        ),
                        const Spacer(),
                        Text(
                          '間隔 ${entry.reviewState.intervalDays} 天・次數 ${entry.reviewState.repetitions}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Flashcard front or flipped full card
                    if (!_isFlipped)
                      _FlashcardFront(
                        entry: entry,
                        onSpeak: () => ref
                            .read(ttsServiceProvider)
                            .speakPhrase(entry.phrase, settings),
                        onFlip: () => setState(() => _isFlipped = true),
                      )
                    else ...[
                      LearningItemCard(entry: entry),
                      const SizedBox(height: 10),
                      Text(
                        '你的掌握程度？（SM-2 自動安排下次複習）',
                        style: theme.textTheme.labelMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: theme.colorScheme.error,
                              ),
                              onPressed: () =>
                                  _rate(entry, ReviewRating.hard, queue.length),
                              child: const Text('不熟\n(明天再練)',
                                  textAlign: TextAlign.center),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton.tonal(
                              onPressed: () =>
                                  _rate(entry, ReviewRating.good, queue.length),
                              child: const Text('普通\n(標準間隔)',
                                  textAlign: TextAlign.center),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton(
                              onPressed: () =>
                                  _rate(entry, ReviewRating.easy, queue.length),
                              child: const Text('熟練\n(拉長間隔)',
                                  textAlign: TextAlign.center),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _modeChip(String mode, String label, RevisionFilterState filter) {
    return ChoiceChip(
      label: Text(label),
      selected: filter.mode == mode,
      onSelected: (_) {
        setState(() {
          _currentIndex = 0;
          _isFlipped = false;
        });
        ref
            .read(revisionFilterProvider.notifier)
            .update(filter.copyWith(mode: mode));
      },
    );
  }

  Future<void> _rate(
    LearningEntry entry,
    ReviewRating rating,
    int queueLength,
  ) async {
    final next =
        await ref.read(databaseProvider).recordReview(entry.id, rating);
    ref.read(historyRefreshTickProvider.notifier).bump();
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 2),
        content: Text('已記錄「${rating.label}」— 下次複習：${next.intervalDays} 天後'),
      ),
    );
    setState(() {
      _isFlipped = false;
      if (_currentIndex + 1 < queueLength) {
        _currentIndex += 1;
      } else {
        _currentIndex = 0;
      }
    });
  }
}

class _FlashcardFront extends StatelessWidget {
  const _FlashcardFront({
    required this.entry,
    required this.onSpeak,
    required this.onFlip,
  });

  final LearningEntry entry;
  final VoidCallback onSpeak;
  final VoidCallback onFlip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onFlip,
      child: Card(
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 260),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${entry.context.label} • ${entry.registerTag}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                entry.phrase,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: onSpeak,
                icon: const Icon(Icons.volume_up_rounded),
                label: const Text('聽發音'),
              ),
              const SizedBox(height: 24),
              Text(
                '點擊卡片翻面查看中文意思、場景與對話用例',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
