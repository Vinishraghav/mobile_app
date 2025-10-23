import 'package:firebase_analytics/firebase_analytics.dart';

class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  AnalyticsService._internal();

  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  // Track screen views
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    await _analytics.logScreenView(
      screenName: screenName,
      screenClass: screenClass ?? screenName,
    );
  }

  // Track user actions
  Future<void> logEvent({
    required String name,
    Map<String, dynamic>? parameters,
  }) async {
    await _analytics.logEvent(
      name: name,
      parameters: parameters,
    );
  }

  // Track when user joins a group
  Future<void> logGroupJoined(String groupId, String groupName) async {
    await logEvent(
      name: 'group_joined',
      parameters: {
        'group_id': groupId,
        'group_name': groupName,
      },
    );
  }

  // Track when user sends a message
  Future<void> logMessageSent(String groupId) async {
    await logEvent(
      name: 'message_sent',
      parameters: {
        'group_id': groupId,
      },
    );
  }

  // Track when user starts a challenge
  Future<void> logChallengeStarted(String challengeId, String challengeName) async {
    await logEvent(
      name: 'challenge_started',
      parameters: {
        'challenge_id': challengeId,
        'challenge_name': challengeName,
      },
    );
  }

  // Track when user completes a challenge
  Future<void> logChallengeCompleted(String challengeId, String challengeName) async {
    await logEvent(
      name: 'challenge_completed',
      parameters: {
        'challenge_id': challengeId,
        'challenge_name': challengeName,
      },
    );
  }

  // Track AI chat usage
  Future<void> logAIChatUsed(String aiType) async {
    await logEvent(
      name: 'ai_chat_used',
      parameters: {
        'ai_type': aiType,
      },
    );
  }

  // Track video player usage
  Future<void> logVideoPlayed(String reelId, String reelTitle) async {
    await logEvent(
      name: 'video_played',
      parameters: {
        'reel_id': reelId,
        'reel_title': reelTitle,
      },
    );
  }

  // Track search usage
  Future<void> logSearchPerformed(String searchQuery) async {
    await logEvent(
      name: 'search_performed',
      parameters: {
        'search_query': searchQuery,
      },
    );
  }

  // Track user engagement
  Future<void> logUserEngagement(String action, String target) async {
    await logEvent(
      name: 'user_engagement',
      parameters: {
        'action': action,
        'target': target,
      },
    );
  }
}
