import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire/core/utils/validators.dart';
import 'package:questionnaire/core/widgets/common_loader.dart';
import 'package:questionnaire/core/widgets/common_textfield.dart';
import 'package:questionnaire/core/widgets/primary_button.dart';
import 'package:questionnaire/presentation/auth/register/register_controller.dart';

class RegisterScreen
    extends GetView<RegisterController> {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: controller.formKey,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 40),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Fill in the details to create your account",
                    ),
                  ),

                  const SizedBox(height: 30),

                  CommonTextField(
                    controller:
                    controller.phoneController,
                    hintText: "Phone Number",
                    keyboardType:
                    TextInputType.phone,
                    prefixIcon:
                    const Icon(Icons.phone),
                    validator: Validators.phone,
                  ),

                  const SizedBox(height: 16),

                  Obx(() => CommonTextField(
                      controller:
                      controller.passwordController,
                      hintText: "Password",
                      obscureText:
                      controller.hidePassword.value,
                      prefixIcon:
                      const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        onPressed:
                        controller.togglePassword,
                        icon: Icon(
                          controller.hidePassword.value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                      validator:
                      Validators.password,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Obx(
                        () => CommonTextField(
                      controller:
                      controller
                          .confirmPasswordController,
                      hintText:
                      "Confirm Password",
                      obscureText:
                      controller
                          .hideConfirmPassword
                          .value,
                      prefixIcon:
                      const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        onPressed: controller
                            .toggleConfirmPassword,
                        icon: Icon(
                          controller
                              .hideConfirmPassword
                              .value
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Obx(() => controller.isLoading.value ?
                  const CommonLoader() :
                  PrimaryButton(
                    title: "Register",
                    onTap:(){
                      controller.register(
                        // phone: controller.phoneController.text,
                        // password: controller.passwordController.text
                      );
                    }
                  )),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Already have an account?",
                      ),
                      TextButton(
                        onPressed: Get.back,
                        child: const Text(
                          "Login",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}