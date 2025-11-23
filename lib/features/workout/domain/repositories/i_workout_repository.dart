import 'package:dartz/dartz.dart';
import 'package:workout_tracker/core/error/failures.dart';
import 'package:workout_tracker/features/workout/domain/entities/exercise.dart';
import 'package:workout_tracker/features/workout/domain/entities/workout_plan.dart';

abstract class IWorkoutRepository {
  Future<Either<Failure, List<WorkoutPlan>>> getWorkoutPlans(String userId);
  Future<Either<Failure, void>> createWorkoutPlan(WorkoutPlan plan);
  Future<Either<Failure, List<Exercise>>> getExercises();
}
