import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';

class SleepTrackerScreen extends StatelessWidget {
  const SleepTrackerScreen({super.key});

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
                  _buildSleepHero(context),
                  const SizedBox(height: 32),
                  _buildQualityCard(context),
                  const SizedBox(height: 32),
                  _buildSectionHeader("Sleep History"),
                  const SizedBox(height: 16),
                  _buildSleepHistory(context),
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
        title: const Text("Sleep Tracker", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              "https://images.unsplash.com/photo-1541781774459-bb2af2f05b55?auto=format&fit=crop&w=800&q=80",
              fit: BoxFit.cover,
            ),
            Container(color: Colors.black38),
          ],
        ),
      ),
    );
  }

  Widget _buildSleepHero(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          CircularPercentIndicator(
            radius: 90.0,
            lineWidth: 12.0,
            percent: 0.81,
            center: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.nightlight_round, size: 36, color: Colors.indigoAccent),
                Text("6h 30m", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                Text("Goal: 8h", style: TextStyle(color: Colors.grey)),
              ],
            ),
            progressColor: Colors.indigoAccent,
            backgroundColor: Colors.indigoAccent.withOpacity(0.1),
            circularStrokeCap: CircularStrokeCap.round,
            animation: true,
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTimeInfo("Bedtime", "11:30 PM", Icons.bedtime_outlined),
              _buildTimeInfo("Wakeup", "06:00 AM", Icons.wb_sunny_outlined),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeInfo(String label, String time, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.indigoAccent, size: 24),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        Text(time, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ],
    );
  }

  Widget _buildQualityCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo.shade800, Colors.indigo.shade500],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Row(
        children: [
          Icon(Icons.auto_awesome, color: Colors.amber, size: 30),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Sleep Quality", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                Text("Excellent deep sleep phase", style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          Text("85%", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24)),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildSleepHistory(BuildContext context) {
    return Column(
      children: [
        _buildHistoryTile(context, "Yesterday", "7h 15m", 88),
        _buildHistoryTile(context, "Mar 21", "6h 45m", 72),
        _buildHistoryTile(context, "Mar 20", "8h 00m", 95),
      ],
    );
  }

  Widget _buildHistoryTile(BuildContext context, String date, String duration, int score) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.indigo.withOpacity(0.1), shape: BoxShape.circle),
            child: const Icon(Icons.history, color: Colors.indigoAccent, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(date, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(duration, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text("$score%", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigoAccent)),
        ],
      ),
    );
  }
}
