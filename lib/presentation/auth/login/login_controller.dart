import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire/App/routes/app_routes.dart';
import 'package:questionnaire/core/base/base_controller.dart';
import 'package:questionnaire/data/repositories/auth_repository.dart';

class LoginController extends BaseController {

  final AuthRepository repo = Get.find();

  final phoneController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  final formKey =
  GlobalKey<FormState>();

  final hidePassword = true.obs;

  Future<void> login() async {

    if (!formKey.currentState!.validate()) {
      return;
    }

    showLoader();

    try {

      final success = await repo.login(
        phone: phoneController.text.trim(),
        password:
        passwordController.text.trim(),
      );

      hideLoader();

      if (success) {

        Get.offAllNamed(
          AppRoutes.main,
        );

      } else {

        Get.snackbar(
          "Login Failed",
          "Invalid credentials",
        );
      }

    } catch (e) {

      hideLoader();

      Get.snackbar(
        "Error",
        e.toString(),
      );
    }
  }
}