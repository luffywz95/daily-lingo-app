import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/enums.dart';
import '../../core/models/user_settings.dart';
import '../../data/llm/llm_client.dart';
import '../../domain/personalization_engine.dart';
import '../../state/providers.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _apiKeyController = TextEditingController();
  final _modelController = TextEditingController();
  final _baseUrlController = TextEditingController();
  final _dailyCountController = TextEditingController();
  final _topicController = TextEditingController();

  bool _obscureApiKey = true;
  bool _testingConnection = false;
  bool _controllersSeeded = false;
  LlmProviderType? _loadedKeyProvider;
  String? _dailyCountError;
  String? _dailyCountWarning;

  @override
  void dispose() {
    _apiKeyController.dispose();
    _modelController.dispose();
    _baseUrlController.dispose();
    _dailyCountController.dispose();
    _topicController.dispose();
    super.dispose();
  }

  Future<void> _loadKeyForProvider(LlmProviderType provider) async {
    _loadedKeyProvider = provider;
    final key = await ref.read(secureKeyStoreProvider).readApiKey(provider);
    if (!mounted) return;
    _apiKeyController.text = key ?? '';
  }

  void _syncControllers(UserSettings settings) {
    if (!_controllersSeeded) {
      _modelController.text = settings.llmModel;
      _baseUrlController.text = settings.customBaseUrl;
      _dailyCountController.text = settings.dailyPushCount.toString();
      _topicController.text = settings.customTopic;
      _controllersSeeded = true;
    }
    if (_loadedKeyProvider != settings.llmProvider) {
      _loadKeyForProvider(settings.llmProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsAsync = ref.watch(settingsProvider);
    final voicesAsync = ref.watch(availableTtsVoicesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '設定',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: settingsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('載入設定失敗：$err')),
        data: (settings) {
          _syncControllers(settings);
          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              // 1. BYOK API Key & Provider
              _SectionHeader(
                title: 'AI 模型與金鑰（BYOK）',
                subtitle: '金鑰僅加密儲存於本機 Keychain / Keystore，不會上傳至任何第三方伺服器。',
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DropdownButtonFormField<LlmProviderType>(
                        initialValue: settings.llmProvider,
                        decoration: const InputDecoration(labelText: 'AI 供應商'),
                        items: LlmProviderType.values
                            .map(
                              (p) => DropdownMenuItem(
                                value: p,
                                child: Text(p.label),
                              ),
                            )
                            .toList(),
                        onChanged: (provider) async {
                          if (provider == null) return;
                          _modelController.text = provider.defaultModel;
                          final updated = settings.copyWith(
                            llmProvider: provider,
                            llmModel: provider.defaultModel,
                            customBaseUrl: provider == LlmProviderType.customOpenAi
                                ? (settings.customBaseUrl.isEmpty
                                    ? provider.defaultBaseUrl
                                    : settings.customBaseUrl)
                                : '',
                          );
                          _baseUrlController.text = updated.customBaseUrl;
                          await ref
                              .read(settingsProvider.notifier)
                              .updateSettings(updated);
                          await _loadKeyForProvider(provider);
                        },
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _apiKeyController,
                        obscureText: _obscureApiKey,
                        decoration: InputDecoration(
                          labelText: '${settings.llmProvider.label} API Key',
                          hintText: '請輸入你的 API 金鑰',
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureApiKey
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                            onPressed: () => setState(
                              () => _obscureApiKey = !_obscureApiKey,
                            ),
                          ),
                        ),
                        onChanged: (val) => ref
                            .read(secureKeyStoreProvider)
                            .saveApiKey(settings.llmProvider, val),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _modelController,
                        decoration: InputDecoration(
                          labelText: '模型名稱',
                          hintText: settings.llmProvider.defaultModel,
                        ),
                        onSubmitted: (val) => _saveSettings(
                          settings.copyWith(llmModel: val.trim()),
                        ),
                        onChanged: (val) => _saveSettings(
                          settings.copyWith(llmModel: val.trim()),
                        ),
                      ),
                      if (settings.llmProvider ==
                          LlmProviderType.customOpenAi) ...[
                        const SizedBox(height: 12),
                        TextField(
                          controller: _baseUrlController,
                          decoration: const InputDecoration(
                            labelText: '自訂 Base URL',
                            hintText: 'https://openrouter.ai/api/v1',
                          ),
                          onChanged: (val) => _saveSettings(
                            settings.copyWith(customBaseUrl: val.trim()),
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          FilledButton.tonalIcon(
                            onPressed: _testingConnection
                                ? null
                                : () => _testConnection(settings),
                            icon: _testingConnection
                                ? const SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.verified_user_outlined,
                                    size: 18),
                            label: Text(_testingConnection ? '驗證中...' : '驗證連線'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // 2. Language & Daily Push Count
              const _SectionHeader(title: '語言與每日推送設定'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DropdownButtonFormField<TargetLanguage>(
                        initialValue: settings.targetLanguage,
                        decoration: const InputDecoration(
                          labelText: '學習語言（目前支援英語，未來可擴充）',
                        ),
                        items: TargetLanguage.values
                            .map(
                              (l) => DropdownMenuItem(
                                value: l,
                                child: Text(l.label),
                              ),
                            )
                            .toList(),
                        onChanged: (lang) {
                          if (lang != null) {
                            _saveSettings(
                              settings.copyWith(targetLanguage: lang),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      Text(
                        '每日推送則數（1–30）',
                        style: theme.textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: PersonalizationEngine.quickPresets.map((n) {
                          return ChoiceChip(
                            label: Text('$n 則'),
                            selected: settings.dailyPushCount == n,
                            onSelected: (_) {
                              _dailyCountController.text = n.toString();
                              setState(() {
                                _dailyCountError = null;
                                _dailyCountWarning = null;
                              });
                              _saveSettings(
                                settings.copyWith(dailyPushCount: n),
                              );
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _dailyCountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: '自訂每日則數',
                          hintText: '輸入 1 至 30',
                          errorText: _dailyCountError,
                          helperText: _dailyCountWarning,
                          helperStyle: TextStyle(
                            color: theme.colorScheme.tertiary,
                          ),
                        ),
                        onChanged: (raw) {
                          final v =
                              PersonalizationEngine.validateDailyCount(raw);
                          setState(() {
                            _dailyCountError = v.errorMessage;
                            _dailyCountWarning = v.warningMessage;
                          });
                          if (v.isValid && v.value != null) {
                            _saveSettings(
                              settings.copyWith(dailyPushCount: v.value!),
                            );
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('開啟本地學習通知'),
                        value: settings.notificationsEnabled,
                        onChanged: (v) => _saveSettings(
                          settings.copyWith(notificationsEnabled: v),
                        ),
                      ),
                      if (settings.notificationsEnabled) ...[
                        SegmentedButton<PushMode>(
                          segments: PushMode.values
                              .map(
                                (m) => ButtonSegment(
                                  value: m,
                                  label: Text(m.label),
                                ),
                              )
                              .toList(),
                          selected: {settings.pushMode},
                          onSelectionChanged: (sel) => _saveSettings(
                            settings.copyWith(pushMode: sel.first),
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (settings.pushMode == PushMode.dailyDigest)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.schedule_rounded),
                            title: const Text('每日彙整通知時間'),
                            trailing: Text(
                              '${settings.digestHour.toString().padLeft(2, '0')}:${settings.digestMinute.toString().padLeft(2, '0')}',
                              style: theme.textTheme.titleMedium,
                            ),
                            onTap: () async {
                              final picked = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay(
                                  hour: settings.digestHour,
                                  minute: settings.digestMinute,
                                ),
                              );
                              if (picked != null) {
                                _saveSettings(
                                  settings.copyWith(
                                    digestHour: picked.hour,
                                    digestMinute: picked.minute,
                                  ),
                                );
                              }
                            },
                          )
                        else
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<int>(
                                  initialValue: settings.dripStartHour,
                                  decoration: const InputDecoration(
                                    labelText: '開始時段',
                                  ),
                                  items: List.generate(
                                    23,
                                    (h) => DropdownMenuItem(
                                      value: h,
                                      child: Text(
                                        '${h.toString().padLeft(2, '0')}:00',
                                      ),
                                    ),
                                  ),
                                  onChanged: (h) {
                                    if (h != null) {
                                      _saveSettings(
                                        settings.copyWith(dripStartHour: h),
                                      );
                                    }
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: DropdownButtonFormField<int>(
                                  initialValue: settings.dripEndHour,
                                  decoration: const InputDecoration(
                                    labelText: '結束時段',
                                  ),
                                  items: List.generate(
                                    23,
                                    (i) => i + 1,
                                  )
                                      .map(
                                        (h) => DropdownMenuItem(
                                          value: h,
                                          child: Text(
                                            '${h.toString().padLeft(2, '0')}:00',
                                          ),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (h) {
                                    if (h != null) {
                                      _saveSettings(
                                        settings.copyWith(dripEndHour: h),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // 3. Personalization: Gender, TTS Voice, 情境, 主題
              const _SectionHeader(title: '個人化內容與語音'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('適用性別（語氣與視角微調）', style: theme.textTheme.labelLarge),
                      const SizedBox(height: 8),
                      SegmentedButton<SuitableGender>(
                        segments: SuitableGender.values
                            .map(
                              (g) => ButtonSegment(
                                value: g,
                                label: Text(g.label),
                              ),
                            )
                            .toList(),
                        selected: {settings.gender},
                        onSelectionChanged: (sel) => _saveSettings(
                          settings.copyWith(gender: sel.first),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Independent TTS Voice selection
                      Text('朗讀語音（可獨立於性別設定自由選擇）',
                          style: theme.textTheme.labelLarge),
                      const SizedBox(height: 8),
                      voicesAsync.when(
                        loading: () => const LinearProgressIndicator(),
                        error: (_, _) => const Text('使用系統預設英語語音'),
                        data: (voices) {
                          final currentKey = settings.ttsVoiceName != null &&
                                  settings.ttsVoiceLocale != null
                              ? '${settings.ttsVoiceName}|${settings.ttsVoiceLocale}'
                              : '';
                          final validItems = <DropdownMenuItem<String>>[
                            const DropdownMenuItem(
                              value: '',
                              child: Text('自動跟隨性別預設語音'),
                            ),
                            ...voices.map(
                              (v) => DropdownMenuItem(
                                value: '${v.name}|${v.locale}',
                                child: Text(
                                  v.displayLabel,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ];
                          final selectedVal = validItems.any(
                                  (item) => item.value == currentKey)
                              ? currentKey
                              : '';

                          return DropdownButtonFormField<String>(
                            initialValue: selectedVal,
                            isExpanded: true,
                            decoration: const InputDecoration(
                              labelText: '發音語音 (TTS Voice)',
                            ),
                            items: validItems,
                            onChanged: (val) {
                              if (val == null || val.isEmpty) {
                                _saveSettings(
                                  settings.copyWith(clearTtsVoice: true),
                                );
                              } else {
                                final parts = val.split('|');
                                _saveSettings(
                                  settings.copyWith(
                                    ttsVoiceName: parts.first,
                                    ttsVoiceLocale: parts.last,
                                  ),
                                );
                              }
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Text('語速'),
                          Expanded(
                            child: Slider(
                              value: settings.ttsSpeechRate,
                              min: 0.3,
                              max: 0.7,
                              divisions: 8,
                              label: settings.ttsSpeechRate.toStringAsFixed(2),
                              onChanged: (rate) => _saveSettings(
                                settings.copyWith(ttsSpeechRate: rate),
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: '試聽語音',
                            icon: const Icon(Icons.volume_up_rounded),
                            onPressed: () => ref
                                .read(ttsServiceProvider)
                                .speakPhrase(
                                  "Let's hit the road.",
                                  settings,
                                ),
                          ),
                        ],
                      ),
                      const Divider(height: 24),

                      // 情境 (multi-select + mutually exclusive Random)
                      Text(
                        '情境（複選；選擇 Random 會清除單項並隨機混合）',
                        style: theme.textTheme.labelLarge,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          FilterChip(
                            label: const Text('Random（隨機）'),
                            selected: settings.isContextRandom,
                            onSelected: (selected) {
                              if (selected) {
                                _saveSettings(
                                  settings.copyWith(
                                    isContextRandom: true,
                                    selectedContexts: const {},
                                  ),
                                );
                              } else {
                                _saveSettings(
                                  settings.copyWith(
                                    isContextRandom: false,
                                    selectedContexts: {
                                      LearningContext.workplace,
                                    },
                                  ),
                                );
                              }
                            },
                          ),
                          for (final ctx in LearningContext.values)
                            FilterChip(
                              label: Text(ctx.label),
                              selected: !settings.isContextRandom &&
                                  settings.selectedContexts.contains(ctx),
                              onSelected: (selected) {
                                final next = Set<LearningContext>.from(
                                  settings.isContextRandom
                                      ? <LearningContext>{}
                                      : settings.selectedContexts,
                                );
                                if (selected) {
                                  next.add(ctx);
                                } else {
                                  next.remove(ctx);
                                }
                                if (next.isEmpty) {
                                  _saveSettings(
                                    settings.copyWith(
                                      isContextRandom: true,
                                      selectedContexts: const {},
                                    ),
                                  );
                                } else {
                                  _saveSettings(
                                    settings.copyWith(
                                      isContextRandom: false,
                                      selectedContexts: next,
                                    ),
                                  );
                                }
                              },
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // 主題 (free-text + Random toggle)
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('主題使用 Random（隨機輪換）'),
                        subtitle: const Text('開啟後將自動依據所選情境輪換精選子主題'),
                        value: settings.isTopicRandom,
                        onChanged: (v) => _saveSettings(
                          settings.copyWith(isTopicRandom: v),
                        ),
                      ),
                      TextField(
                        controller: _topicController,
                        enabled: !settings.isTopicRandom,
                        decoration: InputDecoration(
                          labelText: '自訂主題（Free-text）',
                          hintText: settings.isTopicRandom
                              ? '已啟用隨機輪換主題'
                              : '例如：商務談判、IT 營運排查、預算控制',
                        ),
                        onChanged: (val) => _saveSettings(
                          settings.copyWith(customTopic: val),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // 4. Appearance & Backup
              const _SectionHeader(title: '外觀與資料備份（同步就緒）'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SegmentedButton<ThemePreference>(
                        segments: ThemePreference.values
                            .map(
                              (t) => ButtonSegment(
                                value: t,
                                label: Text(t.label),
                              ),
                            )
                            .toList(),
                        selected: {settings.themePreference},
                        onSelectionChanged: (sel) => _saveSettings(
                          settings.copyWith(themePreference: sel.first),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _exportBackup(context),
                              icon: const Icon(Icons.download_rounded, size: 18),
                              label: const Text('匯出 JSON 備份'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _importBackupDialog(context),
                              icon: const Icon(Icons.upload_rounded, size: 18),
                              label: const Text('匯入備份'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _saveSettings(UserSettings next) async {
    await ref.read(settingsProvider.notifier).updateSettings(next);
  }

  Future<void> _testConnection(UserSettings settings) async {
    setState(() => _testingConnection = true);
    try {
      final key = _apiKeyController.text.trim();
      await ref
          .read(secureKeyStoreProvider)
          .saveApiKey(settings.llmProvider, key);
      final msg = await ref.read(llmClientProvider).testConnection(
            LlmRequestConfig(
              provider: settings.llmProvider,
              apiKey: key,
              model: _modelController.text.trim(),
              customBaseUrl: _baseUrlController.text.trim(),
            ),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('驗證失敗：$e')),
      );
    } finally {
      if (mounted) setState(() => _testingConnection = false);
    }
  }

  Future<void> _exportBackup(BuildContext context) async {
    final jsonText = await ref.read(databaseProvider).exportBackupJson();
    await Clipboard.setData(ClipboardData(text: jsonText));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('已將完整學習與複習資料（JSON）複製到剪貼簿')),
    );
  }

  Future<void> _importBackupDialog(BuildContext context) async {
    final controller = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('匯入 JSON 備份'),
        content: TextField(
          controller: controller,
          maxLines: 6,
          decoration: const InputDecoration(
            hintText: '請貼上先前匯出的 JSON 備份內容...',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('匯入'),
          ),
        ],
      ),
    );
    if (confirmed != true || controller.text.trim().isEmpty) return;
    try {
      final count = await ref
          .read(databaseProvider)
          .importBackupJson(controller.text.trim());
      ref.read(historyRefreshTickProvider.notifier).bump();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('已成功匯入 $count 則歷史紀錄')),
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('匯入失敗：$e')),
      );
    }
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.primary,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
