import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? get currentUserId => _auth.currentUser?.uid;

  Future<void> createUserProfile({
    required String userId,
    required String email,
    String? name,
    String? photoUrl,
  }) async {
    try {
      await _firestore.collection('users').doc(userId).set({
        'uid': userId,
        'email': email,
        'name': name ?? email.split('@')[0],
        'photoUrl': photoUrl ?? '',
        'studyHours': 0.0,
        'streak': 0,
        'rank': 0,
        'totalPoints': 0,
        'battlesWon': 0,
        'achievements': [],
        'createdAt': FieldValue.serverTimestamp(),
        'lastActive': FieldValue.serverTimestamp(),
      });
      print(' User profile created: $userId');
    } catch (e) {
      print(' Error creating user profile: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      if (doc.exists) {
        return doc.data();
      }
      return null;
    } catch (e) {
      print('? Error getting user profile: $e');
      return null;
    }
  }

  Future<void> updateUserProfile({
    required String userId,
    String? name,
    String? photoUrl,
    String? bio,
  }) async {
    try {
      Map<String, dynamic> updates = {};
      if (name != null) updates['name'] = name;
      if (photoUrl != null) updates['photoUrl'] = photoUrl;
      if (bio != null) updates['bio'] = bio;
      updates['lastActive'] = FieldValue.serverTimestamp();

      await _firestore.collection('users').doc(userId).update(updates);
      print('? User profile updated');
    } catch (e) {
      print('? Error updating user profile: $e');
      rethrow;
    }
  }

  Future<void> addStudyHours(String userId, double hours) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'studyHours': FieldValue.increment(hours),
        'lastActive': FieldValue.serverTimestamp(),
      });
      print(' Added $hours study hours');
    } catch (e) {
      print(' Error adding study hours: $e');
    }
  }

  Future<void> updateStreak(String userId, int streak) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'streak': streak,
        'lastActive': FieldValue.serverTimestamp(),
      });
      print(' Streak updated to $streak');
    } catch (e) {
      print(' Error updating streak: $e');
    }
  }

  Future<void> addAchievement(String userId, String achievementId) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'achievements': FieldValue.arrayUnion([achievementId]),
      });
      print(' Achievement added: $achievementId');
    } catch (e) {
      print(' Error adding achievement: $e');
    }
  }

  Future<void> updateLeaderboardStats({
    required String userId,
    int? points,
    int? battlesWon,
  }) async {
    try {
      Map<String, dynamic> updates = {};
      if (points != null) {
        updates['totalPoints'] = FieldValue.increment(points);
      }
      if (battlesWon != null) {
        updates['battlesWon'] = FieldValue.increment(battlesWon);
      }
      updates['lastActive'] = FieldValue.serverTimestamp();

      await _firestore.collection('users').doc(userId).update(updates);
      print(' Leaderboard stats updated');
    } catch (e) {
      print(' Error updating leaderboard stats: $e');
    }
  }

  Stream<Map<String, dynamic>?> streamUserProfile(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((doc) => doc.exists ? doc.data() : null);
  }

  Future<bool> userProfileExists(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      return doc.exists;
    } catch (e) {
      print(' Error checking user profile: $e');
      return false;
    }
  }
}
