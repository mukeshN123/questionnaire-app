import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import 'questionnaire_controller.dart';

class QuestionnaireScreen extends GetView<QuestionnaireController> {
  const QuestionnaireScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Questionnaire"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.questions.isEmpty) {
          return const Center(
            child: Text("No Questions Found"),
          );
        }

        final question = controller.currentQuestion;

        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              /// Progress
              LinearProgressIndicator(
                value: (controller.currentQuestionIndex.value + 1) /
                    controller.questions.length,
              ),

              const SizedBox(height: 16),

              Text(
                "Question ${controller.currentQuestionIndex.value + 1} of ${controller.questions.length}",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 30),

              /// Question
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  question.question,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              /// Options
              Expanded(
                child: ListView.builder(
                  itemCount: question.options.length,
                  itemBuilder: (_, index) {
                    final option = question.options[index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Obx(
                            () => RadioListTile<String>(
                          value: option,
                          groupValue: controller.answers[question.id],
                          title: Text(option),
                          onChanged: (value) {
                            controller.selectAnswer(value!);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),

              Row(
                children: [
                  if (controller.currentQuestionIndex.value > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: controller.previous,
                        child: const Text("Previous"),
                      ),
                    ),

                  if (controller.currentQuestionIndex.value > 0)
                    const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        final selectedAnswer =
                        controller.answers[question.id];

                        if (selectedAnswer == null) {
                          Get.snackbar(
                            "Required",
                            "Please select an answer",
                          );
                          return;
                        }

                        if (controller.isLastQuestion) {
                          Get.toNamed(
                            AppRoutes.reviewAnswers,
                          );
                        } else {
                          controller.next();
                        }
                      },
                      child: Text(
                        controller.isLastQuestion
                            ? "Review"
                            : "Next",
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}