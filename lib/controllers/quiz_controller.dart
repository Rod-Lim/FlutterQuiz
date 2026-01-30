import 'package:flutter/foundation.dart';
import '../models/question.dart';
import 'services/quiz_api_service.dart';

class QuizController extends ChangeNotifier {
  final QuizApiService _apiService;

  QuizController(this._apiService);

  List<Question> _questions = [];
  int _currentIndex = 0;
  bool _isLoading = false;

  List<Question> get questions => _questions;
  Question get currentQuestion => _questions[_currentIndex];
  int get currentIndex => _currentIndex;
  bool get isLoading => _isLoading;
  bool get hasQuiz => _questions.isNotEmpty;

  Future<void> startNewQuiz(int numberOfQuestions) async {
    _isLoading = true;
    notifyListeners();

    _questions = await _apiService.fetchQuiz(limit: numberOfQuestions);
    _currentIndex = 0;
    _isLoading = false;
    notifyListeners();
  }

  void nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      _currentIndex++;
      notifyListeners();
    }
  }

  void resetQuiz() {
    _currentIndex = 0;
    notifyListeners();
  }

  void clearQuiz() {
    _questions = [];
    _currentIndex = 0;
    notifyListeners();
  }
}
