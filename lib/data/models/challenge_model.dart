import 'package:hive/hive.dart';

part 'challenge_model.g.dart';

@HiveType(typeId: 3)
class ChallengeModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String difficulty; // Easy, Medium, Hard

  @HiveField(4)
  final int participantCount;

  @HiveField(5)
  final int daysLeft;

  @HiveField(6)
  final double progress; // 0.0 to 1.0

  @HiveField(7)
  final bool isJoined;

  @HiveField(8)
  final bool isCompleted;

  @HiveField(9)
  final int pointsReward;

  @HiveField(10)
  final List<String> tasks;

  @HiveField(11)
  final DateTime startDate;

  @HiveField(12)
  final DateTime? completedDate;

  ChallengeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.participantCount,
    required this.daysLeft,
    this.progress = 0.0,
    this.isJoined = false,
    this.isCompleted = false,
    required this.pointsReward,
    required this.tasks,
    required this.startDate,
    this.completedDate,
  });

  String get difficultyColor {
    switch (difficulty) {
      case 'Easy':
        return '#10B981';
      case 'Medium':
        return '#F59E0B';
      case 'Hard':
        return '#EF4444';
      default:
        return '#6B7280';
    }
  }

  String get statusText {
    if (isCompleted) return 'Completed';
    if (isJoined) return 'Continue';
    return 'Join Challenge';
  }

  int get completedTasks => (tasks.length * progress).round();

  int get totalTasks => tasks.length;

  ChallengeModel copyWith({
    String? id,
    String? title,
    String? description,
    String? difficulty,
    int? participantCount,
    int? daysLeft,
    double? progress,
    bool? isJoined,
    bool? isCompleted,
    int? pointsReward,
    List<String>? tasks,
    DateTime? startDate,
    DateTime? completedDate,
  }) {
    return ChallengeModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      difficulty: difficulty ?? this.difficulty,
      participantCount: participantCount ?? this.participantCount,
      daysLeft: daysLeft ?? this.daysLeft,
      progress: progress ?? this.progress,
      isJoined: isJoined ?? this.isJoined,
      isCompleted: isCompleted ?? this.isCompleted,
      pointsReward: pointsReward ?? this.pointsReward,
      tasks: tasks ?? this.tasks,
      startDate: startDate ?? this.startDate,
      completedDate: completedDate ?? this.completedDate,
    );
  }
}
