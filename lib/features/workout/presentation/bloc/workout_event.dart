part of 'workout_bloc.dart';

abstract class WorkoutEvent extends Equatable {
  const WorkoutEvent();

  @override
  List<Object> get props => [];
}

class LoadWorkoutPlans extends WorkoutEvent {}

class CreatePlan extends WorkoutEvent {
  final String name;
  final String description;
  final List<WorkoutExercise> exercises;

  const CreatePlan({
    required this.name,
    required this.description,
    required this.exercises,
  });

  @override
  List<Object> get props => [name, description, exercises];
}
