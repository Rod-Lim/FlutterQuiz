import 'package:mode_quizz/models/anwser.dart';
import 'package:mode_quizz/models/question.dart';

class QuizState {
  final List<Question> questions;
  final int currentIndex;
  final Map<String, Answer> answers;
  final bool isFinished;

  const QuizState({
    required this.questions,
    required this.currentIndex,
    required this.answers,
    required this.isFinished,
  });

  Question get currentQuestion => questions[currentIndex];

  int get score => answers.values.where((a) => a.isCorrect).length;

  QuizState copyWith({
    List<Question>? questions,
    int? currentIndex,
    Map<String, Answer>? answers,
    bool? isFinished,
  }) {
    return QuizState(
      questions: questions ?? this.questions,
      currentIndex: currentIndex ?? this.currentIndex,
      answers: answers ?? this.answers,
      isFinished: isFinished ?? this.isFinished,
    );
  }
}