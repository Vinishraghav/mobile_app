import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/group_model.dart';
import '../../widgets/groups/chat_tab.dart';
import '../../widgets/groups/resources_tab.dart';
import '../../widgets/groups/reels_tab.dart';
import '../../widgets/groups/members_tab.dart';
import '../../widgets/common/custom_toast.dart';

/// GroupDetailScreen - Main screen for group interaction
/// 
/// Features:
/// - Custom gradient header (120px)
/// - 4 tabs: Chat, Resources, Reels, Members
/// - Smooth tab transitions
/// - Group info display in header
class GroupDetailScreen extends StatelessWidget {
  final GroupModel group;

  const GroupDetailScreen({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        body: Column(
          children: [
            _buildCustomHeader(context),
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                children: [
                  ChatTab(groupId: group.id),
                  ResourcesTab(groupId: group.id),
                  ReelsTab(groupId: group.id),
                  MembersTab(groupId: group.id),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.primaryGradient,
      ),
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 120,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              // Top row: Back button and More button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_vert, color: Colors.white),
                    onPressed: () {
                      CustomToast.show(
                        context,
                        'More options coming soon!',
                        ToastType.info,
                      );
                    },
                  ),
                ],
              ),
              
              const SizedBox(height: 4),
              
              // Center: Group icon, name, member count
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Group Icon
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          group.icon,
                          style: const TextStyle(fontSize: 32),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Group Name
                    Text(
                      group.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: 4),
                    
                    // Member Count
                    Text(
                      '${group.memberCount} members',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 300.ms);
  }

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TabBar(
        labelColor: AppColors.primaryBlue,
        unselectedLabelColor: AppColors.gray500,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppColors.primaryBlue,
              width: 3,
            ),
          ),
        ),
        labelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
        ),
        tabs: const [
          Tab(
            icon: Icon(Icons.chat_bubble_outline, size: 20),
            text: 'Chat',
          ),
          Tab(
            icon: Icon(Icons.folder_outlined, size: 20),
            text: 'Resources',
          ),
          Tab(
            icon: Icon(Icons.play_circle_outline, size: 20),
            text: 'Reels',
          ),
          Tab(
            icon: Icon(Icons.people_outline, size: 20),
            text: 'Members',
          ),
        ],
      ),
    );
  }
}
