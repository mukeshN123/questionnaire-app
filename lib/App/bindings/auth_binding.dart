import 'package:get/get.dart';
import 'package:questionnaire/presentation/auth/login/login_controller.dart';
import 'package:questionnaire/presentation/auth/register/register_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(
          () => LoginController(),
    );

    Get.lazyPut<RegisterController>(
          () => RegisterController(),
    );
  }
}