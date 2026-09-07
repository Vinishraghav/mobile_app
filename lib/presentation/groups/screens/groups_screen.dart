import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/base/base_screen.dart';
import '../../widgets/common/studyhub_button.dart';
import '../../widgets/common/studyhub_input.dart';
import '../../widgets/common/studyhub_card.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/providers/app_providers.dart';

class GroupsScreen extends BaseStatefulScreen {
  const GroupsScreen({super.key});

  @override
  String get screenName => 'groups';

  @override
  BaseStatefulScreenState createState() => _GroupsScreenState();
}

class _GroupsScreenState extends BaseStatefulScreenState<GroupsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedFilter = 'all';

  @override
  Widget get floatingActionButton => _CreateGroupFAB(
    onPressed: () {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        builder: (context) => const CreateGroupModal(),
      );
    },
  );

  @override
  Widget buildBody(BuildContext context) {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
          child: Column(
            children: [
              // Title
              Text(
                'Study Groups',
                style: StudyHubTextStyles.headline4.copyWith(
                  color: StudyHubColors.textInverse,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),

              // Search bar
              Container(
                decoration: BoxDecoration(
                  color: StudyHubColors.surfaceColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: StudyHubShadows.small,
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search groups...',
                    hintStyle: StudyHubTextStyles.body2.copyWith(
                      color: StudyHubColors.textTertiary,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: StudyHubColors.textSecondary,
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                              });
                            },
                            icon: const Icon(
                              Icons.clear,
                              color: StudyHubColors.textSecondary,
                            ),
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Filter tabs
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            children: [
              _FilterTab(
                label: 'All',
                isSelected: _selectedFilter == 'all',
                onTap: () => setState(() => _selectedFilter = 'all'),
              ),
              const SizedBox(width: 12),
              _FilterTab(
                label: 'Joined',
                isSelected: _selectedFilter == 'joined',
                onTap: () => setState(() => _selectedFilter = 'joined'),
              ),
              const SizedBox(width: 12),
              _FilterTab(
                label: 'Recommended',
                isSelected: _selectedFilter == 'recommended',
                onTap: () => setState(() => _selectedFilter = 'recommended'),
              ),
            ],
          ),
        ),

        // Groups list
        Expanded(
          child: _GroupsList(
            searchQuery: _searchQuery,
            filter: _selectedFilter,
            onGroupTap: (groupId) {
              context.go('/groups');
            },
            onJoinGroup: (groupId) {
              // Handle join group
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Joined group: $groupId'),
                  backgroundColor: StudyHubColors.successColor,
                ),
              );
            },
            onLeaveGroup: (groupId) {
              // Handle leave group
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Left group: $groupId'),
                  backgroundColor: StudyHubColors.warningColor,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FilterTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? StudyHubColors.primaryColor : StudyHubColors.surfaceColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: isSelected ? StudyHubShadows.small : null,
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: StudyHubTextStyles.body1.copyWith(
              color: isSelected ? StudyHubColors.textInverse : StudyHubColors.textPrimary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}

class _GroupsList extends StatelessWidget {
  final String searchQuery;
  final String filter;
  final Function(String) onGroupTap;
  final Function(String) onJoinGroup;
  final Function(String) onLeaveGroup;

  const _GroupsList({
    required this.searchQuery,
    required this.filter,
    required this.onGroupTap,
    required this.onJoinGroup,
    required this.onLeaveGroup,
  });

  @override
  Widget build(BuildContext context) {
    // Mock data - in real app this would come from a provider
    final groups = [
      _GroupItemData(
        id: '1',
        name: 'Full Stack Development',
        description: 'Learn MERN stack and beyond with hands-on projects',
        members: 234,
        color: const Color(0xFF5B6EFF),
        icon: Icons.code,
        category: 'Web Development',
        isJoined: true,
        isPrivate: false,
        lastActivity: '2 hours ago',
        badges: ['active', 'recommended'],
      ),
      _GroupItemData(
        id: '2',
        name: 'Data Structures & Algorithms',
        description: 'Master DSA concepts with daily coding challenges',
        members: 189,
        color: const Color(0xFF8B5CF6),
        icon: Icons.data_array,
        category: 'Computer Science',
        isJoined: true,
        isPrivate: false,
        lastActivity: '1 hour ago',
        badges: ['active'],
      ),
      _GroupItemData(
        id: '3',
        name: 'Machine Learning Study Group',
        description: 'Explore ML concepts and build real-world projects',
        members: 156,
        color: const Color(0xFFEC4899),
        icon: Icons.psychology,
        category: 'AI/ML',
        isJoined: false,
        isPrivate: false,
        lastActivity: '30 min ago',
        badges: ['new', 'recommended'],
      ),
      _GroupItemData(
        id: '4',
        name: 'System Design Masters',
        description: 'Design scalable systems like FAANG engineers',
        members: 142,
        color: const Color(0xFF06B6D4),
        icon: Icons.architecture,
        category: 'System Design',
        isJoined: false,
        isPrivate: true,
        lastActivity: '5 min ago',
        badges: ['new'],
      ),
    ];

    // Filter groups based on search and filter criteria
    final filteredGroups = groups.where((group) {
      final matchesSearch = group.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                           group.description.toLowerCase().contains(searchQuery.toLowerCase()) ||
                           group.category.toLowerCase().contains(searchQuery.toLowerCase());

      if (!matchesSearch) return false;

      switch (filter) {
        case 'joined':
          return group.isJoined;
        case 'recommended':
          return group.badges.contains('recommended');
        default:
          return true;
      }
    }).toList();

    if (filteredGroups.isEmpty) {
      return _EmptyGroupsState(
        searchQuery: searchQuery,
        filter: filter,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filteredGroups.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _GroupCard(
            data: filteredGroups[index],
            onTap: () => onGroupTap(filteredGroups[index].id),
            onJoin: () => onJoinGroup(filteredGroups[index].id),
            onLeave: () => onLeaveGroup(filteredGroups[index].id),
          ),
        );
      },
    );
  }
}

class _GroupCard extends StatelessWidget {
  final _GroupItemData data;
  final VoidCallback onTap;
  final VoidCallback onJoin;
  final VoidCallback onLeave;

  const _GroupCard({
    required this.data,
    required this.onTap,
    required this.onJoin,
    required this.onLeave,
  });

  @override
  Widget build(BuildContext context) {
    return StudyHubCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Header row
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: data.color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  data.icon,
                  color: StudyHubColors.textInverse,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          data.name,
                          style: StudyHubTextStyles.headline6,
                        ),
                        const SizedBox(width: 8),
                        if (data.badges.contains('new')) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: StudyHubColors.successColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'NEW',
                              style: StudyHubTextStyles.overline.copyWith(
                                color: StudyHubColors.textInverse,
                              ),
                            ),
                          ),
                        ],
                        if (data.badges.contains('active')) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: StudyHubColors.primaryColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'ACTIVE',
                              style: StudyHubTextStyles.overline.copyWith(
                                color: StudyHubColors.textInverse,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${data.members} members • ${data.category}',
                      style: StudyHubTextStyles.body2,
                    ),
                  ],
                ),
              ),
              if (data.isPrivate) ...[
                const Icon(
                  Icons.lock,
                  size: 16,
                  color: StudyHubColors.textSecondary,
                ),
              ],
            ],
          ),

          const SizedBox(height: 12),

          // Description
          Text(
            data.description,
            style: Theme.of(context).textTheme.bodyMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 12),

          // Footer row
          Row(
            children: [
              Expanded(
                child: Text(
                  'Last activity: ${data.lastActivity}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              StudyHubButton(
                text: data.isJoined ? 'Leave' : 'Join',
                onPressed: data.isJoined ? onLeave : onJoin,
                backgroundColor: data.isJoined ? AppColors.gray400 : AppColors.primaryBlue,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyGroupsState extends StatelessWidget {
  final String searchQuery;
  final String filter;

  const _EmptyGroupsState({
    required this.searchQuery,
    required this.filter,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.gray200,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.group_outlined,
              size: 40,
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No groups found',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            searchQuery.isNotEmpty
                ? 'Try adjusting your search or filters'
                : filter == 'joined'
                    ? 'You haven\'t joined any groups yet'
                    : 'No groups available in this category',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          StudyHubButton(
            text: 'Create Group',
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                builder: (context) => const CreateGroupModal(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CreateGroupFAB extends StatelessWidget {
  final VoidCallback onPressed;

  const _CreateGroupFAB({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      margin: const EdgeInsets.only(bottom: 80, right: 24),
      child: FloatingActionButton(
        onPressed: onPressed,
        backgroundColor: AppColors.success,
        child: const Icon(
          Icons.add,
          color: AppColors.textInverse,
          size: 28,
        ),
      ),
    );
  }
}

class CreateGroupModal extends StatefulWidget {
  const CreateGroupModal({super.key});

  @override
  State<CreateGroupModal> createState() => _CreateGroupModalState();
}

class _CreateGroupModalState extends State<CreateGroupModal> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _inviteController = TextEditingController();

  String _selectedCategory = 'Web Development';
  String _selectedIcon = '📚';
  bool _isPrivate = false;
  bool _isLoading = false;
  final List<String> _invites = [];

  final List<String> _categories = [
    'Web Development',
    'Mobile Development',
    'Data Science',
    'Machine Learning',
    'AI/ML',
    'DevOps',
    'Cybersecurity',
    'Game Development',
    'Design',
    'Marketing',
    'Business',
    'Other',
  ];

  final List<String> _icons = [
    '📚', '💻', '🎨', '🔬', '📊', '🌍', '🎓', '⚡', '🚀', '🎯', '🧮', '🤖'
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _inviteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Text(
                  'Create Study Group',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.gray100,
                  ),
                ),
              ],
            ),
          ),

          // Form
          Expanded(
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  // Group name
                  StudyHubInput(
                    label: 'Group Name',
                    hintText: 'Enter group name',
                    controller: _nameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Group name is required';
                      }
                      if (value.length < 3) {
                        return 'Group name must be at least 3 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Group description
                  StudyHubInput(
                    label: 'Description',
                    hintText: 'Describe your study group',
                    controller: _descriptionController,
                    maxLines: 3,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Description is required';
                      }
                      if (value.length < 10) {
                        return 'Description must be at least 10 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Category
                  Text(
                    'Category',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _selectedCategory,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AppColors.gray100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    items: _categories.map((category) {
                      return DropdownMenuItem(
                        value: category,
                        child: Text(category),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedCategory = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  // Icon selection
                  Text(
                    'Icon',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 60,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _icons.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedIcon = _icons[index];
                            });
                          },
                          child: Container(
                            width: 48,
                            height: 48,
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              color: _selectedIcon == _icons[index]
                                  ? AppColors.primaryBlue
                                  : AppColors.gray100,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: _selectedIcon == _icons[index]
                                    ? AppColors.primaryBlue
                                    : AppColors.gray200,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                _icons[index],
                                style: const TextStyle(fontSize: 24),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Privacy toggle
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Private Group',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Switch(
                        value: _isPrivate,
                        onChanged: (value) {
                          setState(() {
                            _isPrivate = value;
                          });
                        },
                        activeColor: AppColors.primaryBlue,
                      ),
                    ],
                  ),

                  if (_isPrivate) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.info.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppColors.info.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info_outline,
                            color: AppColors.info,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Private groups require approval to join and are not visible in public search.',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.info,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],

                  // Invite members
                  Text(
                    'Invite Members (Optional)',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: StudyHubInput(
                          label: 'Invite Members (Optional)',
                          hintText: 'Enter email address',
                          controller: _inviteController,
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: _addInvite,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          foregroundColor: AppColors.textInverse,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        ),
                        child: const Text('Add'),
                      ),
                    ],
                  ),

                  // Invites list
                  if (_invites.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _invites.map((email) => Chip(
                        label: Text(email),
                        onDeleted: () => _removeInvite(email),
                        deleteIconColor: AppColors.error,
                        backgroundColor: AppColors.primaryBlue.withValues(alpha: 0.1),
                        labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.primaryBlue,
                        ),
                      )).toList(),
                    ),
                  ],

                  const SizedBox(height: 32),

                  // Create button
                  StudyHubButton(
                    text: 'Create Group',
                    onPressed: _isLoading ? null : _createGroup,
                    isLoading: _isLoading,
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _addInvite() {
    final email = _inviteController.text.trim();
    if (email.isNotEmpty && !_invites.contains(email)) {
      setState(() {
        _invites.add(email);
        _inviteController.clear();
      });
    }
  }

  void _removeInvite(String email) {
    setState(() {
      _invites.remove(email);
    });
  }

  void _createGroup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Group "${_nameController.text}" created successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to create group: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}

class _GroupItemData {
  final String id;
  final String name;
  final String description;
  final int members;
  final Color color;
  final IconData icon;
  final String category;
  final bool isJoined;
  final bool isPrivate;
  final String lastActivity;
  final List<String> badges;

  const _GroupItemData({
    required this.id,
    required this.name,
    required this.description,
    required this.members,
    required this.color,
    required this.icon,
    required this.category,
    required this.isJoined,
    required this.isPrivate,
    required this.lastActivity,
    required this.badges,
  });
}
