import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:workout_tracker/core/error/failures.dart';
import 'package:workout_tracker/features/social/data/models/dashboard_stats_model.dart';
import 'package:workout_tracker/features/social/domain/entities/dashboard_stats.dart';
import 'package:workout_tracker/features/social/domain/repositories/i_dashboard_repository.dart';

class DashboardRepository implements IDashboardRepository {
  final FirebaseFirestore _firestore;

  DashboardRepository(this._firestore);

  @override
  Future<Either<Failure, DashboardStats>> getDashboardStats(
    String userId,
  ) async {
    try {
      final docSnapshot = await _firestore
          .collection('users')
          .doc(userId)
          .get();

      if (!docSnapshot.exists) {
        // Return default stats for new users
        return const Right(
          DashboardStatsModel(
            currentStreak: 0,
            totalWorkouts: 0,
            totalVolume: 0,
          ),
        );
      }

      final data = docSnapshot.data();
      if (data == null) {
        return const Left(ServerFailure('User data is empty'));
      }

      return Right(DashboardStatsModel.fromJson(data));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
