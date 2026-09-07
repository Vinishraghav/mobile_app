import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/common/index.dart';

/// AllActivityScreen - Timeline view of all user activities
///
/// Features:
/// - Timeline view with 50+ demo activities
/// - Filter tabs: All, Today, This Week, This Month
/// - Activity type icons and colored backgrounds
/// - Search functionality
/// - Export and clear history options
class AllActivityScreen extends StatefulWidget {
  const AllActivityScreen({super.key});

  @override
  State<AllActivityScreen> createState() => _AllActivityScreenState();
}

class _AllActivityScreenState extends State<AllActivityScreen> {
  String _selectedFilter = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List<String> _filters = ['All', 'Today', 'This Week', 'This Month'];

  late List<Map<String, dynamic>> _allActivities;
  late List<Map<String, dynamic>> _filteredActivities;

  @override
  void initState() {
    super.initState();
    _allActivities = _getDemoActivities();
    _filteredActivities = _allActivities;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _getDemoActivities() {
    final now = DateTime.now();

    return [
      // Today
      {
        'id': '1',
        'title': 'Completed Flutter Basics Module',
        'description': 'Finished all lessons in the Flutter fundamentals course',
        'type': 'study',
        'icon': Icons.book,
        'color': Color(0xFF10B981),
        'timestamp': now.subtract(Duration(hours: 2)),
        'points': 50,
        'duration': '45 min',
      },
      {
        'id': '2',
        'title': 'Joined AI Study Group',
        'description': 'Became a member of the Machine Learning study group',
        'type': 'group',
        'icon': Icons.group,
        'color': Color(0xFF8B5CF6),
        'timestamp': now.subtract(Duration(hours: 3)),
        'points': 25,
      },
      {
        'id': '3',
        'title': 'Solved 5 coding doubts',
        'description': 'Helped fellow students with their programming questions',
        'type': 'help',
        'icon': Icons.help,
        'color': Color(0xFF3B82F6),
        'timestamp': now.subtract(Duration(hours: 5)),
        'points': 30,
      },

      // Yesterday
      {
        'id': '4',
        'title': 'Earned Quick Learner badge',
        'description': 'Completed 10 lessons in under 24 hours',
        'type': 'achievement',
        'icon': Icons.emoji_events,
        'color': Color(0xFFF59E0B),
        'timestamp': now.subtract(Duration(days: 1)),
        'points': 100,
      },
      {
        'id': '5',
        'title': 'Bookmarked React Tutorial',
        'description': 'Saved advanced React patterns tutorial for later',
        'type': 'bookmark',
        'icon': Icons.bookmark,
        'color': Color(0xFFEC4899),
        'timestamp': now.subtract(Duration(days: 1, hours: 2)),
        'points': 10,
      },
      {
        'id': '6',
        'title': 'Study streak: Day 5! 🔥',
        'description': 'Maintained your daily study streak',
        'type': 'streak',
        'icon': Icons.local_fire_department,
        'color': Color(0xFFFF6B35),
        'timestamp': now.subtract(Duration(days: 1, hours: 6)),
        'points': 20,
      },

      // 2 days ago
      {
        'id': '7',
        'title': 'Completed daily goal',
        'description': 'Finished today\'s study target of 2 hours',
        'type': 'goal',
        'icon': Icons.flag,
        'color': Color(0xFF10B981),
        'timestamp': now.subtract(Duration(days: 2)),
        'points': 15,
      },
      {
        'id': '8',
        'title': 'Shared resource in Web Dev Group',
        'description': 'Posted a helpful CSS framework comparison',
        'type': 'share',
        'icon': Icons.share,
        'color': Color(0xFF8B5CF6),
        'timestamp': now.subtract(Duration(days: 2, hours: 4)),
        'points': 20,
      },

      // 3 days ago
      {
        'id': '9',
        'title': 'Completed JavaScript Quiz',
        'description': 'Scored 95% on ES6+ features quiz',
        'type': 'quiz',
        'icon': Icons.quiz,
        'color': Color(0xFF3B82F6),
        'timestamp': now.subtract(Duration(days: 3)),
        'points': 75,
        'score': '95%',
      },
      {
        'id': '10',
        'title': 'Started Python Challenge',
        'description': 'Joined the 30-day Python coding challenge',
        'type': 'challenge',
        'icon': Icons.celebration,
        'color': Color(0xFFF59E0B),
        'timestamp': now.subtract(Duration(days: 3, hours: 8)),
        'points': 25,
      },

      // Continue with more activities...
      {
        'id': '11',
        'title': 'Mentor session with Dr. Johnson',
        'description': '1-hour session on machine learning algorithms',
        'type': 'mentor',
        'icon': Icons.person,
        'color': Color(0xFF6366F1),
        'timestamp': now.subtract(Duration(days: 4)),
        'points': 100,
        'duration': '1 hour',
      },
      {
        'id': '12',
        'title': 'Created study plan',
        'description': 'Set up weekly goals for web development',
        'type': 'plan',
        'icon': Icons.calendar_today,
        'color': Color(0xFF10B981),
        'timestamp': now.subtract(Duration(days: 4, hours: 12)),
        'points': 15,
      },

      // More activities...
      {
        'id': '13',
        'title': 'Completed React Project',
        'description': 'Built a todo app with hooks and context',
        'type': 'project',
        'icon': Icons.code,
        'color': Color(0xFF8B5CF6),
        'timestamp': now.subtract(Duration(days: 5)),
        'points': 150,
        'duration': '3 hours',
      },
      {
        'id': '14',
        'title': 'Earned Problem Solver badge',
        'description': 'Solved 50 coding problems',
        'type': 'achievement',
        'icon': Icons.emoji_events,
        'color': Color(0xFFF59E0B),
        'timestamp': now.subtract(Duration(days: 5, hours: 18)),
        'points': 200,
      },
      {
        'id': '15',
        'title': 'Joined Data Science Community',
        'description': 'Connected with 150+ data science enthusiasts',
        'type': 'group',
        'icon': Icons.group,
        'color': Color(0xFF8B5CF6),
        'timestamp': now.subtract(Duration(days: 6)),
        'points': 30,
      },

      // Continue with more varied activities
      {
        'id': '16',
        'title': 'Daily study goal achieved',
        'description': 'Studied for 3 hours today',
        'type': 'goal',
        'icon': Icons.flag,
        'color': Color(0xFF10B981),
        'timestamp': now.subtract(Duration(days: 6, hours: 20)),
        'points': 20,
      },
      {
        'id': '17',
        'title': 'Bookmarked ML Research Paper',
        'description': 'Saved "Attention is All You Need" for later reading',
        'type': 'bookmark',
        'icon': Icons.bookmark,
        'color': Color(0xFFEC4899),
        'timestamp': now.subtract(Duration(days: 7)),
        'points': 10,
      },
      {
        'id': '18',
        'title': 'Study streak: Day 3! 🔥',
        'description': 'Consistent daily studying',
        'type': 'streak',
        'icon': Icons.local_fire_department,
        'color': Color(0xFFFF6B35),
        'timestamp': now.subtract(Duration(days: 7, hours: 22)),
        'points': 15,
      },

      // More activities to reach 50+
      {
        'id': '19',
        'title': 'Completed SQL Fundamentals',
        'description': 'Mastered SELECT, JOIN, and aggregation queries',
        'type': 'course',
        'icon': Icons.school,
        'color': Color(0xFF10B981),
        'timestamp': now.subtract(Duration(days: 8)),
        'points': 100,
        'duration': '2 hours',
      },
      {
        'id': '20',
        'title': 'Helped 3 students with doubts',
        'description': 'Community contribution in study groups',
        'type': 'help',
        'icon': Icons.help,
        'color': Color(0xFF3B82F6),
        'timestamp': now.subtract(Duration(days: 8, hours: 15)),
        'points': 45,
      },

      // Continue pattern for more activities...
      {
        'id': '21',
        'title': 'Earned Code Master badge',
        'description': 'Completed 100 coding exercises',
        'type': 'achievement',
        'icon': Icons.emoji_events,
        'color': Color(0xFFF59E0B),
        'timestamp': now.subtract(Duration(days: 9)),
        'points': 300,
      },
      {
        'id': '22',
        'title': 'Started Flutter Bootcamp',
        'description': 'Began comprehensive Flutter development course',
        'type': 'course',
        'icon': Icons.school,
        'color': Color(0xFF10B981),
        'timestamp': now.subtract(Duration(days: 10)),
        'points': 50,
      },

      // More activities...
      {
        'id': '23',
        'title': 'Study streak milestone: 10 days!',
        'description': 'Reached double-digit streak milestone',
        'type': 'streak',
        'icon': Icons.local_fire_department,
        'color': Color(0xFFFF6B35),
        'timestamp': now.subtract(Duration(days: 10, hours: 10)),
        'points': 50,
      },
      {
        'id': '24',
        'title': 'Shared study notes',
        'description': 'Posted React hooks cheat sheet in study group',
        'type': 'share',
        'icon': Icons.share,
        'color': Color(0xFF8B5CF6),
        'timestamp': now.subtract(Duration(days: 11)),
        'points': 25,
      },

      // Continue with more activities...
      {
        'id': '25',
        'title': 'Completed weekly challenge',
        'description': 'Finished "Build a REST API" challenge',
        'type': 'challenge',
        'icon': Icons.celebration,
        'color': Color(0xFFF59E0B),
        'timestamp': now.subtract(Duration(days: 12)),
        'points': 200,
      },

      // Generate more activities to reach 50+
      ...List.generate(25, (index) => {
        'id': '${26 + index}',
        'title': 'Activity ${26 + index}',
        'description': 'Sample activity description ${26 + index}',
        'type': ['study', 'group', 'help', 'achievement', 'bookmark'][index % 5],
        'icon': [Icons.book, Icons.group, Icons.help, Icons.emoji_events, Icons.bookmark][index % 5],
        'color': [Color(0xFF10B981), Color(0xFF8B5CF6), Color(0xFF3B82F6), Color(0xFFF59E0B), Color(0xFFEC4899)][index % 5],
        'timestamp': now.subtract(Duration(days: 13 + index)),
        'points': 10 + (index * 5),
      }),
    ];
  }

  void _filterActivities() {
    setState(() {
      _filteredActivities = _allActivities.where((activity) {
        final matchesSearch = _searchController.text.isEmpty ||
            activity['title'].toLowerCase().contains(_searchController.text.toLowerCase()) ||
            activity['description'].toLowerCase().contains(_searchController.text.toLowerCase());

        final now = DateTime.now();
        final matchesFilter = _selectedFilter == 'All' ||
            (_selectedFilter == 'Today' && activity['timestamp'].day == now.day) ||
            (_selectedFilter == 'This Week' && activity['timestamp'].isAfter(now.subtract(Duration(days: 7)))) ||
            (_selectedFilter == 'This Month' && activity['timestamp'].month == now.month);

        return matchesSearch && matchesFilter;
      }).toList();
    });
  }

  void _handleExportData() {
    CustomToast.show(
      context,
      '🚧 Export activity data coming soon! Download all your study history',
      ToastType.info,
    );
  }

  void _handleClearHistory() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Clear Activity History'),
        content: Text('This will permanently delete all your activity data. This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              CustomToast.show(
                context,
                '🚧 Clear history coming soon! Remove all activity data',
                ToastType.info,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: Text('Clear All'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Activity History'),
        backgroundColor: Color(0xFF6366F1),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.download),
            onPressed: _handleExportData,
          ),
          IconButton(
            icon: Icon(Icons.delete_outline),
            onPressed: _handleClearHistory,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF6366F1),
              Color(0xFFF8F9FE),
            ],
            stops: [0.2, 0.8],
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
            child: Column(
              children: [
                // Search and Filters
                Container(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      // Search Bar
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Color(0xFF6366F1).withOpacity(0.1),
                            width: 1,
                          ),
                        ),
                        child: TextField(
                          controller: _searchController,
                          onChanged: (_) => _filterActivities(),
                          decoration: InputDecoration(
                            hintText: 'Search activities...',
                            prefixIcon: Icon(Icons.search, color: Color(0xFF6366F1)),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          ),
                        ),
                      ),

