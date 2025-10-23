import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/models/group_model.dart';
import '../common/index.dart';

/// CreateGroupModal - Full-screen bottom sheet for creating study groups
/// 
/// Features:
/// - Icon selector with 12 emojis
/// - Form validation for all required fields
/// - Privacy toggle (public/private)
/// - Invite members functionality
/// - Character counters
/// - Real-time validation
class CreateGroupModal extends StatefulWidget {
  const CreateGroupModal({super.key});

  @override
  State<CreateGroupModal> createState() => _CreateGroupModalState();
}

class _CreateGroupModalState extends State<CreateGroupModal> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _privacyNoteController = TextEditingController();
  final _emailController = TextEditingController();

  String? _selectedIcon;
  String? _selectedCategory;
  bool _isPrivate = false;
  final List<String> _invitedEmails = [];
  bool _isLoading = false;

  final List<Map<String, String>> _iconOptions = [
    {'emoji': '💻', 'label': 'Coding'},
    {'emoji': '📚', 'label': 'Study'},
    {'emoji': '🎨', 'label': 'Design'},
    {'emoji': '⚕️', 'label': 'Medical'},
    {'emoji': '🔬', 'label': 'Science'},
    {'emoji': '📊', 'label': 'Data'},
    {'emoji': '🎓', 'label': 'Academic'},
    {'emoji': '💼', 'label': 'Business'},
    {'emoji': '🤖', 'label': 'AI/Tech'},
    {'emoji': '🎯', 'label': 'Goals'},
    {'emoji': '⚡', 'label': 'Energy'},
    {'emoji': '🌟', 'label': 'General'},
  ];

  final List<Map<String, String>> _categories = [
    {'name': 'Web Development', 'emoji': '🌐'},
    {'name': 'Mobile Development', 'emoji': '📱'},
    {'name': 'AI & Machine Learning', 'emoji': '🤖'},
    {'name': 'Data Science', 'emoji': '📊'},
    {'name': 'Medicine & Healthcare', 'emoji': '⚕️'},
    {'name': 'Engineering', 'emoji': '🔧'},
    {'name': 'Business & Finance', 'emoji': '💼'},
    {'name': 'Design & Creative', 'emoji': '🎨'},
    {'name': 'Language Learning', 'emoji': '🗣️'},
    {'name': 'Test Preparation', 'emoji': '📝'},
    {'name': 'Science & Research', 'emoji': '🔬'},
    {'name': 'Other', 'emoji': '📌'},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _privacyNoteController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  bool get _isFormValid {
    return _selectedIcon != null &&
        _nameController.text.length >= 3 &&
        _nameController.text.length <= 50 &&
        _selectedCategory != null &&
        _descriptionController.text.length >= 10 &&
        _descriptionController.text.length <= 500;
  }

  Future<void> _createGroup() async {
    if (!_formKey.currentState!.validate() || !_isFormValid) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      final box = await Hive.openBox<GroupModel>('groups');
      
      final newGroup = GroupModel(
        id: const Uuid().v4(),
        name: _nameController.text.trim(),
        icon: _selectedIcon!,
        category: _selectedCategory!,
        description: _descriptionController.text.trim(),
        isPrivate: _isPrivate,
        memberIds: ['current_user_id'], // TODO: Get from auth
        creatorId: 'current_user_id', // TODO: Get from auth
        createdAt: DateTime.now(),
        lastActivity: DateTime.now(),
        invitedEmails: _invitedEmails,
        privacyNote: _isPrivate ? _privacyNoteController.text.trim() : null,
        isJoined: true,
      );

      await box.put(newGroup.id, newGroup);

      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        CustomToast.show(
          context,
          'Failed to create group: $e',
          ToastType.error,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showCategoryPicker() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.gray300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Select Category',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  return ListTile(
                    leading: Text(
                      category['emoji']!,
                      style: const TextStyle(fontSize: 28),
                    ),
                    title: Text(category['name']!),
                    trailing: _selectedCategory == category['name']
                        ? const Icon(Icons.check, color: AppColors.primaryBlue)
                        : null,
                    onTap: () {
                      setState(() => _selectedCategory = category['name']);
                      Navigator.of(context).pop();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addEmail() {
    final email = _emailController.text.trim();
    if (email.isEmpty) return;

    // Simple email validation
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      CustomToast.show(context, 'Invalid email address', ToastType.error);
      return;
    }

    if (_invitedEmails.length >= 10) {
      CustomToast.show(context, 'Maximum 10 emails allowed', ToastType.info);
      return;
    }

    if (_invitedEmails.contains(email)) {
      CustomToast.show(context, 'Email already added', ToastType.info);
      return;
    }

    setState(() {
      _invitedEmails.add(email);
      _emailController.clear();
    });
  }

  void _removeEmail(String email) {
    setState(() => _invitedEmails.remove(email));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          // Drag Handle
          const SizedBox(height: 8),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.gray300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Spacer(),
                const Text(
                  'Create Study Group',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),

          // Form Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon Selector
                    _buildIconSelector(),
                    
                    const SizedBox(height: 20),
                    
                    // Group Name
                    _buildGroupNameField(),
                    
                    const SizedBox(height: 20),
                    
                    // Category Dropdown
                    _buildCategoryField(),
                    
                    const SizedBox(height: 20),
                    
                    // Description
                    _buildDescriptionField(),
                    
                    const SizedBox(height: 20),
                    
                    // Privacy Toggle
                    _buildPrivacyToggle(),
                    
                    // Invite Members (conditional)
                    if (_isPrivate) ...[
                      const SizedBox(height: 20),
                      _buildInviteMembersField(),
                    ],
                    
                    // Privacy Note (conditional)
                    if (_isPrivate) ...[
                      const SizedBox(height: 20),
                      _buildPrivacyNoteField(),
                    ],
                    
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Actions
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: BorderSide(color: AppColors.gray300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: (_isFormValid && !_isLoading) ? _createGroup : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: AppColors.primaryBlue,
                      disabledBackgroundColor: AppColors.gray300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : const Text(
                            'Create Group',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().slideY(begin: 1, end: 0, duration: 400.ms, curve: Curves.easeOut);
  }

  Widget _buildIconSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Choose Group Icon',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(
              color: _selectedIcon == null ? AppColors.error : AppColors.gray300,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: _iconOptions.length,
            itemBuilder: (context, index) {
              final icon = _iconOptions[index];
              final isSelected = _selectedIcon == icon['emoji'];
              
              return GestureDetector(
                onTap: () {
                  setState(() => _selectedIcon = icon['emoji']);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected
                        ? Border.all(color: AppColors.primaryBlue, width: 3)
                        : null,
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.primaryBlue.withOpacity(0.3),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                  transform: Matrix4.identity()..scale(isSelected ? 1.1 : 1.0),
                  child: Center(
                    child: Text(
                      icon['emoji']!,
                      style: const TextStyle(fontSize: 28),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        if (_selectedIcon == null)
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Text(
              'Please select an icon',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.error,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildGroupNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StudyHubInput(
          label: 'Group Name',
          hint: 'e.g., Full Stack Development 2025',
          controller: _nameController,
          prefixIcon: Icons.group,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Group name is required';
            }
            if (value.length < 3) {
              return 'Name must be at least 3 characters';
            }
            if (value.length > 50) {
              return 'Name cannot exceed 50 characters';
            }
            return null;
          },
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            if (_selectedIcon != null)
              Text(
                _selectedIcon!,
                style: const TextStyle(fontSize: 20),
              ),
            const Spacer(),
            Text(
              '${_nameController.text.length}/50',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Category',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _showCategoryPicker,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.gray100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _selectedCategory == null ? AppColors.error : AppColors.gray300,
              ),
            ),
            child: Row(
              children: [
                if (_selectedCategory != null)
                  Text(
                    _categories
                        .firstWhere((c) => c['name'] == _selectedCategory)['emoji']!,
                    style: const TextStyle(fontSize: 20),
                  )
                else
                  const Icon(Icons.category, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _selectedCategory ?? 'Select a category',
                    style: TextStyle(
                      fontSize: 16,
                      color: _selectedCategory != null
                          ? Colors.black87
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
                const Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
        if (_selectedCategory == null)
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Text(
              'Please select a category',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.error,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StudyHubInput(
          label: 'Description',
          hint: 'Describe what your group is about and what members can expect...',
          controller: _descriptionController,
          maxLines: 4,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Description is required';
            }
            if (value.length < 10) {
              return 'Description must be at least 10 characters';
            }
            if (value.length > 500) {
              return 'Description cannot exceed 500 characters';
            }
            return null;
          },
        ),
        const SizedBox(height: 4),
        Text(
          '${_descriptionController.text.length}/500',
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildPrivacyToggle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Privacy Settings',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.gray100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isPrivate ? 'Private' : 'Public',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _isPrivate
                          ? 'Members need approval to join'
                          : 'Anyone can join this group',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _isPrivate,
                onChanged: (value) {
                  setState(() => _isPrivate = value);
                },
                activeColor: AppColors.primaryBlue,
              ),
            ],
          ),
        ).animate(target: _isPrivate ? 1 : 0).tint(color: AppColors.accentPurple),
      ],
    );
  }

  Widget _buildInviteMembersField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Invite Members (Optional)',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: StudyHubInput(
                label: 'Email',
                hint: 'Enter email address',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: _addEmail,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Add',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        if (_invitedEmails.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _invitedEmails.map((email) {
              return Chip(
                label: Text(email),
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () => _removeEmail(email),
                backgroundColor: AppColors.accentPurple.withOpacity(0.1),
                labelStyle: const TextStyle(
                  fontSize: 12,
                  color: AppColors.accentPurple,
                ),
              );
            }).toList(),
          ),
        ],
      ],
    ).animate().slideY(begin: -0.2, end: 0, duration: 300.ms);
  }

  Widget _buildPrivacyNoteField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StudyHubInput(
          label: 'Note for Invited Members',
          hint: 'Optional message for your invitees',
          controller: _privacyNoteController,
          maxLines: 2,
        ),
      ],
    ).animate().slideY(begin: -0.2, end: 0, duration: 300.ms);
  }
}
