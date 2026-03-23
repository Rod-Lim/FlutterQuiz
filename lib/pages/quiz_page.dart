import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mode_quizz/components/quiz_question.dart';
import 'package:mode_quizz/models/quiz_state.dart';
import 'package:mode_quizz/providers/quiz_provider.dart';
class QuizPage extends ConsumerStatefulWidget {
  const QuizPage({super.key});

  @override
  ConsumerState<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends ConsumerState<QuizPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(quizProvider.notifier).restart();
    });
  }

  @override
  Widget build(BuildContext context) {
    final quizAsync = ref.watch(quizProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Quiz")),
      body: quizAsync.when(
        data: (quiz) {
          if (quiz.questions.isEmpty) {
            return const Center(child: Text("Aucune question"));
          }

          if (quiz.isFinished) {
            return _buildResult(context, quiz);
          }

          return QuizQuestion(
            question: quiz.currentQuestion,
            onAnswerSelected: (answer) {
              ref
                  .read(quizProvider.notifier)
                  .answerQuestion(answer);
            },
          );
        },
        loading: () =>
            const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Erreur: $e")),
      ),
    );
  }

  Widget _buildResult(BuildContext context, QuizState quiz) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Score: ${quiz.score} / ${quiz.questions.length}"),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              context.pop();
            },
            child: const Text("Retour"),
          ),
        ],
      ),
    );
  }
}