import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';
import 'package:workout_tracker/features/auth/domain/usecases/auth_usecases.dart';
import 'package:workout_tracker/features/workout/domain/entities/workout_plan.dart';
import 'package:workout_tracker/features/workout/domain/usecases/create_workout_plan.dart';
import 'package:workout_tracker/features/workout/domain/usecases/get_workout_plans.dart';

part 'workout_event.dart';
part 'workout_state.dart';

class WorkoutBloc extends Bloc<WorkoutEvent, WorkoutState> {
  final GetWorkoutPlansUseCase getWorkoutPlans;
  final CreateWorkoutPlanUseCase createWorkoutPlan;
  final GetCurrentUserUseCase getCurrentUser;

  WorkoutBloc({
    required this.getWorkoutPlans,
    required this.createWorkoutPlan,
    required this.getCurrentUser,
  }) : super(WorkoutInitial()) {
    on<LoadWorkoutPlans>(_onLoadWorkoutPlans);
    on<CreatePlan>(_onCreatePlan);
  }

  Future<void> _onLoadWorkoutPlans(
    LoadWorkoutPlans event,
    Emitter<WorkoutState> emit,
  ) async {
    emit(WorkoutLoading());

    final userResult = await getCurrentUser();

    await userResult.fold(
      (failure) async => emit(WorkoutError(failure.message)),
      (user) async {
        final plansResult = await getWorkoutPlans(user.uid);
        plansResult.fold(
          (failure) => emit(WorkoutError(failure.message)),
          (plans) => emit(WorkoutLoaded(plans)),
        );
      },
    );
  }

  Future<void> _onCreatePlan(
    CreatePlan event,
    Emitter<WorkoutState> emit,
  ) async {
    debugPrint('WorkoutBloc: Received CreatePlan event');
    emit(WorkoutLoading());

    final userResult = await getCurrentUser();

    await userResult.fold(
      (failure) async {
        debugPrint('WorkoutBloc: Failed to get user - ${failure.message}');
        emit(WorkoutError(failure.message));
      },
      (user) async {
        debugPrint('WorkoutBloc: Creating plan for user ${user.uid}');
        final plan = WorkoutPlan(
          id: const Uuid().v4(),
          creatorId: user.uid,
          name: event.name,
          description: event.description,
          exercises: event.exercises,
        );

        final result = await createWorkoutPlan(plan);
        result.fold(
          (failure) {
            debugPrint(
              'WorkoutBloc: Failed to create plan - ${failure.message}',
            );
            emit(WorkoutError(failure.message));
          },
          (_) {
            debugPrint('WorkoutBloc: Plan created successfully');
            emit(PlanCreatedSuccess());
            add(LoadWorkoutPlans()); // Reload list
          },
        );
      },
    );
  }
}
