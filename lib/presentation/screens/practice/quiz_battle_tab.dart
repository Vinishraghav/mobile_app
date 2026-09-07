import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import 'battle_lobby_screen.dart';

/// QuizBattleTab - Epic 1v1 Quiz Battle system
///
/// Features:
/// - Real-time competitive gameplay (you vs opponent AI/demo)
/// - Live score tracking, timers, animations
/// - Victory/defeat screens with rewards
/// - Leaderboard integration
/// - Challenge friends feature
/// - Multiple subjects and difficulty levels
class QuizBattleTab extends StatefulWidget {
  const QuizBattleTab({super.key});

  @override
  State<QuizBattleTab> createState() => _QuizBattleTabState();
}

class _QuizBattleTabState extends State<QuizBattleTab> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  // Player stats
  int _winRate = 68;
  int _totalBattles = 47;
  int _currentStreak = 5;
  int _bestStreak = 12;
  int _totalPoints = 12450;
  int _rank = 12;

  // Available subjects
  final List<Map<String, dynamic>> _subjects = [
    {'name': 'Mathematics', 'icon': '📐', 'color': Color(0xFF10B981), 'difficulty': 'Medium'},
    {'name': 'Physics', 'icon': '⚛️', 'color': Color(0xFF8B5CF6), 'difficulty': 'Hard'},
    {'name': 'Chemistry', 'icon': '🧪', 'color': Color(0xFFEF4444), 'difficulty': 'Medium'},
    {'name': 'Computer Science', 'icon': '💻', 'color': Color(0xFFF59E0B), 'difficulty': 'Hard'},
    {'name': 'Biology', 'icon': '🌱', 'color': Color(0xFF06B6D4), 'difficulty': 'Easy'},
    {'name': 'English Literature', 'icon': '📚', 'color': Color(0xFFEC4899), 'difficulty': 'Medium'},
  ];

  // Demo opponents
  final List<Map<String, dynamic>> _demoOpponents = [
    {'name': 'Sarah Kim', 'avatar': 'S', 'level': 15, 'winRate': 78, 'streak': 3},
    {'name': 'Alex Chen', 'avatar': 'A', 'level': 22, 'winRate': 85, 'streak': 7},
    {'name': 'Emma Wilson', 'avatar': 'E', 'level': 18, 'winRate': 72, 'streak': 2},
    {'name': 'Mike Johnson', 'avatar': 'M', 'level': 25, 'winRate': 91, 'streak': 12},
    {'name': 'Lisa Park', 'avatar': 'L', 'level': 14, 'winRate': 65, 'streak': 1},
    {'name': 'David Brown', 'avatar': 'D', 'level': 19, 'winRate': 74, 'streak': 4},
  ];

  @override
  void initState() {
    super.initState();
    _setupPulseAnimation();
  }

  void _setupPulseAnimation() {
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _startQuickMatch() {
    // Show finding opponent animation
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _buildFindingOpponentDialog(),
    );

    // Simulate matchmaking
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pop(); // Close finding dialog

      // Random opponent
      final random = Random();
      final opponent = _demoOpponents[random.nextInt(_demoOpponents.length)];

      // Navigate to active battle
      context.push('/battle/active', extra: {
        'opponent': opponent,
        'subject': _subjects[random.nextInt(_subjects.length)],
      });
    });
  }

  void _startBattleWithSubject(String subjectName) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _buildFindingOpponentDialog(),
    );

    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pop();

      final random = Random();
      final opponent = _demoOpponents[random.nextInt(_demoOpponents.length)];
      final subject = _subjects.firstWhere((s) => s['name'] == subjectName);

      context.push('/battle/active', extra: {
        'opponent': opponent,
        'subject': subject,
      });
    });
  }

  Widget _buildFindingOpponentDialog() {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF9C27B0)),
            ),
            const SizedBox(height: 20),
            Text(
              'Finding Opponent...',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Searching for worthy challenger',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 10,
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubjectCard(Map<String, dynamic> subject) {
    return GestureDetector(
      onTap: () => _startBattleWithSubject(subject['name']),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.4,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: subject['color'].withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: subject['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: Text(
                  subject['icon'],
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subject['name'],
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: subject['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                subject['difficulty'],
                style: TextStyle(
                  fontSize: 10,
                  color: subject['color'],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ).animate().fadeIn().scale(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF9C27B0),
              const Color(0xFFF8F9FE),
            ],
            stops: [0.4, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header with stats
              Container(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Text('⚔️', style: TextStyle(fontSize: 24)),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Quiz Battles',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Rank #$_rank • $_winRate% Win Rate • $_currentStreak🔥 Streak',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Quick Match Button
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AnimatedBuilder(
                  animation: _pulseAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _pulseAnimation.value,
                      child: ElevatedButton(
                        onPressed: _startQuickMatch,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF9C27B0),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 4,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              '⚡ QUICK MATCH',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF9C27B0),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'INSTANT',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Subject Selection
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FE),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Section Header
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: const Text(
                          'Choose Your Battleground',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                      ),

                      // Subject Grid
                      Expanded(
                        child: GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 0.8,
                          ),
                          itemCount: _subjects.length,
                          itemBuilder: (context, index) {
                            return _buildSubjectCard(_subjects[index]);
                          },
                        ),
                      ),

                      // Stats Cards
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Row(
                          children: [
                            _buildStatCard('Battles', '$_totalBattles', Icons.sports_esports, const Color(0xFF9C27B0)),
                            const SizedBox(width: 8),
                            _buildStatCard('Wins', '${(_totalBattles * _winRate / 100).round()}', Icons.emoji_events, const Color(0xFF10B981)),
                            const SizedBox(width: 8),
                            _buildStatCard('Streak', '$_currentStreak', Icons.local_fire_department, const Color(0xFFEF4444)),
                          ],
                        ),
                      ),

                      // Leaderboard button
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () => context.push('/battle/leaderboard'),
                          icon: const Icon(Icons.leaderboard),
                          label: const Text('View Leaderboard'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF9C27B0),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
