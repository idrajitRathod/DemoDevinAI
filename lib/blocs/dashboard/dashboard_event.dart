part of 'dashboard_bloc.dart';

sealed class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

final class DashboardDataRequested extends DashboardEvent {
  const DashboardDataRequested();
}

final class DashboardTabChanged extends DashboardEvent {
  const DashboardTabChanged({required this.tabIndex});

  final int tabIndex;

  @override
  List<Object?> get props => [tabIndex];
}
