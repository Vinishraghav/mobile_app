import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

/// AudioService - Voice message recording and playback
///
/// Features:
/// - Record audio messages (15-60 seconds)
/// - Play/pause controls with waveform
/// - Duration display and progress tracking
/// - Delete recordings
/// - Playback speed control (1x, 1.5x, 2x)
/// - Demo implementation (replace with actual audio package)
class AudioService {
  static const int maxRecordingDuration = 60; // seconds
  static const int minRecordingDuration = 1; // seconds

  // Recording state
  bool _isRecording = false;
  bool _isPlaying = false;
  String? _currentRecordingPath;
  int _recordingDuration = 0;
  int _playbackPosition = 0;
  double _playbackSpeed = 1.0;

  // Callbacks
  Function(bool)? _onRecordingStateChange;
  Function(int)? _onRecordingDurationChange;
  Function(bool)? _onPlaybackStateChange;
  Function(int)? _onPlaybackPositionChange;
  Function(double)? _onPlaybackSpeedChange;

  // Demo waveform data (replace with actual audio analysis)
  List<double> _waveformData = [];

  // Initialize service
  void initialize({
    Function(bool)? onRecordingStateChange,
    Function(int)? onRecordingDurationChange,
    Function(bool)? onPlaybackStateChange,
    Function(int)? onPlaybackPositionChange,
    Function(double)? onPlaybackSpeedChange,
  }) {
    _onRecordingStateChange = onRecordingStateChange;
    _onRecordingDurationChange = onRecordingDurationChange;
    _onPlaybackStateChange = onPlaybackStateChange;
    _onPlaybackPositionChange = onPlaybackPositionChange;
    _onPlaybackSpeedChange = onPlaybackSpeedChange;
  }

  // Recording methods
  Future<bool> startRecording() async {
    if (_isRecording) return false;

    try {
      // Get temporary directory for recording
      final tempDir = await getTemporaryDirectory();
      _currentRecordingPath = '${tempDir.path}/voice_message_${DateTime.now().millisecondsSinceEpoch}.m4a';

      // In a real implementation, use a proper audio recording package like:
      // - record: ^4.4.0
      // - flutter_sound: ^9.2.13
      // - just_audio: ^0.9.32

      _isRecording = true;
      _recordingDuration = 0;
      _waveformData = [];

      // Simulate recording timer
      Timer.periodic(Duration(seconds: 1), (timer) {
        if (!_isRecording) {
          timer.cancel();
          return;
        }

        _recordingDuration++;
        _generateWaveformData();

        _onRecordingDurationChange?.call(_recordingDuration);

        if (_recordingDuration >= maxRecordingDuration) {
          stopRecording();
        }
      });

      _onRecordingStateChange?.call(true);
      return true;
    } catch (e) {
      print('Error starting recording: $e');
      return false;
    }
  }

  Future<String?> stopRecording() async {
    if (!_isRecording) return null;

    try {
      _isRecording = false;
      _onRecordingStateChange?.call(false);

      // In real implementation, stop the actual recording
      // await _audioRecorder.stop();

      final filePath = _currentRecordingPath;
      _currentRecordingPath = null;

      return filePath;
    } catch (e) {
      print('Error stopping recording: $e');
      return null;
    }
  }

  bool get isRecording => _isRecording;
  int get recordingDuration => _recordingDuration;

  // Playback methods
  Future<bool> playAudio(String filePath, {double speed = 1.0}) async {
    if (_isPlaying) return false;

    try {
      _playbackSpeed = speed;
      _isPlaying = true;
      _playbackPosition = 0;

      // In real implementation, use audio player:
      // final player = AudioPlayer();
      // await player.setFilePath(filePath);
      // await player.setSpeed(speed);
      // player.positionStream.listen((position) {
      //   _playbackPosition = position.inSeconds;
      //   _onPlaybackPositionChange?.call(_playbackPosition);
      // });

      // Simulate playback
      const totalDuration = 30; // seconds (demo)
      int played = 0;

      Timer.periodic(Duration(milliseconds: (1000 / speed).round()), (timer) {
        if (!_isPlaying) {
          timer.cancel();
          return;
        }

        played++;
        _playbackPosition = (played * 1000 / speed).round();

        _onPlaybackPositionChange?.call(_playbackPosition);

        if (played >= totalDuration * (1000 / speed).round()) {
          _isPlaying = false;
          _onPlaybackStateChange?.call(false);
          timer.cancel();
        }
      });

      _onPlaybackStateChange?.call(true);
      return true;
    } catch (e) {
      print('Error playing audio: $e');
      return false;
    }
  }

  Future<bool> pauseAudio() async {
    if (!_isPlaying) return false;

    try {
      _isPlaying = false;
      _onPlaybackStateChange?.call(false);

      // In real implementation: await _audioPlayer.pause();
      return true;
    } catch (e) {
      print('Error pausing audio: $e');
      return false;
    }
  }

  Future<bool> resumeAudio() async {
    if (_isPlaying) return false;

    try {
      _isPlaying = true;
      _onPlaybackStateChange?.call(true);

      // In real implementation: await _audioPlayer.resume();
      return true;
    } catch (e) {
      print('Error resuming audio: $e');
      return false;
    }
  }

  Future<bool> stopAudio() async {
    if (!_isPlaying) return false;

    try {
      _isPlaying = false;
      _playbackPosition = 0;
      _onPlaybackStateChange?.call(false);
      _onPlaybackPositionChange?.call(0);

      // In real implementation: await _audioPlayer.stop();
      return true;
    } catch (e) {
      print('Error stopping audio: $e');
      return false;
    }
  }

  bool get isPlaying => _isPlaying;
  int get playbackPosition => _playbackPosition;
  double get playbackSpeed => _playbackSpeed;

  // Playback speed control
  void setPlaybackSpeed(double speed) {
    if (speed >= 0.5 && speed <= 2.0) {
      _playbackSpeed = speed;
      _onPlaybackSpeedChange?.call(speed);

      // In real implementation: _audioPlayer.setSpeed(speed);
    }
  }

  // Waveform generation (demo)
  void _generateWaveformData() {
    // Generate demo waveform data (replace with actual audio analysis)
    _waveformData = List.generate(50, (index) {
      return (0.1 + 0.9 * (DateTime.now().millisecondsSinceEpoch % 100) / 100);
    });
  }

  List<double> get waveformData => _waveformData;

  // File management
  Future<bool> deleteRecording(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      print('Error deleting recording: $e');
      return false;
    }
  }

  // Utility methods
  String formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  bool canCancelRecording() {
    return _recordingDuration < minRecordingDuration;
  }

  bool canSendRecording() {
    return _recordingDuration >= minRecordingDuration && _recordingDuration <= maxRecordingDuration;
  }

  // Cleanup
  void dispose() {
    if (_isRecording) {
      stopRecording();
    }
    if (_isPlaying) {
      stopAudio();
    }
  }
}
