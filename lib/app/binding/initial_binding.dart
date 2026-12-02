import 'package:authentication_with_flutter_secure_storage/feature/auth/data/datasources/auth_remote_data_source.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/data/repositories/auth_repository_imple.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/repositories/auth_repository.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/change_password.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/fogot_password.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/get_current_user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/login_user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/logout_user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/register_user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/usecases/update_profile.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../../core/storage/token_storage.dart';
import '../../core/network/dio_client.dart';


class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(FlutterSecureStorage(), permanent: true);

    Get.put(
      TokenStorage(Get.find<FlutterSecureStorage>()),
      permanent: true,
    );

    Get.put(
      DioClient(Get.find<TokenStorage>()),
      permanent: true,
    );

    Get.put(
      AuthRemoteDataSource(
        Get.find<DioClient>().dio,
      ),
      permanent: true,
    );

    Get.put<AuthRepository>(
      AuthRepositoryImpl(
        remoteDataSource: Get.find<AuthRemoteDataSource>(),
        tokenStorage: Get.find<TokenStorage>(),
      ),
      permanent: true,
    );

    Get.put(
      RegisterUser(Get.find<AuthRepository>()),
      permanent: true,
    );

    Get.put(
      LoginUser(Get.find<AuthRepository>()),
      permanent: true,
    );

    Get.put(
      GetCurrentUser(Get.find<AuthRepository>()),
      permanent: true,
    );

    Get.put(
      LogoutUser(Get.find<AuthRepository>()),
      permanent: true,
    );

    Get.put(
      ForgotPassword(Get.find<AuthRepository>()),
      permanent: true,
    );

    Get.put(
      ChangePassword(Get.find<AuthRepository>()),
      permanent: true,
    );

    Get.put(
      UpdateProfile(Get.find<AuthRepository>()),
      permanent: true,
    );

    Get.put(
      AuthController(
        registerUser: Get.find<RegisterUser>(),
        loginUser: Get.find<LoginUser>(),
        getCurrentUser: Get.find<GetCurrentUser>(),
        logoutUser: Get.find<LogoutUser>(),
        forgotPassword: Get.find<ForgotPassword>(),
        changePassword: Get.find<ChangePassword>(),
        tokenStorage: Get.find<TokenStorage>(),
        updateProfile: Get.find<UpdateProfile>(),
      ),
      permanent: true,
    );
  }
}
