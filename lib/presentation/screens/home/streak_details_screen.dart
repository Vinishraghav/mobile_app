import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/common/index.dart';

/// StreakDetailsScreen - Comprehensive streak tracking and motivation
///
/// Features:
/// - Current streak display with animated flame
/// - Longest streak and total study days
/// - GitHub-style calendar heatmap for last 3 months
/// - Streak milestones with lock/unlock states
/// - Daily study time graph
/// - Streak tips and motivation
/// - Share streak functionality
class StreakDetailsScreen extends StatefulWidget {
  const StreakDetailsScreen({super.key});

  @override
  State<StreakDetailsScreen> createState() => _StreakDetailsScreenState();
}

class _StreakDetailsScreenState extends State<StreakDetailsScreen> {
  int _currentStreak = 5;
  int _longestStreak = 12;
  int _totalStudyDays = 45;

  final List<Map<String, dynamic>> _milestones = [
    {'days': 5, 'title': 'First Steps', 'description': 'Complete 5 days in a row', 'unlocked': true, 'icon': '🎯'},
    {'days': 10, 'title': 'Building Habit', 'description': 'Reach 10-day streak', 'unlocked': false, 'icon': '🔥'},
    {'days': 20, 'title': 'Consistency Master', 'description': 'Maintain 20-day streak', 'unlocked': false, 'icon': '💪'},
    {'days': 30, 'title': 'Monthly Champion', 'description': 'Complete a full month', 'unlocked': false, 'icon': '🏆'},
    {'days': 50, 'title': 'Streak Legend', 'description': 'Reach 50 consecutive days', 'unlocked': false, 'icon': '👑'},
    {'days': 100, 'title': 'Century Club', 'description': 'Achieve 100-day streak', 'unlocked': false, 'icon': '🌟'},
  ];

  final List<Map<String, dynamic>> _streakTips = [
    {'title': 'Study at the same time daily', 'description': 'Create a routine that works for you', 'icon': Icons.schedule},
    {'title': 'Start small, stay consistent', 'description': 'Even 15 minutes counts as a study day', 'icon': Icons.lightbulb},
    {'title': 'Track your progress', 'description': 'Visual progress motivates continued effort', 'icon': Icons.trending_up},
    {'title': 'Don\'t break the chain', 'description': 'Every day matters - don\'t give up!', 'icon': Icons.link},
  ];

  void _handleShareStreak() {
    CustomToast.show(
      context,
      '🚧 Share streak coming soon! Show off your ${_currentStreak}-day streak!',
      ToastType.info,
    );
  }

  void _handleExportData() {
    CustomToast.show(
      context,
      '🚧 Export streak data coming soon! Download your study history',
      ToastType.info,
    );
  }

