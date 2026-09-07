import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/models/group_model.dart';

/// FirestoreSampleData - Creates sample data in Firestore
///
/// Replaces Hive sample data with Firestore-based data
class FirestoreSampleData {
  static Future<void> createSampleGroups() async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      print(' User not logged in, skipping sample groups creation');
      return;
    }

    final sampleGroups = [
      {
        'name': 'Full Stack Development',
        'description': 'Learn full stack web development with MERN stack, best practices, and real-world projects. Weekly coding sessions and project reviews.',
        'icon': '💻',
        'category': 'Web Development',
        'isPrivate': false,
        'createdBy': currentUser.uid,
        'members': [currentUser.uid],
        'memberCount': 1,
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessageTime': FieldValue.serverTimestamp(),
        'lastMessage': 'Welcome to Full Stack Development!',
      },
      {
        'name': 'Flutter & Dart',
        'description': 'Master Flutter development from basics to advanced. Build beautiful mobile apps with Flutter and Dart programming language.',
        'icon': '📱',
        'category': 'Mobile Development',
        'isPrivate': false,
        'createdBy': currentUser.uid,
        'members': [currentUser.uid],
        'memberCount': 1,
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessageTime': FieldValue.serverTimestamp(),
        'lastMessage': 'Let\'s build amazing Flutter apps together!',
      },
      {
        'name': 'Data Structures & Algorithms',
        'description': 'Master DSA for technical interviews. Daily problem solving, peer discussions, and interview preparation sessions.',
        'icon': '🧮',
        'category': 'Computer Science',
        'isPrivate': false,
        'createdBy': currentUser.uid,
        'members': [currentUser.uid],
        'memberCount': 1,
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessageTime': FieldValue.serverTimestamp(),
        'lastMessage': 'Ready to solve some algorithms?',
      },
      {
        'name': 'Machine Learning Basics',
        'description': 'Introduction to ML concepts, algorithms, and practical implementations. Perfect for beginners in AI/ML.',
        'icon': '🤖',
        'category': 'AI/ML',
        'isPrivate': false,
        'createdBy': currentUser.uid,
        'members': [currentUser.uid],
        'memberCount': 1,
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessageTime': FieldValue.serverTimestamp(),
        'lastMessage': 'Welcome to the world of Machine Learning!',
      },
      {
        'name': 'UI/UX Design Principles',
        'description': 'Learn design fundamentals, user experience principles, and create beautiful user interfaces for modern applications.',
        'icon': '🎨',
        'category': 'Design',
        'isPrivate': false,
        'createdBy': currentUser.uid,
        'members': [currentUser.uid],
        'memberCount': 1,
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessageTime': FieldValue.serverTimestamp(),
        'lastMessage': 'Let\'s create beautiful designs together!',
      },
    ];

    try {
      // Check if groups already exist
      final existingGroups = await firestore
          .collection('groups')
          .where('createdBy', isEqualTo: currentUser.uid)
          .limit(1)
          .get();

      if (existingGroups.docs.isEmpty) {
        print(' Creating sample groups in Firestore...');

        for (final group in sampleGroups) {
          await firestore.collection('groups').add(group);
        }

        print('✅ Created ${sampleGroups.length} sample groups in Firestore');
      } else {
        print('ℹ️ Sample groups already exist in Firestore');
      }
    } catch (e) {
      print('❌ Error creating sample groups: $e');
    }
  }

  static Future<void> createSampleMessages(String groupId) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) return;

    final sampleMessages = [
      {
        'text': 'Welcome to the group! 🎉',
        'senderId': currentUser.uid,
        'senderName': 'StudyHub Bot',
        'senderPhotoUrl': '',
        'timestamp': FieldValue.serverTimestamp(),
        'type': 'text',
        'isEdited': false,
        'reactions': {},
      },
      {
        'text': 'This is a great place to learn and collaborate!',
        'senderId': currentUser.uid,
        'senderName': 'StudyHub Bot',
        'senderPhotoUrl': '',
        'timestamp': FieldValue.serverTimestamp(),
        'type': 'text',
        'isEdited': false,
        'reactions': {},
      },
    ];

    try {
      for (final message in sampleMessages) {
        await firestore
            .collection('groups')
            .doc(groupId)
            .collection('messages')
            .add(message);
      }

      print('✅ Created sample messages for group: $groupId');
    } catch (e) {
      print('❌ Error creating sample messages: $e');
    }
  }
}
