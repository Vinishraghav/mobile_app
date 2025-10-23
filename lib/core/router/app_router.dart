import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/auth/splash_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/signup_screen.dart';
import '../../presentation/screens/auth/role_selection_screen.dart';
import '../../presentation/screens/main_screen.dart';
import '../../presentation/screens/widgets_demo_screen.dart';
import '../../presentation/screens/profile/learning_roadmap_screen.dart';
import '../../presentation/screens/profile/resume_review_screen.dart';
import '../../presentation/screens/profile/settings_screen.dart';
import '../../presentation/screens/doubts/ai_chat_detail_screen.dart';
import '../../presentation/screens/doubts/doubts_screen.dart';
import '../../presentation/screens/groups/groups_screen.dart';
import '../../presentation/screens/challenges/challenges_screen.dart';
import '../../presentation/screens/interview_prep_screen.dart';

/// App Routes - Centralized route definitions
class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String roleSelection = '/role-selection';
  static const String home = '/home';
  static const String widgetsDemo = '/widgets-demo';

  // Profile-related routes
  static const String learningRoadmap = '/learning-roadmap';
  static const String resumeReview = '/resume-review';
  static const String settings = '/settings';

  // Doubts/AI routes
  static const String aiChat = '/ai-chat';
  static const String doubts = '/doubts';

  // Groups routes
  static const String groups = '/groups';
  static const String findMentor = '/find-mentor';

  // Challenges routes
  static const String challenges = '/challenges';

  // Interview prep routes
  static const String interviewPrep = '/interview-prep';
}

/// GoRouter configuration for app navigation
final GoRouter router = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: 'splash',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const LoginScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;
          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.signup,
      name: 'signup',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SignupScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;
          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.roleSelection,
      name: 'roleSelection',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const RoleSelectionScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;
          var tween = Tween(begin: begin, end: end).chain(
            CurveTween(curve: curve),
          );
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    ),
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      path: AppRoutes.widgetsDemo,
      name: 'widgetsDemo',
      builder: (context, state) => const WidgetsDemoScreen(),
    ),

    // Profile-related routes
    GoRoute(
      path: AppRoutes.learningRoadmap,
      name: 'learningRoadmap',
      builder: (context, state) => const LearningRoadmapScreen(),
    ),
    GoRoute(
      path: AppRoutes.resumeReview,
      name: 'resumeReview',
      builder: (context, state) => const ResumeReviewScreen(),
    ),
    GoRoute(
      path: AppRoutes.settings,
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),

    // Doubts/AI routes
    GoRoute(
      path: AppRoutes.aiChat,
      name: 'aiChat',
      builder: (context, state) => const AIChatDetailScreen(aiType: 'chatgpt'),
    ),
    GoRoute(
      path: AppRoutes.doubts,
      name: 'doubts',
      builder: (context, state) => const DoubtsScreen(),
    ),

    // Groups routes
    GoRoute(
      path: AppRoutes.groups,
      name: 'groups',
      builder: (context, state) => const GroupsScreen(),
    ),
    GoRoute(
      path: AppRoutes.findMentor,
      name: 'findMentor',
      builder: (context, state) => const FindMentorScreen(),
    ),

    // Challenges routes
    GoRoute(
      path: AppRoutes.challenges,
      name: 'challenges',
      builder: (context, state) => const ChallengesScreen(),
    ),

    // Interview prep routes
    GoRoute(
      path: AppRoutes.interviewPrep,
      name: 'interviewPrep',
      builder: (context, state) => const InterviewPrepScreen(),
    ),
  ],
);
