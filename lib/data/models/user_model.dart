import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
class UserModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String email;

  @HiveField(2)
  final String name;

  @HiveField(3)
  final String? avatarUrl;

  @HiveField(4)
  final UserRole role;

  @HiveField(5)
  final DateTime createdAt;

  @HiveField(6)
  final DateTime updatedAt;

  @HiveField(7)
  final int studyStreak;

  @HiveField(8)
  final List<String> completedChallenges;

  @HiveField(9)
  final List<String> joinedGroups;

  @HiveField(10)
  final Map<String, dynamic> preferences;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.avatarUrl,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
    this.studyStreak = 0,
    this.completedChallenges = const [],
    this.joinedGroups = const [],
    this.preferences = const {},
  });

  // Simplified constructor without JSON serialization
  factory UserModel.create({
    required String id,
    required String email,
    required String name,
    String? avatarUrl,
    required UserRole role,
    required DateTime createdAt,
    required DateTime updatedAt,
    int? studyStreak,
    List<String>? completedChallenges,
    List<String>? joinedGroups,
    Map<String, dynamic>? preferences,
  }) {
    return UserModel(
      id: id,
      email: email,
      name: name,
      avatarUrl: avatarUrl,
      role: role,
      createdAt: createdAt,
      updatedAt: updatedAt,
      studyStreak: studyStreak ?? 0,
      completedChallenges: completedChallenges ?? const [],
      joinedGroups: joinedGroups ?? const [],
      preferences: preferences ?? const {},
    );
  }

  UserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? avatarUrl,
    UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? studyStreak,
    List<String>? completedChallenges,
    List<String>? joinedGroups,
    Map<String, dynamic>? preferences,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      studyStreak: studyStreak ?? this.studyStreak,
      completedChallenges: completedChallenges ?? this.completedChallenges,
      joinedGroups: joinedGroups ?? this.joinedGroups,
      preferences: preferences ?? this.preferences,
    );
  }
}

@HiveType(typeId: 1)
enum UserRole {
  @HiveField(0)
  student,

  @HiveField(1)
  teacher,

  @HiveField(2)
  professional,
}
