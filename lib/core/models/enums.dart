enum TargetLanguage {
  english('en', 'English（英語）', 'en-US');

  const TargetLanguage(this.code, this.label, this.defaultLocale);
  final String code;
  final String label;
  final String defaultLocale;

  static TargetLanguage fromCode(String code) {
    return TargetLanguage.values.firstWhere(
      (e) => e.code == code,
      orElse: () => TargetLanguage.english,
    );
  }
}

enum SuitableGender {
  male('male', '男性'),
  female('female', '女性');

  const SuitableGender(this.code, this.label);
  final String code;
  final String label;

  static SuitableGender fromCode(String code) {
    return SuitableGender.values.firstWhere(
      (e) => e.code == code,
      orElse: () => SuitableGender.male,
    );
  }
}

enum LearningContext {
  dailyLife('daily_life', '日常生活'),
  workplace('workplace', '職場溝通'),
  travel('travel', '旅遊出行');

  const LearningContext(this.code, this.label);
  final String code;
  final String label;

  static LearningContext fromCode(String code) {
    return LearningContext.values.firstWhere(
      (e) => e.code == code || e.label == code,
      orElse: () => LearningContext.workplace,
    );
  }
}

enum CoreCategory {
  negotiation('negotiation', '商務談判與決策推進'),
  projectExecution('project_execution', '專案管理、執行與問題排查'),
  riskAndResources('risk_and_resources', '局勢評估、風險與資源管控'),
  leadershipAndTeam('leadership_and_team', '團隊協作、領導擔當與人物評價'),
  socialAndTravel('social_and_travel', '日常社交寒暄與出行應變');

  const CoreCategory(this.code, this.label);
  final String code;
  final String label;

  static CoreCategory fromCode(String code) {
    return CoreCategory.values.firstWhere(
      (e) => e.code == code || e.label == code,
      orElse: () => CoreCategory.socialAndTravel,
    );
  }
}

enum MasteryStatus {
  unreviewed('new', '未複習'),
  learning('learning', '複習中'),
  mastered('mastered', '已掌握');

  const MasteryStatus(this.code, this.label);
  final String code;
  final String label;

  static MasteryStatus fromCode(String code) {
    return MasteryStatus.values.firstWhere(
      (e) => e.code == code,
      orElse: () => MasteryStatus.unreviewed,
    );
  }
}

enum ReviewRating {
  hard('hard', '不熟'),
  good('good', '普通'),
  easy('easy', '熟練');

  const ReviewRating(this.code, this.label);
  final String code;
  final String label;
}

enum LlmProviderType {
  openai('openai', 'OpenAI', 'gpt-4o-mini', 'https://api.openai.com/v1'),
  gemini(
    'gemini',
    'Google Gemini',
    'gemini-2.5-flash',
    'https://generativelanguage.googleapis.com/v1beta',
  ),
  anthropic(
    'anthropic',
    'Anthropic Claude',
    'claude-3-5-haiku-latest',
    'https://api.anthropic.com/v1',
  ),
  customOpenAi(
    'custom_openai',
    '自訂 OpenAI 相容端點',
    'gpt-4o-mini',
    'https://openrouter.ai/api/v1',
  );

  const LlmProviderType(
    this.code,
    this.label,
    this.defaultModel,
    this.defaultBaseUrl,
  );
  final String code;
  final String label;
  final String defaultModel;
  final String defaultBaseUrl;

  static LlmProviderType fromCode(String code) {
    return LlmProviderType.values.firstWhere(
      (e) => e.code == code,
      orElse: () => LlmProviderType.openai,
    );
  }
}

enum PushMode {
  dailyDigest('daily_digest', '每日彙整'),
  spacedDrip('spaced_drip', '分散推送');

  const PushMode(this.code, this.label);
  final String code;
  final String label;

  static PushMode fromCode(String code) {
    return PushMode.values.firstWhere(
      (e) => e.code == code,
      orElse: () => PushMode.dailyDigest,
    );
  }
}

enum ThemePreference {
  system('system', '跟隨系統'),
  dark('dark', '深色模式'),
  light('light', '淺色模式');

  const ThemePreference(this.code, this.label);
  final String code;
  final String label;

  static ThemePreference fromCode(String code) {
    return ThemePreference.values.firstWhere(
      (e) => e.code == code,
      orElse: () => ThemePreference.dark,
    );
  }
}
