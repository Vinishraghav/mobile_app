import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../widgets/common/index.dart';

/// HomeScreen - Main dashboard with quick actions
///
/// Features:
/// - Search bar
/// - 4 quick action cards (2x2 grid) with actual navigation
/// - Recent activity list
/// - Notification bell with badge
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // App Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'StudyHub',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.notifications, color: Colors.white),
                          onPressed: () {
                            CustomToast.show(
                              context,
                              'Notifications coming soon!',
                              ToastType.info,
                            );
                          },
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              color: AppColors.error,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Main Content
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),

                        // Search Bar
                        _buildSearchBar(context),

                        const SizedBox(height: 24),

                        // Quick Action Cards with Navigation
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1.1,
                          children: [
                            _QuickActionCard(
                              title: 'Continue\nLearning',
                              subtitle: '5 courses in progress',
                              icon: Icons.book,
                              gradient: const LinearGradient(
                                colors: [Color(0xFF5B6EFF), Color(0xFF4C5FE8)],
                              ),
                              onTap: () {
                                print('Navigating to Learning Roadmap');
                                context.push(AppRoutes.learningRoadmap);
                              },
                            ),
                            _QuickActionCard(
                              title: 'Interview\nPrep',
                              subtitle: 'Mock interviews & tips',
                              icon: Icons.business_center,
                              gradient: const LinearGradient(
                                colors: [Color(0xFF9D8CFF), Color(0xFF8B7AE8)],
                              ),
                              onTap: () {
                                print('Navigating to Interview Prep');
                                context.push(AppRoutes.interviewPrep);
                              },
                            ),
                            _QuickActionCard(
                              title: 'Ask AI',
                              subtitle: 'Get instant answers',
                              icon: Icons.auto_awesome,
                              gradient: const LinearGradient(
                                colors: [Color(0xFF10B981), Color(0xFF059669)],
                              ),
                              onTap: () {
                                print('Navigating to AI Chat');
                                context.push(AppRoutes.aiChat);
                              },
                            ),
                            _QuickActionCard(
                              title: '5 Day\nStreak 🔥',
                              subtitle: 'Keep it going!',
                              icon: Icons.local_fire_department,
                              gradient: const LinearGradient(
                                colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
                              ),
                              onTap: () {
                                print('Navigating to Challenges');
                                context.push(AppRoutes.challenges);
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 32),

                        // Recent Activity Section
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Recent Activity',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                CustomToast.show(
                                  context,
                                  'Full activity feed coming soon!',
                                  ToastType.info,
                                );
                              },
                              child: const Text(
                                'See All',
                                style: TextStyle(
                                  color: AppColors.primaryBlue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Activity Items
                        ..._buildActivityItems(context),

                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return GestureDetector(
      onTap: () {
        CustomToast.show(
          context,
          'Search feature coming soon!',
          ToastType.info,
        );
      },
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.gray100,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Icon(Icons.search, color: AppColors.gray500),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Search subjects, groups, or mentors...',
                style: TextStyle(
                  color: AppColors.gray500,
                  fontSize: 14,
                ),
              ),
            ),
            Icon(Icons.tune, color: AppColors.gray500),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildActivityItems(BuildContext context) {
    final activities = [
      {'name': 'Sarah Johnson', 'action': 'joined Web Dev Group', 'time': '2h ago', 'avatar': '👩‍💻'},
      {'name': 'Mike Chen', 'action': 'completed DSA Challenge', 'time': '4h ago', 'avatar': '👨‍💼'},
      {'name': 'Emma Wilson', 'action': 'asked a doubt in AI Group', 'time': '6h ago', 'avatar': '👩‍🎓'},
    ];

    return activities.map((activity) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: StudyHubCard(
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    activity['avatar']!,
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity['name']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      activity['action']!,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                activity['time']!,
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textLight,
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }
}

class _QuickActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Gradient gradient;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 24,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
