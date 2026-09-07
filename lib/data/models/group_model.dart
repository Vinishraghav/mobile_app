import 'package:cloud_firestore/cloud_firestore.dart';

/// GroupModel - Represents a study group in Firestore
///
/// This model is used for Firestore storage and real-time synchronization
/// No more Hive annotations - using pure Dart model for Firestore
class GroupModel {
  final String id;
  final String name;
  final String icon;
  final String category;
  final String description;
  final bool isPrivate;
  final List<String> memberIds;
  final String creatorId;
  final DateTime createdAt;
  final DateTime lastActivity;

  const GroupModel({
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
  });

  /// Create GroupModel from Firestore document
  factory GroupModel.fromFirestore(Map<String, dynamic> data, String documentId) {
    return GroupModel(
      id: documentId,
      name: data['name'] ?? '',
      icon: data['icon'] ?? '📚',
      category: data['category'] ?? '',
      description: data['description'] ?? '',
      isPrivate: data['isPrivate'] ?? false,
      memberIds: List<String>.from(data['members'] ?? []),
      creatorId: data['createdBy'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      lastActivity: (data['lastMessageTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  /// Convert GroupModel to Firestore map
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'icon': icon,
      'category': category,
      'description': description,
      'isPrivate': isPrivate,
      'members': memberIds,
      'createdBy': creatorId,
      'memberCount': memberIds.length,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastMessageTime': Timestamp.fromDate(lastActivity),
    };
  }

  /// Create a copy with updated fields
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
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GroupModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'GroupModel{id: $id, name: $name, memberCount: ${memberIds.length}}';
  }
}
