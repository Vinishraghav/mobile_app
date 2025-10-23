import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/base/base_screen.dart';
import '../../widgets/common/studyhub_button.dart';
import '../../widgets/common/studyhub_card.dart';
import '../../../core/theme/study_hub_theme.dart';

class HomeScreen extends BaseStatefulScreen {
  const HomeScreen({super.key});

  @override
  String get screenName => 'home';

  @override
  BaseStatefulScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends BaseStatefulScreenState<HomeScreen> {
  @override
  Widget get bottomNavigationBar => const BottomNavBar();

  @override
  Widget buildBody(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // Header
        SliverToBoxAdapter(
          child: _HomeHeader(),
        ),

        // Quick Actions
        const SliverToBoxAdapter(
          child: QuickActionsSection(),
        ),

        // Study Streak
        const SliverToBoxAdapter(
          child: StudyStreakCard(),
        ),

        // Study Groups
        const SliverToBoxAdapter(
          child: StudyGroupsSection(),
        ),

        // Trending Reels
        const SliverToBoxAdapter(
          child: TrendingReelsSection(),
        ),
      ],
    );
  }
}

class _HomeHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: StudyHubGradients.primaryGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
      child: Column(
        children: [
          // Top row with welcome message and notification bell
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back!',
                    style: StudyHubTextStyles.body1.copyWith(
                      color: StudyHubColors.textInverse.withOpacity(0.9),
                    ),
                  ),
                  Text(
                    'Student',
                    style: StudyHubTextStyles.headline5.copyWith(
                      color: StudyHubColors.textInverse,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: StudyHubColors.surfaceColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  onPressed: () => context.go('/notifications'),
                  icon: const Icon(
                    Icons.notifications_outlined,
                    color: StudyHubColors.textInverse,
                  ),
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Search bar
          Container(
            decoration: BoxDecoration(
              color: StudyHubColors.surfaceColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: StudyHubShadows.small,
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search subjects, groups, or mentors',
                hintStyle: StudyHubTextStyles.body2.copyWith(
                  color: StudyHubColors.textTertiary,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: StudyHubColors.textSecondary,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final quickActions = [
      _QuickActionData(
        title: 'Continue Learning',
        subtitle: 'Full Stack Development',
        icon: Icons.book_outlined,
        gradient: StudyHubGradients.primaryGradient,
        onTap: () => context.go('/groups'),
      ),
      _QuickActionData(
        title: 'Find a Mentor',
        subtitle: 'Get expert guidance',
        icon: Icons.person_outline,
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        onTap: () => context.go('/mentor'),
      ),
      _QuickActionData(
        title: 'Ask AI Doubts',
        subtitle: '5 AI assistants ready',
        icon: Icons.auto_awesome,
        gradient: const LinearGradient(
          colors: [Color(0xFF9D8CFF), Color(0xFFC8BAFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        onTap: () => context.go('/ai-chat'),
      ),
      _QuickActionData(
        title: 'Learning Roadmap',
        subtitle: 'Track your progress',
        icon: Icons.map_outlined,
        gradient: const LinearGradient(
          colors: [Color(0xFF10B981), Color(0xFF34D399)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        onTap: () => context.go('/roadmap'),
      ),
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: StudyHubTextStyles.headline6,
          ),
          const SizedBox(height: 16),
          ...quickActions.map((action) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _QuickActionCard(data: action),
          )),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final _QuickActionData data;

  const _QuickActionCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return StudyHubCard(
      onTap: data.onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: data.gradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              data.icon,
              color: StudyHubColors.textInverse,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: StudyHubTextStyles.headline6,
                ),
                const SizedBox(height: 4),
                Text(
                  data.subtitle,
                  style: StudyHubTextStyles.body2,
                ),
              ],
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: StudyHubColors.textSecondary,
            size: 16,
          ),
        ],
      ),
    );
  }
}

class StudyStreakCard extends StatelessWidget {
  const StudyStreakCard({super.key});

  @override
  Widget build(BuildContext context) {
    return StudyHubCard(
      padding: const EdgeInsets.all(20),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFF6B9D), Color(0xFFFFA06B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text('🔥', style: TextStyle(fontSize: 24)),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Study Streak',
                          style: StudyHubTextStyles.body2.copyWith(
                            color: StudyHubColors.textInverse.withOpacity(0.9),
                          ),
                        ),
                        Text(
                          '7 days',
                          style: StudyHubTextStyles.headline4.copyWith(
                            color: StudyHubColors.textInverse,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  '7',
                  style: StudyHubTextStyles.headline1.copyWith(
                    color: StudyHubColors.textInverse,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: 0.8,
              backgroundColor: StudyHubColors.textInverse.withOpacity(0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(StudyHubColors.textInverse),
            ),
          ],
        ),
      ),
    );
  }
}

class StudyGroupsSection extends StatelessWidget {
  const StudyGroupsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = [
      _GroupData(name: 'Full Stack Development', members: 234, color: const Color(0xFF5B6EFF)),
      _GroupData(name: 'Data Structures', members: 189, color: const Color(0xFF8B5CF6)),
      _GroupData(name: 'Machine Learning', members: 156, color: const Color(0xFFEC4899)),
      _GroupData(name: 'System Design', members: 142, color: const Color(0xFF06B6D4)),
    ];

    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your Study Groups',
                style: StudyHubTextStyles.headline6,
              ),
              TextButton(
                onPressed: () => context.go('/groups'),
                child: Text(
                  'View all',
                  style: StudyHubTextStyles.body2.copyWith(
                    color: StudyHubColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...groups.map((group) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _StudyGroupCard(data: group),
          )),
        ],
      ),
    );
  }
}

class _StudyGroupCard extends StatelessWidget {
  final _GroupData data;

  const _StudyGroupCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return StudyHubCard(
      onTap: () => context.go('/groups/${data.name.toLowerCase().replaceAll(' ', '-')}'),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: data.color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.book_outlined,
              color: StudyHubColors.textInverse,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.name,
                  style: StudyHubTextStyles.body1.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${data.members} members',
                  style: StudyHubTextStyles.body3,
                ),
              ],
            ),
          ),
          Row(
            children: List.generate(3, (index) => Container(
              width: 24,
              height: 24,
              margin: EdgeInsets.only(left: index > 0 ? -8 : 0),
              decoration: BoxDecoration(
                color: StudyHubColors.gray300,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: StudyHubColors.surfaceColor,
                  width: 2,
                ),
              ),
            )),
          ),
        ],
      ),
    );
  }
}

class TrendingReelsSection extends StatelessWidget {
  const TrendingReelsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Trending Study Reels',
                style: StudyHubTextStyles.headline6,
              ),
              TextButton(
                onPressed: () => context.go('/reels'),
                child: Text(
                  'View all',
                  style: StudyHubTextStyles.body2.copyWith(
                    color: StudyHubColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              itemBuilder: (context, index) => Container(
                width: 128,
                margin: EdgeInsets.only(right: index < 3 ? 12 : 0),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      bottom: 12,
                      left: 12,
                      right: 12,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Quick Sorting Tips',
                            style: StudyHubTextStyles.body3.copyWith(
                              color: StudyHubColors.textInverse,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '@student',
                            style: StudyHubTextStyles.body3.copyWith(
                              color: StudyHubColors.textInverse.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: StudyHubColors.surfaceColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.play_arrow,
                          color: StudyHubColors.textInverse,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Gradient gradient;
  final VoidCallback onTap;

  const _QuickActionData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });
}

class _GroupData {
  final String name;
  final int members;
  final Color color;

  const _GroupData({
    required this.name,
    required this.members,
    required this.color,
  });
}
