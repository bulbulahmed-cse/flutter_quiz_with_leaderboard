import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quiz_with_leaderboard/di/dependency.dart';
import 'package:flutter_quiz_with_leaderboard/routes/route_helper.dart';

import '../../../core/services/storage/hive/hive_box_helper.dart';
import '../../../models/result_model.dart';
import '../../../routes/app_routes.dart';
import 'quiz_result_state.dart';

class QuizResultCubit extends Cubit<QuizResultState> {
  QuizResultCubit() : super(QuizResultState().init());
  TextEditingController nameController = TextEditingController();
  void init() {
    final result = instance.get<ResultModel>();
    emit(state.copyWith(score: result.score, totalQuestions: result.totalQuestions));
  }
  void saveResult() {
    HiveBoxHelper().resultBox.add(
      ResultModel(
        score: state.score,
        totalQuestions: state.totalQuestions,
        create: DateTime.now().toIso8601String(),
        name: nameController.text.isNotEmpty
            ? nameController.text
            : "Anonymous",
      ),
    );
    RouterHelper.router.pushNamed(Routes.HOME);
  }
}