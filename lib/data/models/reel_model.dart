/// Reel model for video content in groups
class Reel {
  final String id;
  final String title;
  final String creator;
  final String? thumbnailUrl;
  final String videoUrl; // Added for video player
  final int duration; // in seconds
  final int views;
  final DateTime createdAt;

  Reel({
    required this.id,
    required this.title,
    required this.creator,
    this.thumbnailUrl,
    required this.videoUrl, // Added required field
    required this.duration,
    required this.views,
    required this.createdAt,
  });

  // Format duration as mm:ss
  String get formattedDuration {
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '${minutes}:${seconds.toString().padLeft(2, '0')}';
  }

  // Get time ago string
  String get timeAgo {
    final diff = DateTime.now().difference(createdAt);
    
    if (diff.inDays > 0) {
      return '${diff.inDays}d ago';
    } else if (diff.inHours > 0) {
      return '${diff.inHours}h ago';
    } else if (diff.inMinutes > 0) {
      return '${diff.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
