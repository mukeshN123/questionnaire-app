import 'package:get/get.dart';
import 'package:questionnaire/App/routes/app_routes.dart';
import 'package:questionnaire/data/repositories/auth_repository.dart';

class SplashController extends GetxController {
  final AuthRepository repo = Get.find();

  @override
  void onInit() {
    super.onInit();

    _navigate();
  }

  Future<void> _navigate() async {

    await Future.delayed(
      const Duration(seconds: 2),
    );

    if (repo.isLoggedIn()) {
      Get.offAllNamed(
        AppRoutes.main,
      );
    } else {
      Get.offAllNamed(
        AppRoutes.login,
      );
    }
  }
}