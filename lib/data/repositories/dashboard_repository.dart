import '../../models/dashboard_data.dart';
import '../api/api_client.dart';
import '../api/api_endpoints.dart';

class DashboardRepository {
  DashboardRepository({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;

  Future<DashboardData> getDashboardData() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.dashboard);
      return DashboardData.fromJson(
        response['data'] as Map<String, dynamic>,
      );
    } on ApiException {
      rethrow;
    } catch (_) {
      throw const ApiException('Unable to load dashboard data', 0);
    }
  }
}
