import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/base/base_controller.dart';
import '../../../data/repositories/auth_repository.dart';

class RegisterController extends BaseController {
  final AuthRepository repo = Get.find();

  final formKey = GlobalKey<FormState>();

  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final hidePassword = true.obs;
  final hideConfirmPassword = true.obs;

  void togglePassword() {
    hidePassword.value = !hidePassword.value;
  }

  void toggleConfirmPassword() {
    hideConfirmPassword.value =
    !hideConfirmPassword.value;
  }

  Future<void> register() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (passwordController.text !=
        confirmPasswordController.text) {
      Get.snackbar(
        'Error',
        'Passwords do not match',
      );
      return;
    }

    showLoader();

    try {
      final success = await repo.register(
        phone: phoneController.text.trim(),
        password: passwordController.text.trim(),
      );

      hideLoader();

      if (success) {
        Get.back();

        Get.snackbar(
          'Success',
          'Account created successfully',
        );
      } else {
        Get.snackbar(
          'Error',
          'User already exists',
        );
      }
    } catch (e) {
      hideLoader();

      Get.snackbar(
        'Error',
        e.toString(),
      );
    }
  }

  @override
  void onClose() {
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}