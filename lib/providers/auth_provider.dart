import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/user_model.dart';

final authProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<UserModel?>>((ref) {
      return AuthNotifier();
    });

class AuthNotifier extends StateNotifier<AsyncValue<UserModel?>> {
  AuthNotifier() : super(const AsyncValue.loading()) {
    _loadUser();
  }

  Future<void> _loadUser() async {
    try {
      final box = await Hive.openBox<UserModel>('userBox');
      if (box.isNotEmpty) {
        state = AsyncValue.data(box.getAt(0));
      } else {
        state = const AsyncValue.data(null);
      }
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> login(
    String name,
    int age,
    double weight,
    double height,
    String gender,
  ) async {
    state = const AsyncValue.loading();
    try {
      final box = await Hive.openBox<UserModel>('userBox');
      final user = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        age: age,
        weight: weight,
        height: height,
        gender: gender,
      );
      await box.clear(); // Only store one current user
      await box.add(user);
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    try {
      final box = await Hive.openBox<UserModel>('userBox');
      await box.clear();
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateGoals(
    int stepGoal,
    int calorieGoal,
    double waterGoal,
  ) async {
    final currentUser = state.value;
    if (currentUser == null) return;

    try {
      currentUser.dailyStepGoal = stepGoal;
      currentUser.dailyCalorieGoal = calorieGoal;
      currentUser.dailyWaterGoal = waterGoal;
      await currentUser.save();
      state = AsyncValue.data(currentUser);
    } catch (e, st) {
      // Handle error implicitly
    }
  }
}
