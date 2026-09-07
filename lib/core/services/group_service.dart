import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class GroupService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get currentUserId => _auth.currentUser?.uid;

  // Create a new group
  Future<String> createGroup({
    required String name,
    required String description,
    String? photoUrl,
  }) async {
    if (currentUserId == null) {
      throw Exception('User not logged in');
    }

    try {
      final userDoc = await _firestore.collection('users').doc(currentUserId).get();
      final userData = userDoc.data() ?? {};

      final docRef = await _firestore.collection('groups').add({
        'name': name,
        'description': description,
        'photoUrl': photoUrl ?? '',
        'createdBy': currentUserId,
        'createdByName': userData['name'] ?? 'Unknown',
        'members': [currentUserId],
        'memberCount': 1,
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessage': '',
        'lastMessageTime': FieldValue.serverTimestamp(),
      });

      print(' Group created: ${docRef.id}');
      return docRef.id;
    } catch (e) {
      print(' Error creating group: $e');
      rethrow;
    }
  }

  // Get all groups
  Stream<List<Map<String, dynamic>>> streamGroups() {
    return _firestore
        .collection('groups')
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();
    });
  }

  // Get group by ID
  Future<Map<String, dynamic>?> getGroup(String groupId) async {
    try {
      final doc = await _firestore.collection('groups').doc(groupId).get();
      if (doc.exists) {
        final data = doc.data()!;
        data['id'] = doc.id;
        return data;
      }
      return null;
    } catch (e) {
      print(' Error getting group: $e');
      return null;
    }
  }

  // Join a group
  Future<void> joinGroup(String groupId) async {
    if (currentUserId == null) return;

    try {
      await _firestore.collection('groups').doc(groupId).update({
        'members': FieldValue.arrayUnion([currentUserId]),
        'memberCount': FieldValue.increment(1),
      });
      print(' Joined group: $groupId');
    } catch (e) {
      print(' Error joining group: $e');
      rethrow;
    }
  }

  // Leave a group
  Future<void> leaveGroup(String groupId) async {
    if (currentUserId == null) return;

    try {
      await _firestore.collection('groups').doc(groupId).update({
        'members': FieldValue.arrayRemove([currentUserId]),
        'memberCount': FieldValue.increment(-1),
      });
      print(' Left group: $groupId');
    } catch (e) {
      print(' Error leaving group: $e');
      rethrow;
    }
  }

  // Delete a group (only creator can delete)
  Future<void> deleteGroup(String groupId) async {
    if (currentUserId == null) return;

    try {
      final group = await getGroup(groupId);
      if (group != null && group['createdBy'] == currentUserId) {
        await _firestore.collection('groups').doc(groupId).delete();
        print(' Group deleted: $groupId');
      } else {
        throw Exception('Only group creator can delete');
      }
    } catch (e) {
      print(' Error deleting group: $e');
      rethrow;
    }
  }
}
