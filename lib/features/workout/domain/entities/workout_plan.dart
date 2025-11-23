import 'package:equatable/equatable.dart';

class WorkoutPlan extends Equatable {
  final String id;
  final String creatorId;
  final String name;
  final String description;
  final List<WorkoutExercise> exercises;

  const WorkoutPlan({
    required this.id,
    required this.creatorId,
    required this.name,
    required this.description,
    required this.exercises,
  });

  @override
  List<Object?> get props => [id, creatorId, name, description, exercises];
}

class WorkoutExercise extends Equatable {
  final String exerciseId;
  final String name; // Denormalized for easier display
  final int sets;
  final String reps;
  final int restSeconds;

  const WorkoutExercise({
    required this.exerciseId,
    required this.name,
    required this.sets,
    required this.reps,
    required this.restSeconds,
  });

  @override
  List<Object?> get props => [exerciseId, name, sets, reps, restSeconds];
}
