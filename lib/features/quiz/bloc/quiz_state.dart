import 'package:flutter_quiz_with_leaderboard/models/quiz_question.dart';

class QuizState {

  final List<QuizQuestion>? questions;
  final int currentQuestionIndex;
  final int score;
  final String? selectedAnswer;

  QuizState({
    this.questions,
    this.currentQuestionIndex = 0,
    this.score = 0,
    this.selectedAnswer,
  });

  QuizState init() {
    return QuizState();
  }

  QuizState copyWith(
      {List<QuizQuestion>? questions,
      int? currentQuestionIndex,
      int? score,
      String? selectedAnswer}) {
    return QuizState(
      questions: questions ?? this.questions,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      score: score ?? this.score,
      selectedAnswer: selectedAnswer,
    );
  }
}