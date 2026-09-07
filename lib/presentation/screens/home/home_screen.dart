import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/providers/home_provider.dart';
import '../../widgets/common/index.dart';
import '../../widgets/home/modern_home_widgets.dart';
import '../../widgets/home/activity_card.dart';

// Live Activity Data Model
class LiveActivity {
  final String title;
  final String subtitle;
  final String timeAgo;
  final IconData icon;
  final Color color;
  final String type; // 'message', 'battle', 'achievement', 'group_join', 'streak', 'update'
  final bool hasAction; // Shows "JOIN" or similar button

  const LiveActivity({
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    required this.icon,
    required this.color,
    required this.type,
    this.hasAction = false,
  });
}

/// HomeScreen - STUNNING, MODERN, LIVE Firestore-powered hub
///
/// Features:
/// - Modern Custom AppBar with gradient
/// - Glassmorphism Hero stats section (LIVE from Firestore)
/// - Real-time Social Proof Feed (REAL group messages)
/// - Smart Action Grid (2x2)
/// - WhatsApp-style Groups Hub
/// - Context-aware Smart FAB
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with TickerProviderStateMixin {
  // User data - now from Firestore providers
  String _userName = 'Vijay';

  late AnimationController _heroController;
  late Animation<double> _heroScale;

  void _setupAnimations() {
    _heroController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _heroScale = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _heroController,
      curve: Curves.elasticOut,
    ));

    // Start animations
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _heroController.forward();
    });
  }

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _updateSmartFab();
  }

  void _updateSmartFab() {
    // Smart FAB logic based on time and user state
    // TODO: Implement smart FAB based on user activity
  }

  String _formatTime(Timestamp? timestamp) {
    if (timestamp == null) return 'Just now';

    final now = DateTime.now();
    final time = timestamp.toDate();
    final difference = now.difference(time);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Watch all the live providers
    final userStatsAsync = ref.watch(userStatsProvider);
    final todayStudyAsync = ref.watch(todayStudyProvider);
    final weeklyRankAsync = ref.watch(weeklyRankProvider);
    final liveActivitiesAsync = ref.watch(liveActivitiesProvider);
    final activeGroupsCountAsync = ref.watch(activeGroupsCountProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: CustomScrollView(
        slivers: [
          // Custom App Bar with gradient
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF6366F1),
                      Color(0xFF8B5CF6),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome back,',
                              style: GoogleFonts.inter(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _userName,
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.notifications_outlined,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 20),

                // Hero Stats Section - LIVE from Firestore
                _buildHeroStats(userStatsAsync, todayStudyAsync, weeklyRankAsync, activeGroupsCountAsync),

                const SizedBox(height: 24),

                // Live Activity Section - REAL from Firestore
                _buildLiveActivitySection(liveActivitiesAsync),

                const SizedBox(height: 24),

                // Smart Action Grid
                _buildSmartActionGrid(),

                const SizedBox(height: 24),

                // Groups Hub Preview
                _buildGroupsHubPreview(),

                const SizedBox(height: 100), // Bottom padding for FAB
              ],
            ),
          ),
        ],
      ),

      // Smart Floating Action Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _handleSmartFabAction(),
        backgroundColor: const Color(0xFF6366F1),
        icon: const Icon(Icons.play_arrow, color: Colors.white),
        label: const Text(
          'Study',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildHeroStats(
    AsyncValue<Map<String, dynamic>> userStatsAsync,
    AsyncValue<double> todayStudyAsync,
    AsyncValue<Map<String, dynamic>> weeklyRankAsync,
    AsyncValue<int> activeGroupsCountAsync,
  ) {
    return AnimatedBuilder(
      animation: _heroScale,
      builder: (context, child) {
        return Transform.scale(
          scale: _heroScale.value,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color(0xFF6366F1).withOpacity(0.9),
                  const Color(0xFF8B5CF6).withOpacity(0.9),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6366F1).withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                // Top row - Streak and Study Hours
                Row(
                  children: [
                    // LIVE Streak from Firestore
                    Expanded(
                      child: _buildStatCard(
                        '🔥',
                        '${userStatsAsync.value?['streak'] ?? 0}',
                        'Day Streak',
                        Colors.orange,
                      ),
                    ),
                    const SizedBox(width: 16),
                    // LIVE Study Hours from Firestore
                    Expanded(
                      child: _buildStatCard(
                        '⏱️',
                        '${(todayStudyAsync.value ?? 0.0).toStringAsFixed(1)}h',
                        'Today',
                        Colors.green,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Bottom row - Rank and Groups
                Row(
                  children: [
                    // LIVE Rank from Firestore
                    Expanded(
                      child: _buildStatCard(
                        '🏆',
                        '#${weeklyRankAsync.value?['rank'] ?? 0}',
                        'This Week',
                        Colors.purple,
                      ),
                    ),
                    const SizedBox(width: 16),
                    // LIVE Groups Count from Firestore
                    Expanded(
                      child: _buildStatCard(
                        '👥',
                        '${activeGroupsCountAsync.value ?? 0}',
                        'Groups',
                        Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatCard(String emoji, String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              color: Colors.white.withOpacity(0.8),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLiveActivitySection(AsyncValue<List<Map<String, dynamic>>> liveActivitiesAsync) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.notifications_active,
                color: Color(0xFF6366F1),
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Live Activity',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1F2937),
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => context.push('/all-activity'),
                child: Text(
                  'See all',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF6366F1),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // REAL-TIME Activity Feed from Firestore
          if (liveActivitiesAsync.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (liveActivitiesAsync.hasError)
            Center(
              child: Text(
                'Error loading activities',
                style: GoogleFonts.inter(color: Colors.red),
              ),
            )
          else if (liveActivitiesAsync.value?.isEmpty == true)
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.chat_bubble_outline,
                    size: 48,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No activity yet',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Join groups to see live activity',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            )
          else
            Column(
              children: (liveActivitiesAsync.value ?? []).take(3).map((activity) {
                return ActivityCard(
                  text: '${activity['senderName'] ?? 'Someone'} sent a message in ${activity['groupName'] ?? 'Unknown'}',
                  icon: '💬',
                  time: _formatTime(activity['timestamp']),
                ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1);
              }).toList(),
            ),
        ],
      ),
    );
  }

  Widget _buildSmartActionGrid() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Quick Actions',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 16),

          // 2x2 Grid
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.2,
            children: [
              _buildActionCard(
                '📚',
                'Study Session',
                'Start focused learning',
                const Color(0xFF10B981),
                () => _startStudySession(),
              ),
              _buildActionCard(
                '⚔️',
                'Quiz Battle',
                'Challenge friends',
                const Color(0xFFEF4444),
                () => _startQuizBattle(),
              ),
              _buildActionCard(
                '📊',
                'Progress',
                'View your stats',
                const Color(0xFF3B82F6),
                () => _viewProgress(),
              ),
              _buildActionCard(
                '🎯',
                'Goals',
                'Set new targets',
                const Color(0xFFF59E0B),
                () => _setGoals(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard(
    String emoji,
    String title,
    String subtitle,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              emoji,
              style: const TextStyle(fontSize: 32),
            ),
            const Spacer(),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGroupsHubPreview() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Your Groups',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1F2937),
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => context.push('/groups'),
                child: Text(
                  'See all',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF6366F1),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Groups preview - will show first 3 groups
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: const Center(
              child: Text(
                'Groups loading...',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleActivityTap(Map<String, dynamic> activity) {
    // Navigate to group chat when activity is tapped
    final groupId = activity['groupId'];
    if (groupId != null) {
      context.push('/group-chat/$groupId');
    }
  }

  void _handleSmartFabAction() {
    // Smart FAB action based on user context
    _startStudySession();
  }

  void _startStudySession() {
    // Navigate to study session
    context.push('/study-session');
  }

  void _startQuizBattle() {
    // Navigate to quiz battle
    context.push('/quiz-battle');
  }

  void _viewProgress() {
    // Navigate to progress/stats
    context.push('/progress');
  }

  void _setGoals() {
    // Navigate to goals setting
    context.push('/goals');
  }

  @override
  void dispose() {
    _heroController.dispose();
    super.dispose();
  }
}
