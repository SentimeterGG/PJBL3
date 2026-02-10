import 'package:flutter/material.dart';
import 'package:jawara/badge_page.dart';
import 'package:jawara/leaderboard_page.dart';
import 'package:jawara/level_selector.dart';
import 'package:jawara/profile_page.dart';

class MainScreen extends StatefulWidget {
  final int startIndexPage;
  const MainScreen({super.key, this.startIndexPage = 0});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final pages = const [
    LevelPath(),
    LeaderboardPage(),
    BadgesPage(), // star page
    ProfilePage(), // profile page
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: Container(
        height: 84,
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: colors.onSurface.withAlpha(40)),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded, size: 40),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.emoji_events_rounded, size: 40),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.star_rate_rounded, size: 45),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded, size: 40),
              label: '',
            ),
          ],
        ),
      ),
    );
  }
}
