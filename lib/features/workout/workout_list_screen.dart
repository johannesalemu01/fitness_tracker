import 'package:flutter/material.dart';
import 'workout_plan_builder.dart';

class WorkoutListScreen extends StatelessWidget {
  const WorkoutListScreen({super.key});

  final List<Map<String, dynamic>> mockWorkouts = const [
    {"title": "Full Body Power", "duration": "45 min", "exercises": 6},
    {"title": "Upper Body Pump", "duration": "60 min", "exercises": 8},
    {"title": "Leg Day CRUSH", "duration": "50 min", "exercises": 5},
    {"title": "Core Blast", "duration": "20 min", "exercises": 4},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Workouts')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockWorkouts.length,
        itemBuilder: (context, index) {
          final workout = mockWorkouts[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondaryContainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.fitness_center),
              ),
              title: Text(
                workout['title'],
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Text('${workout['duration']} • ${workout['exercises']} exercises'),
              trailing: ElevatedButton(
                onPressed: () {},
                child: const Text('Start'),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const WorkoutPlanBuilder()),
          );
        },
        label: const Text('Build Plan'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}
