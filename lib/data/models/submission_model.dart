class SubmissionModel {
  final String questionnaireTitle;

  final Map<String, String> answers;

  final DateTime submittedAt;

  final double latitude;

  final double longitude;

  SubmissionModel({
    required this.questionnaireTitle,
    required this.answers,
    required this.submittedAt,
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toJson() {
    return {
      "questionnaireTitle":
      questionnaireTitle,
      "answers": answers,
      "submittedAt":
      submittedAt.toIso8601String(),
      "latitude": latitude,
      "longitude": longitude,
    };
  }

  factory SubmissionModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return SubmissionModel(
      questionnaireTitle:
      json["questionnaireTitle"],
      answers:
      Map<String, String>.from(
          json["answers"]),
      submittedAt:
      DateTime.parse(
          json["submittedAt"]),
      latitude:
      json["latitude"] ?? 0.0,
      longitude:
      json["longitude"] ?? 0.0,
    );
  }
}