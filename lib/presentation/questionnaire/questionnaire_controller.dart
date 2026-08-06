import 'package:get/get.dart';
import 'package:questionnaire/App/routes/app_routes.dart';
import 'package:questionnaire/core/base/base_controller.dart';
import 'package:questionnaire/data/datasource/local/submission_local_ds.dart';
import 'package:questionnaire/data/models/question_model.dart';
import 'package:questionnaire/data/models/submission_model.dart';
import 'package:questionnaire/data/repositories/questionnaire_repository.dart';

class QuestionnaireController
    extends BaseController {

  final QuestionRepository repo =
  Get.find();

  final questions =
      <QuestionModel>[].obs;

  final currentQuestionIndex =
      0.obs;

  final answers =
      <String, String>{}.obs;

  @override
  void onInit() {
    super.onInit();

    loadQuestions();
  }

  Future<void> loadQuestions() async {

    showLoader();

    try {

      final questionnaireId =
      Get.arguments as String;

      final result =
      await repo.getQuestions(
        questionnaireId:
        questionnaireId,
      );

      questions.assignAll(result);

    } finally {

      hideLoader();
    }
  }

  QuestionModel get currentQuestion =>
      questions[
      currentQuestionIndex.value];

  bool get isLastQuestion =>
      currentQuestionIndex.value ==
          questions.length - 1;

  void selectAnswer(String answer) {
    answers.assignAll({
      ...answers,
      currentQuestion.id: answer,
    });
  }

  void next() {

    if (isLastQuestion) {

      Get.toNamed(
        AppRoutes.reviewAnswers,
      );

      return;
    }

    currentQuestionIndex.value++;
  }

  void previous() {

    if (currentQuestionIndex.value >
        0) {

      currentQuestionIndex.value--;
    }
  }

  Future<void> submitSurvey() async {
    final local =
    Get.find<SubmissionLocalDataSource>();

    await local.saveSubmission(
      SubmissionModel(
        questionnaireTitle:
        questions.first.question,
        answers:
        Map<String, String>.from(
            answers),
        submittedAt:
        DateTime.now(),
        latitude: 0,
        longitude: 0,
      ),
    );
  }
}