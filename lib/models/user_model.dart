import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int age;

  @HiveField(3)
  double weight;

  @HiveField(4)
  double height;

  @HiveField(5)
  String gender;

  @HiveField(6)
  int dailyStepGoal;

  @HiveField(7)
  int dailyCalorieGoal;

  @HiveField(8)
  double dailyWaterGoal;

  UserModel({
    required this.id,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
    this.dailyStepGoal = 10000,
    this.dailyCalorieGoal = 2000,
    this.dailyWaterGoal = 2.5,
  });

  factory UserModel.initial() {
    return UserModel(
      id: '',
      name: '',
      age: 0,
      weight: 0,
      height: 0,
      gender: '',
    );
  }
}
