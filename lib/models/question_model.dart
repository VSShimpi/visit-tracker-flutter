class QuestionModel {
  final String questionText;
  final List<String> options;

  QuestionModel({
    required this.questionText,
    required this.options,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      questionText: json['questionText'],
      options: (json['options'] as List)
          .map((e) => e['value'].toString())
          .toList(),
    );
  }
}
