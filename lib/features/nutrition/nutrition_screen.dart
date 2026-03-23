import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NutritionScreen extends ConsumerWidget {
  const NutritionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nutrition')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildNutritionSummary(context),
            const SizedBox(height: 32),
            _buildSectionHeader(context, "Today's Meals"),
            const SizedBox(height: 16),
            _buildMealItem(
              context,
              "Oatmeal with Berries",
              "Breakfast • 350 kcal",
              "https://images.unsplash.com/photo-1517673132405-a56a62b18caf?auto=format&fit=crop&w=400&q=80",
            ),
            _buildMealItem(
              context,
              "Grilled Chicken Salad",
              "Lunch • 450 kcal",
              "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=400&q=80",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        TextButton(onPressed: () {}, child: const Text("Add Meal")),
      ],
    );
  }

  Widget _buildNutritionSummary(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Theme.of(context).primaryColor, const Color(0xFF4F46E5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          const Text("Calories Left", style: TextStyle(color: Colors.white70)),
          const Text("1,240", style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMacro("Carbs", "120/250g", 0.48),
              _buildMacro("Protein", "80/180g", 0.44),
              _buildMacro("Fat", "45/70g", 0.64),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMacro(String label, String value, double percent) {
    return Column(
      children: [
        LinearPercentIndicator(
          width: 80,
          lineHeight: 6.0,
          percent: percent,
          progressColor: Colors.white,
          backgroundColor: Colors.white24,
          barRadius: const Radius.circular(3),
          padding: EdgeInsets.zero,
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
      ],
    );
  }

  Widget _buildMealItem(BuildContext context, String title, String sub, String img) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(img, width: 70, height: 70, fit: BoxFit.cover),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 14)),
              ],
            ),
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
