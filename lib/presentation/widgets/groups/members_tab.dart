import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/member_model.dart';
import '../common/custom_toast.dart';

/// MembersTab - Group members list
class MembersTab extends StatefulWidget {
  final String groupId;

  const MembersTab({super.key, required this.groupId});

  @override
  State<MembersTab> createState() => _MembersTabState();
}

class _MembersTabState extends State<MembersTab> {
  final TextEditingController _searchController = TextEditingController();
  late List<Member> _allMembers;
  late List<Member> _filteredMembers;

  @override
  void initState() {
    super.initState();
    _allMembers = _getSampleMembers();
    _filteredMembers = _allMembers;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Member> _getSampleMembers() {
    final now = DateTime.now();
    return [
      Member(
        id: 'user_1',
        name: 'Sarah Johnson',
        avatarUrl: null,
        role: 'admin',
        isOnline: true,
        joinedAt: now.subtract(const Duration(days: 30)),
      ),
      Member(
        id: 'user_2',
        name: 'Mike Chen',
        avatarUrl: null,
        role: 'moderator',
        isOnline: true,
        joinedAt: now.subtract(const Duration(days: 25)),
      ),
      Member(
        id: 'user_3',
        name: 'Emma Wilson',
        avatarUrl: null,
        role: 'member',
        isOnline: false,
        joinedAt: now.subtract(const Duration(days: 15)),
      ),
      Member(
        id: 'user_4',
        name: 'Alex Kumar',
        avatarUrl: null,
        role: 'member',
        isOnline: true,
        joinedAt: now.subtract(const Duration(days: 12)),
      ),
      Member(
        id: 'user_5',
        name: 'Lisa Anderson',
        avatarUrl: null,
        role: 'member',
        isOnline: false,
        joinedAt: now.subtract(const Duration(days: 10)),
      ),
      Member(
        id: 'user_6',
        name: 'James Rodriguez',
        avatarUrl: null,
        role: 'moderator',
        isOnline: true,
        joinedAt: now.subtract(const Duration(days: 8)),
      ),
      Member(
        id: 'user_7',
        name: 'Sophia Lee',
        avatarUrl: null,
        role: 'member',
        isOnline: false,
        joinedAt: now.subtract(const Duration(days: 7)),
      ),
      Member(
        id: 'user_8',
        name: 'David Martinez',
        avatarUrl: null,
        role: 'member',
        isOnline: true,
        joinedAt: now.subtract(const Duration(days: 5)),
      ),
      Member(
        id: 'user_9',
        name: 'Emily Taylor',
        avatarUrl: null,
        role: 'member',
        isOnline: false,
        joinedAt: now.subtract(const Duration(days: 4)),
      ),
      Member(
        id: 'user_10',
        name: 'Ryan Brown',
        avatarUrl: null,
        role: 'member',
        isOnline: true,
        joinedAt: now.subtract(const Duration(days: 3)),
      ),
      Member(
        id: 'user_11',
        name: 'Olivia Davis',
        avatarUrl: null,
        role: 'member',
        isOnline: false,
        joinedAt: now.subtract(const Duration(days: 2)),
      ),
      Member(
        id: 'user_12',
        name: 'Daniel Wilson',
        avatarUrl: null,
        role: 'member',
        isOnline: true,
        joinedAt: now.subtract(const Duration(days: 1)),
      ),
    ];
  }

  void _filterMembers(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredMembers = _allMembers;
      } else {
        _filteredMembers = _allMembers
            .where((member) =>
                member.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSearchBar(),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _filteredMembers.length,
            itemBuilder: (context, index) {
              return _buildMemberCard(_filteredMembers[index], index);
            },
          ),
        ),
        _buildInviteButton(),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: AppColors.gray200),
        ),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _filterMembers,
        decoration: InputDecoration(
          hintText: 'Search members...',
          hintStyle: TextStyle(color: AppColors.gray400),
          prefixIcon: Icon(Icons.search, color: AppColors.gray500),
          filled: true,
          fillColor: AppColors.gray50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildMemberCard(Member member, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.gray200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Avatar with online indicator
            Stack(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.primaryBlue,
                  child: Text(
                    member.initials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (member.isOnline)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            
            const SizedBox(width: 12),
            
            // Member info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          member.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      _buildRoleBadge(member.role),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    member.joinedTimeAgo,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate().fadeIn(delay: (index * 30).ms).slideX(begin: -0.1, end: 0),
    );
  }

  Widget _buildRoleBadge(String role) {
    final isAdmin = role.toLowerCase() == 'admin';
    final isModerator = role.toLowerCase() == 'moderator';

    if (!isAdmin && !isModerator) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        gradient: isAdmin ? AppColors.primaryGradient : null,
        color: isModerator ? AppColors.gray300 : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        isAdmin ? 'Admin' : 'Moderator',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: isAdmin ? Colors.white : AppColors.gray700,
        ),
      ),
    );
  }

  Widget _buildInviteButton() {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            CustomToast.show(
              context,
              'Invite members coming soon!',
              ToastType.info,
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.person_add, color: Colors.white, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Invite Members',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
