import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/study_hub_theme.dart';
import '../../widgets/common/studyhub_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late AnimationController _roleController;
  late Animation<double> _roleFadeAnimation;

  @override
  void initState() {
    super.initState();

    _roleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _roleFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _roleController,
      curve: Curves.easeIn,
    ));

    _roleController.forward();
  }

  @override
  void dispose() {
    _roleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: StudyHubGradients.primaryGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(StudyHubSpacing.xl),
            child: Column(
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'StudyHub',
                      style: StudyHubTextStyles.headline4.copyWith(
                        color: StudyHubColors.textInverse,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.go('/home'),
                      child: Text(
                        'Skip',
                        style: StudyHubTextStyles.body2.copyWith(
                          color: StudyHubColors.textInverse,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: StudyHubSpacing.xl),

                // Logo
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: StudyHubColors.surfaceColor,
                    borderRadius: StudyHubBorderRadius.xl,
                    boxShadow: StudyHubShadows.large,
                  ),
                  child: const Icon(
                    Icons.school,
                    size: 56,
                    color: StudyHubColors.primaryColor,
                  ),
                ),

                const SizedBox(height: StudyHubSpacing.xl),

                // Welcome text
                Text(
                  'Choose Your Role',
                  style: StudyHubTextStyles.headline2.copyWith(
                    color: StudyHubColors.textInverse,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: StudyHubSpacing.sm),

                Text(
                  'Select how you\'d like to use StudyHub',
                  style: StudyHubTextStyles.body1.copyWith(
                    color: StudyHubColors.textInverse.withOpacity(0.8),
                  ),
                ),

                const SizedBox(height: StudyHubSpacing.xxxl),

                // Role cards
                FadeTransition(
                  opacity: _roleFadeAnimation,
                  child: Column(
                    children: [
                      _RoleCard(
                        icon: Icons.school,
                        title: 'Student',
                        description: 'Learn new skills and connect with study groups',
                        onTap: () => _selectRole(context, 'student'),
                      ),
                      const SizedBox(height: StudyHubSpacing.lg),

                      _RoleCard(
                        icon: Icons.person,
                        title: 'Teacher',
                        description: 'Create courses and mentor other students',
                        onTap: () => _selectRole(context, 'teacher'),
                      ),
                      const SizedBox(height: StudyHubSpacing.lg),

                      _RoleCard(
                        icon: Icons.business,
                        title: 'Professional',
                        description: 'Share expertise and network with industry peers',
                        onTap: () => _selectRole(context, 'professional'),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: StudyHubSpacing.xxxl),

                // Get started button
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: StudyHubSpacing.xl),
                  width: double.infinity,
                  child: StudyHubButton(
                    text: 'Get Started',
                    onPressed: () => context.go('/home'),
                    size: ButtonSize.large,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _selectRole(BuildContext context, String role) {
    // In a real app, this would update the user state
    context.go('/home');
  }
}

class _RoleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _RoleCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(StudyHubSpacing.lg),
        decoration: BoxDecoration(
          color: StudyHubColors.surfaceColor.withOpacity(0.1),
          borderRadius: StudyHubBorderRadius.lg,
          border: Border.all(
            color: StudyHubColors.textInverse.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: StudyHubColors.primaryColor.withOpacity(0.1),
                borderRadius: StudyHubBorderRadius.md,
              ),
              child: Icon(
                icon,
                color: StudyHubColors.primaryColor,
                size: 28,
              ),
            ),
            const SizedBox(width: StudyHubSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: StudyHubTextStyles.headline6.copyWith(
                      color: StudyHubColors.textInverse,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: StudyHubTextStyles.body2.copyWith(
                      color: StudyHubColors.textInverse.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: StudyHubColors.textInverse.withOpacity(0.7),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
