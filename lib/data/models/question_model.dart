class QuestionModel {
  final String id;
  final String questionnaireId;
  final String question;
  final List<String> options;

  QuestionModel({
    required this.id,
    required this.questionnaireId,
    required this.question,
    required this.options,
  });

  factory QuestionModel.fromJson(
      Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'] ?? '',
      questionnaireId:
      json['questionnaireId'] ?? '',
      question: json['question'] ?? '',
      options:
      List<String>.from(json['options'] ?? []),
    );
  }
}