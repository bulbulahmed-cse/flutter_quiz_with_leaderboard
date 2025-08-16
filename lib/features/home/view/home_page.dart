import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quiz_with_leaderboard/core/theme/app_colors.dart';
import 'package:flutter_quiz_with_leaderboard/core/theme/test_style.dart';
import 'package:flutter_quiz_with_leaderboard/routes/app_routes.dart';
import 'package:flutter_quiz_with_leaderboard/routes/route_helper.dart';
import 'package:flutter_quiz_with_leaderboard/widgets/custom_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => HomeBloc()..add(InitEvent()),
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return _buildPage(context);
        },
      ),
    );
  }

  Widget _buildPage(BuildContext context) {
    final bloc = BlocProvider.of<HomeBloc>(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Text("Quiz App", style: displayTextStyle(color: AppColors.primary)),
            ),
            30.verticalSpace,
            CustomButton(
              text: "Start Quiz",
              onPressed: () {
                RouterHelper.router.pushNamed(Routes.QUIZ);
              },
              color: AppColors.primary,
              textColor: AppColors.white,
              textStyle: titleTextStyle(color: AppColors.white),
            ),
            16.verticalSpace,
            CustomButton(
              text: "View Leaderboard",
              onPressed: () {
                RouterHelper.router.pushNamed(Routes.LEADERBOARD);
              },
              onlyBorder: true,
              color: AppColors.white,
              textStyle: titleTextStyle(color: AppColors.black),
            ),
          ],
        ),
      ),
    );
  }
}
