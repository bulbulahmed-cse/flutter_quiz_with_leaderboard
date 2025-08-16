import 'package:hive/hive.dart';

part 'result_model.g.dart';

@HiveType(typeId: 1, adapterName: 'ResultModelAdapter')
class ResultModel {
  ResultModel({this.name, this.score, this.create, this.totalQuestions});

  ResultModel.fromJson(dynamic json) {
    name = json['name'];
    score = json['score'];
    create = json['create'];
    totalQuestions = json['total_questions'];
  }

  @HiveField(0)
  String? name;
  @HiveField(1)
  int? score;
  @HiveField(2)
  String? create;
  @HiveField(3)
  int? totalQuestions;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['score'] = score;
    map['create'] = create;
    map['total_questions'] = totalQuestions;
    return map;
  }
}
