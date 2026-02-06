import 'package:flutter/material.dart';
import '../models/anwser.dart';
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
    
    return Scaffold(
      appBar: AppBar(title: const Text("Quiz")),
      body: Center(
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Column(
                children: [
                  for (Question question in questions) 
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(question.question),
                        for (Answer answer in question.answers) _quizAnswer(answer),
                        Container(height: 25)
                      ]
                    )  
                ]
              )
            ),
          ],
        )
        
        
      ) 
    );
  }

  Widget _quizAnswer(Answer answer) {
    return ElevatedButton(
      onPressed: () => checkAnswer(answer),
      child: Text(answer.text),
    );
  }

  // TODO : Changer ça
  void checkAnswer(Answer answer) {
      if (answer.isCorrect) {
        print("Correct !");
      } else {
        print("T'es nul !");
      }
  }
}