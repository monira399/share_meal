
import 'package:flutter/material.dart';
import '../screens/donor_home_screen.dart';
import '../screens/donor_posts_screen.dart';
import '../screens/donor_impact_screen.dart';
import '../screens/donor_profile_screen.dart';

class DonorBottomNavBar extends StatefulWidget {
  const DonorBottomNavBar({super.key});

  static const String name = '/donor_bottom';

  @override
  State<DonorBottomNavBar> createState() =>
      _DonorBottomNavBarState();
}

class _DonorBottomNavBarState extends State<DonorBottomNavBar> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    DonorHomeScreen(),
    DonorPostsScreen(),
    DonorImpactScreen(),
    DonorProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.article_outlined),
            selectedIcon: Icon(Icons.article),
            label: 'My Posts',
          ),
          NavigationDestination(
            icon: Icon(Icons.insights_outlined),
            selectedIcon: Icon(Icons.insights),
            label: 'Impact',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
