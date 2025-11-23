import 'package:dartz/dartz.dart';
import 'package:workout_tracker/core/error/failures.dart';
import 'package:workout_tracker/features/workout/domain/entities/exercise.dart';
import 'package:workout_tracker/features/workout/domain/repositories/i_workout_repository.dart';

class GetExercisesUseCase {
  final IWorkoutRepository repository;

  GetExercisesUseCase(this.repository);

  Future<Either<Failure, List<Exercise>>> call() async {
    return await repository.getExercises();
  }
}
