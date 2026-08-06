import 'package:get/get.dart';

abstract class BaseController extends GetxController {
  final isLoading = false.obs;

  void showLoader() {
    isLoading.value = true;
  }

  void hideLoader() {
    isLoading.value = false;
  }
}