class Answer {
  final String key;
  final String text;
  final bool isCorrect;

  const Answer({
    required this.key,
    required this.text,
    required this.isCorrect,
  });

  factory Answer.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'key': String key,
        'text': String text,
        'isCorrect': bool isCorrect
      } => Answer(
        key: key,
        text: text,
        isCorrect: isCorrect
      ),
      _ => throw const FormatException('Failed to load anwser.'),
    };
  }
}