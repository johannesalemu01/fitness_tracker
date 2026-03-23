import 'package:flutter/material.dart';

class WorkoutPlanBuilder extends StatefulWidget {
  const WorkoutPlanBuilder({super.key});

  @override
  State<WorkoutPlanBuilder> createState() => _WorkoutPlanBuilderState();
}

class _WorkoutPlanBuilderState extends State<WorkoutPlanBuilder> {
  final List<String> _selectedExercises = [];

  void _toggleExercise(String name) {
    setState(() {
      if (_selectedExercises.contains(name)) {
        _selectedExercises.remove(name);
      } else {
        _selectedExercises.add(name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plan Builder')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                labelText: 'Plan Name',
                hintText: 'e.g. Summer Shred',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text("Select Exercises", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _exerciseTile("Push Ups", "Chest"),
                _exerciseTile("Squats", "Legs"),
                _exerciseTile("Pull Ups", "Back"),
                _exerciseTile("Plank", "Core"),
                _exerciseTile("Bench Press", "Chest"),
                _exerciseTile("Deadlift", "Full Body"),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _selectedExercises.isEmpty ? null : () {
                  _showSuccess(context);
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: Text("Create Plan (${_selectedExercises.length})"),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _exerciseTile(String name, String muscle) {
    final isSelected = _selectedExercises.contains(name);
    return CheckboxListTile(
      title: Text(name),
      subtitle: Text(muscle),
      value: isSelected,
      onChanged: (_) => _toggleExercise(name),
      secondary: const Icon(Icons.fitness_center),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }

  void _showSuccess(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.green, size: 80),
            const SizedBox(height: 16),
            const Text("Plan Created!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text("Your custom workout plan is ready to go."),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              child: const Text("Done"),
            ),
          ],
        ),
      ),
    );
  }
}

typedef TextEditingError = String;
