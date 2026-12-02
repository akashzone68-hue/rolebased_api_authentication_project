import 'package:authentication_with_flutter_secure_storage/app/binding/initial_binding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Authentication Demo',
      debugShowCheckedModeBanner: false,

      initialBinding: InitialBinding(),

      initialRoute: AppRoutes.splash,

      getPages: AppPages.pages,

      // home: const AuthGate(),
    );
  }
}

