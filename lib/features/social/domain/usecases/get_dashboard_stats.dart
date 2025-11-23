import 'package:dartz/dartz.dart';
import 'package:workout_tracker/core/error/failures.dart';
import 'package:workout_tracker/features/social/domain/entities/dashboard_stats.dart';
import 'package:workout_tracker/features/social/domain/repositories/i_dashboard_repository.dart';

class GetDashboardStatsUseCase {
  final IDashboardRepository repository;

  GetDashboardStatsUseCase(this.repository);

  Future<Either<Failure, DashboardStats>> call(String userId) async {
    return await repository.getDashboardStats(userId);
  }
}
