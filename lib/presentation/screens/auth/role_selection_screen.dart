import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../../widgets/common/index.dart';

/// RoleSelectionScreen - User role selection after signup
/// 
/// Features:
/// - 4 role cards: Student, Teacher, Professional, Mentor
/// - Visual selection state with gradient border
/// - Save selected role to Hive storage
/// - Navigate to home after selection
class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  String? _selectedRole;
  bool _isLoading = false;

  bool get _isContinueEnabled => _selectedRole != null;

  void _selectRole(String role) {
    setState(() {
      _selectedRole = role;
    });
  }

  Future<void> _handleContinue() async {
    if (!_isContinueEnabled) {
      CustomToast.show(
        context,
        'Please select a role',
        ToastType.error,
      );
      return;
    }

    setState(() => _isLoading = true);

    // Save role to Hive
    final box = await Hive.openBox('users');
    await box.put('userRole', _selectedRole);

    // Simulate processing
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() => _isLoading = false);
      
      // Show success toast
      CustomToast.show(
        context,
        'Profile created successfully!',
        ToastType.success,
      );

      // Navigate to home
      await Future.delayed(const Duration(milliseconds: 500));
      if (mounted) {
        context.go(AppRoutes.home);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 20),
                    
                    // Title
                    Text(
                      'Choose Your Role',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Subtitle
                    Text(
                      'Select how you want to use StudyHub',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                    
                    const SizedBox(height: 40),
                    
                    // Role Cards Grid
                    _RoleCard(
                      emoji: '👨‍🎓',
                      title: 'Student',
                      description: 'Learn and collaborate with peers',
                      accentColor: AppColors.primaryBlue,
                      isSelected: _selectedRole == 'student',
                      onTap: () => _selectRole('student'),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    _RoleCard(
                      emoji: '👩‍🏫',
                      title: 'Teacher/Staff',
                      description: 'Guide and mentor students',
                      accentColor: AppColors.accentPurple,
                      isSelected: _selectedRole == 'teacher',
                      onTap: () => _selectRole('teacher'),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    _RoleCard(
                      emoji: '👨‍💼',
                      title: 'Professional',
                      description: 'Share expertise and network',
                      accentColor: const Color(0xFF14B8A6), // Teal
                      isSelected: _selectedRole == 'professional',
                      onTap: () => _selectRole('professional'),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    _RoleCard(
                      emoji: '🎯',
                      title: 'Mentor',
                      description: 'Provide career guidance',
                      accentColor: const Color(0xFFF97316), // Orange
                      isSelected: _selectedRole == 'mentor',
                      onTap: () => _selectRole('mentor'),
                    ),
                    
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            
            // Continue Button (Fixed at bottom)
            Padding(
              padding: const EdgeInsets.all(24),
              child: StudyHubButton(
                text: 'Continue',
                onPressed: _isContinueEnabled && !_isLoading ? _handleContinue : null,
                isLoading: _isLoading,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleCard extends StatefulWidget {
  final String emoji;
  final String title;
  final String description;
  final Color accentColor;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.emoji,
    required this.title,
    required this.description,
    required this.accentColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_RoleCard> createState() => _RoleCardState();
}

class _RoleCardState extends State<_RoleCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.98 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: widget.isSelected ? widget.accentColor : AppColors.gray300,
              width: widget.isSelected ? 2 : 1,
            ),
            boxShadow: widget.isSelected
                ? [
                    BoxShadow(
                      color: widget.accentColor.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Emoji/Icon
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: widget.accentColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      widget.emoji,
                      style: const TextStyle(fontSize: 32),
                    ),
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Text Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.description,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Selection Indicator
                if (widget.isSelected)
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: widget.accentColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
