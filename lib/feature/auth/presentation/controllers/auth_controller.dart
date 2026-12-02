import 'package:authentication_with_flutter_secure_storage/app/routes/app_routes.dart';
import 'package:authentication_with_flutter_secure_storage/core/storage/token_storage.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/entities/user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/change_password.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/fogot_password.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/get_current_user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/login_user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/logout_user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/register_user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/update_profile.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/state_manager.dart';

class AuthController extends GetxController {
  final RegisterUser registerUser;
  final LoginUser loginUser;
  final GetCurrentUser getCurrentUser;
  final LogoutUser logoutUser;
  final ForgotPassword forgotPassword;
  final ChangePassword changePassword;
  final TokenStorage tokenStorage;
  final UpdateProfile updateProfile;

  AuthController({
    required this.registerUser,
    required this.loginUser,
    required this.getCurrentUser,
    required this.logoutUser,
    required this.forgotPassword,
    required this.changePassword,
    required this.tokenStorage,
    required this.updateProfile,
  });

  final Rxn<User> user = Rxn<User>();
  final List<String> roles = ['user','admin'];
  final isLoading = false.obs;
  final isAuthenticated = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString selectedRole = 'user'.obs;
  final RxString successMessage = ''.obs;
  final RxString profileName = ''.obs;

  final rememberMe = false.obs;

  @override
  void onInit() {
    super.onInit();

    // rememberMe.value = tokenStorage.getRememberMe();

    checkAuthentication();
  }

  void navigateBasedOnRole() {
    final role = user.value?.role.toLowerCase().trim();

    switch (role) {
      case 'admin':
        Get.offAllNamed(AppRoutes.adminDashboard);
        break;

      case 'user':
        Get.offAllNamed(AppRoutes.userDashboard);
        break;

      default:
        isAuthenticated.value = false;
        user.value = null;

        Get.offAllNamed(AppRoutes.login);
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    String? role,
    String? adminKey,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await registerUser(
        name: name,
        email: email,
        password: password,
        role: role,
        adminKey: adminKey,
      );

      user.value = result;
      isAuthenticated.value = true;

      navigateBasedOnRole();

      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
    // required bool rememberMe,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await loginUser(email: email, password: password);

      user.value = result;
      isAuthenticated.value = true;

      navigateBasedOnRole();

      return true;
    } catch (e) {
      errorMessage.value = e.toString();

      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await logoutUser();

      user.value = null;
      isAuthenticated.value = false;

      Get.offAllNamed('/login');
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
      await tokenStorage.clearTokens();
    }
  }

  Future<bool> fetchCurrentUser() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final result = await getCurrentUser();

      user.value = result;
      isAuthenticated.value = true;

      return true;
    } catch (e) {
      user.value = null;
      isAuthenticated.value = false;

      // An invalid or expired token cannot be used.
      await tokenStorage.clearTokens();

      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> changeUserPassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      successMessage.value = '';

      await changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );

      successMessage.value = 'Password changed successfully!';

      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> sendPasswordResetLink({required String email}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await forgotPassword(email: email);

      successMessage.value =
          'If the account exists, a reset link has been sent.';

      return true;
    } catch (e) {
      errorMessage.value = e.toString();
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> checkAuthentication() async {
    if (!await tokenStorage.hasTokens) {
      isAuthenticated.value = false;
      user.value = null;
      return false;
    }
    final success = await fetchCurrentUser();

    if (success) {
      navigateBasedOnRole();
      return true;
    }
    return false;
  }

  Future<bool> updateUserProfile({
    required String name,
  }) async{
    try{
      isLoading.value = true;
      errorMessage.value = '';
      successMessage.value = '';

      final result = await updateProfile(
        name: name
      );

      user.value = result;

      successMessage.value = 'Profile updated succesfully';

      return true;
    }catch (e){
      errorMessage.value = e.toString();
      return false;
    }finally{
      isLoading.value = false;
    }
  }

}
