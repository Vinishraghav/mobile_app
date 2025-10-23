import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// StudyHubCard - Reusable card with tap effects
/// 
/// Features:
/// - Adaptive background (light/dark mode)
/// - 16px border radius
/// - Elevation shadow
/// - Tap animation (scale to 0.98)
/// - Optional gradient border for featured items
/// - Ripple effect on tap
class StudyHubCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final bool hasBorder;
  final Gradient? borderGradient;

  const StudyHubCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding,
    this.hasBorder = false,
    this.borderGradient,
  });

  @override
  State<StudyHubCard> createState() => _StudyHubCardState();
}

class _StudyHubCardState extends State<StudyHubCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    Widget cardContent = Material(
      color: Colors.transparent,
      elevation: 2,
      borderRadius: BorderRadius.circular(16),
      shadowColor: Colors.black.withOpacity(0.1),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: InkWell(
          onTap: widget.onTap,
          onTapDown: widget.onTap != null
              ? (_) => setState(() => _isPressed = true)
              : null,
          onTapUp: widget.onTap != null
              ? (_) => setState(() => _isPressed = false)
              : null,
          onTapCancel: widget.onTap != null
              ? () => setState(() => _isPressed = false)
              : null,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: widget.padding ?? const EdgeInsets.all(16),
            child: widget.child,
          ),
        ),
      ),
    );

    // Add gradient border if specified
    if (widget.hasBorder && widget.borderGradient != null) {
      cardContent = Container(
        decoration: BoxDecoration(
          gradient: widget.borderGradient,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(2), // Border width
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: cardContent,
          ),
        ),
      );
    }

    return AnimatedScale(
      scale: _isPressed ? 0.98 : 1.0,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeInOut,
      child: cardContent,
    );
  }
}
