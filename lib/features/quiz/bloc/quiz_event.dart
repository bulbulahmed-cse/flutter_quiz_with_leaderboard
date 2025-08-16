abstract class QuizEvent {}

class InitEvent extends QuizEvent {}

class AnswerQuestionEvent extends QuizEvent {
  final int questionIndex;
  final String answer;

  AnswerQuestionEvent({required this.questionIndex, required this.answer});
}

class NextQuestionEvent extends QuizEvent {
  final int questionIndex;

  NextQuestionEvent({required this.questionIndex});
}