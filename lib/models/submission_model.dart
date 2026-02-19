class SubmissionModel {
  final String questionnaireId;
  final String questionnaireName;
  final List<String> answers;
  final String submittedAt;
  final double latitude;
  final double longitude;
  final String email;

  SubmissionModel({
    required this.questionnaireId,
    required this.questionnaireName,
    required this.answers,
    required this.submittedAt,
    required this.latitude,
    required this.longitude,
    required this.email,
  });

  factory SubmissionModel.fromJson(Map<String, dynamic> json) {
    return SubmissionModel(
      questionnaireId: json['questionnaireId'] ?? '',
      questionnaireName: json['questionnaireName'] ?? '',
      answers: List<String>.from(json['answers'] ?? []),
      submittedAt: json['submittedAt'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    "questionnaireId": questionnaireId,
    "questionnaireName": questionnaireName,
    "answers": answers,
    "submittedAt": submittedAt,
    "latitude": latitude,
    "longitude": longitude,
    "email": email,
  };
}
