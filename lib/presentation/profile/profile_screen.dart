import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'profile_controller.dart';

class ProfileScreen
    extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => ListView(
        padding:
        const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 20),

          const CircleAvatar(
            radius: 40,
            child: Icon(
              Icons.person,
              size: 40,
            ),
          ),

          const SizedBox(height: 10),

          Center(
            child: Text(
              'Total Submissions: ${controller.count.value}',
              style: const TextStyle(
                fontWeight:
                FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),

          const SizedBox(height: 20),

          if (controller
              .submissions.isEmpty)
            const Center(
              child: Text(
                'No submissions yet',
              ),
            ),

          ...controller.submissions
              .map(
                (submission) =>
                Card(
                  child: ListTile(
                    title: Text(
                      submission
                          .questionnaireTitle,
                    ),
                    subtitle: Text(
                      submission
                          .submittedAt
                          .toString(),
                    ),
                  ),
                ),
          ),
        ],
      ),
    );
  }
}