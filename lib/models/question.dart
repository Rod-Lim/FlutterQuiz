import 'package:mode_quizz/models/anwser.dart';

class Question {
  final String id;
  final String question;
  final List<Answer> answers;
  final String difficulty;
  final String category;

  const Question({
    required this.id,
    required this.question,
    required this.answers,
    required this.difficulty,
    required this.category,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    final answersJson = json['answers'] as List<dynamic>;

    return Question(
      id: json['id'],
      question: json['text'],
      difficulty: json['difficulty'],
      category: json['category'],
      answers: answersJson
          .map((a) => Answer.fromJson(a))
          .toList(),
    );
  }
}
