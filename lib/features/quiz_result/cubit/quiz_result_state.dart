class QuizResultState {
  int score = 0;
  int totalQuestions = 0;

  QuizResultState(
  {this.score = 0, this.totalQuestions = 0});

  QuizResultState init() {
    return QuizResultState();
  }

  QuizResultState copyWith(
      {int? score, int? totalQuestions}
      ) {
    return QuizResultState(
      score: score??0,
      totalQuestions: totalQuestions??0,
    );
  }
}