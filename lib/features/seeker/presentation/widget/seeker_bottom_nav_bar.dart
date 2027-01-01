
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../screens/seeker_home_screen.dart';
import '../screens/seeker_browse_screen.dart';
import '../screens/seeker_requests_screen.dart';
import '../screens/seeker_profile_screen.dart';

class SeekerBottomNavBar extends StatefulWidget {
  const SeekerBottomNavBar({super.key});

  static const String name = '/seeker_bottom';

  @override
  State<SeekerBottomNavBar> createState() => _SeekerBottomNavBarState();
}

class _SeekerBottomNavBarState extends State<SeekerBottomNavBar> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    SeekerHomeScreen(),
    SeekerBrowseScreen(),
    SeekerRequestsScreen(),
    SeekerProfileScreen(),
  ];

  static const List<NavigationDestination> _destinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home_rounded),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.search_rounded),
      selectedIcon: Icon(Icons.manage_search_rounded),
      label: 'Browse',
    ),
    NavigationDestination(
      icon: Icon(Icons.assignment_outlined),
      selectedIcon: Icon(Icons.assignment_rounded),
      label: 'Requests',
    ),
    NavigationDestination(
      icon: Icon(Icons.person_outline_rounded),
      selectedIcon: Icon(Icons.person_rounded),
      label: 'Profile',
    ),
  ];

  static const List<NavigationRailDestination> _railDestinations = [
    NavigationRailDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home_rounded),
      label: Text('Home'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.search_rounded),
      selectedIcon: Icon(Icons.manage_search_rounded),
      label: Text('Browse'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.assignment_outlined),
      selectedIcon: Icon(Icons.assignment_rounded),
      label: Text('Requests'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.person_outline_rounded),
      selectedIcon: Icon(Icons.person_rounded),
      label: Text('Profile'),
    ),
  ];

  void _onDestinationSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveHelper.isDesktop(context);

    if (isDesktop) {
      return Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _onDestinationSelected,
              backgroundColor: AppColors.whiteColor,
              indicatorColor: AppColors.selectedBackgroundColor,
              selectedIconTheme: const IconThemeData(
                color: AppColors.primaryColor,
              ),
              unselectedIconTheme: const IconThemeData(
                color: AppColors.secondaryTextColor,
              ),
              selectedLabelTextStyle: const TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelTextStyle: const TextStyle(
                color: AppColors.secondaryTextColor,
              ),
              labelType: NavigationRailLabelType.all,
              destinations: _railDestinations,
            ),
            const VerticalDivider(
              width: 1,
              thickness: 1,
              color: AppColors.borderColor,
            ),
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: _screens,
              ),
            ),
          ],
        ),
      );
    }

    final navHeight = ResponsiveHelper.responsiveValue(
      context,
      mobile: 70,
      tablet: 76,
      desktop: 80,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: NavigationBar(
          height: navHeight,
          backgroundColor: AppColors.whiteColor,
          indicatorColor: AppColors.selectedBackgroundColor,
          elevation: 2,
          selectedIndex: _selectedIndex,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          onDestinationSelected: _onDestinationSelected,
          destinations: _destinations,
        ),
      ),
    );
  }
}
