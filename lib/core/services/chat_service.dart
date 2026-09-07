import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get currentUserId => _auth.currentUser?.uid;

  // Send message to a group
  Future<void> sendMessage({
    required String groupId,
    required String text,
    String type = 'text',
  }) async {
    if (currentUserId == null) {
      throw Exception('User not logged in');
    }

    try {
      final user = _auth.currentUser;
      
      // Get user profile for name and photo
      final userDoc = await _firestore.collection('users').doc(currentUserId).get();
      final userData = userDoc.data() ?? {};

      await _firestore
          .collection('groups')
          .doc(groupId)
          .collection('messages')
          .add({
        'text': text,
        'senderId': currentUserId,
        'senderName': userData['name'] ?? 'Unknown User',
        'senderPhotoUrl': userData['photoUrl'] ?? '',
        'timestamp': FieldValue.serverTimestamp(),
        'type': type,
        'isEdited': false,
        'reactions': {},
      });

      // Update group's last message
      await _firestore.collection('groups').doc(groupId).update({
        'lastMessage': text,
        'lastMessageTime': FieldValue.serverTimestamp(),
        'lastMessageSender': userData['name'] ?? 'Unknown User',
      });

      print(' Message sent to group: $groupId');
    } catch (e) {
      print(' Error sending message: $e');
      rethrow;
    }
  }

  // Stream messages for a group (real-time)
  Stream<List<Map<String, dynamic>>> streamMessages(String groupId) {
    return _firestore
        .collection('groups')
        .doc(groupId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .limit(100)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();
    });
  }

  // Get messages (one-time fetch)
  Future<List<Map<String, dynamic>>> getMessages(String groupId, {int limit = 50}) async {
    try {
      final snapshot = await _firestore
          .collection('groups')
          .doc(groupId)
          .collection('messages')
          .orderBy('timestamp', descending: true)
          .limit(limit)
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();
    } catch (e) {
      print(' Error getting messages: $e');
      return [];
    }
  }

  // Delete message
  Future<void> deleteMessage(String groupId, String messageId) async {
    try {
      await _firestore
          .collection('groups')
          .doc(groupId)
          .collection('messages')
          .doc(messageId)
          .delete();
      print(' Message deleted');
    } catch (e) {
      print(' Error deleting message: $e');
      rethrow;
    }
  }

  // Edit message
  Future<void> editMessage(String groupId, String messageId, String newText) async {
    try {
      await _firestore
          .collection('groups')
          .doc(groupId)
          .collection('messages')
          .doc(messageId)
          .update({
        'text': newText,
        'isEdited': true,
        'editedAt': FieldValue.serverTimestamp(),
      });
      print(' Message edited');
    } catch (e) {
      print(' Error editing message: $e');
      rethrow;
    }
  }

  // Add reaction to message
  Future<void> addReaction(String groupId, String messageId, String emoji) async {
    if (currentUserId == null) return;

    try {
      await _firestore
          .collection('groups')
          .doc(groupId)
          .collection('messages')
          .doc(messageId)
          .update({
        'reactions.$currentUserId': emoji,
      });
    } catch (e) {
      print(' Error adding reaction: $e');
    }
  }

  // Mark messages as read
  Future<void> markAsRead(String groupId) async {
    if (currentUserId == null) return;

    try {
      await _firestore
          .collection('groups')
          .doc(groupId)
          .update({
        'readBy.$currentUserId': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print(' Error marking as read: $e');
    }
  }
}
