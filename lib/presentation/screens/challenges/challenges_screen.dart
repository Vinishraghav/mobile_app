import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/challenge_model.dart';
import '../../widgets/common/index.dart';
import 'challenge_detail_screen.dart';

/// ChallengesScreen - Learning challenges listing with real data
///
/// Features:
/// - Stats card at top
/// - Challenge cards with difficulty badges using ChallengeModel
/// - Progress bars for ongoing challenges
/// - Join/Continue buttons
/// - Navigation to challenge detail screen
class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample challenges data (in real app, load from Hive)
    final challenges = [
      ChallengeModel(
        id: 'challenge_1',
        title: '30 Days of Code',
        description: 'Complete daily coding challenges for 30 days and improve your problem-solving skills.',
        difficulty: 'Easy',
        participantCount: 1234,
        daysLeft: 3,
        progress: 0.0,
        pointsReward: 300,
        tasks: [
          'Solve 1 easy problem',
          'Solve 1 medium problem',
          'Review solution approaches',
          'Practice for 30 minutes',
          'Share your solution',
        ],
        startDate: DateTime.now().subtract(Duration(days: 27)),
        isJoined: false,
      ),
      ChallengeModel(
        id: 'challenge_2',
        title: 'Build a Full Stack App',
        description: 'Build a complete full-stack application from scratch with modern technologies.',
        difficulty: 'Hard',
        participantCount: 567,
        daysLeft: 10,
        progress: 0.65,
        pointsReward: 500,
        tasks: [
          'Set up project structure',
          'Implement backend API',
          'Create responsive frontend',
          'Add authentication',
          'Deploy to production',
        ],
        startDate: DateTime.now().subtract(Duration(days: 20)),
        isJoined: true,
      ),
      ChallengeModel(
        id: 'challenge_3',
        title: 'DSA Mastery Challenge',
        description: 'Master data structures and algorithms with intensive practice sessions.',
        difficulty: 'Medium',
        participantCount: 890,
        daysLeft: 5,
        progress: 0.0,
        pointsReward: 400,
        tasks: [
          'Complete 50 easy problems',
          'Complete 30 medium problems',
          'Complete 10 hard problems',
          'Practice time complexity analysis',
          'Solve in mock interview setting',
        ],
        startDate: DateTime.now().subtract(Duration(days: 25)),
        isJoined: false,
      ),
      ChallengeModel(
        id: 'challenge_4',
        title: 'Flutter UI Challenge',
        description: 'Create beautiful, responsive UIs using Flutter widgets and animations.',
        difficulty: 'Easy',
        participantCount: 345,
        daysLeft: 7,
        progress: 0.40,
        pointsReward: 250,
        tasks: [
          'Create responsive layout',
          'Implement animations',
          'Add state management',
          'Handle user interactions',
          'Polish with micro-interactions',
        ],
        startDate: DateTime.now().subtract(Duration(days: 23)),
        isJoined: true,
      ),
      ChallengeModel(
        id: 'challenge_5',
        title: 'AI Project Challenge',
        description: 'Build an AI-powered application using machine learning models.',
        difficulty: 'Hard',
        participantCount: 234,
        daysLeft: 14,
        progress: 0.0,
        pointsReward: 600,
        tasks: [
          'Choose ML problem',
          'Collect and preprocess data',
          'Train and evaluate model',
          'Build user interface',
          'Deploy and monitor',
        ],
        startDate: DateTime.now().subtract(Duration(days: 16)),
        isJoined: false,
      ),
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Challenges',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${challenges.length} Active',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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

                        // Stats Card
                        _buildStatsCard(challenges),

                        const SizedBox(height: 24),

                        // Challenge Cards
                        ...challenges.map((challenge) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _ChallengeCard(challenge: challenge),
                        )),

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

  Widget _buildStatsCard(List<ChallengeModel> challenges) {
    final totalParticipants = challenges.fold<int>(0, (sum, challenge) => sum + challenge.participantCount);
    final joinedChallenges = challenges.where((challenge) => challenge.isJoined).length;
    final totalPoints = challenges.where((challenge) => challenge.isJoined).fold<int>(0, (sum, challenge) => sum + challenge.pointsReward);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem(Icons.people, totalParticipants.toString(), 'Total\nParticipants'),
          _buildStatItem(Icons.star, totalPoints.toString(), 'Points\nAvailable'),
          _buildStatItem(Icons.flag, joinedChallenges.toString(), 'Active\nChallenges'),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primaryBlue, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: Colors.grey,
            height: 1.2,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  final ChallengeModel challenge;

  const _ChallengeCard({required this.challenge});

  @override
  Widget build(BuildContext context) {
    return StudyHubCard(
      onTap: () => _handleChallengeTap(context),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Difficulty Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Color(int.parse(challenge.difficultyColor.replaceFirst('#', '0xFF'))).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Color(int.parse(challenge.difficultyColor.replaceFirst('#', '0xFF'))),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    challenge.difficulty,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(int.parse(challenge.difficultyColor.replaceFirst('#', '0xFF'))),
                    ),
                  ),
                ),

                // Days Left
                Text(
                  '${challenge.daysLeft} days left',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textLight,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Title
            Text(
              challenge.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            // Description
            Text(
              challenge.description,
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),

            const SizedBox(height: 12),

            // Progress Section
            if (challenge.isJoined) ...[
              // Progress Bar
              LinearProgressIndicator(
                value: challenge.progress,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryBlue),
                borderRadius: BorderRadius.circular(4),
              ),

              const SizedBox(height: 8),

              // Progress Text
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${(challenge.progress * 100).round()}% Complete',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${challenge.completedTasks}/${challenge.totalTasks} tasks',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),
            ],

            // Bottom Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Participants
                Row(
                  children: [
                    Icon(Icons.people, size: 14, color: AppColors.gray500),
                    const SizedBox(width: 4),
                    Text(
                      '${challenge.participantCount}',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                // Action Button
                ElevatedButton(
                  onPressed: () => _handleChallengeTap(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: challenge.isCompleted
                        ? AppColors.success
                        : challenge.isJoined
                            ? AppColors.primaryBlue
                            : AppColors.accentPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    challenge.statusText,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.1, end: 0);
  }

  void _handleChallengeTap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChallengeDetailScreen(challenge: challenge),
      ),
    );
  }
}
