import 'package:flutter_quiz_with_leaderboard/app_controller_event.dart';
import 'package:flutter_quiz_with_leaderboard/app_controller_state.dart';
import 'package:flutter_quiz_with_leaderboard/routes/route_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/adapters.dart';

import 'app_controller_bloc.dart';
import 'core/constants/constants.dart';
import 'core/observer/app_bloc_observer.dart';
import 'core/services/storage/hive/hive_box_helper.dart';
import 'core/services/storage/hive/hive_register_adapter.dart';
import 'core/theme/app_themes.dart';
import 'di/dependency.dart';

BuildContext get appContext => RouterHelper.router.routerDelegate.navigatorKey.currentContext!;

ThemeData appTheme([BuildContext? context]) => Theme.of(context ?? appContext);

final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await ScreenUtil.ensureScreenSize();
  Bloc.observer = AppBlocObserver();
  await Hive.initFlutter();
  HiveRegisterAdapter.registerAdapter();
  var hive = HiveBoxHelper();
  await hive.init();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AppControllerBloc>(
          create: (context) => AppControllerBloc()..add(InitAppEvent()),
        ),

      ],
      child: BlocBuilder<AppControllerBloc, AppControllerState>(
        builder: (context, state) {
          return ScreenUtilInit(
            designSize: AppConstant.defaultScreenSize,
            minTextAdapt: true,
            splitScreenMode: true,
            builder: (context, child) {
              return IgnorePointer(
                ignoring: context
                    .read<AppControllerBloc>()
                    .state
                    .isIgnore ?? false,
                child: MaterialApp.router(
                  scaffoldMessengerKey: scaffoldMessengerKey,
                  routerConfig: RouterHelper.router,
                  title: 'Quiz App',
                  debugShowCheckedModeBanner: false,
                  theme: AppThemes.light,
                  darkTheme: AppThemes.light,
                 // localizationsDelegates: AppLocalizations.localizationsDelegates,
                  //supportedLocales: AppLocalizations.supportedLocales,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
