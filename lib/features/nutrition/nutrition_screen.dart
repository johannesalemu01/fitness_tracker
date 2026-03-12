import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class NutritionScreen extends StatelessWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nutrition')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCaloriesSummary(context),
            const SizedBox(height: 24),
            _buildMacros(context),
            const SizedBox(height: 24),
            _buildMealsList(context),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildCaloriesSummary(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatText("Eaten", "1240"),
          CircularPercentIndicator(
            radius: 50.0,
            lineWidth: 10.0,
            percent: 1240 / 2200,
            center: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("960", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                Text("Remaining", style: TextStyle(fontSize: 10)),
              ],
            ),
            progressColor: Colors.green,
            backgroundColor: Colors.green.withOpacity(0.2),
            circularStrokeCap: CircularStrokeCap.round,
          ),
          _buildStatText("Burned", "320"),
        ],
      ),
    );
  }

  Widget _buildStatText(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildMacros(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildMacroCard(context, "Carbs", 120, 250, Colors.orange)),
        const SizedBox(width: 10),
        Expanded(child: _buildMacroCard(context, "Protein", 90, 150, Colors.redAccent)),
        const SizedBox(width: 10),
        Expanded(child: _buildMacroCard(context, "Fat", 40, 70, Colors.blueAccent)),
      ],
    );
  }

  Widget _buildMacroCard(BuildContext context, String title, double current, double goal, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          LinearPercentIndicator(
            lineHeight: 8.0,
            percent: current / goal,
            progressColor: color,
            barRadius: const Radius.circular(10),
          ),
          const SizedBox(height: 10),
          Text("${current.toInt()} / ${goal.toInt()}g", style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildMealsList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Today's Meals", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildMealCard("Breakfast", "450 kcal", Icons.breakfast_dining),
        _buildMealCard("Lunch", "600 kcal", Icons.lunch_dining),
        _buildMealCard("Dinner", "Adding...", Icons.dinner_dining),
        _buildMealCard("Snacks", "190 kcal", Icons.fastfood),
      ],
    );
  }

  Widget _buildMealCard(String title, String subtitle, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.orange),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.add_circle_outline),
        onTap: () {},
      ),
    );
  }
}
