import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:cloud_firestore/cloud_firestore.dart' as fb;
import 'package:get_it/get_it.dart';
import 'package:workout_tracker/features/auth/data/repositories/firebase_auth_repository.dart';
import 'package:workout_tracker/features/auth/domain/repositories/i_auth_repository.dart';
import 'package:workout_tracker/features/auth/domain/usecases/auth_usecases.dart';
import 'package:workout_tracker/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workout_tracker/features/social/data/repositories/dashboard_repository.dart';
import 'package:workout_tracker/features/social/domain/repositories/i_dashboard_repository.dart';
import 'package:workout_tracker/features/social/domain/usecases/get_dashboard_stats.dart';
import 'package:workout_tracker/features/social/presentation/bloc/dashboard_bloc.dart';
import 'package:workout_tracker/features/workout/data/repositories/workout_repository.dart';
import 'package:workout_tracker/features/workout/domain/repositories/i_workout_repository.dart';
import 'package:workout_tracker/features/workout/domain/usecases/create_workout_plan.dart';
import 'package:workout_tracker/features/workout/domain/usecases/get_exercises.dart';
import 'package:workout_tracker/features/workout/domain/usecases/get_workout_plans.dart';
import 'package:workout_tracker/features/workout/presentation/bloc/workout_bloc.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  // Firebase
  getIt.registerSingleton<fb.FirebaseAuth>(fb.FirebaseAuth.instance);
  getIt.registerSingleton<fb.FirebaseFirestore>(fb.FirebaseFirestore.instance);

  // Repositories
  getIt.registerSingleton<IAuthRepository>(
    FirebaseAuthRepository(getIt<fb.FirebaseAuth>()),
  );

  // Use Cases
  getIt.registerSingleton<LoginUseCase>(LoginUseCase(getIt<IAuthRepository>()));
  getIt.registerSingleton<RegisterUseCase>(
    RegisterUseCase(getIt<IAuthRepository>()),
  );
  getIt.registerSingleton<LogoutUseCase>(
    LogoutUseCase(getIt<IAuthRepository>()),
  );
  getIt.registerSingleton<GetCurrentUserUseCase>(
    GetCurrentUserUseCase(getIt<IAuthRepository>()),
  );
  getIt.registerSingleton<CheckAuthStatusUseCase>(
    CheckAuthStatusUseCase(getIt<IAuthRepository>()),
  );
  getIt.registerSingleton<SendPasswordResetEmailUseCase>(
    SendPasswordResetEmailUseCase(getIt<IAuthRepository>()),
  );

  // Repositories (Social)
  getIt.registerSingleton<IDashboardRepository>(
    DashboardRepository(getIt<fb.FirebaseFirestore>()),
  );

  getIt.registerSingleton<IWorkoutRepository>(
    FirestoreWorkoutRepository(getIt<fb.FirebaseFirestore>()),
  );

  getIt.registerSingleton<GetWorkoutPlansUseCase>(
    GetWorkoutPlansUseCase(getIt<IWorkoutRepository>()),
  );
  getIt.registerSingleton<CreateWorkoutPlanUseCase>(
    CreateWorkoutPlanUseCase(getIt<IWorkoutRepository>()),
  );
  getIt.registerSingleton<GetExercisesUseCase>(
    GetExercisesUseCase(getIt<IWorkoutRepository>()),
  );

  getIt.registerSingleton<GetDashboardStatsUseCase>(
    GetDashboardStatsUseCase(getIt<IDashboardRepository>()),
  );

  // BLoCs
  getIt.registerSingleton<AuthBloc>(
    AuthBloc(
      loginUseCase: getIt<LoginUseCase>(),
      registerUseCase: getIt<RegisterUseCase>(),
      logoutUseCase: getIt<LogoutUseCase>(),
      getCurrentUserUseCase: getIt<GetCurrentUserUseCase>(),
      checkAuthStatusUseCase: getIt<CheckAuthStatusUseCase>(),
    ),
  );

  getIt.registerSingleton<DashboardBloc>(
    DashboardBloc(
      getDashboardStats: getIt<GetDashboardStatsUseCase>(),
      getCurrentUser: getIt<GetCurrentUserUseCase>(),
    ),
  );

  getIt.registerSingleton<WorkoutBloc>(
    WorkoutBloc(
      getWorkoutPlans: getIt<GetWorkoutPlansUseCase>(),
      createWorkoutPlan: getIt<CreateWorkoutPlanUseCase>(),
      getCurrentUser: getIt<GetCurrentUserUseCase>(),
    ),
  );
}
