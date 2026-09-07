import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

/// PomodoroTimerWidget - Full-featured Pomodoro timer with group sync
///
/// Features:
/// - 25-minute study sessions with 5-minute breaks
/// - Large circular progress indicator
/// - Start/Pause/Reset controls
/// - Session counter (0/4 today)
/// - Group study sync option
/// - Break reminders
/// - Daily goal tracking (4 sessions)
/// - Customizable durations
/// - Statistics tracking
class PomodoroTimerWidget extends StatefulWidget {
  final bool isGroupMode;
  final String? groupName;
  final Function(bool isStudying)? onStatusChange;

  const PomodoroTimerWidget({
    super.key,
    this.isGroupMode = false,
    this.groupName,
    this.onStatusChange,
  });

  @override
  State<PomodoroTimerWidget> createState() => _PomodoroTimerWidgetState();
}

class _PomodoroTimerWidgetState extends State<PomodoroTimerWidget>
    with TickerProviderStateMixin {
  late Timer _timer;
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;

  // Timer states
  bool _isRunning = false;
  bool _isBreak = false;
  bool _isPaused = false;

  // Time settings (in minutes)
  int _studyDuration = 25;
  int _breakDuration = 5;
  int _longBreakDuration = 15;

  // Current session
  int _currentMinutes = 25;
  int _currentSeconds = 0;
  int _completedSessions = 0;
  int _totalSessionsToday = 0;

  // Statistics
  int _totalSessions = 0;
  int _totalStudyMinutes = 0;
  int _currentStreak = 0;

  // Break counter for long break
  int _breakCount = 0;

  @override
  void initState() {
    super.initState();
    _initializeTimer();
    _loadStats();
  }

  @override
  void dispose() {
    _timer.cancel();
    _animationController.dispose();
    super.dispose();
  }

  void _initializeTimer() {
    _animationController = AnimationController(
      duration: Duration(minutes: _studyDuration),
      vsync: this,
    );

    _progressAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.linear,
    ));

    _resetTimer();
  }

  void _loadStats() {
    // Load from local storage (demo data for now)
    setState(() {
      _totalSessions = 24;
      _totalStudyMinutes = 600; // 10 hours
      _currentStreak = 3;
      _totalSessionsToday = 2;
      _completedSessions = 2;
    });
  }

  void _resetTimer() {
    setState(() {
      _currentMinutes = _isBreak ? _getBreakDuration() : _studyDuration;
      _currentSeconds = 0;
      _isRunning = false;
      _isPaused = false;
    });
    _animationController.reset();
  }

  void _startTimer() {
    if (!_isRunning) {
      setState(() {
        _isRunning = true;
        _isPaused = false;
      });

      widget.onStatusChange?.call(!_isBreak);

      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() {
          if (_currentSeconds > 0) {
            _currentSeconds--;
          } else if (_currentMinutes > 0) {
            _currentMinutes--;
            _currentSeconds = 59;
          } else {
            _completeSession();
          }
        });

        // Update progress animation
        final totalSeconds = (_isBreak ? _getBreakDuration() : _studyDuration) * 60;
        final remainingSeconds = _currentMinutes * 60 + _currentSeconds;
        _animationController.value = remainingSeconds / totalSeconds;
      });

      _animationController.forward();
    }
  }

  void _pauseTimer() {
    setState(() {
      _isRunning = false;
      _isPaused = true;
    });
    _timer.cancel();
    _animationController.stop();
    widget.onStatusChange?.call(false);
  }

  void _resumeTimer() {
    _startTimer();
  }

  void _stopTimer() {
    _timer.cancel();
    _animationController.reset();
    _resetTimer();
    widget.onStatusChange?.call(false);
  }

  void _completeSession() {
    _timer.cancel();
    _animationController.reset();

    setState(() {
      _isRunning = false;
      _isPaused = false;

      if (!_isBreak) {
        // Study session completed
        _completedSessions++;
        _totalSessions++;
        _totalStudyMinutes += _studyDuration;
        _totalSessionsToday++;

        // Check if daily goal reached
        if (_totalSessionsToday >= 4) {
          _showAchievementDialog('Daily Goal Reached! 🎉', 'You completed 4 Pomodoro sessions today!');
        }

        // Start break
        _isBreak = true;
        _breakCount++;
        _currentMinutes = _getBreakDuration();
        _currentSeconds = 0;

        // Auto-start break
        Future.delayed(const Duration(seconds: 1), _startTimer);
      } else {
        // Break completed
        _isBreak = false;
        _currentMinutes = _studyDuration;
        _currentSeconds = 0;

        // Check for long break (every 4 sessions)
        if (_breakCount >= 4) {
          _breakCount = 0;
          _currentMinutes = _longBreakDuration;
          _showBreakDialog('Time for a long break! 🛋️', 'Take 15 minutes to relax.');
        } else {
          _showBreakDialog('Break time over!', 'Ready to continue studying?');
        }
      }
    });

    widget.onStatusChange?.call(false);
  }

  int _getBreakDuration() {
    return _breakCount >= 4 ? _longBreakDuration : _breakDuration;
  }

  void _showAchievementDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Great!'),
          ),
        ],
      ),
    );
  }

  void _showBreakDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _startTimer();
            },
            child: Text('Continue'),
          ),
        ],
      ),
    );
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('Pomodoro Settings'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDurationSetting('Study Duration', _studyDuration, (value) {
                setState(() => _studyDuration = value);
              }),
              _buildDurationSetting('Short Break', _breakDuration, (value) {
                setState(() => _breakDuration = value);
              }),
              _buildDurationSetting('Long Break', _longBreakDuration, (value) {
                setState(() => _longBreakDuration = value);
              }),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                this.setState(() {});
                Navigator.of(context).pop();
              },
              child: Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDurationSetting(String label, int currentValue, Function(int) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label),
        Row(
          children: [
            IconButton(
              icon: Icon(Icons.remove),
              onPressed: currentValue > 1 ? () => onChanged(currentValue - 1) : null,
            ),
            Text('$currentValue min'),
            IconButton(
              icon: Icon(Icons.add),
              onPressed: currentValue < 60 ? () => onChanged(currentValue + 1) : null,
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_isBreak ? _getBreakDuration() * 60 : _studyDuration * 60) -
        (_currentMinutes * 60 + _currentSeconds);
    final totalSeconds = (_isBreak ? _getBreakDuration() : _studyDuration) * 60;
    final progressValue = progress / totalSeconds;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          // Header with title and settings
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.isGroupMode ? 'Group Study' : 'Pomodoro Timer',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              IconButton(
                icon: Icon(Icons.settings, size: 20),
                onPressed: _showSettingsDialog,
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
              ),
            ],
          ),

          if (widget.groupName != null)
            Text(
              widget.groupName!,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),

          SizedBox(height: 20),

          // Circular Progress Timer
          Container(
            width: 200,
            height: 200,
            child: Stack(
              children: [
                // Background circle
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isBreak ? Color(0xFF10B981) : Color(0xFFEF4444),
                    boxShadow: [
                      BoxShadow(
                        color: (_isBreak ? Color(0xFF10B981) : Color(0xFFEF4444)).withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                ),

                // Progress circle
                SizedBox(
                  width: 200,
                  height: 200,
                  child: CircularProgressIndicator(
                    value: progressValue,
                    strokeWidth: 8,
                    backgroundColor: Colors.white.withOpacity(0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),

                // Center content
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${_currentMinutes.toString().padLeft(2, '0')}:${_currentSeconds.toString().padLeft(2, '0')}',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        _isBreak ? 'Break Time' : 'Study Time',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 24),

          // Control Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              if (_isRunning)
                _buildControlButton(
                  Icons.pause,
                  'Pause',
                  _pauseTimer,
                  Color(0xFFF59E0B),
                )
              else if (_isPaused)
                _buildControlButton(
                  Icons.play_arrow,
                  'Resume',
                  _resumeTimer,
                  Color(0xFF10B981),
                )
              else
                _buildControlButton(
                  Icons.play_arrow,
                  'Start',
                  _startTimer,
                  Color(0xFF10B981),
                ),

              _buildControlButton(
                Icons.stop,
                'Stop',
                _stopTimer,
                Color(0xFFEF4444),
              ),
            ],
          ),

          SizedBox(height: 24),

          // Session Stats
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('Today', '$_totalSessionsToday/4', Color(0xFF6366F1)),
              _buildStatItem('Completed', '$_completedSessions', Color(0xFF10B981)),
              _buildStatItem('Total', '$_totalSessions', Color(0xFFF59E0B)),
            ],
          ),

          SizedBox(height: 16),

          // Group sync indicator
          if (widget.isGroupMode)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Color(0xFF6366F1).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.people, size: 16, color: Color(0xFF6366F1)),
                  SizedBox(width: 8),
                  Text(
                    '5 members studying',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6366F1),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon, String label, VoidCallback onPressed, Color color) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(icon, color: Colors.white),
            onPressed: onPressed,
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
