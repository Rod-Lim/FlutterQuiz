import 'package:mon_app/models/anwser.dart';

class Question {
  final int id;
  final String question;
  final List<Answer> answers;
  final bool multipleCorrectAnswers;
  final String difficulty;
  final String category;

  const Question({
    required this.id,
    required this.question,
    required this.answers,
    required this.multipleCorrectAnswers,
    required this.difficulty,
    required this.category,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    final answersJson = json['answers'] as Map<String, dynamic>;
    final correctAnswersJson = json['correct_answers'] as Map<String, dynamic>;

    final answers = answersJson.entries
        .where((entry) => entry.value != null)
        .map((entry) {
          final key = entry.key;
          final text = entry.value as String;

          final isCorrect =
              correctAnswersJson['${key}_correct'] == 'true';

          return Answer(
            key: key,
            text: text,
            isCorrect: isCorrect,
          );
        })
        .toList();

    return Question(
      id: json['id'] as int,
      question: json['question'] as String,
      answers: answers,
      multipleCorrectAnswers:
          json['multiple_correct_answers'] == 'true',
      difficulty: json['difficulty'] as String,
      category: json['category'] as String,
    );
  }
}
