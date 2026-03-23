import 'package:mode_quizz/models/question.dart';
import 'package:mode_quizz/services/quiz_api_service.dart';

class QuizRepository {
  static final QuizRepository instance = QuizRepository();

  final QuizApiService apiService = QuizApiService.instance;

  Future<List<Question>> getQuestions() async {
    final data = await apiService.fetchQuestions();

    return data
        .map<Question>((json) => Question.fromJson(json))
        .toList();
  }
}