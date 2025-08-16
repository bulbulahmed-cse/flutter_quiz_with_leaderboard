import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quiz_with_leaderboard/core/theme/app_colors.dart';
import 'package:flutter_quiz_with_leaderboard/core/theme/test_style.dart';
import 'package:flutter_quiz_with_leaderboard/widgets/custom_button.dart';
import 'package:flutter_quiz_with_leaderboard/widgets/custom_text_field.dart';
import 'package:flutter_quiz_with_leaderboard/widgets/show_message.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../cubit/quiz_result_cubit.dart';
import '../cubit/quiz_result_state.dart';

class QuizResultPage extends StatelessWidget {
  const QuizResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => QuizResultCubit()..init(),
      child: BlocBuilder<QuizResultCubit,QuizResultState>(
        builder: (context, state) {
          return _buildPage(context);
        },
      ),
    );
  }

  Widget _buildPage(BuildContext context) {
    final cubit = BlocProvider.of<QuizResultCubit>(context);

    return Scaffold(
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Container(
          color: AppColors.success,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Quiz Completed!",
                style: displayTextStyle(
                  color: AppColors.white,
                ),
                textAlign: TextAlign.center,
              ),
              20.verticalSpace,
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    20.verticalSpace,
                    Text(
                      "Your Score: ${cubit.state.score}/${cubit.state.totalQuestions}",
                      style: displayTextStyle(),
                      textAlign: TextAlign.center,
                    ),
                    20.verticalSpace,
                    CustomTextField(
                      controller: cubit.nameController,
                      label: "Name",
                      borderColor: AppColors.primary,
                      borderRadius: 12,
                    ),
                    20.verticalSpace,
                    CustomButton(
                      text: "Submit",
                      textColor: AppColors.white,
                      onPressed: () {
                        if(cubit.nameController.text.isNotEmpty) {
                          cubit.saveResult();
                        } else {
                          errorMessage(message: "Please enter your name");
                        }
                      },
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}