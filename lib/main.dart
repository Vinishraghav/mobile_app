import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_strings.dart';
import 'core/router/app_router.dart';
import 'data/models/group_model.dart';
import 'data/models/chat_message_model.dart';
import 'data/models/challenge_model.dart';
import 'core/utils/sample_data.dart';
import 'core/services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load(fileName: ".env");

  // Initialize Firebase first
  await Firebase.initializeApp();

  // Enable offline persistence
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
    cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
  );

  // Initialize Analytics and Crashlytics
  await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(true);
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

  // Initialize Notifications
  await NotificationService().initialize();

  // Initialize Hive for local storage
  await Hive.initFlutter();

  // Register Hive adapters
  Hive.registerAdapter(GroupModelAdapter());
  Hive.registerAdapter(ChatMessageAdapter());
  Hive.registerAdapter(ChallengeModelAdapter());

  // Open Hive boxes
  await Hive.openBox('users');
  await Hive.openBox<GroupModel>('groups');
  await Hive.openBox<ChatMessage>('chats');
  await Hive.openBox<ChallengeModel>('challenges');
  await Hive.openBox('settings');

  // Create sample data on first launch
  await SampleData.createSampleGroups();
  await SampleData.createSampleChatMessages();

  runApp(
    const ProviderScope(
      child: StudyHubApp(),
    ),
  );
}

class StudyHubApp extends StatelessWidget {
  const StudyHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