                      SizedBox(height: 16),

                      // Filter Tabs
                      Row(
                        children: _filters.map((filter) => Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() => _selectedFilter = filter);
                              _filterActivities();
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 8),
                              margin: EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: _selectedFilter == filter
                                    ? Color(0xFF6366F1)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: Color(0xFF6366F1).withOpacity(0.1),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                filter,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: _selectedFilter == filter
                                      ? Colors.white
                                      : AppColors.textPrimary,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        )).toList(),
                      ),
                    ],
                  ),
                ),

                // Results Header
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_filteredActivities.length} activities found',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        _selectedFilter,
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF6366F1),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16),

                // Activity Timeline
                Expanded(
                  child: _filteredActivities.isEmpty
                      ? _buildEmptyState()
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 24),
                          itemCount: _filteredActivities.length,
                          itemBuilder: (context, index) {
                            final activity = _filteredActivities[index];
                            return _buildActivityCard(activity, index);
                          },
                        ),
                ),

                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActivityCard(Map<String, dynamic> activity, int index) {
    final timeAgo = _getTimeAgo(activity['timestamp']);

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Color(0xFF6366F1).withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timeline Dot
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: activity['color'],
                shape: BoxShape.circle,
              ),
            ),

            SizedBox(width: 16),

            // Activity Icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: activity['color'].withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                activity['icon'],
                color: activity['color'],
                size: 20,
              ),
            ),

            SizedBox(width: 16),

            // Activity Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Points
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          activity['title'],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      if (activity['points'] != null)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Color(0xFF10B981).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '+${activity['points']} pts',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF10B981),
                            ),
                          ),
                        ),
                    ],
                  ),

                  SizedBox(height: 4),

                  // Description
                  Text(
                    activity['description'],
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                  ),

                  SizedBox(height: 8),

                  // Metadata Row
                  Row(
                    children: [
                      // Time
                      Icon(Icons.access_time, size: 14, color: AppColors.textSecondary),
                      SizedBox(width: 4),
                      Text(
                        timeAgo,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      if (activity['duration'] != null) ...[
                        SizedBox(width: 16),
                        Icon(Icons.timer, size: 14, color: AppColors.textSecondary),
                        SizedBox(width: 4),
                        Text(
                          activity['duration'],
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],

                      if (activity['score'] != null) ...[
                        SizedBox(width: 16),
                        Icon(Icons.grade, size: 14, color: AppColors.textSecondary),
                        SizedBox(width: 4),
                        Text(
                          activity['score'],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF10B981),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(delay: (index * 50).ms).slideX(begin: -0.1);
  }

  String _getTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else {
      return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.history, size: 64, color: AppColors.gray400),
          SizedBox(height: 16),
          Text(
            'No activities found',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Try adjusting your filters or search terms',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
