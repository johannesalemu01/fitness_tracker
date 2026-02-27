import 'package:hive/hive.dart';

part 'workout_model.g.dart';

@HiveType(typeId: 1)
class ExerciseModel {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String focusArea;

  @HiveField(3)
  int sets;

  @HiveField(4)
  int reps;

  @HiveField(5)
  double weight;

  ExerciseModel({
    required this.id,
    required this.name,
    required this.focusArea,
    required this.sets,
    required this.reps,
    required this.weight,
  });
}

@HiveType(typeId: 2)
class WorkoutModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  DateTime date;

  @HiveField(3)
  int durationMinutes;

  @HiveField(4)
  List<ExerciseModel> exercises;

  @HiveField(5)
  int totalVolume;

  WorkoutModel({
    required this.id,
    required this.name,
    required this.date,
    required this.durationMinutes,
    required this.exercises,
    required this.totalVolume,
  });
}
