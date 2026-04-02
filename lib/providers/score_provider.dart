import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mode_quizz/models/score.dart';
import 'package:mode_quizz/repositories/score_repository.dart';

final scoreProvider = AsyncNotifierProvider<ScoreProvider, List<Score>>(
  ScoreProvider.new,
);

class ScoreProvider extends AsyncNotifier<List<Score>> {
  final ScoreRepository scoreRepository = ScoreRepository.instance;

  @override
  Future<List<Score>> build() async {
    return await scoreRepository.getAllScores();
  }

  Future<void> saveScore(Score score) async {
    await scoreRepository.saveScore(score);
  }
}