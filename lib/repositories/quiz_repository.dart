
import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quiz_with_leaderboard/models/quiz_question.dart';
import 'package:injectable/injectable.dart';
import '../core/errors/app_exception.dart';
import '../core/errors/failure.dart';
import '../core/services/api_service/dio_client.dart';
import '../generated/assets.dart';
@injectable
class QuizRepository{
  DioClient dioClient;
  QuizRepository({required this.dioClient});
  void close(){
    dioClient.close();
  }

  Future<Either<Failure, List<QuizQuestion>>> getQuizQuestions() async {
    try{
      final String jsonString = await rootBundle.loadString(Assets.jsonQuestions);
      final List<dynamic> jsonData = jsonDecode(jsonString);
      final List<QuizQuestion> res = QuizQuestion.makeList(jsonData);
      return Right(res);
    }on AppException catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }


}