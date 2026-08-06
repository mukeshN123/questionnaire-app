import 'package:get/get.dart';
import 'package:questionnaire/presentation/Home/home_controller.dart';
import 'package:questionnaire/presentation/main_navigation/main_navigation_controller.dart';
import 'package:questionnaire/presentation/profile/profile_controller.dart';

class MainNavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
          () => MainNavigationController(),
    );

    Get.lazyPut(() => HomeController(),
      fenix: true,
    );

    Get.lazyPut(
          () => ProfileController(),
      fenix: true,
    );
  }
}