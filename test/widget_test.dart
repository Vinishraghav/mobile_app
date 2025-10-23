// StudyHub Flutter App Tests
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:studyhub_mobile/main.dart';
import 'package:studyhub_mobile/core/constants/app_strings.dart';

void main() {
  testWidgets('App smoke test - Splash screen loads', (WidgetTester tester) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(
      const ProviderScope(
        child: StudyHubApp(),
      ),
    );

    // Verify that splash screen shows app name
    expect(find.text(AppStrings.appName), findsOneWidget);
    expect(find.text(AppStrings.appTagline), findsOneWidget);
    
    // Verify loading indicator is present
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
