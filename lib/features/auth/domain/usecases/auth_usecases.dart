import '../../domain/repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase({required this.repository});

  Future<String> call(String email, String password) async {
    return await repository.login(email, password);
  }
}

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase({required this.repository});

  Future<void> call(String email, String password) async {
    return await repository.signup(email, password);
  }
}

class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase({required this.repository});

  Future<void> call() async {
    return await repository.logout();
  }
}

class GetStoredTokenUseCase {
  final AuthRepository repository;

  GetStoredTokenUseCase({required this.repository});

  Future<String?> call() async {
    return await repository.getStoredToken();
  }
}
