import 'package:flutter_architecture/feature/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_architecture/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_architecture/feature/auth/domain/entities/user_entity.dart';
import 'package:flutter_architecture/feature/auth/domain/usecases/register_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api_client.dart';
import '../../../../core/utils/resource.dart';
import '../../domain/usecases/login_usecase.dart';
import 'auth_state.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;

  AuthNotifier({required this.loginUseCase, required this.registerUseCase})
    : super(const AuthState());

  Future<void> login(String email, String password) async {
    state = state.copyWith(loginResponse: Resource.loading<UserEntity>());
    try {
      final result = await loginUseCase(email, password);
      state = state.copyWith(loginResponse: result);
    } catch (e) {
      state = state.copyWith(
        loginResponse: Resource.failure<UserEntity>(error: e.toString()),
      );
    }
  }

  Future<void> register(String name, String email, String password) async {
    state = state.copyWith(loginResponse: Resource.loading<UserEntity>());
    try {
      final result = await registerUseCase(name, email, password);
      state = state.copyWith(loginResponse: result);
    } catch (e) {
      state = state.copyWith(
        loginResponse: Resource.failure<UserEntity>(error: e.toString()),
      );
    }
  }

  void logout() {
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    loginUseCase: LoginUseCase(
      AuthRepositoryImpl(AuthRemoteDataSource(ApiClient())),
    ),
    registerUseCase: RegisterUseCase(
      AuthRepositoryImpl(AuthRemoteDataSource(ApiClient())),
    ),
  );
});
