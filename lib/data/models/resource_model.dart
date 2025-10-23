/// Resource model for shared files in groups
class Resource {
  final String id;
  final String name;
  final String type;
  final String size;
  final String uploadedBy;
  final DateTime uploadedAt;
  final String url;

  Resource({
    required this.id,
    required this.name,
    required this.type,
    required this.size,
    required this.uploadedBy,
    required this.uploadedAt,
    required this.url,
  });

  // Get time ago string
  String get timeAgo {
    final diff = DateTime.now().difference(uploadedAt);
    
    if (diff.inDays > 0) {
      return '${diff.inDays} ${diff.inDays == 1 ? 'day' : 'days'} ago';
    } else if (diff.inHours > 0) {
      return '${diff.inHours} ${diff.inHours == 1 ? 'hour' : 'hours'} ago';
    } else if (diff.inMinutes > 0) {
      return '${diff.inMinutes} ${diff.inMinutes == 1 ? 'minute' : 'minutes'} ago';
    } else {
      return 'Just now';
    }
  }
}
