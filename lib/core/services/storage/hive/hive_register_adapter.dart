import 'package:flutter_quiz_with_leaderboard/models/result_model.dart';
import 'package:hive/hive.dart';

class HiveRegisterAdapter {
  static void registerAdapter() {
    Hive.registerAdapter<ResultModel>(ResultModelAdapter());
  }
}
