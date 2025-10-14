import 'package:dio/dio.dart';
import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final ApiClient apiClient;
  AuthRemoteDataSource(this.apiClient);

  Future<UserModel> login(String email, String password) async {
    final response = await apiClient.post('/login', data: {
      'email': email,
      'password': password,
    });
    return UserModel.fromJson(response.data['data']);
  }

  Future<UserModel> register(String name, String email, String password) async {
    final response = await apiClient.post('/register', data: {
      'name': name,
      'email': email,
      'password': password,
    });
    return UserModel.fromJson(response.data['data']);
  }
}
