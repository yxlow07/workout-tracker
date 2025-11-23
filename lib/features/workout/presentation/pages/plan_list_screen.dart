import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:workout_tracker/core/services/service_locator.dart';
import 'package:workout_tracker/features/workout/domain/entities/workout_plan.dart';
import 'package:workout_tracker/features/workout/presentation/bloc/workout_bloc.dart';

class PlanListScreen extends StatelessWidget {
  const PlanListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = getIt<WorkoutBloc>();
    if (bloc.state is WorkoutInitial) {
      bloc.add(LoadWorkoutPlans());
    }
    return BlocProvider.value(value: bloc, child: const _PlanListView());
  }
}

class _PlanListView extends StatelessWidget {
  const _PlanListView();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Workout Plans'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'My Plans'),
              Tab(text: 'Presets'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [_PlanList(isPreset: false), _PlanList(isPreset: true)],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.go('/home/plans/create'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

class _PlanList extends StatelessWidget {
  final bool isPreset;

  const _PlanList({required this.isPreset});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WorkoutBloc, WorkoutState>(
      builder: (context, state) {
        if (state is WorkoutLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is WorkoutError) {
          return Center(child: Text('Error: ${state.message}'));
        } else if (state is WorkoutLoaded) {
          final plans = state.plans.where((p) {
            final isSystem = p.creatorId == 'system';
            return isPreset ? isSystem : !isSystem;
          }).toList();

          if (plans.isEmpty) {
            return Center(
              child: Text(
                isPreset ? 'No preset plans found' : 'No custom plans yet',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: plans.length,
            itemBuilder: (context, index) {
              final plan = plans[index];
              return _PlanCard(plan: plan);
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class _PlanCard extends StatelessWidget {
  final WorkoutPlan plan;

  const _PlanCard({required this.plan});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(plan.name),
        subtitle: Text(
          '${plan.exercises.length} Exercises • ${plan.description}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          // TODO: Navigate to plan detail
        },
      ),
    );
  }
}
