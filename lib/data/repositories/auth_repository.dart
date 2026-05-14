import '../../models/user_model.dart';
import '../api/api_client.dart';
import '../api/api_endpoints.dart';

class AuthRepository {
  AuthRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.login,
        {'email': email, 'password': password},
      );
      final user = UserModel.fromJson(response['user'] as Map<String, dynamic>);
      if (user.token != null) {
        _apiClient.setAuthToken(user.token!);
      }
      return user;
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('Unable to connect to server', 0);
    }
  }

  Future<UserModel> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.signup,
        {'name': name, 'email': email, 'password': password},
      );
      final user = UserModel.fromJson(response['user'] as Map<String, dynamic>);
      if (user.token != null) {
        _apiClient.setAuthToken(user.token!);
      }
      return user;
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('Unable to connect to server', 0);
    }
  }

  void logout() {
    _apiClient.clearAuthToken();
  }
}
