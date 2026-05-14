part of 'dashboard_bloc.dart';

sealed class DashboardState extends Equatable {
  const DashboardState({this.selectedTab = 0});

  final int selectedTab;

  @override
  List<Object?> get props => [selectedTab];
}

final class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

final class DashboardLoading extends DashboardState {
  const DashboardLoading({super.selectedTab});
}

final class DashboardLoaded extends DashboardState {
  const DashboardLoaded({required this.data, super.selectedTab});

  final DashboardData data;

  @override
  List<Object?> get props => [data, selectedTab];
}

final class DashboardError extends DashboardState {
  const DashboardError({required this.message, super.selectedTab});

  final String message;

  @override
  List<Object?> get props => [message, selectedTab];
}
