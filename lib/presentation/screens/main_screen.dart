import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'home/home_screen.dart';
import 'groups/groups_screen.dart';
import 'practice/practice_screen.dart';
import 'profile/profile_screen.dart';
import '../widgets/common/bottom_nav_bar.dart';

/// MainScreen - Container for all 4 main app screens
/// 
/// Features:
/// - IndexedStack to preserve state between tabs
/// - Bottom navigation with 4 tabs (Chats, Discover, Learn, Profile)
/// - Back button exits app from any tab
class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _currentIndex = 0;

  // Screens for each tab - WhatsApp-style structure
  // 0: Chats (Home - groups conversations)
  // 1: Discover (Groups - find new groups)
  // 2: Learn (Practice - questions, flashcards, quiz battles)
  // 3: Profile (Profile - stats and settings)
  final List<Widget> _screens = const [
    HomeScreen(),    // Chats - WhatsApp-style group conversations
    GroupsScreen(),  // Discover - Find and join new study groups
    PracticeScreen(), // Learn - Practice questions, flashcards, quiz battles
    ProfileScreen(), // Profile - Stats, achievements, settings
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
        ),
      ),
    );
  }
}
