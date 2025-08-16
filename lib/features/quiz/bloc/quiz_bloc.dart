import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quiz_with_leaderboard/di/dependency.dart';
import 'package:flutter_quiz_with_leaderboard/routes/route_helper.dart';
import 'package:flutter_quiz_with_leaderboard/widgets/show_message.dart';
import 'package:injectable/injectable.dart';

import '../../../models/result_model.dart';
import '../../../repositories/quiz_repository.dart';
import '../../../routes/app_routes.dart';
import 'quiz_event.dart';
import 'quiz_state.dart';
@injectable
class QuizBloc extends Bloc<QuizEvent, QuizState> {
  QuizRepository quizRepository;
  QuizBloc({required this.quizRepository}) : super(QuizState().init()) {
    on<InitEvent>(_init);
    on<NextQuestionEvent>(_nextQuestion);
    on<AnswerQuestionEvent>(_answerQuestion);
  }

  PageController pageController = PageController();

  void _init(QuizEvent event, Emitter<QuizState> emit) async {
    final questions = await quizRepository.getQuizQuestions();
    questions.fold(
      (failure) {
        // Handle failure case, e.g., emit an error state
        print("Failed to load questions: ${failure.message}");
        errorMessage(message: failure.message);
      },
      (questions) {
        // Successfully loaded questions, update the state
        emit(state.copyWith(questions: questions));
      },
    );
  }

  void _nextQuestion(NextQuestionEvent event, Emitter<QuizState> emit) {
    if (state.selectedAnswer == null) {
      errorMessage(message: "Please select an answer before proceeding.");
      return;
    }

    final currentQuestion = state.questions![state.currentQuestionIndex];

    // Check if the selected answer is correct
    if ((state.selectedAnswer == currentQuestion.options![currentQuestion.answerIndex!.toInt()])) {
      emit(state.copyWith(score: state.score + 1));
    }

    // Move to the next question
    int nextIndex = state.currentQuestionIndex + 1;
    if (nextIndex < state.questions!.length) {
      emit(state.copyWith(
        currentQuestionIndex: nextIndex,
        selectedAnswer: null, // Reset selected answer for the next question
      ));
      pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {

       instance.registerSingleton<ResultModel>(ResultModel(
          score: state.score,
          totalQuestions: state.questions!.length,
          create: DateTime.now().toIso8601String(),
       ));
       emit(state.copyWith(currentQuestionIndex: 0, selectedAnswer: null, score: 0)); // Reset state for a new quiz
       RouterHelper.router.goNamed(Routes.QUIZ_RESULT);
       // Reset for a new quiz
    }

  }

  void _answerQuestion(AnswerQuestionEvent event, Emitter<QuizState> emit) {
    if (state.questions == null || state.currentQuestionIndex >= state.questions!.length) {
      print("No questions available to answer.");
      errorMessage(message: "No questions available to answer.");
      return;
    }

    print(event.answer);
    emit(state.copyWith(
      selectedAnswer: event.answer,
    ));
  }
}