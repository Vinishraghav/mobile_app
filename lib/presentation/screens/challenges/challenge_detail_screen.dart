import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../data/models/challenge_model.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/common/studyhub_button.dart';
import '../../widgets/common/custom_toast.dart';

class ChallengeDetailScreen extends StatefulWidget {
  final ChallengeModel challenge;

  const ChallengeDetailScreen({
    Key? key,
    required this.challenge,
  }) : super(key: key);

  @override
  State<ChallengeDetailScreen> createState() => _ChallengeDetailScreenState();
}

class _ChallengeDetailScreenState extends State<ChallengeDetailScreen> {
  late List<bool> _taskCompletionStatus;

  @override
  void initState() {
    super.initState();
    // Initialize task completion based on progress
    _taskCompletionStatus = List.generate(
      widget.challenge.tasks.length,
      (index) => index < widget.challenge.completedTasks,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEF1FF),
      appBar: AppBar(
        title: Text('Challenge Details'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            SizedBox(height: 16),
            _buildStatsCard(),
            SizedBox(height: 24),
            _buildTasksList(),
            SizedBox(height: 24),
            _buildLeaderboard(),
            SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryBlue, AppColors.accentPurple],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(int.parse(widget.challenge.difficultyColor.replaceFirst('#', '0xFF'))),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  widget.challenge.difficulty,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Text(
                '${widget.challenge.daysLeft} days left',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 13,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            widget.challenge.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            widget.challenge.description,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.9),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCard() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem(Icons.people, '${widget.challenge.participantCount}', 'Participants'),
            _buildStatItem(Icons.star, '${widget.challenge.pointsReward}', 'Points'),
            _buildStatItem(Icons.check_circle, '${widget.challenge.completedTasks}/${widget.challenge.totalTasks}', 'Tasks'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primaryBlue, size: 28),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildTasksList() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tasks',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 12),
          ...widget.challenge.tasks.asMap().entries.map((entry) {
            final index = entry.key;
            final task = entry.value;
            final isCompleted = _taskCompletionStatus[index];

            return GestureDetector(
              onTap: widget.challenge.isJoined && !isCompleted
                  ? () => _toggleTaskCompletion(index)
                  : null,
              child: Container(
                margin: EdgeInsets.only(bottom: 12),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isCompleted ? AppColors.success : Colors.grey.shade300,
                    width: isCompleted ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isCompleted ? AppColors.success : Colors.transparent,
                        border: Border.all(
                          color: isCompleted ? AppColors.success : Colors.grey.shade400,
                          width: 2,
                        ),
                      ),
                      child: isCompleted
                          ? Icon(Icons.check, color: Colors.white, size: 16)
                          : null,
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        task,
                        style: TextStyle(
                          fontSize: 14,
                          color: isCompleted ? Colors.grey : Colors.black87,
                          decoration: isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildLeaderboard() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top Performers',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 12),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: List.generate(3, (index) {
                final names = ['Sarah Johnson', 'Mike Chen', 'Emma Wilson'];
                final scores = [95, 87, 82];
                final emojis = ['👩‍💻', '👨‍💼', '👩‍🎓'];

                return Padding(
                  padding: EdgeInsets.only(bottom: index < 2 ? 12 : 0),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.primaryBlue, AppColors.accentPurple],
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Center(child: Text(emojis[index], style: TextStyle(fontSize: 16))),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          names[index],
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      Text(
                        '${scores[index]} pts',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: StudyHubButton(
          text: widget.challenge.statusText,
          onPressed: _handleChallengeAction,
          backgroundColor: widget.challenge.isCompleted ? AppColors.success : null,
        ),
      ),
    );
  }

  void _toggleTaskCompletion(int index) {
    setState(() {
      _taskCompletionStatus[index] = !_taskCompletionStatus[index];
    });

    // Calculate new progress
    final completedCount = _taskCompletionStatus.where((completed) => completed).length;
    final newProgress = completedCount / widget.challenge.tasks.length;

    if (newProgress == 1.0) {
      CustomToast.show(
        context,
        'Challenge completed! 🎉 +${widget.challenge.pointsReward} points',
        ToastType.success,
      );
    } else {
      CustomToast.show(
        context,
        'Task completed! Keep going! 💪',
        ToastType.success,
      );
    }
  }

  void _handleChallengeAction() {
    if (widget.challenge.isCompleted) {
      CustomToast.show(context, 'Challenge already completed!', ToastType.info);
    } else if (widget.challenge.isJoined) {
      // Already in detail view, just show encouragement
      CustomToast.show(context, 'Keep going! You can do it! 💪', ToastType.info);
    } else {
      // Join challenge
      CustomToast.show(
        context,
        'Joined ${widget.challenge.title}! 🎉',
        ToastType.success,
      );
      // TODO: Update Hive with joined status
    }
  }
}
