import 'package:equatable/equatable.dart';

class Exercise extends Equatable {
  final String id;
  final String name;
  final String muscleGroup;
  final String equipment;
  final String? videoUrl;
  final String? instructions;

  const Exercise({
    required this.id,
    required this.name,
    required this.muscleGroup,
    required this.equipment,
    this.videoUrl,
    this.instructions,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    muscleGroup,
    equipment,
    videoUrl,
    instructions,
  ];
}
