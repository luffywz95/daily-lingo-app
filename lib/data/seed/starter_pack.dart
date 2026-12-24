import '../../core/models/dialogue_line.dart';
import '../../core/models/enums.dart';

class SeedLearningItem {
  const SeedLearningItem({
    required this.phrase,
    required this.headword,
    required this.zhMeaning,
    required this.usageScene,
    required this.dialogues,
    required this.registerTag,
    required this.coreCategory,
    required this.context,
    required this.topicTag,
  });

  final String phrase;
  final String headword;
  final String zhMeaning;
  final String usageScene;
  final List<DialogueLine> dialogues;
  final String registerTag;
  final CoreCategory coreCategory;
  final LearningContext context;
  final String topicTag;
}

/// Curated built-in starter pack spanning all 5 core baseline categories
/// and all 3 contexts so the app is immediately usable before entering an API key.
const List<SeedLearningItem> kStarterPackItems = [
  SeedLearningItem(
    phrase: "Let's hit the road.",
    headword: 'hit the road',
    zhMeaning: '我們出發／上路吧。',
    usageScene: '準備開車出發、離開聚會或展開一段行程時的道地口語，語氣俐落。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'Everyone got their bags?',
        zhTraditional: '大家都拿好行李了嗎？',
      ),
      DialogueLine(
        speaker: 'B',
        english: "Yeah, we're all set. Let's hit the road.",
        zhTraditional: '嗯，都準備好了。我們出發吧。',
      ),
    ],
    registerTag: '道地口語',
    coreCategory: CoreCategory.socialAndTravel,
    context: LearningContext.travel,
    topicTag: '出發與道別寒暄',
  ),
  SeedLearningItem(
    phrase: "Let's cut to the chase.",
    headword: 'cut to the chase',
    zhMeaning: '我們直接切入正題吧。',
    usageScene: '會議寒暄過後或時間緊迫時，禮貌而果斷地引導雙方聚焦核心議題。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'Thanks for jumping on this call on short notice.',
        zhTraditional: '謝謝你臨時抽空加入這通電話。',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "No problem. Since we only have twenty minutes, let's cut to the chase.",
        zhTraditional: '不客氣。既然我們只有二十分鐘，我們直接切入正題吧。',
      ),
    ],
    registerTag: '職場商務',
    coreCategory: CoreCategory.negotiation,
    context: LearningContext.workplace,
    topicTag: '商務談判與讓步',
  ),
  SeedLearningItem(
    phrase: 'Can we meet halfway on this?',
    headword: 'meet halfway',
    zhMeaning: '這件事我們能不能各退一步？',
    usageScene: '商務談判或合作條件僵持時，提出折衷方案以促成共識。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: "Our budget really can't cover the full retainer upfront.",
        zhTraditional: '我們的預算真的無法一次預付全部顧問費。',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            'I hear you. Can we meet halfway on this and split it into two milestones?',
        zhTraditional: '我理解。我們各退一步，分成兩個里程碑付款如何？',
      ),
    ],
    registerTag: '職場商務',
    coreCategory: CoreCategory.negotiation,
    context: LearningContext.workplace,
    topicTag: '商務談判與讓步',
  ),
  SeedLearningItem(
    phrase: 'Keep your cards close to your chest.',
    headword: 'play your cards close to your chest',
    zhMeaning: '先保留底牌，別過早亮出意圖。',
    usageScene: '談判前提醒自己或同事保持謹慎，在掌握對方立場前不輕易透露底線。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'Should we share our walk-away price in the first meeting?',
        zhTraditional: '我們第一次開會就要透露底價嗎？',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "Not yet. Let's keep our cards close to our chest until we see their counteroffer.",
        zhTraditional: '先不要。等看到他們的還價前，我們先保留底牌。',
      ),
    ],
    registerTag: '道地習語',
    coreCategory: CoreCategory.negotiation,
    context: LearningContext.workplace,
    topicTag: '商務談判與讓步',
  ),
  SeedLearningItem(
    phrase: "Let's put that on the back burner for now.",
    headword: 'on the back burner',
    zhMeaning: '這件事我們先暫時擱置。',
    usageScene: '專案排程調整時，將次要需求往後挪，好讓團隊專注於高優先級任務。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'Do you still want the dashboard redesign in this sprint?',
        zhTraditional: '這個衝刺週期還要做儀表板改版嗎？',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "Let's put that on the back burner for now and stabilize the checkout flow first.",
        zhTraditional: '那個我們先暫時擱置，先把結帳流程穩定下來。',
      ),
    ],
    registerTag: '職場商務',
    coreCategory: CoreCategory.projectExecution,
    context: LearningContext.workplace,
    topicTag: '專案排程與優先級調整',
  ),
  SeedLearningItem(
    phrase: "Let's make sure nothing falls through the cracks.",
    headword: 'fall through the cracks',
    zhMeaning: '我們要確保沒有任何細節被遺漏。',
    usageScene: '跨部門交接或上線前盤點清單時，強調收尾與追蹤的嚴謹度。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'Ops and QA are both updating the release checklist today.',
        zhTraditional: '營運和測試團隊今天都在更新上線檢查清單。',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "Great—let's do a quick sync at four to make sure nothing falls through the cracks.",
        zhTraditional: '很好，我們四點快速對齊一次，確保沒有任何細節被遺漏。',
      ),
    ],
    registerTag: '職場商務',
    coreCategory: CoreCategory.projectExecution,
    context: LearningContext.workplace,
    topicTag: 'IT/營運突發排查',
  ),
  SeedLearningItem(
    phrase: "Let's wrap up the loose ends before Friday.",
    headword: 'loose ends',
    zhMeaning: '我們週五前把剩下的零碎收尾處理乾淨。',
    usageScene: '專案進入尾聲時，督促完成剩餘的文件、驗收或通知工作。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'The core migration is done, just a few audit logs left.',
        zhTraditional: '核心遷移已經完成了，只剩幾個稽核紀錄。',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "Awesome. Let's wrap up the loose ends before Friday so we can close the ticket cleanly.",
        zhTraditional: '太好了。我們週五前把收尾處理乾淨，這樣就能漂亮結案。',
      ),
    ],
    registerTag: '職場商務',
    coreCategory: CoreCategory.projectExecution,
    context: LearningContext.workplace,
    topicTag: '專案排程與優先級調整',
  ),
  SeedLearningItem(
    phrase: 'Can you give me a ballpark figure?',
    headword: 'ballpark figure',
    zhMeaning: '你能給我一個大概的估算數字嗎？',
    usageScene: '前期評估成本、工時或預算時，不要求精確報價，先抓大方向範圍。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: "We won't have the vendor's final quote until next Tuesday.",
        zhTraditional: '要到下週二才會有供應商的最終報價。',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            'Understood. Can you give me a ballpark figure so finance can plan ahead?',
        zhTraditional: '明白。你能先給我個大概數字，讓財務部提前規劃嗎？',
      ),
    ],
    registerTag: '職場商務',
    coreCategory: CoreCategory.riskAndResources,
    context: LearningContext.workplace,
    topicTag: '預算管控與資源權衡',
  ),
  SeedLearningItem(
    phrase: "We're operating on a shoestring budget this quarter.",
    headword: 'on a shoestring',
    zhMeaning: '我們這一季是在非常緊縮的預算下運作。',
    usageScene: '說明資源有限、需要精打細算並優先投入高回報項目時使用。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'Could we bring in an external agency for the launch video?',
        zhTraditional: '發表會影片我們可以找外部代理商做嗎？',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "We're operating on a shoestring budget this quarter, so let's handle it in-house.",
        zhTraditional: '我們這季預算非常吃緊，還是內部自己做吧。',
      ),
    ],
    registerTag: '道地習語',
    coreCategory: CoreCategory.riskAndResources,
    context: LearningContext.workplace,
    topicTag: '預算管控與資源權衡',
  ),
  SeedLearningItem(
    phrase: "Let's not put all our eggs in one basket.",
    headword: 'put all your eggs in one basket',
    zhMeaning: '我們別把所有籌碼都押在同一處。',
    usageScene: '討論供應商、投資或技術架構備援時，提醒分散風險。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'This single cloud region is cheaper if we commit for a year.',
        zhTraditional: '如果簽一年約，單一雲端區域會比較便宜。',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "True, but let's not put all our eggs in one basket—we still need a failover plan.",
        zhTraditional: '沒錯，但別把所有風險押在同一處，我們還是需要備援方案。',
      ),
    ],
    registerTag: '道地習語',
    coreCategory: CoreCategory.riskAndResources,
    context: LearningContext.workplace,
    topicTag: '預算管控與資源權衡',
  ),
  SeedLearningItem(
    phrase: "I've got a lot on my plate right now.",
    headword: 'have a lot on your plate',
    zhMeaning: '我手頭上目前事情已經排得很滿了。',
    usageScene: '委婉但明確地拒絕額外工作或協商截止日期，展現專業邊界感。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'Any chance you could take over the Q3 deck as well?',
        zhTraditional: '你有沒有機會順便接手第三季簡報？',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "I've got a lot on my plate right now—if it's urgent, we'll need to reprioritize my current tasks.",
        zhTraditional: '我手頭上目前已經很滿了，如果這份很急，我們得重新排一下我目前的優先順序。',
      ),
    ],
    registerTag: '職場商務',
    coreCategory: CoreCategory.leadershipAndTeam,
    context: LearningContext.workplace,
    topicTag: '婉拒超負荷與設定邊界',
  ),
  SeedLearningItem(
    phrase: "I'll take ownership of this and see it through.",
    headword: 'take ownership',
    zhMeaning: '這件事我來扛起責任，負責到底。',
    usageScene: '面對模糊地帶或突發問題時主動承擔，建立團隊與主管的信任感。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'The client escalation is sitting between support and product.',
        zhTraditional: '客戶的升級投訴目前卡在客服和產品之間。',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "I'll take ownership of this and see it through—I'll update everyone by noon.",
        zhTraditional: '這件事我來負責到底，中午前會跟大家同步進度。',
      ),
    ],
    registerTag: '職場商務',
    coreCategory: CoreCategory.leadershipAndTeam,
    context: LearningContext.workplace,
    topicTag: '團隊擔當與肯定夥伴',
  ),
  SeedLearningItem(
    phrase: 'You can always count on her to deliver.',
    headword: 'count on',
    zhMeaning: '你永遠可以信賴她會把事情辦妥。',
    usageScene: '在主管或夥伴面前客觀肯定某位同事的可靠性與執行力。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'Are we confident the audit report will be ready on time?',
        zhTraditional: '我們有把握稽核報告能準時交出來嗎？',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "Absolutely. Maya is leading it, and you can always count on her to deliver.",
        zhTraditional: '完全沒問題。是 Maya 主導的，你永遠可以信賴她會準時交付。',
      ),
    ],
    registerTag: '職場商務',
    coreCategory: CoreCategory.leadershipAndTeam,
    context: LearningContext.workplace,
    topicTag: '團隊擔當與肯定夥伴',
  ),
  SeedLearningItem(
    phrase: "Let's play it by ear.",
    headword: 'play it by ear',
    zhMeaning: '我們到時候看情況再隨機應變吧。',
    usageScene: '旅行天氣不確定或聚會行程未定時，自然表達保持彈性、視現場決定。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'Should we book the ferry to the island for tomorrow morning?',
        zhTraditional: '我們要先訂明早去離島的船票嗎？',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "The forecast looks shaky—let's play it by ear and decide after breakfast.",
        zhTraditional: '天氣預報看起來不太穩，我們明天吃完早餐再看情況決定吧。',
      ),
    ],
    registerTag: '道地口語',
    coreCategory: CoreCategory.socialAndTravel,
    context: LearningContext.travel,
    topicTag: '行程臨時變更與應變',
  ),
  SeedLearningItem(
    phrase: "I'll have to take a rain check on that.",
    headword: 'take a rain check',
    zhMeaning: '這次我可能沒辦法，下次再約吧。',
    usageScene: '需要禮貌婉拒飯局或聚會邀約，同時表達誠意改天再聚。',
    dialogues: [
      DialogueLine(
        speaker: 'A',
        english: 'A few of us are grabbing dinner after work—want to join?',
        zhTraditional: '我們幾個人下班後要去吃飯，要一起嗎？',
      ),
      DialogueLine(
        speaker: 'B',
        english:
            "Sounds great, but I'll have to take a rain check on that. How about next Thursday?",
        zhTraditional: '聽起來很棒，不過今天我得先缺席，下週四怎麼樣？',
      ),
    ],
    registerTag: '道地口語',
    coreCategory: CoreCategory.socialAndTravel,
    context: LearningContext.dailyLife,
    topicTag: '聚會邀約與禮貌婉拒',
  ),
];
