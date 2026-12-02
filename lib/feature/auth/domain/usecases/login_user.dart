import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/entities/user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/repositories/auth_repository.dart';

class LoginUser {
  final AuthRepository repository;

  LoginUser(this.repository);

  Future<User> call({
    required String email, 
    required String password
  }) {
    return repository.login(
      email: email, 
      password: password
    );
  }
}


