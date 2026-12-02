import 'package:authentication_with_flutter_secure_storage/app/routes/app_routes.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserDashboardPage extends GetView<AuthController> {
  const UserDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Dashboard'),
        actions: [
          IconButton(
            onPressed: controller.logout,
            icon: const Icon(Icons.logout),
          ),
        ],
        backgroundColor: Colors.blue,
      ),
      body: Obx(() {
        final user = controller.user.value;

        if (user == null) {
          return const Center(child: Text('User information unavailable'));
        }

        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Welcome, ${user.name}'),
              Text(user.email),
              Text('Role: ${user.role}'),
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Get.toNamed(AppRoutes.updateProfile);
                },
                child: const Text(
                  'Update your name',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color.fromRGBO(1, 139, 252, 1),
                  ),
                ),
              ),


              TextButton(
                onPressed: () {
                  Get.toNamed(AppRoutes.changePassword);
                },
                child: const Text(
                  'Change Password',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color.fromRGBO(1, 139, 252, 1),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
