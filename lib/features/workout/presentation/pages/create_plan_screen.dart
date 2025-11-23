import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:workout_tracker/core/services/service_locator.dart';
import 'package:workout_tracker/features/workout/domain/entities/workout_plan.dart';
import 'package:workout_tracker/features/workout/presentation/bloc/workout_bloc.dart';

class CreatePlanScreen extends StatelessWidget {
  const CreatePlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<WorkoutBloc>(),
      child: const _CreatePlanView(),
    );
  }
}

class _CreatePlanView extends StatefulWidget {
  const _CreatePlanView();

  @override
  State<_CreatePlanView> createState() => _CreatePlanViewState();
}

class _CreatePlanViewState extends State<_CreatePlanView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final List<WorkoutExercise> _exercises = [];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _addExercise() {
    // Placeholder for Exercise Picker
    // For now, we'll add a dummy exercise
    setState(() {
      _exercises.add(
        WorkoutExercise(
          exerciseId: 'dummy_id_${_exercises.length}',
          name: 'Exercise ${_exercises.length + 1}',
          sets: 3,
          reps: '10',
          restSeconds: 60,
        ),
      );
    });
  }

  void _savePlan() {
    debugPrint('CreatePlanScreen: Save button pressed');
    if (_formKey.currentState!.validate()) {
      if (_exercises.isEmpty) {
        debugPrint('CreatePlanScreen: Validation failed - No exercises');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please add at least one exercise')),
        );
        return;
      }

      debugPrint('CreatePlanScreen: Dispatching CreatePlan event');
      debugPrint('Plan Name: ${_nameController.text}');
      debugPrint('Exercises count: ${_exercises.length}');

      context.read<WorkoutBloc>().add(
        CreatePlan(
          name: _nameController.text,
          description: _descriptionController.text,
          exercises: _exercises,
        ),
      );
    } else {
      debugPrint('CreatePlanScreen: Form validation failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<WorkoutBloc, WorkoutState>(
      listener: (context, state) {
        if (state is PlanCreatedSuccess) {
          debugPrint('CreatePlanScreen: Plan created successfully');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Plan created successfully')),
          );
          context.pop();
        } else if (state is WorkoutError) {
          debugPrint(
            'CreatePlanScreen: Error creating plan - ${state.message}',
          );
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Error: ${state.message}')));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Create Workout Plan'),
          actions: [
            IconButton(icon: const Icon(Icons.check), onPressed: _savePlan),
          ],
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Plan Name',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Exercises',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: _addExercise,
                  ),
                ],
              ),
              if (_exercises.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: Text('No exercises added yet')),
                )
              else
                ReorderableListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _exercises.length,
                  onReorder: (oldIndex, newIndex) {
                    setState(() {
                      if (oldIndex < newIndex) {
                        newIndex -= 1;
                      }
                      final item = _exercises.removeAt(oldIndex);
                      _exercises.insert(newIndex, item);
                    });
                  },
                  itemBuilder: (context, index) {
                    final exercise = _exercises[index];
                    return Card(
                      key: UniqueKey(),
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: CircleAvatar(child: Text('${index + 1}')),
                        title: Text(exercise.name),
                        subtitle: Text(
                          '${exercise.sets} sets x ${exercise.reps} reps',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            setState(() {
                              _exercises.removeAt(index);
                            });
                          },
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
