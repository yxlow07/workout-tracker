import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:workout_tracker/features/auth/domain/usecases/auth_usecases.dart';
import 'package:workout_tracker/features/social/domain/entities/dashboard_stats.dart';
import 'package:workout_tracker/features/social/domain/usecases/get_dashboard_stats.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetDashboardStatsUseCase getDashboardStats;
  final GetCurrentUserUseCase getCurrentUser;

  DashboardBloc({required this.getDashboardStats, required this.getCurrentUser})
    : super(DashboardInitial()) {
    on<LoadDashboardStats>(_onLoadDashboardStats);
  }

  Future<void> _onLoadDashboardStats(
    LoadDashboardStats event,
    Emitter<DashboardState> emit,
  ) async {
    emit(DashboardLoading());

    final userResult = await getCurrentUser();

    await userResult.fold(
      (failure) async => emit(DashboardError(failure.message)),
      (user) async {
        final statsResult = await getDashboardStats(user.uid);
        statsResult.fold(
          (failure) => emit(DashboardError(failure.message)),
          (stats) => emit(DashboardLoaded(stats)),
        );
      },
    );
  }
}
