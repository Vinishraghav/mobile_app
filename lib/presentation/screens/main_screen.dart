import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home/home_screen.dart';
import 'groups/groups_screen.dart';
import 'doubts/doubts_screen.dart';
import 'challenges/challenges_screen.dart';
import 'profile/profile_screen.dart';
import '../widgets/common/bottom_nav_bar.dart';

/// MainScreen - Container for all 5 main app screens
/// 
/// Features:
/// - IndexedStack to preserve state between tabs
/// - Bottom navigation with 5 tabs
/// - Back button exits app from any tab
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Screens for each tab
  final List<Widget> _screens = const [
    HomeScreen(),
    GroupsScreen(),
    DoubtsScreen(),
    ChallengesScreen(),
    ProfileScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Exit app from any tab (don't navigate between tabs on back)
        if (_currentIndex != 0) {
          setState(() => _currentIndex = 0);
          return false;
        }
        return true;
      },
      child: Scaffold(
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
          ),
          child: IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
        ),
        bottomNavigationBar: BottomNavBar(
          currentIndex: _currentIndex,
          onTabTapped: _onTabTapped,
          unreadDoubtsCount: 5, // TODO: Get from provider
        ),
      ),
    );
  }
}
