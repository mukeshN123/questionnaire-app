import 'package:get/get.dart';
import 'package:questionnaire/core/base/base_controller.dart';
import 'package:questionnaire/data/models/questionnaire_model.dart';
import 'package:questionnaire/data/repositories/questionnaire_repository.dart';

class HomeController extends BaseController {

  final QuestionRepository repo =
  Get.find();

  final questionnaires =
      <QuestionnaireModel>[].obs;

  @override
  void onInit() {
    super.onInit();

    loadQuestionnaires();
  }

  Future<void> loadQuestionnaires() async {

    showLoader();

    try {

      final result =
      await repo.getQuestionnaires();

      questionnaires.assignAll(result);

    } finally {

      hideLoader();
    }
  }
}