import 'package:flutter_quiz_with_leaderboard/routes/route_transition.dart';
import 'package:go_router/go_router.dart';
import '../features/splash/view/splash_page.dart';
import 'app_routes.dart';
import '../features/home/view/home_page.dart';
import '../features/quiz/view/quiz_page.dart';
import '../features/leaderboard/view/leaderboard_page.dart';
import '../features/quiz_result/view/quiz_result_page.dart';
// @blocgen-imports

class RouterHelper {
  static GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: Routes.SPLASH,
        name: Routes.SPLASH,
        pageBuilder: (context, state) {
          return RouteTransition.fadeTransition(state: state, context: context, child: const SplashPage());
        },
      ),
      GoRoute(
        path: Routes.HOME,
        name: Routes.HOME,
        pageBuilder: (context, state) {
          return RouteTransition.fadeTransition(state: state, context: context, child: const HomePage());
        },
      ),

      GoRoute(
        path: Routes.QUIZ,
        name: Routes.QUIZ,
        pageBuilder: (context, state) {
          return RouteTransition.fadeTransition(state: state, context: context, child: const QuizPage());
        },
      ),

      GoRoute(
        path: Routes.LEADERBOARD,
        name: Routes.LEADERBOARD,
        pageBuilder: (context, state) {
          return RouteTransition.fadeTransition(state: state, context: context, child: const LeaderboardPage());
        },
      ),

      GoRoute(
        path: Routes.QUIZ_RESULT,
        name: Routes.QUIZ_RESULT,
        pageBuilder: (context, state) {
          return RouteTransition.fadeTransition(state: state, context: context, child: const QuizResultPage());
        },
      ),

      // @blocgen-code
    ],
  );
}
