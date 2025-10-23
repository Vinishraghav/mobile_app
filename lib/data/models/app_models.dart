import 'package:hive/hive.dart';
import 'package:flutter/material.dart';

// Temporarily disabled complex models
export 'user_model.dart';
// export 'mentor_model.dart'; // Temporarily disabled
// export 'group_model.dart'; // Temporarily disabled
// export 'challenge_model.dart'; // Temporarily disabled
// export 'learning_roadmap_model.dart'; // Temporarily disabled
@HiveType(typeId: 28)
class AppSettings extends HiveObject {
  @HiveField(0)
  final String userId;

  @HiveField(1)
  final ThemeMode themeMode;

  @HiveField(2)
  final bool notificationsEnabled;

  @HiveField(3)
  final bool emailNotifications;

  @HiveField(4)
  final String language;

  @HiveField(5)
  final bool isOnboardingComplete;

  @HiveField(6)
  final bool hapticFeedback;

  @HiveField(7)
  final bool autoPlayVideos;

  @HiveField(8)
  final int fontSize;

  AppSettings({
    required this.userId,
    this.themeMode = ThemeMode.system,
    this.notificationsEnabled = true,
    this.emailNotifications = true,
    this.language = 'en',
    this.isOnboardingComplete = false,
    this.hapticFeedback = true,
    this.autoPlayVideos = false,
    this.fontSize = 14,
  });

  AppSettings copyWith({
    String? userId,
    ThemeMode? themeMode,
    bool? notificationsEnabled,
    bool? emailNotifications,
    String? language,
    bool? isOnboardingComplete,
    bool? hapticFeedback,
    bool? autoPlayVideos,
    int? fontSize,
  }) {
    return AppSettings(
      userId: userId ?? this.userId,
      themeMode: themeMode ?? this.themeMode,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      language: language ?? this.language,
      isOnboardingComplete: isOnboardingComplete ?? this.isOnboardingComplete,
      hapticFeedback: hapticFeedback ?? this.hapticFeedback,
      autoPlayVideos: autoPlayVideos ?? this.autoPlayVideos,
      fontSize: fontSize ?? this.fontSize,
    );
  }
}
