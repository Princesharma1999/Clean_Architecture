
import 'package:flutter_architecture/feature/auth/domain/entities/user_entity.dart';

import '../../../../core/utils/resource.dart';

class AuthState {
  Resource<UserEntity>? loginResponse;

  AuthState({this.loginResponse});

  AuthState copyWith({Resource<UserEntity>? loginResponse}){
    return AuthState(loginResponse: loginResponse ?? this.loginResponse);

  }
}