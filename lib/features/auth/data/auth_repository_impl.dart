import 'package:hive/hive.dart';
import 'datasources/auth_remote_data_source.dart';
import '../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final Box _hiveBox;

  static const String _tokenKey = 'token';
  static const String _registeredEmailKey = 'registered_email';
  static const String _registeredPasswordKey = 'registered_password';
  static const String _demoEmail = 'eve.holt@reqres.in';
  static const String _demoPassword = 'cityslicka';

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required Box hiveBox,
  }) : _hiveBox = hiveBox;

  @override
  Future<String> login(String email, String password) async {
    try {
      final normalizedEmail = email.trim();
      final normalizedPassword = password.trim();

      final storedEmail = _hiveBox.get(_registeredEmailKey) as String?;
      final storedPassword = _hiveBox.get(_registeredPasswordKey) as String?;

      if (storedEmail != null &&
          storedPassword != null &&
          storedEmail == normalizedEmail &&
          storedPassword == normalizedPassword) {
        final token = _existingOrGeneratedToken(normalizedEmail);
        await _persistToken(token);
        return token;
      }

      if (normalizedEmail == _demoEmail &&
          normalizedPassword == _demoPassword) {
        final token = _generatedLocalToken(normalizedEmail);
        await _persistToken(token);
        return token;
      }

      throw Exception(
        'Invalid credentials. Sign up first or use the demo account.',
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> signup(String email, String password) async {
    try {
      final normalizedEmail = email.trim();
      final normalizedPassword = password.trim();
      final token = _generatedLocalToken(normalizedEmail);

      await _hiveBox.put(_registeredEmailKey, normalizedEmail);
      await _hiveBox.put(_registeredPasswordKey, normalizedPassword);
      await _persistToken(token);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    try {
      await localDataSource.deleteToken();
      await _hiveBox.delete(_tokenKey);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<String?> getStoredToken() async {
    try {
      return _hiveBox.get(_tokenKey) as String?;
    } catch (e) {
      return await localDataSource.getToken();
    }
  }

  Future<void> _persistToken(String token) async {
    await localDataSource.saveToken(token);
    await _hiveBox.put(_tokenKey, token);
  }

  String _generatedLocalToken(String email) {
    return 'local-${email.hashCode}-${DateTime.now().millisecondsSinceEpoch}';
  }

  String _existingOrGeneratedToken(String email) {
    final storedToken = _hiveBox.get(_tokenKey) as String?;
    if (storedToken != null && storedToken.isNotEmpty) {
      return storedToken;
    }
    return _generatedLocalToken(email);
  }
}
