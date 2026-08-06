import 'package:questionnaire/data/models/questionnaire_model.dart';

import '../datasource/remote/question_api.dart';
import '../models/question_model.dart';

class QuestionRepository {
  final QuestionApi api;

  QuestionRepository({
    required this.api,
  });

  /// Home Screen Data
  Future<List<QuestionnaireModel>>
  getQuestionnaires() async {
    final response = await api.getQuestions();

    final Map<String, QuestionnaireModel>
    questionnaires = {};

    for (final item in response) {
      final questionnaireId =
      item['questionnaireId'];

      questionnaires[questionnaireId] ??=
          QuestionnaireModel(
            questionnaireId: questionnaireId,
            title:
            item['questionnaireTitle'] ?? '',
            description:
            item['questionnaireDescription'] ??
                '',
          );
    }

    return questionnaires.values.toList();
  }

  /// Questionnaire Questions
  Future<List<QuestionModel>> getQuestions({
    required String questionnaireId,
  }) async {
    final response = await api.getQuestions();

    return response
        .where(
          (e) =>
      e['questionnaireId'] ==
          questionnaireId,
    )
        .map<QuestionModel>(
          (e) => QuestionModel.fromJson(e),
    )
        .toList();
  }
}