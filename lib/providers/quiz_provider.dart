import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mode_quizz/models/anwser.dart';
import 'package:mode_quizz/models/quiz_state.dart';
import 'package:mode_quizz/repositories/quiz_repository.dart';

final quizProvider =
    AsyncNotifierProvider<QuizProvider, QuizState>(
  QuizProvider.new,
);

class QuizProvider extends AsyncNotifier<QuizState> {
  final QuizRepository repository = QuizRepository.instance;

  @override
  Future<QuizState> build() async {
    final questions = await repository.getQuestions();

    return QuizState(
      questions: questions,
      currentIndex: 0,
      answers: {},
      isFinished: false,
    );
  }

  void answerQuestion(Answer answer) {
    final current = state.value!;
    final question = current.currentQuestion;

    final updatedAnswers = Map<String, Answer>.from(current.answers);
    updatedAnswers[question.id] = answer;

    final isLastQuestion =
        current.currentIndex >= current.questions.length - 1;

    state = AsyncValue.data(
      current.copyWith(
        answers: updatedAnswers,
        currentIndex:
            isLastQuestion ? current.currentIndex : current.currentIndex + 1,
        isFinished: isLastQuestion,
      ),
    );
  }

  void restart() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await build();
    });
  }
}