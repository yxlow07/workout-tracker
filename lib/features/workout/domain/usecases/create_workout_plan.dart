import 'package:dartz/dartz.dart';
import 'package:workout_tracker/core/error/failures.dart';
import 'package:workout_tracker/features/workout/domain/entities/workout_plan.dart';
import 'package:workout_tracker/features/workout/domain/repositories/i_workout_repository.dart';

class CreateWorkoutPlanUseCase {
  final IWorkoutRepository repository;

  CreateWorkoutPlanUseCase(this.repository);

  Future<Either<Failure, void>> call(WorkoutPlan plan) async {
    return await repository.createWorkoutPlan(plan);
  }
}
