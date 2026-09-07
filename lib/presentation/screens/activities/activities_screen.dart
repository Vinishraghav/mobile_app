import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

// Import LiveActivity class - we'll need to make this shared or copy it
class LiveActivity {
  final String title;
  final String subtitle;
  final String timeAgo;
  final IconData icon;
  final Color color;
  final String type; // 'message', 'battle', 'achievement', 'group_join', 'streak', 'update', 'reminder'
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

class ActivitiesScreen extends StatefulWidget {
  @override
  _ActivitiesScreenState createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  String selectedFilter = 'All'; // Filter tabs
  List<LiveActivity> filteredActivities = []; // Will populate in initState
  TextEditingController searchController = TextEditingController();

  // Activity data (copied from home screen)
  late List<LiveActivity> _allActivities;

  @override
  void initState() {
    super.initState();
    _setupActivitiesData();
    filteredActivities = _allActivities;
    searchController.addListener(_filterActivities);
  }

  void _setupActivitiesData() {
    _allActivities = [
      // Teaser for home (message - matches screenshot)
      const LiveActivity(
        title: "Ravi sent a message",
        subtitle: "Mathematics Group",
        timeAgo: "2m ago",
        icon: Icons.message,
        color: Color(0xFF3B82F6),
        type: 'message',
      ),

      // Additional for full list
      const LiveActivity(
        title: "Battle Challenge from Sarah",
        subtitle: "10 Math questions - Ready?",
        timeAgo: "5m ago",
        icon: Icons.videogame_asset,
        color: Color(0xFFEF4444),
        type: 'battle',
        hasAction: true,
      ),

      const LiveActivity(
        title: "New Achievement Unlocked!",
        subtitle: "5-day streak completed",
        timeAgo: "1h ago",
        icon: Icons.celebration,
        color: Color(0xFFFBBF24),
        type: 'achievement',
      ),

      const LiveActivity(
        title: "Priya joined your group",
        subtitle: "Physics Study Group",
        timeAgo: "2h ago",
        icon: Icons.person_add,
        color: Color(0xFF10B981),
        type: 'group_join',
      ),

      const LiveActivity(
        title: "Your streak is on fire! 🔥",
        subtitle: "Continue 7-day learning",
        timeAgo: "3h ago",
        icon: Icons.local_fire_department,
        color: Color(0xFFEF6B4A),
        type: 'streak',
      ),

      const LiveActivity(
        title: "Group resources updated",
        subtitle: "New notes in Biology",
        timeAgo: "4h ago",
        icon: Icons.update,
        color: Color(0xFF8B5CF6),
        type: 'update',
      ),

      const LiveActivity(
        title: "Quiz reminder",
        subtitle: "Math test starts in 30m",
        timeAgo: "5h ago",
        icon: Icons.schedule,
        color: Color(0xFF06B6D4),
        type: 'reminder',
      ),

      const LiveActivity(
        title: "Friend requested battle",
        subtitle: "Quick 1v1 challenge",
        timeAgo: "6h ago",
        icon: Icons.sports_esports,
        color: Color(0xFF84CC16),
        type: 'battle',
        hasAction: true,
      ),

      const LiveActivity(
        title: "Daily goal achieved",
        subtitle: "You studied 2.5 hours today",
        timeAgo: "8h ago",
        icon: Icons.check_circle,
        color: Color(0xFF6366F1),
        type: 'achievement',
      ),
    ];
  }

  void _filterActivities() {
    String query = searchController.text.toLowerCase();
    setState(() {
      filteredActivities = _allActivities.where((activity) {
        if (selectedFilter != 'All' && activity.type != selectedFilter.toLowerCase()) return false;
        return activity.title.toLowerCase().contains(query) ||
            activity.subtitle.toLowerCase().contains(query);
      }).toList();
    });
  }

  void _handleActivityTap(LiveActivity activity) {
    print("👆 Tapped Live Activity: ${activity.type} - ${activity.title}"); // Debug log

    switch (activity.type) {
      case 'message':
        // Navigate to group chat
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Opening ${activity.subtitle} chat..."),
            backgroundColor: activity.color,
          ),
        );
        context.push('/group-chat/1', extra: {
          'groupName': activity.subtitle,
          'activityTitle': activity.title,
        });
        break;

