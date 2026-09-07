import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// LiveFeedWidget - Real-time activity feed for the home screen
///
/// Features:
/// - Real-time activity updates
/// - User avatars and action descriptions
/// - Timestamps with relative time
/// - See All button for full activity screen
/// - Multiple activity types with appropriate icons
/// - Smooth animations for new activities
class LiveFeedWidget extends StatefulWidget {
  final VoidCallback? onSeeAllTap;

  const LiveFeedWidget({
    super.key,
    this.onSeeAllTap,
  });

  @override
  State<LiveFeedWidget> createState() => _LiveFeedWidgetState();
}

class _LiveFeedWidgetState extends State<LiveFeedWidget> {
  final List<Map<String, dynamic>> _activities = [];
  late Timer _activityTimer;

  @override
  void initState() {
    super.initState();
    _initializeActivities();
    _startActivitySimulation();
  }

  @override
  void dispose() {
    _activityTimer.cancel();
    super.dispose();
  }

  void _initializeActivities() {
    _activities.addAll([
      {
        'id': '1',
        'userName': 'Ravi',
        'userAvatar': '👨‍💻',
        'action': 'joined Physics Group',
        'timestamp': DateTime.now().subtract(Duration(minutes: 2)),
        'type': 'group_join',
        'groupName': 'Physics Study Group',
      },
      {
        'id': '2',
        'userName': 'Priya',
        'userAvatar': '👩‍🎓',
        'action': 'completed 10 questions',
        'timestamp': DateTime.now().subtract(Duration(minutes: 5)),
        'type': 'quiz_complete',
        'subject': 'Mathematics',
        'score': 85,
      },
      {
        'id': '3',
        'userName': 'Math Group',
        'userAvatar': '📚',
        'action': 'started Pomodoro session',
        'timestamp': DateTime.now().subtract(Duration(minutes: 1)),
        'type': 'pomodoro_start',
        'memberCount': 5,
      },
    ]);
  }

  void _startActivitySimulation() {
    // Simulate new activities every 10-30 seconds
    _activityTimer = Timer.periodic(const Duration(seconds: 15), (timer) {
      if (mounted) {
        _addRandomActivity();
      }
    });
  }

  void _addRandomActivity() {
    final activities = [
      {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'userName': 'Alex',
        'userAvatar': '👨‍🔬',
        'action': 'won a quiz battle',
        'timestamp': DateTime.now(),
        'type': 'battle_win',
        'opponent': 'Sarah',
        'points': 50,
      },
      {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'userName': 'Emma',
        'userAvatar': '👩‍💼',
        'action': 'achieved 7-day streak',
        'timestamp': DateTime.now(),
        'type': 'streak_achievement',
        'streakDays': 7,
      },
      {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'userName': 'Mike',
        'userAvatar': '👨‍🎓',
        'action': 'completed 50 flashcards',
        'timestamp': DateTime.now(),
        'type': 'flashcards_complete',
        'subject': 'Computer Science',
      },
      {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'userName': 'Study Squad',
        'userAvatar': '🚀',
        'action': 'reached 1000 group messages',
        'timestamp': DateTime.now(),
        'type': 'group_milestone',
        'groupName': 'Study Squad',
      },
      {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'userName': 'Lisa',
        'userAvatar': '👩‍🔬',
        'action': 'joined Chemistry Group',
        'timestamp': DateTime.now(),
        'type': 'group_join',
        'groupName': 'Chemistry Masters',
      },
    ];

    final randomActivity = activities[DateTime.now().millisecondsSinceEpoch % activities.length];

    setState(() {
      _activities.insert(0, randomActivity);
      // Keep only latest 20 activities
      if (_activities.length > 20) {
        _activities.removeLast();
      }
    });
  }

  String _getRelativeTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Now';
    }
  }

  IconData _getActivityIcon(String type) {
    switch (type) {
      case 'group_join':
        return Icons.people;
      case 'quiz_complete':
        return Icons.quiz;
      case 'pomodoro_start':
        return Icons.timer;
      case 'battle_win':
        return Icons.emoji_events;
      case 'streak_achievement':
        return Icons.local_fire_department;
      case 'flashcards_complete':
        return Icons.school;
      case 'group_milestone':
        return Icons.celebration;
      default:
        return Icons.notifications;
    }
  }

  Color _getActivityColor(String type) {
    switch (type) {
      case 'group_join':
        return Color(0xFF6366F1);
      case 'quiz_complete':
        return Color(0xFF10B981);
      case 'pomodoro_start':
        return Color(0xFFEF4444);
      case 'battle_win':
        return Color(0xFFF59E0B);
      case 'streak_achievement':
        return Color(0xFFFF6B35);
      case 'flashcards_complete':
        return Color(0xFF8B5CF6);
      case 'group_milestone':
        return Color(0xFFEC4899);
      default:
        return Color(0xFF6B7280);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: Color(0xFF10B981),
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Live Activity',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: widget.onSeeAllTap,
                  child: Text(
                    'See All',
                    style: TextStyle(
                      color: Color(0xFF6366F1),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Activity List
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: _activities.length,
            itemBuilder: (context, index) {
              final activity = _activities[index];
              return _buildActivityItem(activity, index);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(Map<String, dynamic> activity, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFF10B981).withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Activity Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _getActivityColor(activity['type']).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _getActivityIcon(activity['type']),
              color: _getActivityColor(activity['type']),
              size: 20,
            ),
          ),

          SizedBox(width: 12),

          // Activity Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // User and Action
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textPrimary,
                    ),
                    children: [
                      TextSpan(
                        text: activity['userName'],
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(text: ' '),
                      TextSpan(text: activity['action']),
                    ],
                  ),
                ),

                SizedBox(height: 4),

                // Additional Details
                _buildActivityDetails(activity),

                SizedBox(height: 4),

                // Timestamp
                Text(
                  _getRelativeTime(activity['timestamp']),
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

  Widget _buildActivityDetails(Map<String, dynamic> activity) {
    final details = <String>[];

    switch (activity['type']) {
      case 'group_join':
        if (activity['groupName'] != null) {
          details.add(activity['groupName']);
        }
        break;
      case 'quiz_complete':
        if (activity['score'] != null) {
          details.add('${activity['score']}% score');
        }
        if (activity['subject'] != null) {
          details.add(activity['subject']);
        }
        break;
      case 'pomodoro_start':
        if (activity['memberCount'] != null) {
          details.add('${activity['memberCount']} members');
        }
        break;
      case 'battle_win':
        if (activity['points'] != null) {
          details.add('+${activity['points']} points');
        }
        break;
      case 'streak_achievement':
        if (activity['streakDays'] != null) {
          details.add('${activity['streakDays']} days');
        }
        break;
      case 'flashcards_complete':
        if (activity['subject'] != null) {
          details.add(activity['subject']);
        }
        break;
      case 'group_milestone':
        if (activity['groupName'] != null) {
          details.add(activity['groupName']);
        }
        break;
    }

    if (details.isEmpty) return SizedBox.shrink();

    return Text(
      details.join(' • '),
      style: TextStyle(
        fontSize: 12,
        color: AppColors.textSecondary,
      ),
    );
  }
}
