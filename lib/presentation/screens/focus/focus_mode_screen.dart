import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// FocusModeScreen - Pomodoro timer for focused study sessions
///
/// Features:
/// - 25-minute focus sessions with 5-minute breaks
/// - Visual countdown timer
/// - Play/pause/reset controls
/// - Session completion notifications
/// - Study streak tracking
class FocusModeScreen extends StatefulWidget {
  const FocusModeScreen({super.key});

  @override
  State<FocusModeScreen> createState() => _FocusModeScreenState();
}

class _FocusModeScreenState extends State<FocusModeScreen> with TickerProviderStateMixin {
  int totalSeconds = 25 * 60; // 25 minutes
  int remainingSeconds = 25 * 60;
  Timer? timer;
  bool isRunning = false;
  bool isBreak = false;
  int completedSessions = 0;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _setupPulseAnimation();
  }

  @override
  void dispose() {
    timer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  void _setupPulseAnimation() {
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));

    _pulseController.repeat(reverse: true);
  }

  void startTimer() {
    setState(() => isRunning = true);
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() => remainingSeconds--);
      } else {
        timer.cancel();
        _onTimerComplete();
      }
    });
  }

  void pauseTimer() {
    timer?.cancel();
    setState(() => isRunning = false);
  }

  void resetTimer() {
    timer?.cancel();
    setState(() {
      isRunning = false;
      remainingSeconds = totalSeconds;
    });
  }

  void _onTimerComplete() {
    setState(() {
      isRunning = false;
      isBreak = !isBreak;
      if (!isBreak) {
        completedSessions++;
      }
      totalSeconds = isBreak ? 5 * 60 : 25 * 60; // 5 min break or 25 min focus
      remainingSeconds = totalSeconds;
    });

    // Show completion dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isBreak ? "Time for a break! ☕" : "Focus session complete! 🎉"),
        content: Text(isBreak
          ? "Great work! Take a 5-minute break to recharge."
          : "Excellent! You've completed $completedSessions focus session${completedSessions == 1 ? '' : 's'} today."),
        actions: [
          TextButton(
            child: Text(isBreak ? "Start Break" : "Start Next Session"),
            onPressed: () {
              Navigator.of(context).pop();
              startTimer();
            },
          ),
        ],
      ),
    );
  }

  String get timerDisplay {
    int minutes = remainingSeconds ~/ 60;
    int seconds = remainingSeconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  String get sessionInfo {
    return isBreak ? "Break Time" : "Focus Session";
  }

  Color get backgroundColor {
    return isBreak ? const Color(0xFF10B981) : const Color(0xFFF59E0B);
  }

  Color get textColor {
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          sessionInfo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: textColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Session Progress Indicator
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                "$completedSessions session${completedSessions == 1 ? '' : 's'} completed",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textColor.withOpacity(0.9),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Circular Timer
            AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: isRunning ? _pulseAnimation.value : 1.0,
                  child: Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 8,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        timerDisplay,
                        style: TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          fontFeatures: [const FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 60),

            // Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildControlButton(
                  icon: Icons.refresh,
                  onPressed: resetTimer,
                  tooltip: "Reset Timer",
                ),
                const SizedBox(width: 20),
                _buildControlButton(
                  icon: isRunning ? Icons.pause : Icons.play_arrow,
                  onPressed: isRunning ? pauseTimer : startTimer,
                  isPrimary: true,
                  tooltip: isRunning ? "Pause" : "Start",
                ),
                const SizedBox(width: 20),
                _buildControlButton(
                  icon: Icons.skip_next,
                  onPressed: _onTimerComplete,
                  tooltip: "Skip to Next",
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Motivational Text
            Text(
              isBreak ? "Relax and recharge" : "Stay focused, you got this!",
              style: TextStyle(
                fontSize: 18,
                color: textColor.withOpacity(0.9),
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 20),

            // Progress Ring
            SizedBox(
              width: 200,
              height: 200,
              child: CircularProgressIndicator(
                value: (totalSeconds - remainingSeconds) / totalSeconds,
                strokeWidth: 8,
                backgroundColor: Colors.white.withOpacity(0.2),
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ).animate().fadeIn(),
          ],
        ),
      ).animate().fadeIn(duration: 300.ms),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    bool isPrimary = false,
    String? tooltip,
  }) {
    return Tooltip(
      message: tooltip ?? "",
      child: Container(
        width: isPrimary ? 80 : 60,
        height: isPrimary ? 80 : 60,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: IconButton(
          icon: Icon(
            icon,
            size: isPrimary ? 40 : 28,
            color: backgroundColor,
          ),
          onPressed: onPressed,
        ),
      ),
    ).animate().scale(
      duration: 200.ms,
      curve: Curves.easeOut,
    );
  }
}
