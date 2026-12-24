class DialogueLine {
  const DialogueLine({
    required this.speaker,
    required this.english,
    required this.zhTraditional,
  });

  final String speaker;
  final String english;
  final String zhTraditional;

  factory DialogueLine.fromJson(Map<String, dynamic> json) {
    return DialogueLine(
      speaker: (json['speaker'] as String? ?? 'A').trim(),
      english: (json['english'] as String? ?? '').trim(),
      zhTraditional:
          (json['zh_traditional'] as String? ?? json['zh'] as String? ?? '')
              .trim(),
    );
  }

  Map<String, dynamic> toJson() => {
        'speaker': speaker,
        'english': english,
        'zh_traditional': zhTraditional,
      };
}
