import 'question_model.dart';

class QuestionnaireModel {
  final String id;
  final String title;
  final String description;
  final List<QuestionModel> questions;

  QuestionnaireModel({
    required this.id,
    required this.title,
    required this.description,
    required this.questions,
  });

  factory QuestionnaireModel.fromJson(Map<String, dynamic> json) {
    return QuestionnaireModel(
      id: json['id'] ?? '',
      title: json['title'],
      description: json['description'],
      questions: (json['questions'] as List)
          .map((e) => QuestionModel.fromJson(e))
          .toList(),
    );
  }
}
