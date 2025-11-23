import 'package:dartz/dartz.dart';
import 'package:workout_tracker/core/error/failures.dart';
import 'package:workout_tracker/features/workout/domain/entities/workout_plan.dart';
import 'package:workout_tracker/features/workout/domain/repositories/i_workout_repository.dart';

class GetWorkoutPlansUseCase {
  final IWorkoutRepository repository;

  GetWorkoutPlansUseCase(this.repository);

  Future<Either<Failure, List<WorkoutPlan>>> call(String userId) async {
    return await repository.getWorkoutPlans(userId);
  }
}
