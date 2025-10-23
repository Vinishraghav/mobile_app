import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/study_hub_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _textController;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _textFadeAnimation;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _textController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _logoScaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));

    _textFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeIn,
    ));

    // Start animations
    _logoController.forward();
    Future.delayed(const Duration(milliseconds: 300), () {
      _textController.forward();
    });

    // Navigate to login after delay
    _navigateToLogin();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    super.dispose();
  }

  Future<void> _navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      context.go('/login');
    }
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Logo
            AnimatedBuilder(
              animation: _logoScaleAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _logoScaleAnimation.value,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: StudyHubColors.surfaceColor,
                      borderRadius: StudyHubBorderRadius.xl,
                      boxShadow: StudyHubShadows.large,
                    ),
                    child: const Icon(
                      Icons.school,
                      size: 64,
                      color: StudyHubColors.primaryColor,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: StudyHubSpacing.xl),

            // Animated App Name
            AnimatedBuilder(
              animation: _textFadeAnimation,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _textFadeAnimation,
                  child: Column(
                    children: [
                      Text(
                        'StudyHub',
                        style: StudyHubTextStyles.headline1.copyWith(
                          color: StudyHubColors.textInverse,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: StudyHubSpacing.sm),
                      Text(
                        'Learn. Connect. Grow.',
                        style: StudyHubTextStyles.body1.copyWith(
                          color: StudyHubColors.textInverse.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: StudyHubSpacing.xxxl),

            // Loading indicator
            FadeTransition(
              opacity: _textFadeAnimation,
              child: Column(
                children: [
                  const CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      StudyHubColors.textInverse,
                    ),
                  ),
                  const SizedBox(height: StudyHubSpacing.md),
                  Text(
                    'Initializing...',
                    style: StudyHubTextStyles.body2.copyWith(
                      color: StudyHubColors.textInverse.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
