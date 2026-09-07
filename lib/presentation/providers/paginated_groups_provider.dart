import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../data/models/group_model.dart';

class PaginatedGroupsNotifier extends StateNotifier<AsyncValue<List<GroupModel>>> {
  PaginatedGroupsNotifier() : super(const AsyncValue.loading()) {
    loadGroups();
  }

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  DocumentSnapshot? _lastDocument;
  bool _hasMore = true;
  final int _pageSize = 10;
  final List<GroupModel> _allGroups = [];

  Future<void> loadGroups() async {
    if (!_hasMore) return;

    try {
      Query query = _firestore
          .collection('groups')
          .orderBy('memberCount', descending: true)
          .limit(_pageSize);

      if (_lastDocument != null) {
        query = query.startAfterDocument(_lastDocument!);
      }

      final snapshot = await query.get();

      if (snapshot.docs.isEmpty) {
        _hasMore = false;
        state = AsyncValue.data(_allGroups);
        return;
      }

      _lastDocument = snapshot.docs.last;

      for (var doc in snapshot.docs) {
        _allGroups.add(GroupModel(
          id: doc.id,
          name: doc['name'] ?? '',
          category: doc['category'] ?? '',
          description: doc['description'] ?? '',
          icon: doc['icon'] ?? '📚',
          isPrivate: doc['isPrivate'] ?? false,
          memberIds: (doc['members'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
          creatorId: doc['creatorId'] ?? '',
          createdAt: (doc['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
          lastActivity: (doc['lastActivity'] as Timestamp?)?.toDate() ?? DateTime.now(),
        ));
      }

      state = AsyncValue.data(_allGroups);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  void refresh() {
    _lastDocument = null;
    _hasMore = true;
    _allGroups.clear();
    state = const AsyncValue.loading();
    loadGroups();
  }
}

final paginatedGroupsProvider =
    StateNotifierProvider<PaginatedGroupsNotifier, AsyncValue<List<GroupModel>>>(
  (ref) => PaginatedGroupsNotifier(),
);
