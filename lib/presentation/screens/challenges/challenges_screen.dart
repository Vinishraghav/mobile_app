import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/common/custom_toast.dart';
import 'challenge_detail_screen.dart';
import 'category_challenges_screen.dart';

/// ChallengesScreen - Complete redesign with 7 sections
///
/// Features:
/// - Active challenges header with stats
/// - Featured daily challenge card
/// - Weekly challenges grid
/// - Challenge categories grid
/// - Leaderboard preview
/// - Completed challenges section
/// - Challenge statistics card
class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  void _handleChallengeTap(Map<String, dynamic> challenge) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChallengeDetailScreen(challenge: challenge),
      ),
    );
  }

  void _handleCategoryTap(String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoryChallengesScreen(category: category),
      ),
    );
  }

  void _handleLeaderboardTap() {
    CustomToast.show(
      context,
      '🚧 Full leaderboard coming soon! See rankings and compete with others',
      ToastType.info,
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
              Color(0xFFF59E0B),
              Color(0xFFF8F9FE),
            ],
            stops: [0.3, 0.7],
          ),
        ),
        child: SafeArea(
          child: Container(
            decoration: BoxDecoration(
              color: Color(0xFFF8F9FE),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(32),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with Stats
                  _buildHeaderSection(),

                  SizedBox(height: 24),

                  // Daily Challenge (Featured)
                  _buildDailyChallengeSection(),

                  SizedBox(height: 32),

                  // Weekly Challenges
                  _buildWeeklyChallengesSection(),

                  SizedBox(height: 32),

                  // Challenge Categories
                  _buildCategoriesSection(),

                  SizedBox(height: 32),

                  // Leaderboard Preview
                  _buildLeaderboardSection(),

                  SizedBox(height: 32),

                  // Completed Challenges
                  _buildCompletedChallengesSection(),

                  SizedBox(height: 32),

                  // Challenge Statistics
                  _buildStatisticsSection(),

                  SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🏆 Your Active Challenges',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              _buildStatChip('3 Active', Color(0xFFF59E0B)),
              SizedBox(width: 12),
              _buildStatChip('2 Completed', Color(0xFF10B981)),
              SizedBox(width: 12),
              _buildStatChip('450 Points', Color(0xFFEF4444)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip(String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Widget _buildDailyChallengeSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFFF59E0B),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '⭐ DAILY CHALLENGE',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Spacer(),
              Text(
                '8 hours left',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFFEF4444),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          GestureDetector(
            onTap: () => _handleChallengeTap(_dailyChallenge),
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFF59E0B), Color(0xFFFF8C00)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFF59E0B).withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Complete 5 Coding Problems',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Medium',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Solve 5 coding problems in any language to earn bonus points and improve your problem-solving skills.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.9),
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      // Progress
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Progress: 3/5 (60%)',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 4),
                            LinearProgressIndicator(
                              value: 0.6,
                              backgroundColor: Colors.white.withOpacity(0.3),
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 16),
                      // Points and Button
                      Column(
                        children: [
                          Text(
                            '100 🏅',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () => _handleChallengeTap(_dailyChallenge),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Color(0xFFF59E0B),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            ),
                            child: Text(
                              'Start',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyChallengesSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📅 Weekly Challenges',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 16),
          ..._weeklyChallenges.map((challenge) => Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: _buildWeeklyChallengeCard(challenge),
          )),
        ],
      ),
    );
  }

  Widget _buildWeeklyChallengeCard(Map<String, dynamic> challenge) {
    return GestureDetector(
      onTap: () => _handleChallengeTap(challenge),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Color(0xFFF59E0B).withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    challenge['title'],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getDifficultyColor(challenge['difficulty']).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    challenge['difficulty'],
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: _getDifficultyColor(challenge['difficulty']),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              challenge['description'],
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                // Progress
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LinearProgressIndicator(
                        value: challenge['progress'],
                        backgroundColor: Color(0xFFF59E0B).withOpacity(0.1),
                        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFF59E0B)),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '${(challenge['progress'] * 100).round()}% Complete',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16),
                // Points and Time
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${challenge['points']} 🏅',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFF59E0B),
                      ),
                    ),
                    Text(
                      '${challenge['daysLeft']} days left',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn().slideX(begin: -0.1);
  }

  Widget _buildCategoriesSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🎯 Challenge Categories',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: _challengeCategories.length,
            itemBuilder: (context, index) {
              final category = _challengeCategories[index];
              return GestureDetector(
                onTap: () => _handleCategoryTap(category['name']),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Color(0xFFF59E0B).withOpacity(0.1),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        category['icon'],
                        style: TextStyle(fontSize: 32),
                      ),
                      SizedBox(height: 8),
                      Text(
                        category['name'],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ).animate().scale(delay: (index * 100).ms);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '🏆 Challenge Leaderboard',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              Spacer(),
              GestureDetector(
                onTap: _handleLeaderboardTap,
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFFF59E0B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Color(0xFFF59E0B).withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Column(
              children: _leaderboardUsers.map((user) => Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: _buildLeaderboardItem(user),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardItem(Map<String, dynamic> user) {
    return Row(
      children: [
        // Rank
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: user['rank'] <= 3
                ? Color(0xFFF59E0B).withOpacity(0.1)
                : Color(0xFFD1D5DB).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              user['rankIcon'],
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: user['rank'] <= 3 ? Color(0xFFF59E0B) : AppColors.textSecondary,
              ),
            ),
          ),
        ),
        SizedBox(width: 12),
        // Avatar and Name
        Expanded(
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFFF59E0B),
                child: Text(
                  user['avatar'],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user['name'],
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      'Rank #${user['rank']}',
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
        ),
        // Points
        Text(
          '${user['points']} pts',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFFF59E0B),
          ),
        ),
      ],
    );
  }

  Widget _buildCompletedChallengesSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '✅ Your Achievements',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _completedChallenges.map((challenge) => Padding(
                padding: EdgeInsets.only(right: 12),
                child: _buildCompletedChallengeCard(challenge),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedChallengeCard(Map<String, dynamic> challenge) {
    return Container(
      width: 120,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFF10B981).withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFF10B981).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.check_circle,
              color: Color(0xFF10B981),
              size: 24,
            ),
          ),
          SizedBox(height: 8),
          Text(
            challenge['title'],
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 4),
          Text(
            challenge['date'],
            style: TextStyle(
              fontSize: 10,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 4),
          Text(
            '+${challenge['points']} pts',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Color(0xFF10B981),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Color(0xFFF59E0B).withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '📊 Challenge Statistics',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                _buildStatItem('23', 'Total Completed', Color(0xFF10B981)),
                SizedBox(width: 16),
                _buildStatItem('87%', 'Success Rate', Color(0xFF3B82F6)),
                SizedBox(width: 16),
                _buildStatItem('2.5d', 'Avg Time', Color(0xFF8B5CF6)),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                _buildStatItem('#156', 'Current Rank', Color(0xFFF59E0B)),
                SizedBox(width: 16),
                _buildStatItem('4,560', 'Total Points', Color(0xFFEF4444)),
              ],
            ),
            SizedBox(height: 16),
            // Mini progress chart
            Container(
              height: 40,
              decoration: BoxDecoration(
                color: Color(0xFFF59E0B).withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: List.generate(7, (index) => Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: index < 5 ? Color(0xFFF59E0B) : Colors.transparent,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label, Color color) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Beginner':
        return Color(0xFF10B981);
      case 'Easy':
        return Color(0xFF10B981);
      case 'Medium':
        return Color(0xFFF59E0B);
      case 'Hard':
        return Color(0xFFEF4444);
      case 'Advanced':
        return Color(0xFFEF4444);
      default:
        return Color(0xFF6B7280);
    }
  }

  // Demo Data
  final Map<String, dynamic> _dailyChallenge = {
    'title': 'Complete 5 Coding Problems',
    'description': 'Solve 5 coding problems in any language to earn bonus points and improve your problem-solving skills.',
    'difficulty': 'Medium',
    'points': 100,
    'progress': 0.6,
    'daysLeft': 1,
    'participants': 1234,
    'isJoined': false,
    'requirements': [
      'Solve 5 coding problems',
      'Use any programming language',
      'Submit solutions before deadline',
      'Follow best coding practices'
    ],
    'tips': [
      'Start with problems you\'re comfortable with',
      'Break down complex problems into smaller steps',
      'Test your solutions thoroughly',
      'Learn from other participants\' approaches'
    ],
    'comments': [
      {'user': 'Alex C.', 'avatar': 'AC', 'comment': 'Great daily challenge! Really improved my problem-solving skills.', 'time': '2h ago'},
      {'user': 'Sarah M.', 'avatar': 'SM', 'comment': 'The variety of problems is excellent!', 'time': '4h ago'},
      {'user': 'Mike R.', 'avatar': 'MR', 'comment': 'Perfect for daily practice routine.', 'time': '6h ago'},
    ],
    'tasks': ['Problem 1', 'Problem 2', 'Problem 3', 'Problem 4', 'Problem 5'],
  };

  final List<Map<String, dynamic>> _weeklyChallenges = [
    {
      'title': 'Learn Flutter Basics',
      'description': 'Complete 5 Flutter modules and build your first app',
      'difficulty': 'Beginner',
      'points': 500,
      'progress': 0.4,
      'daysLeft': 4,
      'participants': 2156,
      'isJoined': false,
      'requirements': [
        'Complete all 5 modules',
        'Build a simple Flutter app',
        'Submit project for review'
      ],
      'tips': [
        'Take your time with each module',
        'Practice building small widgets first',
        'Don\'t skip the documentation reading'
      ],
      'comments': [
        {'user': 'Emma L.', 'avatar': 'EL', 'comment': 'Perfect introduction to Flutter!', 'time': '1d ago'},
      ],
      'tasks': ['Module 1: Widgets', 'Module 2: State', 'Module 3: Navigation', 'Module 4: APIs', 'Module 5: Project'],
    },
    {
      'title': 'Group Collaboration Challenge',
      'description': 'Complete 3 group tasks and earn collaboration badges',
      'difficulty': 'Easy',
      'points': 300,
      'progress': 0.66,
      'daysLeft': 5,
      'participants': 1876,
      'isJoined': false,
      'requirements': [
        'Join a study group',
        'Complete assigned tasks',
        'Collaborate with team members'
      ],
      'tips': [
        'Be active in group discussions',
        'Help other team members',
        'Communicate regularly'
      ],
      'comments': [
        {'user': 'David K.', 'avatar': 'DK', 'comment': 'Great for building teamwork skills!', 'time': '3h ago'},
      ],
      'tasks': ['Task 1: Group Setup', 'Task 2: Planning', 'Task 3: Execution'],
    },
    {
      'title': 'Master Data Structures',
      'description': 'Complete 10 advanced data structure topics',
      'difficulty': 'Advanced',
      'points': 1000,
      'progress': 0.0,
      'daysLeft': 6,
      'participants': 987,
      'isJoined': false,
      'requirements': [
        'Complete all 10 topics',
        'Solve practice problems',
        'Pass all assessments'
      ],
      'tips': [
        'Start with basic concepts',
        'Practice implementation',
        'Understand time complexity'
      ],
      'comments': [
        {'user': 'Lisa W.', 'avatar': 'LW', 'comment': 'Comprehensive coverage of DS!', 'time': '5h ago'},
      ],
      'tasks': ['Arrays', 'Linked Lists', 'Stacks', 'Queues', 'Trees', 'Graphs', 'Hash Tables', 'Heaps', 'Tries', 'Advanced Trees'],
    },
  ];

  final List<Map<String, dynamic>> _challengeCategories = [
    {'name': 'Coding', 'icon': '💻'},
    {'name': 'Learning', 'icon': '📚'},
    {'name': 'Social', 'icon': '👥'},
    {'name': 'Goals', 'icon': '🎯'},
    {'name': 'Speed', 'icon': '⚡'},
    {'name': 'Quiz', 'icon': '🧠'},
  ];

  final List<Map<String, dynamic>> _leaderboardUsers = [
    {'rank': 1, 'rankIcon': '🥇', 'name': 'Sarah Johnson', 'avatar': 'SJ', 'points': 2450},
    {'rank': 2, 'rankIcon': '🥈', 'name': 'Michael Chen', 'avatar': 'MC', 'points': 2100},
    {'rank': 3, 'rankIcon': '🥉', 'name': 'You (Vinishraghav)', 'avatar': 'V', 'points': 1850},
    {'rank': 4, 'rankIcon': '4️⃣', 'name': 'Priya Sharma', 'avatar': 'PS', 'points': 1600},
    {'rank': 5, 'rankIcon': '5️⃣', 'name': 'David Lee', 'avatar': 'DL', 'points': 1400},
  ];

  final List<Map<String, dynamic>> _completedChallenges = [
    {'title': '30 Days of Code', 'date': '2 days ago', 'points': 300},
    {'title': 'React Masterclass', 'date': '1 week ago', 'points': 200},
    {'title': 'Python Basics', 'date': '2 weeks ago', 'points': 150},
    {'title': 'Git Fundamentals', 'date': '3 weeks ago', 'points': 100},
    {'title': 'CSS Grid Layout', 'date': '1 month ago', 'points': 75},
    {'title': 'JavaScript ES6+', 'date': '1 month ago', 'points': 125},
    {'title': 'Database Design', 'date': '5 weeks ago', 'points': 180},
    {'title': 'API Development', 'date': '6 weeks ago', 'points': 220},
  ];
}
