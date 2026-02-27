import 'package:hive/hive.dart';

part 'nutrition_model.g.dart';

@HiveType(typeId: 3)
class FoodItemModel {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  double calories;

  @HiveField(3)
  double protein;

  @HiveField(4)
  double carbs;

  @HiveField(5)
  double fat;

  FoodItemModel({
    required this.id,
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });
}

@HiveType(typeId: 4)
class DailyNutritionModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  DateTime date;

  @HiveField(2)
  List<FoodItemModel> foods;

  @HiveField(3)
  double waterIntake;

  DailyNutritionModel({
    required this.id,
    required this.date,
    required this.foods,
    required this.waterIntake,
  });

  double get totalCalories => foods.fold(0, (sum, item) => sum + item.calories);
  double get totalProtein => foods.fold(0, (sum, item) => sum + item.protein);
  double get totalCarbs => foods.fold(0, (sum, item) => sum + item.carbs);
  double get totalFat => foods.fold(0, (sum, item) => sum + item.fat);
}
