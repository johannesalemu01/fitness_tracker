import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const SettingsScreen()));
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                'https://i.pravatar.cc/150?u=fitness',
              ),
            ),
            const SizedBox(height: 16),
            Text(
              user.value?.name ?? "User",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Fitness Enthusiast",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            _buildStatsRow(),
            const SizedBox(height: 32),
            _buildAchievements(context),
            const SizedBox(height: 32),
            _buildMenu(context, ref),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStatItem("Workouts", "24"),
        _buildStatItem("Streak", "12 days"),
        _buildStatItem("Points", "1,250"),
      ],
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildAchievements(BuildContext context) {
    final achievements = [
      {"icon": Icons.speed, "label": "Early Bird", "color": Colors.orange},
      {"icon": Icons.fireplace, "label": "7 Day Streak", "color": Colors.red},
      {
        "icon": Icons.fitness_center,
        "label": "Heavy Lifter",
        "color": Colors.blue,
      },
      {"icon": Icons.water_drop, "label": "Hydrated", "color": Colors.cyan},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Achievements",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: achievements.length,
            itemBuilder: (context, index) {
              final item = achievements[index];
              return Container(
                width: 100,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: (item['color'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: (item['color'] as Color).withOpacity(0.3),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item['icon'] as IconData,
                      color: item['color'] as Color,
                      size: 30,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['label'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMenu(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        _buildMenuItem(Icons.person_outline, "Edit Profile", () {}),
        _buildMenuItem(Icons.notifications_none, "Notifications", () {}),
        _buildMenuItem(Icons.privacy_tip_outlined, "Privacy", () {}),
        _buildMenuItem(Icons.help_outline, "Help & Support", () {}),
        const SizedBox(height: 16),
        _buildMenuItem(Icons.logout, "Logout", () {
          ref.read(authProvider.notifier).logout();
        }, color: Colors.red),
      ],
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title,
    VoidCallback onTap, {
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(color: color, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          _buildSectionHeader("Appearance"),
          const SwitchListTile(
            title: Text("Dark Mode"),
            value: true,
            onChanged: null,
          ),
          _buildSectionHeader("Units"),
          ListTile(
            title: const Text("Weight Unit"),
            trailing: const Text("kg"),
            onTap: () {},
          ),
          ListTile(
            title: const Text("Distance Unit"),
            trailing: const Text("km"),
            onTap: () {},
          ),
          _buildSectionHeader("Goals"),
          ListTile(
            title: const Text("Daily Step Goal"),
            trailing: const Text("10,000"),
            onTap: () {},
          ),
          ListTile(
            title: const Text("Daily Water Goal"),
            trailing: const Text("2500 ml"),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
    );
  }
}
