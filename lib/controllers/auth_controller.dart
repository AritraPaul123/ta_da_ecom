import '../core/errors/exceptions.dart';
import '../data/services/api_service.dart';
import '../data/services/local_storage.dart';

class AuthController {
  final ApiService apiService;
  final LocalStorage localStorage;

  AuthController({required this.apiService, required this.localStorage});

  Future<bool> login(String username, String password) async {
    try {
      final token = 'fake_token_${DateTime.now().millisecondsSinceEpoch}';
      await localStorage.saveAuthToken(token);
      return true;
    } on AuthException catch (e) {
      throw AuthException(e.message);
    } catch (e) {
      throw AuthException('Login failed: $e');
    }
  }

  Future<bool> register(String name, String email, String password) async {
    try {
      final token = 'fake_token_${DateTime.now().millisecondsSinceEpoch}';
      await localStorage.saveAuthToken(token);
      await localStorage.saveUserName(name);
      await localStorage.saveUserEmail(email);
      return true;
    } catch (e) {
      throw AuthException('Registration failed: $e');
    }
  }

  Future<void> logout() async {
    await localStorage.clearAuthToken();
  }

  bool isLoggedIn() {
    return localStorage.getAuthToken() != null;
  }

  String? getUserName() {
    return localStorage.getUserName();
  }

  String? getUserEmail() {
    return localStorage.getUserEmail();
  }
}
