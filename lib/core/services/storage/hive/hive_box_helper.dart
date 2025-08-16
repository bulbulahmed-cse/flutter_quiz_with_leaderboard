

import 'package:flutter_quiz_with_leaderboard/core/extension/extension.dart';
import 'package:flutter_quiz_with_leaderboard/models/result_model.dart';
import 'package:hive/hive.dart';

import '../../../../di/dependency.dart';
import '../../../constants/hive_box_name.dart';

class HiveBoxHelper {
  Future init() async {
    instance.resisterOrUpdateSingleton<Box<ResultModel>>(
      await Hive.openBox<ResultModel>(HiveBoxName.result),
      instanceName: HiveBoxName.result,
    );
  }

  void clearAll() {
    resultBox.clear();
  }

  Box<ResultModel> get resultBox => instance.get<Box<ResultModel>>(instanceName: HiveBoxName.result);
}
