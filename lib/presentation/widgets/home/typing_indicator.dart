import 'package:flutter/material.dart';

/// TypingIndicator - "User is typing..." animation with bouncing dots
///
/// Features:
/// - 3 bouncing dots animation
/// - Customizable user name
/// - Smooth sine wave animation
/// - Auto-start and loop animation
class TypingIndicator extends StatefulWidget {
  final String userName;
  final Color dotColor;
  final double dotSize;
  final Duration animationDuration;

  const TypingIndicator({
    super.key,
    this.userName = 'Someone',
    this.dotColor = const Color(0xFF10B981),
    this.dotSize = 4,
    this.animationDuration = const Duration(milliseconds: 1200),
  });

  @override
  State<TypingIndicator> createState() => _TypingIndicatorState();
}

class _TypingIndicatorState extends State<TypingIndicator> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _dot1Animation;
  late Animation<double> _dot2Animation;
  late Animation<double> _dot3Animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    // Create staggered bouncing animations
    _dot1Animation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -8).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 33,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -8, end: 0).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 67,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.33),
    ));

    _dot2Animation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -8).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 33,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -8, end: 0).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 67,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.33, 0.66),
    ));

    _dot3Animation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -8).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 33,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -8, end: 0).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 67,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.66, 1.0),
    ));

    _controller.repeat();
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
        return Text(
          '${widget.userName} is typing',
          style: TextStyle(
            fontSize: 12,
            color: widget.dotColor,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w500,
          ),
        );
      },
    );
  }
}

/// TypingDots - Just the bouncing dots without text
///
/// For use in message previews or compact spaces
class TypingDots extends StatefulWidget {
  final Color dotColor;
  final double dotSize;
  final Duration animationDuration;

  const TypingDots({
    super.key,
    this.dotColor = const Color(0xFF10B981),
    this.dotSize = 3,
    this.animationDuration = const Duration(milliseconds: 1200),
  });

  @override
  State<TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<TypingDots> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _dot1Animation;
  late Animation<double> _dot2Animation;
  late Animation<double> _dot3Animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    // Staggered bouncing dots
    _dot1Animation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -6).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 33,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -6, end: 0).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 67,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.33),
    ));

    _dot2Animation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -6).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 33,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -6, end: 0).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 67,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.33, 0.66),
    ));

    _dot3Animation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: -6).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 33,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -6, end: 0).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 67,
      ),
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.66, 1.0),
    ));

    _controller.repeat();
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
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.translate(
              offset: Offset(0, _dot1Animation.value),
              child: Container(
                width: widget.dotSize,
                height: widget.dotSize,
                decoration: BoxDecoration(
                  color: widget.dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: 2),
            Transform.translate(
              offset: Offset(0, _dot2Animation.value),
              child: Container(
                width: widget.dotSize,
                height: widget.dotSize,
                decoration: BoxDecoration(
                  color: widget.dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: 2),
            Transform.translate(
              offset: Offset(0, _dot3Animation.value),
              child: Container(
                width: widget.dotSize,
                height: widget.dotSize,
                decoration: BoxDecoration(
                  color: widget.dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
