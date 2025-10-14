import 'package:flutter_architecture/core/utils/resource.dart';

import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository repository;
  RegisterUseCase(this.repository);

  Future<Resource<UserEntity>> call(String name, String email, String password) {
    return repository.register(name, email, password);
  }
}
