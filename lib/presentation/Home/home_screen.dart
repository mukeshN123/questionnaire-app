import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:questionnaire/App/routes/app_routes.dart';
import 'package:questionnaire/core/widgets/common_loader.dart';
import 'package:questionnaire/presentation/Home/home_controller.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Questionnaires',
        ),
      ),
      body: Obx(
            () {

          if (controller.isLoading.value) {
            return Center(child: const CommonLoader());
          }

          return ListView.builder(
            padding:
            const EdgeInsets.all(16),
            itemCount:
            controller.questionnaires.length,
            itemBuilder:
                (_, index) {

              final item =
              controller.questionnaires[
              index];

              return Container(
                margin:
                const EdgeInsets.only(
                  bottom: 16,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(
                    20,
                  ),
                ),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(item.description),

                        const SizedBox(height: 16),

                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            onPressed: () {
                              Get.toNamed(
                                AppRoutes.questionnaire,
                                arguments:
                                item.questionnaireId,
                              );
                            },
                            child: const Text('Start'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}