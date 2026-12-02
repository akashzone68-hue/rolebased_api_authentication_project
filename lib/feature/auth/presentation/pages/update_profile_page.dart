import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';

class UpdateProfilePage extends GetView<AuthController> {
  const UpdateProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextFormField(
              key: ValueKey(controller.user.value?.id),
              initialValue: controller.user.value?.name ?? '',
              onChanged: (value) {
                controller.profileName.value = value;
              },
              decoration: const InputDecoration(
                labelText: 'Name',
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
                onPressed: controller.isLoading.value
                    ? null
                    : () async {
                        final name =
                            controller.profileName.value.trim();

                        if (name.isEmpty) {
                          controller.errorMessage.value =
                              'Name cannot be empty';
                          return;
                        }

                        final success =
                            await controller.updateUserProfile(
                          name: name,
                        );

                        if (success) {
                          Get.back();
                        }
                      },
                child: controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : const Text('Update Profile'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}