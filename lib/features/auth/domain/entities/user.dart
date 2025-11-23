import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String uid;
  final String displayName;
  final String email;
  final String? photoUrl;
  final int currentStreak;
  final int bestStreak;
  final int totalWorkouts;
  final double totalVolume;
  final DateTime createdAt;
  final DateTime? lastWorkoutDate;

  const User({
    required this.uid,
    required this.displayName,
    required this.email,
    this.photoUrl,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.totalWorkouts = 0,
    this.totalVolume = 0.0,
    required this.createdAt,
    this.lastWorkoutDate,
  });

  @override
  List<Object?> get props => [
    uid,
    displayName,
    email,
    photoUrl,
    currentStreak,
    bestStreak,
    totalWorkouts,
    totalVolume,
    createdAt,
    lastWorkoutDate,
  ];
}
