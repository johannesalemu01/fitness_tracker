import 'package:hive/hive.dart';

part 'sleep_model.g.dart';

@HiveType(typeId: 6)
class SleepModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  DateTime bedTime;

  @HiveField(3)
  DateTime wakeUpTime;

  @HiveField(4)
  int sleepDurationMinutes;

  @HiveField(5)
  int sleepQualityRating; // 1 to 5

  SleepModel({
    required this.id,
    required this.date,
    required this.bedTime,
    required this.wakeUpTime,
    required this.sleepDurationMinutes,
    required this.sleepQualityRating,
  });
}
