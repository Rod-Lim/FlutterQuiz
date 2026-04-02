import 'dart:convert';
import 'package:http/http.dart' as http;

class QuizApiService {
  static final QuizApiService instance = QuizApiService();

  final String _baseUrl = "https://quizapi.io/api/v1/questions";
  final String _apiKey = "qa_sk_0a1dab3ac924957fe8ccfbc58b379f2fce96429e"; // TODO .env

  Future<List<dynamic>> fetchQuestions() async {
    final uri = Uri.parse(
      "$_baseUrl?limit=10&include_answers=true",
    );

    final response = await http.get(
      uri,
      headers: {
        "Authorization": "Bearer $_apiKey",
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      return decoded['data'] as List<dynamic>;
    } else {
      throw Exception("Erreur API: ${response.body}");
    }
  }
}