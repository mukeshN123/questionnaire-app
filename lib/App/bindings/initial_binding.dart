import 'package:get/get.dart';
import 'package:questionnaire/data/datasource/local/submission_local_ds.dart';
import 'package:questionnaire/data/datasource/local/user_local_ds.dart';
import 'package:questionnaire/data/datasource/remote/auth_api.dart';
import 'package:questionnaire/data/datasource/remote/question_api.dart';
import 'package:questionnaire/data/repositories/auth_repository.dart';
import 'package:questionnaire/data/repositories/questionnaire_repository.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {

    // Auth
    Get.put(
      AuthApi(),
      permanent: true,
    );

    Get.put(
      UserLocalDataSource(),
      permanent: true,
    );

    Get.put(
      AuthRepository(
        api: Get.find<AuthApi>(),
        localDS: Get.find<UserLocalDataSource>(),
      ),
      permanent: true,
    );

    // Questions
    Get.put(
      QuestionApi(),
      permanent: true,
    );

    Get.put(
      QuestionRepository(
        api: Get.find<QuestionApi>(),
      ),
      permanent: true,
    );
    Get.put(
      SubmissionLocalDataSource(),
      permanent: true,
    );
  }
}