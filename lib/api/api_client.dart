import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mon_app/models/question.dart';

class ApiClient {
  static const String _apiUrl = "https://quizapi.io/api/v1/questions";
  static const String _apiKey = "6goUECh882XsZuVm915VrKlgL6ZLEGwoDfDYbm2k";

   Future<List<Question>> fetchQuiz({required int limit}) async {
    final uri = Uri.parse(_apiUrl).replace(
      queryParameters: {
        'apiKey': _apiKey,
        'limit': limit.toString(),
      },
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Erreur API : ${response.statusCode}');
    }

    final List<dynamic> jsonList = jsonDecode(response.body);

    return jsonList.map(
      (json) => Question.fromJson(json as Map<String, dynamic>),
    ).toList();
  }
}
