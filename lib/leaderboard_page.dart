import 'package:flutter/material.dart';

final leaderboardUsers = [
  {'name': 'David Renald', 'points': '2,469 P'},
  {'name': 'Donita Alla', 'points': '1,321 P'},
  {'name': 'Steven Craig', 'points': '953 P'},
  {'name': 'Hendry Marney', 'points': '690 P'},
  {'name': 'Britney Desbow', 'points': '889 P'},
  {'name': 'Andreas Tango', 'points': '800 P'},
  {'name': 'Renaldy Yolo', 'points': '780 P'},
  {'name': 'Kevin Pratama', 'points': '745 P'},
  {'name': 'Michelle Tan', 'points': '720 P'},
  {'name': 'Rizky Aditya', 'points': '690 P'},
  {'name': 'Alya Putri', 'points': '665 P'},
  {'name': 'Fajar Nugraha', 'points': '640 P'},
  {'name': 'Nabila Sari', 'points': '610 P'},
  {'name': 'Dimas Saputra', 'points': '590 P'},
  {'name': 'Putra Wijaya', 'points': '560 P'},
  {'name': 'Sarah Johnson', 'points': '540 P'},
  {'name': 'Daniel Cruz', 'points': '520 P'},
  {'name': 'Liam Anderson', 'points': '500 P'},
  {'name': 'Sophia Miller', 'points': '480 P'},
  {'name': 'Ethan Brown', 'points': '460 P'},
];

class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardList extends StatelessWidget {
  final ScrollController scrollController;
  final ColorScheme color;
  final TextTheme textTheme;
  const _LeaderboardList({
    required this.scrollController,
    required this.textTheme,
    required this.color,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 8),

          // drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: leaderboardUsers.length,
              itemBuilder: (context, index) {
                final user = leaderboardUsers[index];
                return ListTile(
                  leading: Padding(
                    padding: EdgeInsets.only(left: 10, right: 8),
                    child: CircleAvatar(child: Icon(Icons.person_rounded)),
                  ),
                  title: Text(user['name']!, style: textTheme.bodyMedium),
                  trailing: Text(user['points']!),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _LeaderboardPageState extends State<LeaderboardPage> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);
    final textTheme = TextTheme.of(context);
    return Scaffold(
      backgroundColor: colorScheme.primary, // blue background
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).size.height * 0.36,
              top: 32,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  "Leaderboard",
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onPrimary,
                  ),
                ),
                PodiumWidget(
                  color: colorScheme,
                  textTheme: textTheme,
                ), // podium + title
              ],
            ),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.35,
            minChildSize: 0.35,
            maxChildSize: 0.85,
            snap: true,
            builder: (context, scrollController) {
              return _LeaderboardList(
                scrollController: scrollController,
                color: colorScheme,
                textTheme: textTheme,
              );
            },
          ),
        ],
      ),
    );
  }
}

//Podium

class PodiumWidget extends StatelessWidget {
  final ColorScheme color;
  final TextTheme textTheme;
  const PodiumWidget({super.key, required this.color, required this.textTheme});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 360,
      width: double.infinity,
      color: color.primary,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Podium
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _PodiumBlock(
                rank: 2,
                height: 155,
                colorScheme: color,
                user: leaderboardUsers[1],
                highlight: false,
              ),
              _PodiumBlock(
                rank: 1,
                height: 210,
                colorScheme: color,
                user: leaderboardUsers[0],
                highlight: true, // 👑 first place
              ),
              _PodiumBlock(
                rank: 3,
                height: 120,
                colorScheme: color,
                user: leaderboardUsers[2],
                highlight: false,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

//PodiumBlock

class _PodiumBlock extends StatelessWidget {
  final int rank;
  final double height;
  final ColorScheme colorScheme;
  final Map<String, String> user;
  final bool highlight;

  const _PodiumBlock({
    required this.rank,
    required this.height,
    required this.colorScheme,
    required this.user,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 32,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _UserInfo(
          name: user['name']!,
          points: user['points']!,
          highlight: highlight,
        ),
        Container(
          width: 100,
          height: height,
          decoration: BoxDecoration(
            color: highlight ? Colors.amber : Colors.amber.withAlpha(220),
          ),
          alignment: Alignment.center,
          child: Text(
            '$rank',
            style: TextStyle(
              fontSize: 45,
              fontWeight: FontWeight.w800,
              color: Colors.white.withAlpha(220),
            ),
          ),
        ),
      ],
    );
  }
}

//User Info for Podium
class _UserInfo extends StatelessWidget {
  final String name;
  final String points;
  final bool highlight;

  const _UserInfo({
    required this.name,
    required this.points,
    this.highlight = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: highlight ? 28 : 24,
          backgroundColor: Colors.white,
          child: CircleAvatar(
            radius: highlight ? 25 : 21,
            backgroundColor: Colors.blueAccent,
            child: Icon(Icons.person_rounded),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name.split(" ").first,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.clip,
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            points,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
