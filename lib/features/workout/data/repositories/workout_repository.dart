import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:workout_tracker/core/error/failures.dart';
import 'package:workout_tracker/features/workout/data/models/workout_models.dart';
import 'package:workout_tracker/features/workout/domain/entities/exercise.dart';
import 'package:workout_tracker/features/workout/domain/entities/workout_plan.dart';
import 'package:workout_tracker/features/workout/domain/repositories/i_workout_repository.dart';

class FirestoreWorkoutRepository implements IWorkoutRepository {
  final FirebaseFirestore _firestore;

  FirestoreWorkoutRepository(this._firestore);

  @override
  Future<Either<Failure, List<WorkoutPlan>>> getWorkoutPlans(
    String userId,
  ) async {
    try {
      // Fetch system presets and user's custom plans
      final querySnapshot = await _firestore
          .collection('workout_plans')
          .where(
            Filter.or(
              Filter('creatorId', isEqualTo: 'system'),
              Filter('creatorId', isEqualTo: userId),
            ),
          )
          .get();

      final plans = querySnapshot.docs
          .map((doc) => WorkoutPlanModel.fromJson(doc.data()))
          .toList();

      return Right(plans);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> createWorkoutPlan(WorkoutPlan plan) async {
    try {
      final planModel = WorkoutPlanModel(
        id: plan.id,
        creatorId: plan.creatorId,
        name: plan.name,
        description: plan.description,
        exercises: plan.exercises,
      );

      await _firestore
          .collection('workout_plans')
          .doc(plan.id)
          .set(planModel.toJson());

      return const Right(null);
    } catch (e) {
      debugPrint('FirestoreWorkoutRepository: Error creating plan - $e');
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Exercise>>> getExercises() async {
    try {
      final querySnapshot = await _firestore.collection('exercises').get();

      final exercises = querySnapshot.docs
          .map((doc) => ExerciseModel.fromJson(doc.data()))
          .toList();

      return Right(exercises);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
