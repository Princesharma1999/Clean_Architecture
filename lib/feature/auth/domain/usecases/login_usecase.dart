import 'package:flutter_architecture/core/utils/resource.dart';

import '../../domain/repositories/auth_repository.dart';
import '../entities/user_entity.dart';

class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase(this.repository);

  Future<Resource<UserEntity>> call(String email, String password) {
    return repository.login(email, password);
  }
}
