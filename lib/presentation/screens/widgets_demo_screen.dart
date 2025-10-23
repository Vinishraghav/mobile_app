import 'package:flutter/material.dart';
import '../widgets/common/index.dart';
import '../../core/constants/app_colors.dart';

/// Widget Demo Screen - Testing all base widgets
/// 
/// Demonstrates:
/// - StudyHubButton (normal, loading, disabled, with icon)
/// - StudyHubCard (tappable, with gradient border)
/// - StudyHubInput (text, password, with validation, multiline)
/// - CustomToast (success, error, info)
class WidgetsDemoScreen extends StatefulWidget {
  const WidgetsDemoScreen({super.key});

  @override
  State<WidgetsDemoScreen> createState() => _WidgetsDemoScreenState();
}

class _WidgetsDemoScreenState extends State<WidgetsDemoScreen> {
  bool _isButtonLoading = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _messageController = TextEditingController();
  int _cardTapCount = 0;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  String? _emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!value.contains('@')) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? _passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  void _simulateLoading() {
    setState(() => _isButtonLoading = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => _isButtonLoading = false);
        CustomToast.show(
          context,
          'Button action completed successfully!',
          ToastType.success,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Demo'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section: Buttons
            _buildSectionTitle('StudyHubButton'),
            const SizedBox(height: 12),
            
            StudyHubButton(
              text: 'Primary Button',
              onPressed: _simulateLoading,
              icon: Icons.rocket_launch,
            ),
            const SizedBox(height: 12),
            
            StudyHubButton(
              text: 'Loading Button',
              onPressed: () {},
              isLoading: _isButtonLoading,
            ),
            const SizedBox(height: 12),
            
            StudyHubButton(
              text: 'Disabled Button',
              onPressed: null,
            ),
            const SizedBox(height: 12),
            
            StudyHubButton(
              text: 'Custom Width',
              onPressed: () {
                CustomToast.show(
                  context,
                  'Custom width button tapped!',
                  ToastType.info,
                );
              },
              width: 200,
            ),
            
            const SizedBox(height: 32),
            
            // Section: Cards
            _buildSectionTitle('StudyHubCard'),
            const SizedBox(height: 12),
            
            StudyHubCard(
              onTap: () {
                setState(() => _cardTapCount++);
                CustomToast.show(
                  context,
                  'Card tapped $_cardTapCount times',
                  ToastType.info,
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.lightbulb_outline,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tappable Card',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Tap me to see the animation!',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            
            StudyHubCard(
              hasBorder: true,
              borderGradient: AppColors.primaryGradient,
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Featured Card',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'This card has a gradient border for featured content.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Section: Inputs
            _buildSectionTitle('StudyHubInput'),
            const SizedBox(height: 12),
            
            StudyHubInput(
              label: 'Email Address',
              hint: 'Enter your email',
              controller: _emailController,
              validator: _emailValidator,
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            
            StudyHubInput(
              label: 'Password',
              hint: 'Enter your password',
              controller: _passwordController,
              validator: _passwordValidator,
              obscureText: true,
              prefixIcon: Icons.lock_outline,
            ),
            const SizedBox(height: 16),
            
            StudyHubInput(
              label: 'Message',
              hint: 'Enter your message (multiline)',
              controller: _messageController,
              maxLines: 4,
              prefixIcon: Icons.message_outlined,
            ),
            
            const SizedBox(height: 32),
            
            // Section: Toast Notifications
            _buildSectionTitle('CustomToast'),
            const SizedBox(height: 12),
            
            Row(
              children: [
                Expanded(
                  child: StudyHubButton(
                    text: 'Success',
                    onPressed: () {
                      CustomToast.show(
                        context,
                        'Operation completed successfully!',
                        ToastType.success,
                      );
                    },
                    backgroundColor: AppColors.success,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StudyHubButton(
                    text: 'Error',
                    onPressed: () {
                      CustomToast.show(
                        context,
                        'An error occurred. Please try again.',
                        ToastType.error,
                      );
                    },
                    backgroundColor: AppColors.error,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            StudyHubButton(
              text: 'Show Info Toast',
              onPressed: () {
                CustomToast.show(
                  context,
                  'This is an informational message.',
                  ToastType.info,
                );
              },
              backgroundColor: AppColors.info,
              icon: Icons.info_outline,
            ),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryBlue,
      ),
    );
  }
}
