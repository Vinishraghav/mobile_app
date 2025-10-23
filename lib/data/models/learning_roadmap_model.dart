import 'package:hive/hive.dart';

part 'learning_roadmap_model.g.dart';

@HiveType(typeId: 21)
class LearningRoadmapModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String category;

  @HiveField(4)
  final RoadmapDifficulty difficulty;

  @HiveField(5)
  final List<RoadmapModule> modules;

  @HiveField(6)
  final double progress;

  @HiveField(7)
  final DateTime createdAt;

  @HiveField(8)
  final String creatorId;

  @HiveField(9)
  final int estimatedHours;

  @HiveField(10)
  final List<String> prerequisites;

  @HiveField(11)
  final Map<String, dynamic> metadata;

  const LearningRoadmapModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.difficulty,
    required this.modules,
    required this.progress,
    required this.createdAt,
    required this.creatorId,
    required this.estimatedHours,
    this.prerequisites = const [],
    this.metadata = const {},
  });

  factory LearningRoadmapModel.create({
    required String id,
    required String title,
    required String description,
    required String category,
    required RoadmapDifficulty difficulty,
    required List<RoadmapModule> modules,
    required double progress,
    required DateTime createdAt,
    required String creatorId,
    required int estimatedHours,
    List<String>? prerequisites,
    Map<String, dynamic>? metadata,
  }) {
    return LearningRoadmapModel(
      id: id,
      title: title,
      description: description,
      category: category,
      difficulty: difficulty,
      modules: modules,
      progress: progress,
      createdAt: createdAt,
      creatorId: creatorId,
      estimatedHours: estimatedHours,
      prerequisites: prerequisites ?? const [],
      metadata: metadata ?? const {},
    );
  }

  LearningRoadmapModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    RoadmapDifficulty? difficulty,
    List<RoadmapModule>? modules,
    double? progress,
    DateTime? createdAt,
    String? creatorId,
    int? estimatedHours,
    List<String>? prerequisites,
    Map<String, dynamic>? metadata,
  }) {
    return LearningRoadmapModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      difficulty: difficulty ?? this.difficulty,
      modules: modules ?? this.modules,
      progress: progress ?? this.progress,
      createdAt: createdAt ?? this.createdAt,
      creatorId: creatorId ?? this.creatorId,
      estimatedHours: estimatedHours ?? this.estimatedHours,
      prerequisites: prerequisites ?? this.prerequisites,
      metadata: metadata ?? this.metadata,
    );
  }
}

@HiveType(typeId: 22)
class RoadmapModule extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final List<RoadmapLesson> lessons;

  @HiveField(4)
  final int order;

  @HiveField(5)
  final bool isCompleted;

  @HiveField(6)
  final double progress;

  @HiveField(7)
  final Map<String, dynamic> resources;

  const RoadmapModule({
    required this.id,
    required this.title,
    required this.description,
    required this.lessons,
    required this.order,
    this.isCompleted = false,
    this.progress = 0.0,
    this.resources = const {},
  });

  // Simplified constructor without JSON serialization
  factory RoadmapModule.create({
    required String id,
    required String title,
    required String description,
    required List<RoadmapLesson> lessons,
    required int order,
    bool? isCompleted,
    double? progress,
    Map<String, dynamic>? resources,
  }) {
    return RoadmapModule(
      id: id,
      title: title,
      description: description,
      lessons: lessons,
      order: order,
      isCompleted: isCompleted ?? false,
      progress: progress ?? 0.0,
      resources: resources ?? const {},
    );
  }

  RoadmapModule copyWith({
    String? id,
    String? title,
    String? description,
    List<RoadmapLesson>? lessons,
    int? order,
    bool? isCompleted,
    double? progress,
    Map<String, dynamic>? resources,
  }) {
    return RoadmapModule(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      lessons: lessons ?? this.lessons,
      order: order ?? this.order,
      isCompleted: isCompleted ?? this.isCompleted,
      progress: progress ?? this.progress,
      resources: resources ?? this.resources,
    );
  }
}

@HiveType(typeId: 23)
class RoadmapLesson extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final LessonType type;

  @HiveField(4)
  final String content;

  @HiveField(5)
  final String? videoUrl;

  @HiveField(6)
  final List<String> resources;

  @HiveField(7)
  final int durationMinutes;

  @HiveField(8)
  final int order;

  @HiveField(9)
  final bool isCompleted;

  @HiveField(10)
  final DateTime? completedAt;

  const RoadmapLesson({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.content,
    this.videoUrl,
    this.resources = const [],
    required this.durationMinutes,
    required this.order,
    this.isCompleted = false,
    this.completedAt,
  });

  // Simplified constructor without JSON serialization
  factory RoadmapLesson.create({
    required String id,
    required String title,
    required String description,
    required LessonType type,
    required String content,
    String? videoUrl,
    List<String>? resources,
    required int durationMinutes,
    required int order,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return RoadmapLesson(
      id: id,
      title: title,
      description: description,
      type: type,
      content: content,
      videoUrl: videoUrl,
      resources: resources ?? const [],
      durationMinutes: durationMinutes,
      order: order,
      isCompleted: isCompleted ?? false,
      completedAt: completedAt,
    );
  }

  RoadmapLesson copyWith({
    String? id,
    String? title,
    String? description,
    LessonType? type,
    String? content,
    String? videoUrl,
    List<String>? resources,
    int? durationMinutes,
    int? order,
    bool? isCompleted,
    DateTime? completedAt,
  }) {
    return RoadmapLesson(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      content: content ?? this.content,
      videoUrl: videoUrl ?? this.videoUrl,
      resources: resources ?? this.resources,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      order: order ?? this.order,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

@HiveType(typeId: 24)
enum RoadmapDifficulty {
  @HiveField(0)
  beginner,

  @HiveField(1)
  intermediate,

  @HiveField(2)
  advanced,
}

@HiveType(typeId: 25)
enum LessonType {
  @HiveField(0)
  text,

  @HiveField(1)
  video,

  @HiveField(2)
  interactive,

  @HiveField(3)
  quiz,
}
