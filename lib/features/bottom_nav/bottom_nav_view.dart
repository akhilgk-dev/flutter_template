import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'home/provider/home_provider.dart';
import 'home/view/home_screen.dart';
import 'settings/settings_screen.dart';
import 'profile/profile_screen.dart';

class BottomNavView extends ConsumerWidget {
  const BottomNavView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(homeNavigationIndexProvider);

    final screens = [
      const HomeScreenContent(),
      const SettingsScreen(),
      ProfileScreen(title: 'Profile'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Bottom Navigation')),
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) =>
            ref.read(homeNavigationIndexProvider.notifier).state = index,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
