import 'package:flutter/material.dart';

import '../controllers/services/quiz_api_service.dart';
import '../models/question.dart';
import 'quiz.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final QuizApiService _apiService = QuizApiService();
  List<Question> _questions = [];
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Appuyer pour commencer le quizz'),
            ElevatedButton(
              onPressed: () => start(context),
              child: Text('Commencer !'),
            )
          ],
        ),
      ),
    );
  }

  Future<void> _fetchQuestions() async {
    setState(() => _isLoading = true);
    try {
      final questions = await _apiService.fetchQuiz(limit: 10);
      setState(() {
        _questions = questions;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur : $e")),
      );
    }
  }

  void start(BuildContext context) async {
    await _fetchQuestions();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => Quiz(questions: _questions),
      ),
    );
  }
}
