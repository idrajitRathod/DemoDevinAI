import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/auth/auth_bloc.dart';
import 'blocs/dashboard/dashboard_bloc.dart';
import 'data/api/api_client.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/dashboard_repository.dart';
import 'screens/login_screen.dart';

void main() {
  final apiClient = ApiClient();
  final authRepository = AuthRepository(apiClient: apiClient);
  final dashboardRepository = DashboardRepository(apiClient: apiClient);

  runApp(MyApp(
    authRepository: authRepository,
    dashboardRepository: dashboardRepository,
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.authRepository,
    required this.dashboardRepository,
  });

  final AuthRepository authRepository;
  final DashboardRepository dashboardRepository;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthBloc(authRepository: authRepository),
        ),
        BlocProvider(
          create: (_) => DashboardBloc(
            dashboardRepository: dashboardRepository,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Demo Devin AI',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
