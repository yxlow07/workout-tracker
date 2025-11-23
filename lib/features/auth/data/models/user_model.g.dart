// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  uid: json['uid'] as String,
  displayName: json['displayName'] as String,
  email: json['email'] as String,
  photoUrl: json['photoUrl'] as String?,
  currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
  bestStreak: (json['bestStreak'] as num?)?.toInt() ?? 0,
  totalWorkouts: (json['totalWorkouts'] as num?)?.toInt() ?? 0,
  totalVolume: (json['totalVolume'] as num?)?.toDouble() ?? 0.0,
  createdAt: DateTime.parse(json['createdAt'] as String),
  lastWorkoutDate: json['lastWorkoutDate'] == null
      ? null
      : DateTime.parse(json['lastWorkoutDate'] as String),
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'uid': instance.uid,
  'displayName': instance.displayName,
  'email': instance.email,
  'photoUrl': instance.photoUrl,
  'currentStreak': instance.currentStreak,
  'bestStreak': instance.bestStreak,
  'totalWorkouts': instance.totalWorkouts,
  'totalVolume': instance.totalVolume,
  'createdAt': instance.createdAt.toIso8601String(),
  'lastWorkoutDate': instance.lastWorkoutDate?.toIso8601String(),
};
