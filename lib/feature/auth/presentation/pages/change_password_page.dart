import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';

class ChangePasswordPage extends GetView<AuthController> {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Change Password')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: currentPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Current Password',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: newPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'New Password',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Confirm New Password',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            Obx(() {
              if (controller.errorMessage.value.isNotEmpty) {
                return Text(
                  controller.errorMessage.value,
                  style: const TextStyle(color: Colors.red),
                );
              }

              return const SizedBox.shrink();
            }),

            const SizedBox(height: 15),

            Obx(
              () => ElevatedButton(
                onPressed:
                    controller.isLoading.value
                        ? null
                        : () async {
                          if (newPasswordController.text !=
                              confirmPasswordController.text) {
                            controller.errorMessage.value =
                                'Passwords do not match';
                            return;
                          }

                          if (newPasswordController.text.isEmpty ||
                              currentPasswordController.text.isEmpty) {
                            controller.errorMessage.value =
                                'Please fill all fields';
                            return;
                          }

                          final success = await controller.changeUserPassword(
                            currentPassword: currentPasswordController.text,
                            newPassword: newPasswordController.text,
                          );

                          if (success) {
                            currentPasswordController.clear();
                            newPasswordController.clear();
                            confirmPasswordController.clear();

                            Get.back();
                          }
                        },
                child:
                    controller.isLoading.value
                        ? const CircularProgressIndicator()
                        : const Text('Change Password'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
