import '../../core/models/enums.dart';
import '../../domain/personalization_engine.dart';

class PromptBuilder {
  const PromptBuilder._();

  static String buildSystemPrompt() {
    return '''
你是一位專精於「實用會話（Practical Conversation）」的英語教學專家與資深商務溝通教練。
請為繁體中文（香港／台灣自然書面語）學習者生成高質素、實用的日常與職場英語會話表達。

內容風格與難度標準：
1. 難度定位：實用中級（CEFR B1–B2+），自然融合道地口語習語（idioms/slang）與得體的商務表達，語氣沉穩、俐落、有條理。
2. 絕對不要編造任何網址（URL）。只提供乾淨的英文核心詞條 `headword`（例如 `hit the road`、`cut to the chase`），讓應用程式自行安全組裝詞典連結。
3. 每則內容都必須提供兩句自然的 A/B 對話用例，並附精準自然的繁體中文翻譯；其中一句對話必須自然包含該 `phrase`。
4. 嚴格回傳合法 JSON，格式為：
{
  "items": [
    {
      "phrase": "Let's cut to the chase.",
      "headword": "cut to the chase",
      "zh_meaning": "我們直接切入正題吧。",
      "usage_scene": "會議寒暄過後或時間緊迫時，禮貌而果斷地引導雙方聚焦核心議題。",
      "dialogues": [
        {"speaker": "A", "english": "...", "zh_traditional": "..."},
        {"speaker": "B", "english": "...", "zh_traditional": "..."}
      ],
      "register_tag": "職場商務",
      "core_category": "negotiation",
      "context_tag": "workplace",
      "topic_tag": "商務談判與讓步"
    }
  ]
}
`core_category` 必須是以下五者之一：
- negotiation（商務談判與決策推進）
- project_execution（專案管理、執行與問題排查）
- risk_and_resources（局勢評估、風險與資源管控）
- leadership_and_team（團隊協作、領導擔當與人物評價）
- social_and_travel（日常社交寒暄與出行應變）

`context_tag` 必須是以下三者之一：
- daily_life（日常生活）
- workplace（職場溝通）
- travel（旅遊出行）
''';
  }

  static String buildUserPrompt({
    required int count,
    required ResolvedPersonalization personalization,
    required List<String> recentNormalizedPhrases,
  }) {
    final contextLabels = personalization.activeContexts
        .map((c) => '${c.label} (${c.code})')
        .join('、');
    final categoryLabels = personalization.recommendedCategories
        .map((c) => '${c.label} (${c.code})')
        .join('、');
    final topicDesc = personalization.isTopicRandom
        ? '隨機輪換以下與情境相符的主題：${personalization.activeTopics.join("、")}'
        : '聚焦於使用者自訂主題：「${personalization.activeTopics.first}」（同時保持自然對話多樣性）';

    final genderGuidance = personalization.gender == SuitableGender.male
        ? '使用者偏好「男性」視角：語氣自然沉穩、有擔當與幽默感，涵蓋職場領導、協作與日常互動，避免刻板印象。'
        : '使用者偏好「女性」視角：語氣自信俐落、專業且有親和力，同樣自然涵蓋職場領導、協作擔當與日常互動，避免刻板印象。';

    final excludeBlock = recentNormalizedPhrases.isEmpty
        ? '（目前無歷史紀錄）'
        : recentNormalizedPhrases.take(150).join(' | ');

    return '''
請生成 $count 則互不重複的實用英語會話項目。

【個人化設定】
- 目標語言：English
- 適用情境：$contextLabels${personalization.isContextRandom ? '（隨機混合分配）' : ''}
- 主題方向：$topicDesc
- 建議涵蓋核心分類：$categoryLabels
- 視角與語氣微調：$genderGuidance

【請勿重複以下近期已推送過的表達】
$excludeBlock

請只輸出純 JSON 物件（包含 "items" 陣列），不要加入額外說明文字。
''';
  }
}
