import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/entities/user.dart';
import 'package:authentication_with_flutter_secure_storage/feature/auth/domain/repositories/auth_repository.dart';

class GetCurrentUser {
  final AuthRepository repository;

  GetCurrentUser(this.repository);

  Future<User> call(){
    return repository.getCurrentUser();
  }
}

