import 'package:flutter_architecture/core/utils/app_logger.dart';
import 'package:flutter_architecture/core/utils/resource.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Resource<UserEntity>> login(String email, String password) async {
    try {
      final user = await remoteDataSource.login(email, password);

      if (user.id.isNotEmpty && user.email.isNotEmpty) {
        return Resource.success(
          data: UserEntity(id: user.id, email: user.email, name: user.name),
        );
      } else {
        return Resource.failure(message: "Invalid credentials");
      }
    } catch (e) {
      appLog.error("Login error: $e");
      return Resource.failure(message: "Something went wrong: $e");
    }
  }

  @override
  Future<Resource<UserEntity>> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      final user = await remoteDataSource.register(name, email, password);

      if (user.id.isNotEmpty && user.email.isNotEmpty) {
        return Resource.success(
          data: UserEntity(id: user.id, email: user.email, name: user.name),
        );
      } else {
        return Resource.failure(message: "Registration failed");
      }
    } catch (e) {
      appLog.error("Registration error: $e");
      return Resource.failure(message: "Something went wrong: $e");
    }
  }
}
