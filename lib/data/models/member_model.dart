/// Member model for group participants
class Member {
  final String id;
  final String name;
  final String? avatarUrl;
  final String role; // admin, moderator, member
  final bool isOnline;
  final DateTime joinedAt;

  Member({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.role,
    required this.isOnline,
    required this.joinedAt,
  });

  // Get initials for avatar
  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, 1).toUpperCase();
  }

  // Get role display name
  String get roleDisplayName {
    switch (role.toLowerCase()) {
      case 'admin':
        return 'Admin';
      case 'moderator':
        return 'Moderator';
      default:
        return 'Member';
    }
  }

  // Get joined time string
  String get joinedTimeAgo {
    final diff = DateTime.now().difference(joinedAt);
    
    if (diff.inDays > 0) {
      return 'Joined ${diff.inDays} ${diff.inDays == 1 ? 'day' : 'days'} ago';
    } else if (diff.inHours > 0) {
      return 'Joined ${diff.inHours} ${diff.inHours == 1 ? 'hour' : 'hours'} ago';
    } else {
      return 'Joined recently';
    }
  }
}
