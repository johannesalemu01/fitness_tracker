import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/workout_model.dart';

final workoutProvider =
    StateNotifierProvider<WorkoutNotifier, AsyncValue<List<WorkoutModel>>>((
      ref,
    ) {
      return WorkoutNotifier();
    });

class WorkoutNotifier extends StateNotifier<AsyncValue<List<WorkoutModel>>> {
  WorkoutNotifier() : super(const AsyncValue.loading()) {
    _loadWorkouts();
  }

  Future<void> _loadWorkouts() async {
    try {
      final box = await Hive.openBox<WorkoutModel>('workoutBox');
      state = AsyncValue.data(box.values.toList().cast<WorkoutModel>());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addWorkout(WorkoutModel workout) async {
    try {
      final box = await Hive.openBox<WorkoutModel>('workoutBox');
      await box.add(workout);
      final currentList = state.value ?? [];
      state = AsyncValue.data([...currentList, workout]);
    } catch (e) {
      // err
    }
  }

  Future<void> deleteWorkout(WorkoutModel workout) async {
    try {
      await workout.delete();
      final currentList = state.value ?? [];
      state = AsyncValue.data(
        currentList.where((w) => w.id != workout.id).toList(),
      );
    } catch (e) {
      // err
    }
  }
}
