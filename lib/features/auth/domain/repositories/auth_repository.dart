abstract class AuthRepository {
  Future<String> login(String email, String password);
  Future<void> signup(String email, String password);
  Future<void> logout();
  Future<String?> getStoredToken();
}
