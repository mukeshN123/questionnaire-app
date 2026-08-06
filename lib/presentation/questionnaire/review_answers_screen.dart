import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import 'questionnaire_controller.dart';

class ReviewScreen extends GetView<QuestionnaireController> {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(title: const Text("Review")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount:
                controller.questions.length,
                itemBuilder: (_, index) {
                  final question =
                  controller.questions[index];

                  return Card(
                    child: Padding(
                      padding:
                      const EdgeInsets.all(
                          16),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Text(
                            question.question,
                            style:
                            const TextStyle(
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                          const SizedBox(
                              height: 10),
                          Text(
                            controller.answers[
                            question.id] ??
                                "Not Answered",
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await controller
                      .submitSurvey();

                  Get.offAllNamed(
                    AppRoutes.success,
                  );
                },
                child:
                const Text("Submit"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}