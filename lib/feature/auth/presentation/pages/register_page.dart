import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),
            Obx(
              () => DropdownButtonFormField<String>(
                value: controller.selectedRole.value,
                decoration: const InputDecoration(
                  labelText: 'Select Role',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person_outline),
                ),
                items: controller.roles.map((role){
                  return DropdownMenuItem(
                    value: role,
                    child: Text(role.toUpperCase()),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    controller.selectedRole.value = value;
                  }
                },
              ),
            ),

            const SizedBox(height: 20),

            Obx((){
              if(controller.selectedRole.value == 'admin'){
                return TextField(
                  decoration: const InputDecoration(
                    labelText: 'Admin key',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value){

                  },
                );
              }

              return const SizedBox.shrink();
            }),

            Obx(() {
              return SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed:
                      controller.isLoading.value
                          ? null
                          : () async {
                            await controller.register(
                              name: nameController.text.trim(),
                              email: emailController.text.trim(),
                              password: passwordController.text,
                              role: controller.selectedRole.value,
                            );
                          },
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : const Text('Register'),
                ),
              );
            }),
// Obx(() {
//   return ElevatedButton(
//     onPressed: controller.isLoading.value
//         ? null
//         : () async {
//             await controller.register(
//               name: nameController.text.trim(),
//               email: emailController.text.trim(),
//               password: passwordController.text,
//               role: 'user',
//             );
//           },
//     child: controller.isLoading.value
//         ? const CircularProgressIndicator()
//         : const Text('Register'),
//   );
// })

            Obx(() {
              if (controller.errorMessage.value.isEmpty) {
                return const SizedBox.shrink();
              }

              return Text(
                controller.errorMessage.value,
                style: const TextStyle(color: Colors.red),
              );
            }),
          ],
        ),
      ),
    );
  }
}
