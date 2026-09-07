import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';

/// CompactStatsStrip - Horizontal scrollable stats cards
///
/// Features:
/// - Streak card with fire icon
/// - Sessions card with timer icon
/// - Completed card with check icon
/// - Horizontal scroll for more stats
/// - Compact design fitting 120px height
class CompactStatsStrip extends StatelessWidget {
  final int currentStreak;
  final int completedSessions;
  final int totalSessions;
  final int completedTasks;

  const CompactStatsStrip({
    super.key,
    this.currentStreak = 5,
    this.completedSessions = 2,
    this.totalSessions = 4,
    this.completedTasks = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          // Streak Card
          _buildStatCard(
            title: 'Streak',
            value: '$currentStreak',
            icon: Icons.local_fire_department,
            gradient: const LinearGradient(
              colors: [Color(0xFFFF6B35), Color(0xFFF7931E)],
            ),
            delay: 0,
          ),

          const SizedBox(width: 8),

          // Sessions Card
          _buildStatCard(
            title: 'Sessions',
            value: '$completedSessions/$totalSessions',
            icon: Icons.timer,
            gradient: const LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
            ),
            delay: 100,
          ),

          const SizedBox(width: 8),

          // Completed Card
          _buildStatCard(
            title: 'Done',
            value: '$completedTasks',
            icon: Icons.check_circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF10B981), Color(0xFF059669)],
            ),
            delay: 200,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Gradient gradient,
    required int delay,
  }) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 14,
            ),
          ),

          const SizedBox(height: 6),

          // Value
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          // Title
          Text(
            title,
            style: TextStyle(
              fontSize: 9,
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