      case 'battle':
        // Show join battle dialog
        _showBattleJoinDialog(activity);
        break;

      case 'achievement':
        // Show achievement details snackbar with action
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(activity.title),
            backgroundColor: activity.color,
            duration: const Duration(seconds: 4),
            action: SnackBarAction(
              label: 'View More',
              textColor: Colors.white,
              onPressed: () => context.push('/profile'),
            ),
          ),
        );
        break;

      case 'group_join':
        // Navigate to groups screen
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Joining ${activity.subtitle}..."),
            backgroundColor: activity.color,
          ),
        );
        context.push('/groups');
        break;

      case 'streak':
        // Navigate to profile to view streaks
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Viewing your streak progress..."),
            backgroundColor: activity.color,
          ),
        );
        context.push('/profile');
        break;

      case 'update':
        // Show quick details dialog
        _showQuickDetailsDialog(activity);
        break;

      case 'reminder':
        // Show quiz reminder snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Quiz starting soon: ${activity.title}"),
            backgroundColor: activity.color,
            duration: const Duration(seconds: 4),
            action: SnackBarAction(
              label: 'Start Now',
              textColor: Colors.white,
              onPressed: () => context.push('/practice-hub'),
            ),
          ),
        );
        break;

      default:
        // Fallback snackbar
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Activity updated: ${activity.title}"),
            backgroundColor: const Color(0xFF7C3AED),
          ),
        );
    }
  }

  void _showBattleJoinDialog(LiveActivity activity) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          activity.title,
          style: TextStyle(color: activity.color, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(activity.icon, color: activity.color, size: 48),
            const SizedBox(height: 12),
            Text(activity.subtitle),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text("Maybe Later"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: activity.color,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Joining ${activity.title}..."),
                          backgroundColor: activity.color,
                        ),
                      );
                      context.push('/battle-lobby');
                    },
                    child: const Text("Join Battle", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showQuickDetailsDialog(LiveActivity activity) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          activity.title,
          style: TextStyle(color: activity.color),
        ),
        content: Text(activity.subtitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Got it"),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.push('/groups');
            },
            style: TextButton.styleFrom(foregroundColor: activity.color),
            child: const Text("View Group"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: const Text("All Activities", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF7C3AED),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              setState(() {
                searchController.clear();
                selectedFilter = 'All';
                filteredActivities = _allActivities;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search activities...",
                prefixIcon: const Icon(Icons.search, color: Color(0xFF6B7280)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),

          // Filter Tabs
          SizedBox(
            height: 40,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              children: [
                _buildFilterChip('All'),
                _buildFilterChip('Messages'),
                _buildFilterChip('Battles'),
                _buildFilterChip('Achievements'),
                _buildFilterChip('Groups'),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Activities List
          Expanded(
            child: filteredActivities.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.inbox_outlined, size: 64, color: Color(0xFF9CA3AF)),
                        const SizedBox(height: 16),
                        const Text("No activities found", style: TextStyle(fontSize: 18, color: Color(0xFF6B7280))),
                        if (searchController.text.isNotEmpty)
                          TextButton(
                            onPressed: () => searchController.clear(),
                            child: const Text("Clear search"),
                          ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredActivities.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final activity = filteredActivities[index];
                      return InkWell(
                        onTap: () => _handleActivityTap(activity),
                        borderRadius: BorderRadius.circular(16),
                        child: _buildActivityCard(activity),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    bool isSelected = selectedFilter == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            selectedFilter = label;
          });
          _filterActivities();
        },
        selectedColor: const Color(0xFF7C3AED).withOpacity(0.1),
        backgroundColor: Colors.white,
        side: isSelected ? const BorderSide(color: Color(0xFF7C3AED)) : BorderSide.none,
      ),
    );
  }

  // Activity Card Builder (same as home screen)
  Widget _buildActivityCard(LiveActivity activity) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: activity.color.withOpacity(0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon container
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: activity.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(activity.icon, color: activity.color, size: 28),
          ),
          const SizedBox(width: 12),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  activity.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  "${activity.subtitle} • ${activity.timeAgo}",
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),

          // Action button if needed
          if (activity.hasAction)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: activity.color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                "JOIN",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    ).animate().fadeIn().slideY(begin: 0.1);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
