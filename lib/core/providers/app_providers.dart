import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Simplified App State
final appStateProvider = StateNotifierProvider<AppStateNotifier, AppState>((ref) {
  return AppStateNotifier(ref);
});

class AppState {
  final bool isLoading;
  final String? error;
  final bool isInitialized;
  final String? currentUser;
  final AppSettings settings;

  const AppState({
    this.isLoading = false,
    this.error,
    this.isInitialized = false,
    this.currentUser,
    this.settings = const AppSettings(),
  });

  AppState copyWith({
    bool? isLoading,
    String? error,
    bool? isInitialized,
    String? currentUser,
    AppSettings? settings,
  }) {
    return AppState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      isInitialized: isInitialized ?? this.isInitialized,
      currentUser: currentUser ?? this.currentUser,
      settings: settings ?? this.settings,
    );
  }
}

class AppStateNotifier extends StateNotifier<AppState> {
  final Ref ref;

  AppStateNotifier(this.ref) : super(const AppState()) {
    _initialize();
  }

  Future<void> _initialize() async {
    state = state.copyWith(isLoading: true);

    try {
      // Load settings from storage
      final prefs = await SharedPreferences.getInstance();
      final settings = AppSettings(
        userId: prefs.getString('userId') ?? '',
        themeMode: ThemeMode.values[prefs.getInt('themeMode') ?? 2],
        notificationsEnabled: prefs.getBool('notificationsEnabled') ?? true,
        emailNotifications: prefs.getBool('emailNotifications') ?? true,
        language: prefs.getString('language') ?? 'en',
        isOnboardingComplete: prefs.getBool('isOnboardingComplete') ?? false,
        hapticFeedback: prefs.getBool('hapticFeedback') ?? true,
        autoPlayVideos: prefs.getBool('autoPlayVideos') ?? false,
        fontSize: prefs.getInt('fontSize') ?? 14,
      );

      state = state.copyWith(
        isInitialized: true,
        settings: settings,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }

  void setError(String? error) {
    state = state.copyWith(error: error);
  }

  void setCurrentUser(String? user) {
    state = state.copyWith(currentUser: user);
  }

  void updateSettings(AppSettings settings) {
    state = state.copyWith(settings: settings);
    _saveSettings(settings);
  }

  Future<void> _saveSettings(AppSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', settings.userId);
    await prefs.setInt('themeMode', settings.themeMode.index);
    await prefs.setBool('notificationsEnabled', settings.notificationsEnabled);
    await prefs.setBool('emailNotifications', settings.emailNotifications);
    await prefs.setString('language', settings.language);
    await prefs.setBool('isOnboardingComplete', settings.isOnboardingComplete);
    await prefs.setBool('hapticFeedback', settings.hapticFeedback);
    await prefs.setBool('autoPlayVideos', settings.autoPlayVideos);
    await prefs.setInt('fontSize', settings.fontSize);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

class AppSettings {
  final String userId;
  final ThemeMode themeMode;
  final bool notificationsEnabled;
  final bool emailNotifications;
  final String language;
  final bool isOnboardingComplete;
  final bool hapticFeedback;
  final bool autoPlayVideos;
  final int fontSize;

  const AppSettings({
    this.userId = '',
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
