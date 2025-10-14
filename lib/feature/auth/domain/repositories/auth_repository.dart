import 'package:flutter_architecture/core/utils/resource.dart';

import '../entities/user_entity.dart';


abstract class AuthRepository {

  Future<Resource<UserEntity>> login(String email, String password);
  Future<Resource<UserEntity>> register(String name, String email, String password);

}