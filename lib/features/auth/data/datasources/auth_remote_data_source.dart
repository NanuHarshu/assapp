import 'package:dio/dio.dart';

abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> login(String email, String password);
  Future<Map<String, dynamic>> signup(String email, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await dio.post(
        '/login',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200) {
        return response.data as Map<String, dynamic>;
      }
      throw Exception('Login failed');
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }

  @override
  Future<Map<String, dynamic>> signup(String email, String password) async {
    try {
      final response = await dio.post(
        '/register',
        data: {'email': email, 'password': password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data as Map<String, dynamic>;
      }
      throw Exception('Signup failed');
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }
}

abstract class AuthLocalDataSource {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> deleteToken();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const String _tokenKey = 'auth_token';
  final Map<String, String> _localCache = {};

  @override
  Future<void> saveToken(String token) async {
    _localCache[_tokenKey] = token;
  }

  @override
  Future<String?> getToken() async {
    return _localCache[_tokenKey];
  }

  @override
  Future<void> deleteToken() async {
    _localCache.remove(_tokenKey);
  }
}
