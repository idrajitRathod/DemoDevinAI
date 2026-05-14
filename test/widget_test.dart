import 'package:flutter_test/flutter_test.dart';

import 'package:demo_devin_ai/data/api/api_client.dart';
import 'package:demo_devin_ai/data/repositories/auth_repository.dart';
import 'package:demo_devin_ai/data/repositories/dashboard_repository.dart';
import 'package:demo_devin_ai/main.dart';

void main() {
  testWidgets('App renders login screen', (WidgetTester tester) async {
    final apiClient = ApiClient();
    final authRepository = AuthRepository(apiClient: apiClient);
    final dashboardRepository = DashboardRepository(apiClient: apiClient);

    await tester.pumpWidget(MyApp(
      authRepository: authRepository,
      dashboardRepository: dashboardRepository,
    ));

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });
}
