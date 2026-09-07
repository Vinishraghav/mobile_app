import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/common/index.dart';

class ChallengeDetailScreen extends StatefulWidget {
  final Map<String, dynamic> challenge;

  const ChallengeDetailScreen({
    Key? key,
    required this.challenge,
  }) : super(key: key);

  @override
  State<ChallengeDetailScreen> createState() => _ChallengeDetailScreenState();
}

class _ChallengeDetailScreenState extends State<ChallengeDetailScreen> {
  late List<bool> _taskCompletionStatus;
  bool _isJoined = false;
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _isJoined = widget.challenge['isJoined'] ?? false;
    _progress = widget.challenge['progress'] ?? 0.0;

    // Initialize task completion based on progress
    final tasks = widget.challenge['tasks'] ?? [];
    _taskCompletionStatus = List.generate(
      tasks.length,
      (index) => index < (tasks.length * _progress).round(),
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
            stops: [0.4, 0.8],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                _buildHeader(),

                SizedBox(height: 24),

                // Stats Section
                _buildStatsSection(),

                SizedBox(height: 24),

                // Requirements Section
                _buildRequirementsSection(),

                SizedBox(height: 24),

                // Progress Section (if joined)
                if (_isJoined) _buildProgressSection(),

                SizedBox(height: 24),

                // Tips Section
                _buildTipsSection(),

                SizedBox(height: 24),

                // Comments Section
                _buildCommentsSection(),

                SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back Button
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              Spacer(),
              IconButton(
                icon: Icon(Icons.share, color: Colors.white),
                onPressed: () => CustomToast.show(
                  context,
                  '🚧 Share challenge coming soon! Invite friends to join',
                  ToastType.info,
                ),
              ),
            ],
          ),

          SizedBox(height: 24),

          // Difficulty Badge and Time
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getDifficultyColor(widget.challenge['difficulty'] ?? 'Medium'),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  widget.challenge['difficulty'] ?? 'Medium',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${widget.challenge['daysLeft'] ?? 7} days left',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20),

          // Title
          Text(
            widget.challenge['title'] ?? 'Challenge Title',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          SizedBox(height: 12),

          // Description
          Text(
            widget.challenge['description'] ?? 'Challenge description',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.9),
              height: 1.5,
            ),
          ),

          SizedBox(height: 20),

          // Points and Participants
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.star, color: Colors.white, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '${widget.challenge['points'] ?? 100} Points',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.people, color: Colors.white, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '${widget.challenge['participants'] ?? 1234} joined',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Color(0xFFF59E0B).withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('87%', 'Success Rate', Color(0xFF10B981)),
            _buildStatItem('2.5d', 'Avg Time', Color(0xFF8B5CF6)),
            _buildStatItem('${widget.challenge['participants'] ?? 1234}', 'Participants', Color(0xFFF59E0B)),
          ],
        ),
      ),
    );
  }

  Widget _buildRequirementsSection() {
    final requirements = widget.challenge['requirements'] ?? [
      'Complete all assigned tasks',
      'Submit work before deadline',
      'Follow the specified guidelines',
      'Participate in group discussions',
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Color(0xFFF59E0B).withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '📋 Requirements',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16),
            ...requirements.map((requirement) => Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Color(0xFFF59E0B),
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      requirement,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressSection() {
    final tasks = widget.challenge['tasks'] ?? [];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Color(0xFFF59E0B).withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '📊 Your Progress',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16),
            LinearProgressIndicator(
              value: _progress,
              backgroundColor: Color(0xFFF59E0B).withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFF59E0B)),
            ),
            SizedBox(height: 8),
            Text(
              '${(_progress * 100).round()}% Complete (${_taskCompletionStatus.where((completed) => completed).length}/${tasks.length} tasks)',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Tasks Completed:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 12),
            ...tasks.asMap().entries.map((entry) {
              final index = entry.key;
              final task = entry.value;
              final isCompleted = _taskCompletionStatus[index];

              return GestureDetector(
                onTap: !isCompleted ? () => _toggleTaskCompletion(index) : null,
                child: Container(
                  margin: EdgeInsets.only(bottom: 8),
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isCompleted ? Color(0xFF10B981).withOpacity(0.1) : Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isCompleted ? Color(0xFF10B981) : Colors.grey.shade300,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isCompleted ? Icons.check_circle : Icons.circle_outlined,
                        color: isCompleted ? Color(0xFF10B981) : Colors.grey.shade400,
                        size: 20,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          task,
                          style: TextStyle(
                            fontSize: 14,
                            color: isCompleted ? Color(0xFF10B981) : AppColors.textPrimary,
                            decoration: isCompleted ? TextDecoration.lineThrough : null,
                            fontWeight: isCompleted ? FontWeight.w500 : FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildTipsSection() {
    final tips = widget.challenge['tips'] ?? [
      'Break down tasks into smaller, manageable steps',
      'Set aside dedicated time each day for the challenge',
      'Don\'t hesitate to ask for help in the community',
      'Track your progress and celebrate small wins',
      'Stay consistent even if progress seems slow',
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Color(0xFFF59E0B).withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '💡 Pro Tips',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16),
            ...tips.map((tip) => Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Color(0xFFF59E0B),
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      tip,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildCommentsSection() {
    final comments = widget.challenge['comments'] ?? [
      {'user': 'Sarah J.', 'avatar': 'SJ', 'comment': 'This challenge really helped me improve my coding skills!', 'time': '2h ago'},
      {'user': 'Mike C.', 'avatar': 'MC', 'comment': 'Great community support throughout the challenge.', 'time': '5h ago'},
      {'user': 'Emma W.', 'avatar': 'EW', 'comment': 'The daily tasks are perfectly structured for beginners.', 'time': '1d ago'},
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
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
                Text(
                  '💬 Community Comments',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Spacer(),
                Text(
                  '${widget.challenge['participantCount'] ?? 1234} participants',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            ...comments.map((comment) => Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xFFF59E0B),
                    child: Text(
                      comment['avatar'],
                      style: TextStyle(
                        fontSize: 12,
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
                          comment['user'],
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          comment['comment'],
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          comment['time'],
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: ElevatedButton(
          onPressed: _handleJoinChallenge,
          style: ElevatedButton.styleFrom(
            backgroundColor: _isJoined ? Color(0xFF10B981) : Color(0xFFF59E0B),
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            _isJoined ? 'Continue Challenge' : 'Start Challenge',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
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

  void _toggleTaskCompletion(int index) {
    setState(() {
      _taskCompletionStatus[index] = !_taskCompletionStatus[index];
      final completedCount = _taskCompletionStatus.where((completed) => completed).length;
      final tasks = widget.challenge['tasks'] ?? [];
      _progress = completedCount / tasks.length;

      if (_progress == 1.0) {
        CustomToast.show(
          context,
          '🎉 Challenge completed! +${widget.challenge['points'] ?? 100} points earned!',
          ToastType.success,
        );
      }
    });
  }

  void _handleJoinChallenge() {
    if (_isJoined) {
      CustomToast.show(
        context,
        'Keep going! You\'re doing great! 💪',
        ToastType.info,
      );
    } else {
      setState(() {
        _isJoined = true;
        _progress = 0.0;
        _taskCompletionStatus = List.generate(
          (widget.challenge['tasks'] ?? []).length,
          (index) => false,
        );
      });

      CustomToast.show(
        context,
        '🎉 Welcome to ${widget.challenge['title']}! Let\'s get started!',
        ToastType.success,
      );
    }
  }
}
