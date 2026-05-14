import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/api/api_client.dart';
import '../../data/repositories/dashboard_repository.dart';
import '../../models/dashboard_data.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc({required DashboardRepository dashboardRepository})
      : _dashboardRepository = dashboardRepository,
        super(const DashboardInitial()) {
    on<DashboardDataRequested>(_onDataRequested);
    on<DashboardTabChanged>(_onTabChanged);
  }

  final DashboardRepository _dashboardRepository;

  Future<void> _onDataRequested(
    DashboardDataRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoading(selectedTab: state.selectedTab));
    try {
      final data = await _dashboardRepository.getDashboardData();
      emit(DashboardLoaded(data: data, selectedTab: state.selectedTab));
    } on ApiException catch (e) {
      emit(DashboardError(
        message: e.message,
        selectedTab: state.selectedTab,
      ));
    }
  }

  void _onTabChanged(
    DashboardTabChanged event,
    Emitter<DashboardState> emit,
  ) {
    final currentState = state;
    if (currentState is DashboardLoaded) {
      emit(DashboardLoaded(
        data: currentState.data,
        selectedTab: event.tabIndex,
      ));
    } else {
      emit(DashboardLoading(selectedTab: event.tabIndex));
    }
  }
}
