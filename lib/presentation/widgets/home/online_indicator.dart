import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// OnlineIndicator - Pulsing green dot animation
///
/// Features:
/// - Animated pulsing green circle
/// - Smooth scale and opacity animation
/// - Configurable size and colors
/// - Auto-start animation on creation
class OnlineIndicator extends StatefulWidget {
  final double size;
  final Color activeColor;
  final Color inactiveColor;
  final bool isOnline;
  final Duration pulseDuration;

  const OnlineIndicator({
    super.key,
    this.size = 12,
    this.activeColor = const Color(0xFF10B981),
    this.inactiveColor = const Color(0xFF9CA3AF),
    this.isOnline = true,
    this.pulseDuration = const Duration(milliseconds: 1500),
  });

  @override
  State<OnlineIndicator> createState() => _OnlineIndicatorState();
}

class _OnlineIndicatorState extends State<OnlineIndicator> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.pulseDuration,
      vsync: this,
    );

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.3),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.3, end: 1.0),
        weight: 50,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _opacityAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 0.6),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.6, end: 1.0),
        weight: 50,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    // Start animation if online
    if (widget.isOnline) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(OnlineIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Restart animation if online status changed
    if (oldWidget.isOnline != widget.isOnline) {
      if (widget.isOnline) {
        _controller.repeat();
      } else {
        _controller.stop();
        _controller.value = 0.0;
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: widget.isOnline ? widget.activeColor : widget.inactiveColor,
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 2,
            ),
          ),
        );
      },
    );
  }
}

/// OnlineStatusText - Text widget with online indicator
///
/// Shows "Online" text with animated green dot
class OnlineStatusText extends StatelessWidget {
  final int onlineCount;
  final String statusText;
  final bool showCount;

  const OnlineStatusText({
    super.key,
    this.onlineCount = 0,
    this.statusText = 'online',
    this.showCount = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        OnlineIndicator(
          size: 8,
          isOnline: onlineCount > 0,
        ),
        const SizedBox(width: 4),
        Text(
          showCount && onlineCount > 0
              ? '$onlineCount $statusText'
              : statusText,
          style: TextStyle(
            fontSize: 10,
            color: onlineCount > 0 ? const Color(0xFF10B981) : const Color(0xFF9CA3AF),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
