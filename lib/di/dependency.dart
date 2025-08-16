
import 'package:flutter_quiz_with_leaderboard/di/dependency.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

//flutter pub run build_runner build --delete-conflicting-outputs
final instance = GetIt.instance;

@InjectableInit(
  initializerName: 'init', // default
  preferRelativeImports: true, // default
  asExtension: true, // default
)
Future<void> configureDependencies() async {
  instance.init();
  instance.allowReassignment = true;
}



