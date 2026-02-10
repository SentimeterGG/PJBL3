import 'package:flutter/material.dart';
import 'package:jawara/auto_size_text.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 96,
        title: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Theme.of(context).textTheme.titleMediumText("Profile"),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= HEADER ROW =================
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Stack(
                  children: [
                    const CircleAvatar(
                      radius: 36,
                      backgroundImage: AssetImage('assets/profile.jpg'),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: colors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(4),
                          child: Icon(
                            Icons.edit,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Hasan Aydın',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text('Bilgisayar Programcılığı'),
                      SizedBox(height: 6),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ================= STATS =================
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 2.4,
              children: const [
                _StatCard(icon: Icons.flash_on, value: '12', label: 'Streak'),
                _StatCard(
                  icon: Icons.emoji_events,
                  value: '10',
                  label: 'Achivements',
                ),
                _StatCard(
                  icon: Icons.bar_chart,
                  value: '4%',
                  label: 'Progress',
                ),
                _StatCard(icon: Icons.verified, value: '5', label: 'Quiziz'),
              ],
            ),

            const SizedBox(height: 28),

            // ================= ACHIEVEMENTS =================
            const Text(
              'Province',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            _AchievementTile(
              color: Colors.blue,
              title: 'East Java',
              progress: 4 / 7,
              level: 'Sv. 1',
              progressText: '4/7',
            ),
            const SizedBox(height: 12),
            _AchievementTile(
              color: Colors.purple,
              title: 'Central Java',
              progress: 3 / 10,
              level: 'Sv. 1',
              progressText: '3/10',
            ),
            const SizedBox(height: 12),
            _AchievementTile(
              color: Colors.orange,
              title: 'Tarih Tutkunu',
              progress: 84 / 150,
              level: 'Sv. 2',
              progressText: '84/150',
            ),
          ],
        ),
      ),
    );
  }
}

// ================= WIDGETS =================

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).primaryColor),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(label, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

class _AchievementTile extends StatelessWidget {
  final Color color;
  final String title;
  final double progress;
  final String level;
  final String progressText;

  const _AchievementTile({
    required this.color,
    required this.title,
    required this.progress,
    required this.level,
    required this.progressText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                level,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: LinearProgressIndicator(value: progress)),
                    const SizedBox(width: 8),
                    Text(progressText, style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
