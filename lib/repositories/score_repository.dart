import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mode_quizz/models/score.dart';

class ScoreRepository {
  static final ScoreRepository instance = ScoreRepository();
  final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<void> saveScore(Score score) async {
    await db.collection("scores").add(score.toMap());
  }

  Future<List<Score>> getAllScores() async {
    final snapshot = await db.collection("scores")
        .orderBy("score", descending: true)
        .get();
    
    return snapshot.docs
        .map((doc) => Score.fromMap(doc.data()))
        .toList();
  }
}