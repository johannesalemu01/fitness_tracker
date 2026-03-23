import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/step_model.dart';
import 'package:intl/intl.dart';

final stepProvider = StateNotifierProvider<StepNotifier, AsyncValue<List<StepModel>>>((ref) {
  return StepNotifier();
});

final todayStepProvider = Provider<StepModel?>((ref) {
  final stepList = ref.watch(stepProvider).value ?? [];
  final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
  
  try {
    return stepList.firstWhere(
      (s) => DateFormat('yyyy-MM-dd').format(s.date) == todayStr
    );
  } catch (e) {
    return null;
  }
});

class StepNotifier extends StateNotifier<AsyncValue<List<StepModel>>> {
  StepNotifier() : super(const AsyncValue.loading()) {
    _loadSteps();
  }

  Future<void> _loadSteps() async {
    try {
      final box = await Hive.openBox<StepModel>('stepBox');
      state = AsyncValue.data(box.values.toList().cast<StepModel>());
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<StepModel> _getOrCreateTodayModel() async {
    final box = await Hive.openBox<StepModel>('stepBox');
    final todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    
    final existing = box.values.cast<StepModel>().where(
      (s) => DateFormat('yyyy-MM-dd').format(s.date) == todayStr
    );

    if (existing.isNotEmpty) {
      return existing.first;
    }

    final newModel = StepModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      steps: 0,
      distanceMiles: 0,
      caloriesBurned: 0,
      activeMinutes: 0,
    );
    await box.add(newModel);
    
    state = AsyncValue.data(box.values.toList().cast<StepModel>());
    return newModel;
  }

  Future<void> addSteps(int stepsToAdd) async {
    try {
      final todayModel = await _getOrCreateTodayModel();
      todayModel.steps += stepsToAdd;
      
      // Rough estimations
      todayModel.distanceMiles += (stepsToAdd / 2000); 
      todayModel.caloriesBurned += (stepsToAdd * 0.04);
      todayModel.activeMinutes += (stepsToAdd / 100).ceil();
      
      await todayModel.save();
      
      final box = await Hive.openBox<StepModel>('stepBox');
      state = AsyncValue.data(box.values.toList().cast<StepModel>());
    } catch (e) {
      // Handle
    }
  }
}
