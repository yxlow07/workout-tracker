import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:workout_tracker/features/social/domain/entities/dashboard_stats.dart';

class DashboardStatsModel extends DashboardStats {
  const DashboardStatsModel({
    required super.currentStreak,
    required super.totalWorkouts,
    required super.totalVolume,
    super.lastWorkoutDate,
  });

  factory DashboardStatsModel.fromJson(Map<String, dynamic> json) {
    return DashboardStatsModel(
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
      totalWorkouts: (json['totalWorkouts'] as num?)?.toInt() ?? 0,
      totalVolume: (json['totalVolume'] as num?)?.toDouble() ?? 0.0,
      lastWorkoutDate: json['lastWorkoutDate'] != null
          ? (json['lastWorkoutDate'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currentStreak': currentStreak,
      'totalWorkouts': totalWorkouts,
      'totalVolume': totalVolume,
      'lastWorkoutDate': lastWorkoutDate != null
          ? Timestamp.fromDate(lastWorkoutDate!)
          : null,
    };
  }
}
