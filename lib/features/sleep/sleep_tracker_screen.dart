import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class SleepTrackerScreen extends StatelessWidget {
  const SleepTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sleep Tracker')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSleepSummary(context),
            const SizedBox(height: 24),
            _buildQualitySection(context),
            const SizedBox(height: 32),
            _buildSleepHistory(context),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSleepDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildSleepSummary(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          CircularPercentIndicator(
            radius: 80.0,
            lineWidth: 12.0,
            percent: 6.5 / 8.0,
            center: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.nightlight_round, color: Colors.purple, size: 30),
                Text("6h 30m", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text("Goal: 8h", style: TextStyle(color: Colors.grey)),
              ],
            ),
            progressColor: Colors.purple,
            backgroundColor: Colors.purple.withOpacity(0.2),
            circularStrokeCap: CircularStrokeCap.round,
            animation: true,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSleepTime("Bedtime", "11:30 PM", Icons.bedtime_outlined),
              _buildSleepTime("Wake up", "06:00 AM", Icons.wb_sunny_outlined),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSleepTime(String label, String time, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.purple),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.grey)),
        Text(time, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }

  Widget _buildQualitySection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Row(
        children: [
          Icon(Icons.auto_awesome, color: Colors.amber),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Sleep Quality", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("You had a deep sleep last night. Keep it up!", style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Text("85%", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
        ],
      ),
    );
  }

  Widget _buildSleepHistory(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Sleep History", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildHistoryItem("Yesterday", "7h 15m", 4),
        _buildHistoryItem("2 days ago", "6h 45m", 3),
        _buildHistoryItem("3 days ago", "8h 00m", 5),
      ],
    );
  }

  Widget _buildHistoryItem(String date, String duration, int rating) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(date, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(duration),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) => Icon(
            index < rating ? Icons.star : Icons.star_border,
            size: 16,
            color: Colors.amber,
          )),
        ),
      ),
    );
  }

  void _showAddSleepDialog(BuildContext context) {
    // Mock dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Add sleep record feature coming soon!")),
    );
  }
}
