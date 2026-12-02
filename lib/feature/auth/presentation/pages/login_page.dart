import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../../../../app/routes/app_routes.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Obx(() {
              return SizedBox(
                height: 60,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: controller.isLoading.value
                      ? null
                      : () async {
                          await controller.login(
                            email: emailController.text.trim(), 
                            password: passwordController.text,
                          );
                        },
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator()
                      : const Text('Login', style: TextStyle(fontSize: 20)),
                ),
              );
            }),
// Obx(() {
//   return ElevatedButton(
//     onPressed: controller.isLoading.value
//         ? null
//         : () async {
//             await controller.login(
//               email: emailController.text.trim(),
//               password: passwordController.text,
//             );
//           },
//     child: controller.isLoading.value
//         ? const CircularProgressIndicator()
//         : const Text('Login'),
//   );
// })

            Obx(
              () => CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Remember Me'),
                value: controller.rememberMe.value,
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (value) {
                  controller.rememberMe.value = value ?? false;
                },
              ),
            ),

            Obx(() {
              if (controller.errorMessage.value.isEmpty) {
                return const SizedBox.shrink();
              }

              return Text(
                controller.errorMessage.value,
                style: const TextStyle(color: Colors.red),
              );
            }),

            TextButton(
              onPressed: () {
                Get.toNamed(AppRoutes.register);
              },
              child: const Text(
                'Create an account',
                style: TextStyle(
                  fontSize: 18,
                  color: Color.fromRGBO(1, 139, 252, 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
