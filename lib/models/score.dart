class Score {
  final String userName;
  final int score;

  Score({
    required this.userName, 
    required this.score
  });
  
  Map<String, dynamic> toMap() {
    return {
      "userName": userName,
      "score": score,
    };
  }

  factory Score.fromMap(Map<String, dynamic> map) {
    return Score(
      userName: map["userName"],
      score: map["score"],
    );
  }
}