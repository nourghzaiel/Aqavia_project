abstract class AuthRepository {
  Future<void> login(String email);
  Future<void> register(String name, String email, String phone);
  bool isLoggedIn();
}
