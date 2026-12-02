import 'package:authentication_with_flutter_secure_storage/app/middleware/role_middleware.dart';
import 'package:authentication_with_flutter_secure_storage/feature/admin_dashboard/presentation/pages/admin_dashboard.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/presentation/pages/change_password_page.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/presentation/pages/login_page.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/presentation/pages/register_page.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/presentation/pages/splash_page.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/presentation/pages/update_profile_page.dart';
import 'package:authentication_with_flutter_secure_storage/feature/user_dashboard/presentation/pages/user_dashboard.dart';
import 'package:get/get.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
    ),

    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
    ),

    GetPage(
      name: AppRoutes.changePassword,
      page: () => const ChangePasswordPage(),
    ),




    GetPage(
      name: AppRoutes.userDashboard,
      page: () => const UserDashboardPage(),
      middlewares: [
        RoleMiddleware('user'),
      ],
    ),

    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const AdminDashboardPage(),
      middlewares: [
        RoleMiddleware('admin'),
      ],
    ),

    GetPage(
      name: AppRoutes.updateProfile,
      page: () => const UpdateProfilePage(),
      middlewares: [
        RoleMiddleware('admin'),
      ],
    ),
  ];
}
