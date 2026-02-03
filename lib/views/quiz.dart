import 'package:flutter/material.dart';

import '../models/question.dart';

class Quiz extends StatelessWidget {
  final List<Question> questions;

  const Quiz({super.key, required this.questions});

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(child: Text("Aucune question chargée")),
      );
    }
    final firstQuestion = questions.first;
    return Scaffold(
      appBar: AppBar(title: const Text("Quiz")),
      body: Center(
        child: Text(firstQuestion.question),
      ),
    );
  }
}