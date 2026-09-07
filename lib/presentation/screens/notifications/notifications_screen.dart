import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';

/// NotificationsScreen - Display list of notifications
///
/// Features:
/// - List of notification cards
/// - Clear all button
/// - Mark as read functionality
/// - Empty state
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, dynamic>> _notifications = [
    {
      'id': '1',
      'type': 'message',
      'title': 'New Message',
      'subtitle': 'Sarah sent a message in Mathematics Group',
      'timestamp': '2 mins ago',
      'isRead': false,
      'icon': Icons.message,
      'color': Colors.blue,
    },
    {
      'id': '2',
      'type': 'group',
      'title': 'Group Invite',
      'subtitle': 'Ravi invited you to Physics Study Group',
      'timestamp': '5 mins ago',
      'isRead': false,
      'icon': Icons.group_add,
      'color': Colors.green,
    },
    {
      'id': '3',
      'type': 'challenge',
      'title': 'Quiz Challenge',
      'subtitle': 'Priya challenged you to 1v1 Math Quiz',
      'timestamp': '10 mins ago',
      'isRead': false,
      'icon': Icons.emoji_events,
      'color': Colors.orange,
    },
    {
      'id': '4',
      'type': 'achievement',
      'title': 'Achievement Unlocked!',
      'subtitle': '5 Day Streak! 🏆',
      'timestamp': 'Today',
      'isRead': true,
      'icon': Icons.star,
      'color': Colors.purple,
    },
    {
      'id': '5',
      'type': 'file',
      'title': 'File Shared',
      'subtitle': 'New PDF uploaded in Chemistry Masters',
      'timestamp': '1 hour ago',
      'isRead': true,
      'icon': Icons.attach_file,
      'color': Colors.teal,
    },
  ];

  int get _unreadCount => _notifications.where((n) => !n['isRead']).length;

  void _markAsRead(String id) {
    setState(() {
      final index = _notifications.indexWhere((n) => n['id'] == id);
      if (index != -1) {
        _notifications[index]['isRead'] = true;
      }
    });
  }

  void _clearAll() {
    setState(() {
      for (var notification in _notifications) {
        notification['isRead'] = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All notifications cleared')),
    );
  }

  void _handleNotificationTap(Map<String, dynamic> notification) {
    _markAsRead(notification['id']);

    // Navigate based on notification type
    switch (notification['type']) {
      case 'message':
        // Navigate to group chat
        context.push('/group-chat/1');
        break;
      case 'group':
        // Navigate to groups screen
        context.push('/groups');
        break;
      case 'challenge':
        // Navigate to practice screen
        context.push('/practice');
        break;
      case 'achievement':
        // Navigate to profile
        context.push('/profile');
        break;
      case 'file':
        // Navigate to group chat
        context.push('/group-chat/3');
        break;
    }
  }

  @override
  void initState() {
    super.initState();
    print("📱 NotificationsScreen initState called");
  }

  @override
  Widget build(BuildContext context) {
    int unreadCount = _notifications.where((n) => !n['isRead']).length;
    print("📊 Notifications loaded: $unreadCount unread out of ${_notifications.length} total");
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textPrimary,
        elevation: 1,
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _clearAll,
              child: Text(
                'Clear All',
                style: TextStyle(color: AppColors.primaryBlue),
              ),
            ),
        ],
      ),
      body: _notifications.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                return _buildNotificationCard(notification);
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none,
            size: 80,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            'No new notifications',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'You\'re all caught up! 🔔',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notification) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: (notification['color'] as Color).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            notification['icon'] as IconData,
            color: notification['color'] as Color,
          ),
        ),
        title: Text(
          notification['title'],
          style: TextStyle(
            fontWeight: notification['isRead'] ? FontWeight.normal : FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notification['subtitle'],
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              notification['timestamp'],
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 10,
              ),
            ),
          ],
        ),
        trailing: notification['isRead']
            ? null
            : Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.primaryBlue,
                  shape: BoxShape.circle,
                ),
              ),
        onTap: () => _handleNotificationTap(notification),
      ),
    );
  }
}
