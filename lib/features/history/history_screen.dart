import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/enums.dart';
import '../../core/models/learning_entry.dart';
import '../../data/db/app_database.dart';
import '../../state/providers.dart';
import '../common/learning_item_card.dart';

class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filter = ref.watch(historyFilterProvider);
    final entriesAsync = ref.watch(historyEntriesProvider);
    final topicsAsync = ref.watch(distinctTopicsProvider);

    final hasActiveFilters = filter.context != null ||
        filter.category != null ||
        filter.topicQuery.isNotEmpty ||
        filter.startDate != null ||
        filter.endDate != null ||
        filter.masteryStatus != null ||
        filter.bookmarkedOnly;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '歷史紀錄',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          if (hasActiveFilters || filter.query.isNotEmpty)
            TextButton(
              onPressed: () {
                _searchController.clear();
                ref.read(historyFilterProvider.notifier).reset();
              },
              child: const Text('清除篩選'),
            ),
        ],
      ),
      body: Column(
        children: [
          // FTS5 Keyword search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: '搜尋英文句子、中文意思、場景、對話或主題...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: filter.query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _searchController.clear();
                          ref
                              .read(historyFilterProvider.notifier)
                              .update(filter.copyWith(query: ''));
                        },
                      )
                    : null,
                isDense: true,
              ),
              onChanged: (value) {
                ref
                    .read(historyFilterProvider.notifier)
                    .update(filter.copyWith(query: value));
              },
            ),
          ),

          // Multi-facet filter row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              children: [
                // Date range filter button
                ActionChip(
                  avatar: const Icon(Icons.date_range_rounded, size: 16),
                  label: Text(_dateFilterLabel(filter)),
                  onPressed: () => _openDateFilterMenu(context, filter),
                ),
                const SizedBox(width: 8),

                // Bookmark filter
                FilterChip(
                  avatar: Icon(
                    filter.bookmarkedOnly
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    size: 16,
                  ),
                  label: const Text('已收藏'),
                  selected: filter.bookmarkedOnly,
                  onSelected: (v) => ref
                      .read(historyFilterProvider.notifier)
                      .update(filter.copyWith(bookmarkedOnly: v)),
                ),
                const SizedBox(width: 8),

                // 情境 chips
                for (final ctx in LearningContext.values) ...[
                  FilterChip(
                    label: Text(ctx.label),
                    selected: filter.context == ctx,
                    onSelected: (selected) =>
                        ref.read(historyFilterProvider.notifier).update(
                              selected
                                  ? filter.copyWith(context: ctx)
                                  : filter.copyWith(clearContext: true),
                            ),
                  ),
                  const SizedBox(width: 6),
                ],

                // 主題 picker
                ActionChip(
                  avatar: const Icon(Icons.tag_rounded, size: 16),
                  label: Text(
                    filter.topicQuery.isEmpty
                        ? '主題'
                        : '主題：${filter.topicQuery}',
                  ),
                  onPressed: () => _openTopicPicker(
                    context,
                    filter,
                    topicsAsync.value ?? const [],
                  ),
                ),
                const SizedBox(width: 6),

                // 核心分類 picker
                ActionChip(
                  avatar: const Icon(Icons.category_outlined, size: 16),
                  label: Text(
                    filter.category == null
                        ? '核心分類'
                        : filter.category!.label,
                  ),
                  onPressed: () => _openCategoryPicker(context, filter),
                ),
                const SizedBox(width: 6),

                // 掌握狀態 picker
                ActionChip(
                  avatar: const Icon(Icons.school_outlined, size: 16),
                  label: Text(
                    filter.masteryStatus == null
                        ? '掌握狀態'
                        : filter.masteryStatus!.label,
                  ),
                  onPressed: () => _openMasteryPicker(context, filter),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Results grouped by pushed_date
          Expanded(
            child: entriesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(child: Text('搜尋失敗：$err')),
              data: (entries) {
                if (entries.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.history_toggle_off_rounded,
                            size: 48,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '找不到符合條件的歷史紀錄',
                            style: theme.textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                // Group by pushedDate
                final grouped = <String, List<LearningEntry>>{};
                for (final e in entries) {
                  grouped.putIfAbsent(e.pushedDate, () => []).add(e);
                }
                final dates = grouped.keys.toList();

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  itemCount: dates.length,
                  itemBuilder: (context, idx) {
                    final date = dates[idx];
                    final items = grouped[date]!;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            children: [
                              Text(
                                date,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '（${items.length} 則）',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        for (final entry in items)
                          Card(
                            margin: const EdgeInsets.only(bottom: 8),
                            child: ListTile(
                              title: Text(
                                entry.phrase,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 2),
                                  Text(entry.zhMeaning),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${entry.context.label} • #${entry.topicTag} • ${entry.reviewState.masteryStatus.label}',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                              trailing: entry.isBookmarked
                                  ? Icon(
                                      Icons.bookmark_rounded,
                                      size: 18,
                                      color: theme.colorScheme.primary,
                                    )
                                  : const Icon(Icons.chevron_right_rounded),
                              onTap: () => _showEntryDetail(context, entry),
                            ),
                          ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _dateFilterLabel(HistoryFilter f) {
    if (f.startDate == null && f.endDate == null) return '推送日期';
    if (f.startDate == f.endDate) return f.startDate!;
    return '${f.startDate ?? ''} ~ ${f.endDate ?? ''}';
  }

  Future<void> _openDateFilterMenu(
    BuildContext context,
    HistoryFilter filter,
  ) async {
    final now = DateTime.now();
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.today_rounded),
                title: const Text('今天'),
                onTap: () {
                  final d = AppDatabase.formatDate(now);
                  ref
                      .read(historyFilterProvider.notifier)
                      .update(filter.copyWith(startDate: d, endDate: d));
                  Navigator.pop(ctx);
                },
              ),
              ListTile(
                leading: const Icon(Icons.view_week_rounded),
                title: const Text('最近 7 天'),
                onTap: () {
                  ref.read(historyFilterProvider.notifier).update(
                        filter.copyWith(
                          startDate: AppDatabase.formatDate(
                            now.subtract(const Duration(days: 6)),
                          ),
                          endDate: AppDatabase.formatDate(now),
                        ),
                      );
                  Navigator.pop(ctx);
                },
              ),
              ListTile(
                leading: const Icon(Icons.calendar_month_rounded),
                title: const Text('最近 30 天'),
                onTap: () {
                  ref.read(historyFilterProvider.notifier).update(
                        filter.copyWith(
                          startDate: AppDatabase.formatDate(
                            now.subtract(const Duration(days: 29)),
                          ),
                          endDate: AppDatabase.formatDate(now),
                        ),
                      );
                  Navigator.pop(ctx);
                },
              ),
              ListTile(
                leading: const Icon(Icons.date_range_rounded),
                title: const Text('自訂日期區間...'),
                onTap: () async {
                  Navigator.pop(ctx);
                  final range = await showDateRangePicker(
                    context: context,
                    firstDate: DateTime(2024),
                    lastDate: now.add(const Duration(days: 1)),
                  );
                  if (range != null) {
                    ref.read(historyFilterProvider.notifier).update(
                          filter.copyWith(
                            startDate: AppDatabase.formatDate(range.start),
                            endDate: AppDatabase.formatDate(range.end),
                          ),
                        );
                  }
                },
              ),
              if (filter.startDate != null || filter.endDate != null)
                ListTile(
                  leading: const Icon(Icons.clear_rounded),
                  title: const Text('清除日期篩選'),
                  onTap: () {
                    ref.read(historyFilterProvider.notifier).update(
                          filter.copyWith(
                            clearStartDate: true,
                            clearEndDate: true,
                          ),
                        );
                    Navigator.pop(ctx);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _openTopicPicker(
    BuildContext context,
    HistoryFilter filter,
    List<String> topics,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                title: const Text('全部主題'),
                selected: filter.topicQuery.isEmpty,
                onTap: () {
                  ref
                      .read(historyFilterProvider.notifier)
                      .update(filter.copyWith(topicQuery: ''));
                  Navigator.pop(ctx);
                },
              ),
              for (final topic in topics)
                ListTile(
                  title: Text('#$topic'),
                  selected: filter.topicQuery == topic,
                  onTap: () {
                    ref
                        .read(historyFilterProvider.notifier)
                        .update(filter.copyWith(topicQuery: topic));
                    Navigator.pop(ctx);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _openCategoryPicker(
    BuildContext context,
    HistoryFilter filter,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                title: const Text('全部核心分類'),
                selected: filter.category == null,
                onTap: () {
                  ref
                      .read(historyFilterProvider.notifier)
                      .update(filter.copyWith(clearCategory: true));
                  Navigator.pop(ctx);
                },
              ),
              for (final cat in CoreCategory.values)
                ListTile(
                  title: Text(cat.label),
                  selected: filter.category == cat,
                  onTap: () {
                    ref
                        .read(historyFilterProvider.notifier)
                        .update(filter.copyWith(category: cat));
                    Navigator.pop(ctx);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _openMasteryPicker(
    BuildContext context,
    HistoryFilter filter,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              ListTile(
                title: const Text('全部掌握狀態'),
                selected: filter.masteryStatus == null,
                onTap: () {
                  ref
                      .read(historyFilterProvider.notifier)
                      .update(filter.copyWith(clearMasteryStatus: true));
                  Navigator.pop(ctx);
                },
              ),
              for (final st in MasteryStatus.values)
                ListTile(
                  title: Text(st.label),
                  selected: filter.masteryStatus == st,
                  onTap: () {
                    ref
                        .read(historyFilterProvider.notifier)
                        .update(filter.copyWith(masteryStatus: st));
                    Navigator.pop(ctx);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  void _showEntryDetail(BuildContext context, LearningEntry entry) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.78,
          maxChildSize: 0.94,
          builder: (_, controller) {
            return ListView(
              controller: controller,
              padding: const EdgeInsets.all(16),
              children: [
                LearningItemCard(entry: entry),
              ],
            );
          },
        );
      },
    );
  }
}
