import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/models/group_model.dart';

// Firestore Groups Stream Provider
final firestoreGroupsProvider = StreamProvider<List<GroupModel>>((ref) {
  return FirebaseFirestore.instance
      .collection('groups')
      .orderBy('lastMessageTime', descending: true)
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) {
      return GroupModel.fromFirestore(doc.data(), doc.id);
    }).toList();
  });
});

// Create Group Function
Future<String> createGroupFirestore({
  required String name,
  required String description,
  required String icon,
  required String category,
  required bool isPrivate,
  required String userId,
}) async {
  final docRef = await FirebaseFirestore.instance.collection('groups').add({
    'name': name,
    'description': description,
    'icon': icon,
    'category': category,
    'isPrivate': isPrivate,
    'createdBy': userId,
    'members': [userId],
    'memberCount': 1,
    'createdAt': FieldValue.serverTimestamp(),
    'lastMessageTime': FieldValue.serverTimestamp(),
    'lastMessage': '',
  });
  return docRef.id;
}
