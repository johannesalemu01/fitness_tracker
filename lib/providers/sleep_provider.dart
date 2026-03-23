import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/sleep_model.dart';
import 'package:intl/intl.dart';

final sleepProvider = StateNotifierProvider<SleepNotifier, AsyncValue<List<SleepModel>>>((ref) {
  return SleepNotifier();
});

class SleepNotifier extends StateNotifier<AsyncValue<List<SleepModel>>> {
  SleepNotifier() : super(const AsyncValue.loading()) {
    _loadSleepData();
  }

  Future<void> _loadSleepData() async {
    try {
      final box = await Hive.openBox<SleepModel>('sleepBox');
      
      // Sort by date descending
      final list = box.values.toList().cast<SleepModel>();
      list.sort((a, b) => b.date.compareTo(a.date));
      
      state = AsyncValue.data(list);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addSleepEntry(DateTime bedTime, DateTime wakeUpTime, int qualityRating) async {
    try {
      final box = await Hive.openBox<SleepModel>('sleepBox');
      
      final durationMinutes = wakeUpTime.difference(bedTime).inMinutes;
      
      final newModel = SleepModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        date: wakeUpTime, // Date of waking up represents that night's sleep
        bedTime: bedTime,
        wakeUpTime: wakeUpTime,
        sleepDurationMinutes: durationMinutes,
        sleepQualityRating: qualityRating,
      );
      
      await box.add(newModel);
      
      final currentList = state.value ?? [];
      final updatedList = [...currentList, newModel];
      updatedList.sort((a, b) => b.date.compareTo(a.date));
      
      state = AsyncValue.data(updatedList);
    } catch (e) {
      // Handle
    }
  }
}
