/// LearningModule model for roadmap
class LearningModule {
  final String id;
  final String title;
  final String description;
  final int videoCount;
  final int quizCount;
  final String duration;
  final double progress; // 0.0 to 1.0
  final bool isLocked;
  final bool isCompleted;
  final String? certificateUrl;

  LearningModule({
    required this.id,
    required this.title,
    required this.description,
    required this.videoCount,
    required this.quizCount,
    required this.duration,
    required this.progress,
    this.isLocked = false,
    this.isCompleted = false,
    this.certificateUrl,
  });

  // Get progress percentage
  int get progressPercentage => (progress * 100).round();

  // Get status icon
  String get statusIcon {
    if (isCompleted) return '✓';
    if (isLocked) return '🔒';
    return '○';
  }

  // Get status text
  String get statusText {
    if (isCompleted) return 'Completed';
    if (isLocked) return 'Locked';
    return 'In Progress';
  }
}
