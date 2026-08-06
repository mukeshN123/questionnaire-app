import 'package:get/get.dart';
import 'package:questionnaire/data/datasource/local/submission_local_ds.dart';
import '../../data/models/submission_model.dart';

class ProfileController extends GetxController {
  final SubmissionLocalDataSource localDS =
  Get.find();

  final submissions =
      <SubmissionModel>[].obs;

  final count = 0.obs;

  @override
  void onInit() {
    super.onInit();

    loadHistory();
  }

  void loadHistory() {
    submissions.value =
        localDS.getHistory();

    count.value =
        localDS.getSubmissionCount();
  }
}