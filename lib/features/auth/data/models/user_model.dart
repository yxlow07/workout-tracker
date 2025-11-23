import 'package:json_annotation/json_annotation.dart';
import 'package:workout_tracker/features/auth/domain/entities/user.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel extends User {
  const UserModel({
    required super.uid,
    required super.displayName,
    required super.email,
    super.photoUrl,
    super.currentStreak = 0,
    super.bestStreak = 0,
    super.totalWorkouts = 0,
    super.totalVolume = 0.0,
    required super.createdAt,
    super.lastWorkoutDate,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  factory UserModel.fromEntity(User user) {
    return UserModel(
      uid: user.uid,
      displayName: user.displayName,
      email: user.email,
      photoUrl: user.photoUrl,
      currentStreak: user.currentStreak,
      bestStreak: user.bestStreak,
      totalWorkouts: user.totalWorkouts,
      totalVolume: user.totalVolume,
      createdAt: user.createdAt,
      lastWorkoutDate: user.lastWorkoutDate,
    );
  }
}
