import 'package:hive/hive.dart';

part 'step_model.g.dart';

@HiveType(typeId: 5)
class StepModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  int steps;

  @HiveField(3)
  double distanceMiles;

  @HiveField(4)
  double caloriesBurned;

  @HiveField(5)
  int activeMinutes;

  StepModel({
    required this.id,
    required this.date,
    required this.steps,
    required this.distanceMiles,
    required this.caloriesBurned,
    required this.activeMinutes,
  });
}
