import 'package:equatable/equatable.dart';

class DashboardStats extends Equatable {
  final int currentStreak;
  final int totalWorkouts;
  final double totalVolume;
  final DateTime? lastWorkoutDate;

  const DashboardStats({
    required this.currentStreak,
    required this.totalWorkouts,
    required this.totalVolume,
    this.lastWorkoutDate,
  });

  @override
  List<Object?> get props => [
    currentStreak,
    totalWorkouts,
    totalVolume,
    lastWorkoutDate,
  ];
}
