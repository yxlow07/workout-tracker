import 'package:workout_tracker/features/workout/domain/entities/exercise.dart';
import 'package:workout_tracker/features/workout/domain/entities/workout_plan.dart';

class ExerciseModel extends Exercise {
  const ExerciseModel({
    required super.id,
    required super.name,
    required super.muscleGroup,
    required super.equipment,
    super.videoUrl,
    super.instructions,
  });

  factory ExerciseModel.fromJson(Map<String, dynamic> json) {
    return ExerciseModel(
      id: json['id'] as String,
      name: json['name'] as String,
      muscleGroup: json['muscleGroup'] as String,
      equipment: json['equipment'] as String,
      videoUrl: json['videoUrl'] as String?,
      instructions: json['instructions'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'muscleGroup': muscleGroup,
      'equipment': equipment,
      'videoUrl': videoUrl,
      'instructions': instructions,
    };
  }
}

class WorkoutPlanModel extends WorkoutPlan {
  const WorkoutPlanModel({
    required super.id,
    required super.creatorId,
    required super.name,
    required super.description,
    required super.exercises,
  });

  factory WorkoutPlanModel.fromJson(Map<String, dynamic> json) {
    return WorkoutPlanModel(
      id: json['id'] as String? ?? '',
      creatorId: json['creatorId'] as String? ?? '',
      name: json['name'] as String? ?? 'Untitled Plan',
      description: json['description'] as String? ?? '',
      exercises:
          (json['exercises'] as List<dynamic>?)
              ?.map(
                (e) => WorkoutExerciseModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'creatorId': creatorId,
      'name': name,
      'description': description,
      'exercises': exercises.map((e) {
        if (e is WorkoutExerciseModel) {
          return e.toJson();
        }
        return WorkoutExerciseModel(
          exerciseId: e.exerciseId,
          name: e.name,
          sets: e.sets,
          reps: e.reps,
          restSeconds: e.restSeconds,
        ).toJson();
      }).toList(),
    };
  }
}

class WorkoutExerciseModel extends WorkoutExercise {
  const WorkoutExerciseModel({
    required super.exerciseId,
    required super.name,
    required super.sets,
    required super.reps,
    required super.restSeconds,
  });

  factory WorkoutExerciseModel.fromJson(Map<String, dynamic> json) {
    return WorkoutExerciseModel(
      exerciseId: json['exerciseId'] as String? ?? '',
      name: json['name'] as String? ?? 'Unknown Exercise',
      sets: (json['sets'] as num?)?.toInt() ?? 0,
      reps: json['reps'] as String? ?? '0',
      restSeconds: (json['restSeconds'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exerciseId': exerciseId,
      'name': name,
      'sets': sets,
      'reps': reps,
      'restSeconds': restSeconds,
    };
  }
}
