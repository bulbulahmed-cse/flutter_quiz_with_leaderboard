import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quiz_with_leaderboard/core/theme/test_style.dart';
import 'package:flutter_quiz_with_leaderboard/di/dependency.dart';
import 'package:flutter_quiz_with_leaderboard/widgets/custom_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';
import '../../../widgets/app_widget/latex.dart';
import '../bloc/quiz_bloc.dart';
import '../bloc/quiz_event.dart';
import '../bloc/quiz_state.dart';

class QuizPage extends StatelessWidget {
  const QuizPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => instance<QuizBloc>()..add(InitEvent()),
      child: BlocBuilder<QuizBloc, QuizState>(
        builder: (context, state) {
          return _buildPage(context);
        },
      ),
    );
  }

  Widget _buildPage(BuildContext context) {
    final bloc = BlocProvider.of<QuizBloc>(context);
    return Scaffold(
      appBar: AppBar(
        actions: [
          Text(
            "Question ${bloc.state.currentQuestionIndex + 1}/${bloc.state.questions?.length ?? 0}",
            style: titleTextStyle(),
          ),
          16.horizontalSpace,
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: bloc.pageController,
                  itemCount: bloc.state.questions?.length ?? 0,
                  itemBuilder: (context, index) {
                    final question = bloc.state.questions?[index];
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LatexTextWidget(text:question?.question ?? '', textStyle: displayTextStyle()),
                          const SizedBox(height: 20),
                          ...?question?.options?.map((option) {
                            return RadioListTile(
                              onChanged: (v) {
                                bloc.add(AnswerQuestionEvent(questionIndex: index, answer: v.toString()));
                              },
                              title: LatexTextWidget(text: option, textStyle: bodyTextStyle()),
                              value: option,
                              groupValue: bloc.state.selectedAnswer,
                            );
                          }).toList(),
                        ],
                      ),
                    );
                  },
                ),
              ),
              10.verticalSpace,
              CustomButton(
                text: "Next",
                textColor: AppColors.white,
                onPressed: () {
                  bloc.add(NextQuestionEvent(questionIndex: bloc.state.currentQuestionIndex));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
