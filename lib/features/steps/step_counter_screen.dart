import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class StepCounterScreen extends StatelessWidget {
  const StepCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  _buildDailyRing(context),
                  const SizedBox(height: 32),
                  _buildActivityStats(context),
                  const SizedBox(height: 32),
                  _buildSectionHeader("Activity Timeline"),
                  const SizedBox(height: 16),
                  _buildTimeline(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200.0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: const Text("Step Tracker", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              "https://images.unsplash.com/photo-1538805060514-97d9cc17730c?auto=format&fit=crop&w=800&q=80",
              fit: BoxFit.cover,
            ),
            Container(color: Colors.black38),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyRing(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: CircularPercentIndicator(
          radius: 100.0,
          lineWidth: 12.0,
          percent: 0.64,
          center: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.directions_walk, size: 40, color: Theme.of(context).primaryColor),
              const Text("6,420", style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
              const Text("Steps Today", style: TextStyle(color: Colors.grey)),
            ],
          ),
          progressColor: Theme.of(context).primaryColor,
          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
          circularStrokeCap: CircularStrokeCap.round,
          animation: true,
        ),
      ),
    );
  }

  Widget _buildActivityStats(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildStatBox(context, "4.8", "km", "Distance", Icons.map, Colors.green),
        _buildStatBox(context, "420", "kcal", "Burned", Icons.fireplace, Colors.orange),
        _buildStatBox(context, "45", "min", "Active", Icons.timer, Colors.purple),
      ],
    );
  }

  Widget _buildStatBox(BuildContext context, String value, String unit, String label, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(width: 2),
            Text(unit, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    return Column(
      children: [
        _buildTimelineItem(context, "Morning Walk", "08:00 AM", "2,100 steps", Icons.wb_sunny_outlined),
        _buildTimelineItem(context, "Lunch Commute", "12:30 PM", "1,500 steps", Icons.restaurant),
        _buildTimelineItem(context, "Evening Jog", "06:00 PM", "2,820 steps", Icons.run_circle_outlined),
      ],
    );
  }

  Widget _buildTimelineItem(BuildContext context, String title, String time, String steps, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).primaryColor.withOpacity(0.7)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(steps, style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
