import 'dart:async';
import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio = Dio();

  Future<Response> get(String path, {Map<String, dynamic>? query}) async {
    await Future.delayed(const Duration(seconds: 1));

    final dummyData = _getDummyData(path, query);

    return Response(
      requestOptions: RequestOptions(path: path),
      statusCode: 200,
      data: {
        'status': 200,
        'data': dummyData,
        'message': 'Success',
        'error': '',
      },
    );
  }

  Future<Response> post(String path, {dynamic data}) async {
    await Future.delayed(const Duration(seconds: 1));

    final dummyData = _postDummyData(path, data);

    return Response(
      requestOptions: RequestOptions(path: path),
      statusCode: 200,
      data: {
        'status': 200,
        'data': dummyData,
        'message': 'Success',
        'error': '',
      },
    );
  }

  // Dummy GET responses
  dynamic _getDummyData(String path, Map<String, dynamic>? query) {
    switch (path) {
      case '/users':
        return [
          {'id': 1, 'name': 'Alice'},
          {'id': 2, 'name': 'Bob'},
          {'id': 3, 'name': 'Charlie'},
        ];
      case '/plans':
        return [
          {'id': 101, 'name': 'Basic Plan', 'price': 299},
          {'id': 102, 'name': 'Premium Plan', 'price': 599},
        ];
      default:
        return {};
    }
  }

  // Dummy POST responses
  dynamic _postDummyData(String path, dynamic data) {
    switch (path) {
      case '/login':
        if (data['email'] == 'test@example.com' &&
            data['password'] == '123456') {
          return {
            'id': 'user_123',
            'email': data['email'],
            'name': 'Test User',
          };
        } else {
          return {
            'id': null,
            'email': null,
            'name': null,
            'error': 'Invalid credentials',
          };
        }
      case '/register':
        return {
          'id': 'user_${DateTime.now().millisecondsSinceEpoch}',
          'email': data['email'],
          'name': data['name'],
        };
      case '/feedback':
        return {'feedback': data};
      default:
        return {};
    }
  }
}
