import 'package:flutter/material.dart';
import 'package:mode_quizz/models/question.dart';
import 'package:mode_quizz/models/anwser.dart';
import 'package:mode_quizz/components/button.dart';

class QuizQuestion extends StatefulWidget {
  final Question question;
  final void Function(Answer)? onAnswerSelected;

  const QuizQuestion({
    super.key,
    required this.question,
    this.onAnswerSelected,
  });

  @override
  State<QuizQuestion> createState() => _QuizQuestionState();
}

class _QuizQuestionState extends State<QuizQuestion> {
  Answer? selectedAnswer;
  late List<Answer> shuffledAnswers;

  @override
  void initState() {
    super.initState();

    shuffledAnswers = List.from(widget.question.answers)..shuffle();
  }

  @override
  void didUpdateWidget(covariant QuizQuestion oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.question.id != widget.question.id) {
      shuffledAnswers = List.from(widget.question.answers)..shuffle();
      selectedAnswer = null;
    }
  }

  void selectAnswer(Answer answer) {
    setState(() {
      selectedAnswer = answer;
    });

    widget.onAnswerSelected?.call(answer);
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.question;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            question.question,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 16),

        ...shuffledAnswers.map((answer) {
          final isSelected = selectedAnswer == answer;

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: Button(
              text: answer.text,
              backgroundColor:
                  isSelected ? Colors.blue : Colors.grey.shade300,
              textColor: isSelected ? Colors.white : Colors.black,
              onTap: () => selectAnswer(answer),
            ),
          );
        }),
      ],
    );
  }
}