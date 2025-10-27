import 'package:flutter_architecture/feature/auth/domain/entities/user_entity.dart';

import '../../../../core/utils/resource.dart';

// Authentication state management
class AuthState {
  final Resource<UserEntity>? loginResponse;

  const AuthState({this.loginResponse});

  AuthState copyWith({Resource<UserEntity>? loginResponse}) {
    return AuthState(loginResponse: loginResponse ?? this.loginResponse);
  }
}
