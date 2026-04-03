import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/app_controller.dart';
import '../account/account_screen.dart';
import '../shorts/shorts_screen.dart';
import '../videos/videos_screen.dart';
import 'home_screen.dart';

class MainShellScreen extends StatelessWidget {
  const MainShellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppController>();

    final screens = const [
      HomeScreen(),
      VideosScreen(),
      ShortsScreen(),
      AccountScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: app.bottomNavIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: app.bottomNavIndex,
        onDestinationSelected: app.setBottomNav,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.ondemand_video), label: 'Videos'),
          NavigationDestination(icon: Icon(Icons.play_circle), label: 'Shorts'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Account'),
        ],
      ),
    );
  }
}
