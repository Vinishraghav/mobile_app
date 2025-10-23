import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/study_hub_theme.dart';
import '../../widgets/common/studyhub_button.dart';
import '../../widgets/common/studyhub_input.dart';
import '../../widgets/common/custom_toast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // For demo purposes, accept any valid email/password
      CustomToast.show(
        context: context,
        message: 'Login successful! Welcome to StudyHub',
        type: ToastType.success,
      );

      // Navigate to onboarding
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          context.go('/onboarding');
        }
      });
    } catch (e) {
      CustomToast.show(
        context: context,
        message: 'Login failed. Please try again.',
        type: ToastType.error,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(StudyHubSpacing.xl),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: StudyHubSpacing.xl),

                // Logo
                Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: StudyHubColors.surfaceColor,
                      borderRadius: StudyHubBorderRadius.xl,
                      boxShadow: StudyHubShadows.medium,
                    ),
                    child: const Icon(
                      Icons.school,
                      size: 48,
                      color: StudyHubColors.primaryColor,
                    ),
                  ),
                ),

                const SizedBox(height: StudyHubSpacing.xl),

                // Title
                Text(
                  'Welcome Back',
                  textAlign: TextAlign.center,
                  style: StudyHubTextStyles.headline2.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: StudyHubSpacing.sm),

                Text(
                  'Sign in to continue your learning journey',
                  textAlign: TextAlign.center,
                  style: StudyHubTextStyles.body2.copyWith(
                    color: StudyHubColors.textSecondary,
                  ),
                ),

                const SizedBox(height: StudyHubSpacing.xxxl),

                // Email Input
                StudyHubInput(
                  labelText: 'Email Address',
                  hintText: 'Enter your email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(
                    Icons.email_outlined,
                    color: StudyHubColors.textSecondary,
                  ),
                  validator: _validateEmail,
                  textCapitalization: TextCapitalization.none,
                  autofocus: true,
                ),

                const SizedBox(height: StudyHubSpacing.lg),

                // Password Input
                StudyHubInput(
                  labelText: 'Password',
                  hintText: 'Enter your password',
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  prefixIcon: const Icon(
                    Icons.lock_outlined,
                    color: StudyHubColors.textSecondary,
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: StudyHubColors.textSecondary,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  validator: _validatePassword,
                ),

                const SizedBox(height: StudyHubSpacing.xl),

                // Login Button
                StudyHubButton(
                  text: 'Sign In',
                  onPressed: _isLoading ? null : _handleLogin,
                  isLoading: _isLoading,
                ),

                const SizedBox(height: StudyHubSpacing.lg),

                // Forgot Password
                TextButton(
                  onPressed: () {
                    CustomToast.show(
                      context: context,
                      message: 'Forgot password feature coming soon!',
                      type: ToastType.info,
                    );
                  },
                  child: Text(
                    'Forgot Password?',
                    style: StudyHubTextStyles.body2.copyWith(
                      color: StudyHubColors.primaryColor,
                    ),
                  ),
                ),

                const SizedBox(height: StudyHubSpacing.lg),

                // Divider
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: StudyHubColors.gray300,
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: StudyHubSpacing.md,
                      ),
                      child: Text(
                        'or',
                        style: StudyHubTextStyles.body2.copyWith(
                          color: StudyHubColors.textSecondary,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: StudyHubColors.gray300,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: StudyHubSpacing.lg),

                // Google Sign In Button
                Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    color: StudyHubColors.surfaceColor,
                    border: Border.all(color: StudyHubColors.gray300),
                    borderRadius: StudyHubBorderRadius.md,
                    boxShadow: StudyHubShadows.small,
                  ),
                  child: TextButton(
                    onPressed: () {
                      CustomToast.show(
                        context: context,
                        message: 'Google Sign-In coming soon!',
                        type: ToastType.info,
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/google_icon.png',
                          width: 24,
                          height: 24,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.account_circle_outlined,
                              color: StudyHubColors.textSecondary,
                            );
                          },
                        ),
                        const SizedBox(width: StudyHubSpacing.md),
                        Text(
                          'Continue with Google',
                          style: StudyHubTextStyles.button.copyWith(
                            color: StudyHubColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: StudyHubSpacing.xxxl),

                // Sign Up Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: StudyHubTextStyles.body2.copyWith(
                        color: StudyHubColors.textSecondary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        CustomToast.show(
                          context: context,
                          message: 'Sign up feature coming soon!',
                          type: ToastType.info,
                        );
                      },
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 0),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        'Sign Up',
                        style: StudyHubTextStyles.body2.copyWith(
                          color: StudyHubColors.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
