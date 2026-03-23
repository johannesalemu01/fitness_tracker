import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/nutrition_model.dart';
import 'package:intl/intl.dart';

final nutritionProvider =
    StateNotifierProvider<
      NutritionNotifier,
      AsyncValue<List<DailyNutritionModel>>
    >((ref) {
      return NutritionNotifier();
    });

// Provides nutrition data for today specifically
final todayNutritionProvider = Provider<DailyNutritionModel?>((ref) {
  final nutritionList = ref.watch(nutritionProvider).value ?? [];
  final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());

  try {
    return nutritionList.firstWhere(
      (n) => DateFormat('yyyy-MM-dd').format(n.date) == todayStr,
    );
  } catch (e) {
    return null; // Return null if nothing exists for today yet
  }
});

class NutritionNotifier
    extends StateNotifier<AsyncValue<List<DailyNutritionModel>>> {
  NutritionNotifier() : super(const AsyncValue.loading()) {
    _loadNutrition();
  }

  Future<void> _loadNutrition() async {
    try {
      final box = await Hive.openBox<DailyNutritionModel>('nutritionBox');
      state = AsyncValue.data(box.values.toList().cast<DailyNutritionModel>());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<DailyNutritionModel> _getOrCreateTodayModel() async {
    final box = await Hive.openBox<DailyNutritionModel>('nutritionBox');
    final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());

    final existing = box.values.cast<DailyNutritionModel>().where(
      (n) => DateFormat('yyyy-MM-dd').format(n.date) == todayStr,
    );

    if (existing.isNotEmpty) {
      return existing.first;
    }

    final newModel = DailyNutritionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      foods: [],
      waterIntake: 0,
    );
    await box.add(newModel);

    // Refresh state
    state = AsyncValue.data(box.values.toList().cast<DailyNutritionModel>());
    return newModel;
  }

  Future<void> addFood(FoodItemModel food) async {
    try {
      final todayModel = await _getOrCreateTodayModel();
      // Need a new list to trigger Hive update properly if nested
      todayModel.foods = [...todayModel.foods, food];
      await todayModel.save();

      final box = await Hive.openBox<DailyNutritionModel>('nutritionBox');
      state = AsyncValue.data(box.values.toList().cast<DailyNutritionModel>());
    } catch (e) {
      // Handle
    }
  }

  Future<void> addWater(double amount) async {
    try {
      final todayModel = await _getOrCreateTodayModel();
      todayModel.waterIntake += amount;
      await todayModel.save();

      final box = await Hive.openBox<DailyNutritionModel>('nutritionBox');
      state = AsyncValue.data(box.values.toList().cast<DailyNutritionModel>());
    } catch (e) {
      // Handle
    }
  }
}
