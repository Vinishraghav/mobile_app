import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// User Stats Stream
final userStatsProvider = StreamProvider<Map<String, dynamic>>((ref) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) {
    return Stream.value({
      'streak': 0,
      'totalStudyHours': 0.0,
      'rank': 0,
      'points': 0,
    });
  }

  return FirebaseFirestore.instance
      .collection('users')
      .doc(userId)
      .snapshots()
      .map((doc) {
    if (!doc.exists) {
      return {
        'streak': 0,
        'totalStudyHours': 0.0,
        'rank': 0,
        'points': 0,
      };
    }
    final data = doc.data()!;
    return {
      'streak': data['streak'] ?? 0,
      'totalStudyHours': data['totalStudyHours'] ?? 0.0,
      'rank': data['rank'] ?? 0,
      'points': data['totalPoints'] ?? 0,
      'lastStudyDate': data['lastStudyDate'],
    };
  });
});

// Today's Study Session Stream
final todayStudyProvider = StreamProvider<double>((ref) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) return Stream.value(0.0);

  final today = DateTime.now();
  final startOfDay = DateTime(today.year, today.month, today.day);
  final endOfDay = startOfDay.add(const Duration(days: 1));

  return FirebaseFirestore.instance
      .collection('users')
      .doc(userId)
      .collection('studySessions')
      .where('startTime', isGreaterThanOrEqualTo: Timestamp.fromDate(startOfDay))
      .where('startTime', isLessThan: Timestamp.fromDate(endOfDay))
      .snapshots()
      .map((snapshot) {
    double totalHours = 0.0;
    for (var doc in snapshot.docs) {
      final data = doc.data();
      totalHours += (data['duration'] ?? 0.0) / 60.0; // Convert minutes to hours
    }
    return totalHours;
  });
});

// Live Activities Stream (Recent Group Messages)
final liveActivitiesProvider = StreamProvider<List<Map<String, dynamic>>>((ref) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) return Stream.value([]);

  // Get user's groups first
  return FirebaseFirestore.instance
      .collection('groups')
      .where('members', arrayContains: userId)
      .snapshots()
      .asyncMap((groupsSnapshot) async {
    List<Map<String, dynamic>> activities = [];

    for (var groupDoc in groupsSnapshot.docs) {
      final groupData = groupDoc.data();
      final groupId = groupDoc.id;

      // Get latest message from each group
      final messagesSnapshot = await FirebaseFirestore.instance
          .collection('groups')
          .doc(groupId)
          .collection('messages')
          .orderBy('timestamp', descending: true)
          .limit(1)
          .get();

      if (messagesSnapshot.docs.isNotEmpty) {
        final messageData = messagesSnapshot.docs.first.data();
        activities.add({
          'groupId': groupId,
          'groupName': groupData['name'] ?? 'Unknown',
          'groupIcon': groupData['icon'] ?? '📚',
          'senderName': messageData['senderName'] ?? 'Someone',
          'message': messageData['text'] ?? '',
          'timestamp': messageData['timestamp'],
          'type': 'message',
        });
      }
    }

    // Sort by timestamp
    activities.sort((a, b) {
      final aTime = (a['timestamp'] as Timestamp?)?.toDate() ?? DateTime(2000);
      final bTime = (b['timestamp'] as Timestamp?)?.toDate() ?? DateTime(2000);
      return bTime.compareTo(aTime);
    });

    return activities.take(10).toList();
  });
});

// Active Groups Count Stream
final activeGroupsCountProvider = StreamProvider<int>((ref) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) return Stream.value(0);

  return FirebaseFirestore.instance
      .collection('groups')
      .where('members', arrayContains: userId)
      .snapshots()
      .map((snapshot) => snapshot.docs.length);
});

// Weekly Leaderboard Rank Stream
final weeklyRankProvider = StreamProvider<Map<String, dynamic>>((ref) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) {
    return Stream.value({'rank': 0, 'change': 0});
  }

  return FirebaseFirestore.instance
      .collection('leaderboard')
      .doc('weekly')
      .collection('users')
      .orderBy('points', descending: true)
      .snapshots()
      .map((snapshot) {
    int rank = 0;
    for (int i = 0; i < snapshot.docs.length; i++) {
      if (snapshot.docs[i].id == userId) {
        rank = i + 1;
        break;
      }
    }
    return {
      'rank': rank,
      'change': 3, // TODO: Calculate from previous week
    };
  });
});
