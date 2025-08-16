class QuizQuestion {
  QuizQuestion({
      this.question, 
      this.options, 
      this.answerIndex,});

  QuizQuestion.fromJson(dynamic json) {
    question = json['question'];
    options = json['options'] != null ? json['options'].cast<String>() : [];
    answerIndex = json['answer_index'];
  }
  String? question;
  List<String>? options;
  num? answerIndex;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['question'] = question;
    map['options'] = options;
    map['answer_index'] = answerIndex;
    return map;
  }

  static List<QuizQuestion> makeList(List<dynamic> jsonList) {
    return jsonList.map((json) => QuizQuestion.fromJson(json)).toList();
  }

}