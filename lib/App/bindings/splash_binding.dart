import 'package:get/get.dart';
import 'package:questionnaire/presentation/spalsh/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashController());
  }
}