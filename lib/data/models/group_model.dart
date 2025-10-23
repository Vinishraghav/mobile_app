import 'package:hive/hive.dart';

part 'group_model.g.dart';

@HiveType(typeId: 1)
class GroupModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String icon;

  @HiveField(3)
  final String category;

  @HiveField(4)
  final String description;

  @HiveField(5)
  final bool isPrivate;

  @HiveField(6)
  final List<String> memberIds;

  @HiveField(7)
  final String creatorId;

  @HiveField(8)
  final DateTime createdAt;

  @HiveField(9)
  final DateTime lastActivity;

  @HiveField(10)
  final List<String> invitedEmails;

  @HiveField(11)
  final String? privacyNote;

  @HiveField(12)
  bool isJoined;

  GroupModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.category,
    required this.description,
    required this.isPrivate,
    required this.memberIds,
    required this.creatorId,
    required this.createdAt,
    required this.lastActivity,
    this.invitedEmails = const [],
    this.privacyNote,
    this.isJoined = false,
  });

  int get memberCount => memberIds.length;

  String get timeAgo {
    final diff = DateTime.now().difference(lastActivity);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${diff.inDays ~/ 7}w ago';
  }

  String get statusBadge {
    if (createdAt.isAfter(DateTime.now().subtract(const Duration(days: 7)))) {
      return 'new';
    }
    if (memberIds.length > 50) {
      return 'active';
    }
    return '';
  }

  // Copy with method for immutability
  GroupModel copyWith({
    String? id,
    String? name,
    String? icon,
    String? category,
    String? description,
    bool? isPrivate,
    List<String>? memberIds,
    String? creatorId,
    DateTime? createdAt,
    DateTime? lastActivity,
    List<String>? invitedEmails,
    String? privacyNote,
    bool? isJoined,
  }) {
    return GroupModel(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      category: category ?? this.category,
      description: description ?? this.description,
      isPrivate: isPrivate ?? this.isPrivate,
      memberIds: memberIds ?? this.memberIds,
      creatorId: creatorId ?? this.creatorId,
      createdAt: createdAt ?? this.createdAt,
      lastActivity: lastActivity ?? this.lastActivity,
      invitedEmails: invitedEmails ?? this.invitedEmails,
      privacyNote: privacyNote ?? this.privacyNote,
      isJoined: isJoined ?? this.isJoined,
    );
  }
}
