import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/main_screen.dart';
import '../../presentation/screens/groups/group_chat_screen.dart';
import '../../presentation/screens/practice/practice_screen.dart';
import '../../presentation/screens/practice/active_battle_screen.dart';
import '../../presentation/screens/practice/battle_result_screen.dart';
import '../../presentation/screens/practice/battle_lobby_screen.dart';
import '../../presentation/screens/practice/leaderboard_screen.dart';
import '../../presentation/screens/notifications/notifications_screen.dart';
import '../../presentation/screens/focus/focus_mode_screen.dart';
import '../../presentation/screens/profile/profile_screen.dart';
import '../../presentation/screens/activities/activities_screen.dart';
import '../../data/models/group_model.dart';

/// GoRouter configuration for app navigation
final router = GoRouter(
  initialLocation: '/home',
  routes: [
    // Main App Routes
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state) => MainScreen(),
    ),
    GoRoute(
      path: '/practice-hub',
      name: 'practiceHub',
      builder: (context, state) => const PracticeScreen(),
    ),
    GoRoute(
      path: '/group-chat/:groupId',
      name: 'groupChat',
      builder: (context, state) {
        // Expect GroupModel to be passed via state.extra
        final group = state.extra as GroupModel;
        return GroupChatScreen(
          group: group,
        );
      },
    ),
    GoRoute(
      path: '/practice',
      name: 'practice',
      builder: (context, state) => MainScreen(),
    ),
    GoRoute(
      path: '/battle/active',
      name: 'battleActive',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        return ActiveBattleScreen(
          opponent: args['opponent'],
          subject: args['subject'],
        );
      },
    ),
    GoRoute(
      path: '/battle/result',
      name: 'battleResult',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        return BattleResultScreen(battleData: args);
      },
    ),
    GoRoute(
      path: '/battle/leaderboard',
      name: 'battleLeaderboard',
      builder: (context, state) => const LeaderboardScreen(),
    ),
    GoRoute(
      path: '/battle-lobby',
      name: 'battleLobby',
      builder: (context, state) => const BattleLobbyScreen(),
    ),
    GoRoute(
      path: '/focus-mode',
      name: 'focusMode',
      builder: (context, state) => const FocusModeScreen(),
    ),
    GoRoute(
      path: '/profile',
      name: 'profile',
      builder: (context, state) {
        debugPrint(" Entering ProfileScreen via GoRouter");
        return const ProfileScreen();
      },
    ),
    GoRoute(
      path: '/notifications',
      name: 'notifications',
      builder: (context, state) {
        debugPrint(" Entering NotificationsScreen via GoRouter");
        return const NotificationsScreen();
      },
    ),
    GoRoute(
      path: '/groups',
      name: 'groups',
      builder: (context, state) => MainScreen(),
    ),
    GoRoute(
      path: '/activities',
      name: 'activities',
      builder: (context, state) => ActivitiesScreen(),
    ),
  ],
);

// Extension to get the current route name from context
extension GoRouterExtension on BuildContext {
  String? get currentRouteName => GoRouterState.of(this).matchedLocation;
}