  String _getMotivationalMessage() {
    if (_currentStreak >= 20) {
      return 'Legendary streak! Don\'t break it!';
    } else if (_currentStreak >= 10) {
      return 'Impressive! Consistency is key!';
    } else if (_currentStreak >= 5) {
      return 'Great work! You\'re on fire! 🔥';
    } else if (_currentStreak >= 1) {
      return 'Keep going! Building a habit...';
    } else {
      return 'Ready to start your streak?';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Study Streak'),
        backgroundColor: Color(0xFFFF6B35),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.share),
            onPressed: _handleShareStreak,
          ),
          IconButton(
            icon: Icon(Icons.download),
            onPressed: _handleExportData,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFF6B35),
              Color(0xFFF7931E),
              Color(0xFFF8F9FE),
            ],
            stops: [0.3, 0.6, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Hero Streak Section
                Container(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Animated Flame Icon
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFFF6B35), Color(0xFFF7931E)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Color(0xFFFF6B35).withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.local_fire_department,
                          size: 60,
                          color: Colors.white,
                        ),
                      ).animate().scale(delay: 200.ms).then().animate(
                        onPlay: (controller) => controller.repeat(),
                      ).shimmer(duration: 2000.ms),

                      SizedBox(height: 24),

                      // Streak Count
                      Text(
                        '$_currentStreak',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      Text(
                        'Day Streak',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),

                      SizedBox(height: 16),

                      // Motivational Message
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          _getMotivationalMessage(),
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),

                // Content Container
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFF8F9FE),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Stats Cards
                        Row(
                          children: [
                            _buildStatCard('Longest Streak', '$_longestStreak days', Icons.celebration),
                            SizedBox(width: 12),
                            _buildStatCard('Total Days', '$_totalStudyDays days', Icons.calendar_today),
                            SizedBox(width: 12),
                            _buildStatCard('This Month', '18 days', Icons.date_range),
                          ],
                        ),

                        SizedBox(height: 32),

                        // Activity Heatmap
                        Text(
                          'Activity Heatmap',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 16),

                        _buildActivityHeatmap(),

                        SizedBox(height: 32),

                        // Milestones
                        Text(
                          'Streak Milestones',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 16),

                        ..._milestones.map((milestone) => _buildMilestoneCard(milestone)),

                        SizedBox(height: 32),

                        // Daily Study Time Graph
                        Text(
                          'Daily Study Time (Last 7 Days)',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 16),

                        _buildStudyTimeChart(),

                        SizedBox(height: 32),

                        // Streak Tips
                        Text(
                          'Streak Tips',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 16),

                        ..._streakTips.map((tip) => _buildTipCard(tip)),

                        SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Color(0xFFF7931E).withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: Color(0xFFF7931E), size: 24),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityHeatmap() {
    // Generate demo heatmap data (3 months of activity)
    final List<List<int>> heatmapData = List.generate(12, (week) =>
      List.generate(7, (day) => (week * 7 + day + 1) % 8));

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFFF7931E).withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Month Labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['Aug', 'Sep', 'Oct', 'Nov', 'Dec'].map((month) => Text(
              month,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            )).toList(),
          ),

          SizedBox(height: 16),

          // Heatmap Grid
          Column(
            children: List.generate(12, (week) => Padding(
              padding: EdgeInsets.only(bottom: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(7, (day) => Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: _getHeatmapColor(heatmapData[week][day]),
                    borderRadius: BorderRadius.circular(2),
                  ),
                )),
              ),
            )),
          ),

          SizedBox(height: 16),

          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Less', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              SizedBox(width: 8),
              ...List.generate(5, (i) => Container(
                width: 12,
                height: 12,
                margin: EdgeInsets.only(right: 2),
                decoration: BoxDecoration(
                  color: _getHeatmapColor(i),
                  borderRadius: BorderRadius.circular(2),
                ),
              )),
              SizedBox(width: 8),
              Text('More', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }

  Color _getHeatmapColor(int intensity) {
    final colors = [
      Color(0xFFE5E7EB), // No activity
      Color(0xFF9CA3AF), // Low
      Color(0xFF6B7280), // Medium-low
      Color(0xFFF7931E), // Medium
      Color(0xFFFF6B35), // High
    ];
    return colors[intensity];
  }

  Widget _buildMilestoneCard(Map<String, dynamic> milestone) {
    final isUnlocked = milestone['unlocked'] || _currentStreak >= milestone['days'];

    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isUnlocked
              ? Color(0xFFF7931E).withOpacity(0.3)
              : Color(0xFFD1D5DB).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: isUnlocked
                  ? Color(0xFFF7931E).withOpacity(0.1)
                  : Color(0xFFD1D5DB).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                milestone['icon'],
                style: TextStyle(fontSize: 24),
              ),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '${milestone['days']} Days',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: isUnlocked ? AppColors.textPrimary : AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      milestone['title'],
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isUnlocked ? Color(0xFFF7931E) : AppColors.textSecondary,
                      ),
                    ),
                    Spacer(),
                    Icon(
                      isUnlocked ? Icons.check_circle : Icons.lock,
                      color: isUnlocked ? Color(0xFFF7931E) : AppColors.textSecondary,
                      size: 20,
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  milestone['description'],
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().slideX(begin: -0.1);
  }

  Widget _buildStudyTimeChart() {
    final dailyTimes = [2.5, 1.8, 3.2, 2.1, 1.5, 2.8, 2.2]; // Hours per day for last 7 days

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFFF7931E).withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].map((day) => Text(
              day,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            )).toList(),
          ),
          SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: dailyTimes.map((hours) => Container(
              width: 24,
              height: (hours / 4) * 60, // Scale to fit in 60px max height
              decoration: BoxDecoration(
                color: Color(0xFFF7931E),
                borderRadius: BorderRadius.circular(4),
              ),
            )).toList(),
          ),
          SizedBox(height: 8),
          Text(
            'Average: ${(dailyTimes.reduce((a, b) => a + b) / dailyTimes.length).toStringAsFixed(1)} hours/day',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTipCard(Map<String, dynamic> tip) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFFF7931E).withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFFF7931E).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              tip['icon'],
              color: Color(0xFFF7931E),
              size: 20,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tip['title'],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  tip['description'],
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
