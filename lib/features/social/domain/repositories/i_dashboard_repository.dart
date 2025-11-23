import 'package:dartz/dartz.dart';
import 'package:workout_tracker/core/error/failures.dart';
import 'package:workout_tracker/features/social/domain/entities/dashboard_stats.dart';

abstract class IDashboardRepository {
  Future<Either<Failure, DashboardStats>> getDashboardStats(String userId);
}
