import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:tuple/tuple.dart'; // Just for mock data pairs if needed, or we can use custom classes

class StepCounterScreen extends StatelessWidget {
  const StepCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Activity Tracker')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildDailyRing(context),
            const SizedBox(height: 24),
            _buildActivityStats(context),
            const SizedBox(height: 32),
            _buildTimeline(context),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyRing(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: CircularPercentIndicator(
          radius: 100.0,
          lineWidth: 15.0,
          percent: 6420 / 10000,
          center: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.directions_walk, size: 40, color: Colors.blue),
              SizedBox(height: 10),
              Text("6,420", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              Text("/ 10,000 steps", style: TextStyle(color: Colors.grey)),
            ],
          ),
          progressColor: Colors.blue,
          backgroundColor: Colors.blue.withOpacity(0.2),
          circularStrokeCap: CircularStrokeCap.round,
          animation: true,
          animationDuration: 1000,
        ),
      ),
    );
  }

  Widget _buildActivityStats(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildStatBox(context, "Calories", "420 kcal", Icons.local_fire_department, Colors.orange)),
        const SizedBox(width: 16),
        Expanded(child: _buildStatBox(context, "Distance", "4.8 km", Icons.map, Colors.green)),
        const SizedBox(width: 16),
        Expanded(child: _buildStatBox(context, "Active time", "45 min", Icons.timer, Colors.purple)),
      ],
    );
  }

  Widget _buildStatBox(BuildContext context, String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Today's Timeline", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildTimelineItem("Morning Walk", "08:00 AM", "2,100 steps", true),
        _buildTimelineItem("Lunch Commute", "12:30 PM", "1,500 steps", true),
        _buildTimelineItem("Evening Run", "06:00 PM", "2,820 steps", false),
      ],
    );
  }

  Widget _buildTimelineItem(String title, String time, String steps, bool isLast) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: const BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
              ),
              if (isLast)
                Expanded(child: Container(width: 2, color: Colors.blue.withOpacity(0.3))),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(time, style: const TextStyle(color: Colors.grey)),
                      Text(steps, style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
