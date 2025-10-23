import 'package:flutter/material.dart';

enum ButtonVariant { primary, secondary, tertiary, destructive, ghost }

enum ButtonSize { small, medium, large }

class StudyHubColors {
  // Primary Colors - Updated to match prompt
  static const Color primaryColor = Color(0xFF5B6EFF);
  static const Color secondaryColor = Color(0xFF9D8CFF);
  static const Color accentColor = Color(0xFF6C63FF);

  // Background Colors - Updated to match prompt
  static const Color backgroundLight = Color(0xFFEEF1FF);
  static const Color backgroundDark = Color(0xFF1A1A2E);
  static const Color surfaceColor = Color(0xFFFAFAFA);
  static const Color surfaceDark = Color(0xFF2D2D3A);

  // Text Colors - Updated to match prompt
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color textInverse = Color(0xFFFAFAFA);
  static const Color textDarkPrimary = Color(0xFFEEF1FF);

  // Status Colors - Updated to match prompt
  static const Color successColor = Color(0xFF10B981);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color infoColor = Color(0xFF3B82F6);

  // Neutral Colors (keeping existing grays)
  static const Color gray50 = Color(0xFFF9FAFB);
  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray300 = Color(0xFFD1D5DB);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray600 = Color(0xFF4B5563);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray800 = Color(0xFF1F2937);
  static const Color gray900 = Color(0xFF111827);

  // Gradient Colors - Updated to match prompt
  static const List<Color> primaryGradientColors = [primaryColor, secondaryColor];
  static const List<Color> aiGradientColors = [Color(0xFF6C63FF), secondaryColor];
  static const List<Color> successGradientColors = [successColor, Color(0xFF059669)];
  static const List<Color> errorGradientColors = [errorColor, Color(0xFFDC2626)];
}

class StudyHubGradients {
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: StudyHubColors.primaryGradientColors,
  );

  static const LinearGradient aiGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: StudyHubColors.aiGradientColors,
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: StudyHubColors.successGradientColors,
  );

  static const LinearGradient errorGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: StudyHubColors.errorGradientColors,
  );
}

class StudyHubTextStyles {
  // Headlines 
  static TextStyle get headline1 => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: StudyHubColors.textPrimary,
        height: 1.2,
      );

  static TextStyle get headline2 => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: StudyHubColors.textPrimary,
        height: 1.25,
      );

  static TextStyle get headline3 => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: StudyHubColors.textPrimary,
        height: 1.3,
      );

  static TextStyle get headline4 => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: StudyHubColors.textPrimary,
        height: 1.35,
      );

  static TextStyle get headline5 => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: StudyHubColors.textPrimary,
        height: 1.4,
      );

  static TextStyle get headline6 => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: StudyHubColors.textPrimary,
        height: 1.45,
      );

  // Body Text
  static TextStyle get body1 => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: StudyHubColors.textPrimary,
        height: 1.5,
      );

  static TextStyle get body2 => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: StudyHubColors.textSecondary,
        height: 1.5,
      );

  static TextStyle get body3 => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: StudyHubColors.textSecondary,
        height: 1.5,
      );

  // Special Text
  static TextStyle get button => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: StudyHubColors.textInverse,
        height: 1.4,
      );

  static TextStyle get label => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: StudyHubColors.textPrimary,
        height: 1.3,
      );

  static TextStyle get caption => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: StudyHubColors.textSecondary,
        height: 1.4,
      );

  static TextStyle get overline => const TextStyle(
        fontFamily: 'Poppins',
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: StudyHubColors.textTertiary,
        height: 1.2,
        letterSpacing: 1.5,
      );
}

class StudyHubShadows {
  static const List<BoxShadow> small = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> medium = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> large = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> extraLarge = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 24,
      offset: Offset(0, 12),
    ),
  ];
}

class StudyHubBorderRadius {
  static const BorderRadius xs = BorderRadius.all(Radius.circular(4));
  static const BorderRadius sm = BorderRadius.all(Radius.circular(8));
  static const BorderRadius md = BorderRadius.all(Radius.circular(12));
  static const BorderRadius lg = BorderRadius.all(Radius.circular(16));
  static const BorderRadius xl = BorderRadius.all(Radius.circular(24));
  static const BorderRadius full = BorderRadius.all(Radius.circular(32));
  static const BorderRadius card = BorderRadius.all(Radius.circular(16));
  static const BorderRadius button = BorderRadius.all(Radius.circular(12));
  static const BorderRadius medium = BorderRadius.all(Radius.circular(12));
}

class StudyHubSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double xxxl = 64;
}

class StudyHubDimensions {
  static const double iconSmall = 16;
  static const double iconMedium = 20;
  static const double iconLarge = 24;
  static const double iconExtraLarge = 32;

  static const double buttonHeightSmall = 40;
  static const double buttonHeightMedium = 48;
  static const double buttonHeightLarge = 56;

  static const double appBarHeight = 56;
  static const double bottomNavHeight = 80;
  static const double cardPadding = 16;
  static const double screenPadding = 16;
  static const double sectionSpacing = 24;
}

class StudyHubAnimations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);

  static const Curve easeInOut = Curves.easeInOut;
  static const Curve easeOut = Curves.easeOut;
  static const Curve bounceOut = Curves.bounceOut;
  static const Curve elasticOut = Curves.elasticOut;
}

// Light Theme - Updated to match prompt requirements
class StudyHubTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: StudyHubColors.primaryColor,
        secondary: StudyHubColors.secondaryColor,
        surface: StudyHubColors.surfaceColor,
        background: StudyHubColors.backgroundLight,
        error: StudyHubColors.errorColor,
        onPrimary: StudyHubColors.textInverse,
        onSecondary: StudyHubColors.textPrimary,
        onSurface: StudyHubColors.textPrimary,
        onBackground: StudyHubColors.textPrimary,
        onError: StudyHubColors.textInverse,
      ),

      textTheme: TextTheme(
        headlineLarge: StudyHubTextStyles.headline1,
        headlineMedium: StudyHubTextStyles.headline2,
        headlineSmall: StudyHubTextStyles.headline3,
        titleLarge: StudyHubTextStyles.headline4,
        titleMedium: StudyHubTextStyles.headline5,
        titleSmall: StudyHubTextStyles.headline6,
        bodyLarge: StudyHubTextStyles.body1,
        bodyMedium: StudyHubTextStyles.body2,
        bodySmall: StudyHubTextStyles.body3,
        labelLarge: StudyHubTextStyles.button,
        labelMedium: StudyHubTextStyles.label,
        labelSmall: StudyHubTextStyles.caption,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: StudyHubColors.primaryColor,
          foregroundColor: StudyHubColors.textInverse,
          textStyle: StudyHubTextStyles.button,
          shape: RoundedRectangleBorder(
            borderRadius: StudyHubBorderRadius.md,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: StudyHubColors.primaryColor,
          textStyle: StudyHubTextStyles.button,
          side: const BorderSide(color: StudyHubColors.primaryColor),
          shape: RoundedRectangleBorder(
            borderRadius: StudyHubBorderRadius.md,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),

      cardTheme: CardThemeData(
        color: StudyHubColors.surfaceColor,
        shadowColor: Colors.black.withValues(alpha: 0.1),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: StudyHubBorderRadius.lg,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: StudyHubColors.surfaceColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 24,
        ),
        border: OutlineInputBorder(
          borderRadius: StudyHubBorderRadius.md,
          borderSide: const BorderSide(color: StudyHubColors.textSecondary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: StudyHubBorderRadius.md,
          borderSide: const BorderSide(color: StudyHubColors.textSecondary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: StudyHubBorderRadius.md,
          borderSide: const BorderSide(color: StudyHubColors.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: StudyHubBorderRadius.md,
          borderSide: const BorderSide(color: StudyHubColors.errorColor, width: 2),
        ),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: StudyHubColors.primaryColor,
        foregroundColor: StudyHubColors.textInverse,
        elevation: 0,
        centerTitle: true,
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: StudyHubColors.surfaceColor,
        selectedItemColor: StudyHubColors.primaryColor,
        unselectedItemColor: StudyHubColors.textSecondary,
        selectedLabelStyle: StudyHubTextStyles.caption.copyWith(
          color: StudyHubColors.primaryColor,
        ),
        unselectedLabelStyle: StudyHubTextStyles.caption.copyWith(
          color: StudyHubColors.textSecondary,
        ),
        elevation: 8,
      ),
    );
  }

  // Dark Theme - Updated to match prompt
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.dark(
        primary: StudyHubColors.primaryColor,
        secondary: StudyHubColors.secondaryColor,
        surface: StudyHubColors.surfaceDark,
        background: StudyHubColors.backgroundDark,
        error: StudyHubColors.errorColor,
        onPrimary: StudyHubColors.textInverse,
        onSecondary: StudyHubColors.textDarkPrimary,
        onSurface: StudyHubColors.textDarkPrimary,
        onBackground: StudyHubColors.textDarkPrimary,
        onError: StudyHubColors.textInverse,
      ),

      textTheme: TextTheme(
        headlineLarge: StudyHubTextStyles.headline1,
        headlineMedium: StudyHubTextStyles.headline2,
        headlineSmall: StudyHubTextStyles.headline3,
        titleLarge: StudyHubTextStyles.headline4,
        titleMedium: StudyHubTextStyles.headline5,
        titleSmall: StudyHubTextStyles.headline6,
        bodyLarge: StudyHubTextStyles.body1,
        bodyMedium: StudyHubTextStyles.body2,
        bodySmall: StudyHubTextStyles.body3,
        labelLarge: StudyHubTextStyles.button,
        labelMedium: StudyHubTextStyles.label,
        labelSmall: StudyHubTextStyles.caption,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: StudyHubColors.primaryColor,
          foregroundColor: StudyHubColors.textInverse,
          textStyle: StudyHubTextStyles.button,
          shape: RoundedRectangleBorder(
            borderRadius: StudyHubBorderRadius.md,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),

      cardTheme: CardThemeData(
        color: StudyHubColors.surfaceDark,
        shadowColor: Colors.black.withValues(alpha: 0.3),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: StudyHubBorderRadius.lg,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: StudyHubColors.surfaceDark,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 24,
        ),
        border: OutlineInputBorder(
          borderRadius: StudyHubBorderRadius.md,
          borderSide: const BorderSide(color: StudyHubColors.textSecondary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: StudyHubBorderRadius.md,
          borderSide: const BorderSide(color: StudyHubColors.textSecondary),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: StudyHubBorderRadius.md,
          borderSide: const BorderSide(color: StudyHubColors.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: StudyHubBorderRadius.md,
          borderSide: const BorderSide(color: StudyHubColors.errorColor, width: 2),
        ),
      ),

      appBarTheme: const AppBarTheme(
        backgroundColor: StudyHubColors.backgroundDark,
        foregroundColor: StudyHubColors.textDarkPrimary,
        elevation: 0,
        centerTitle: true,
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: StudyHubColors.surfaceDark,
        selectedItemColor: StudyHubColors.primaryColor,
        unselectedItemColor: StudyHubColors.textSecondary,
        selectedLabelStyle: StudyHubTextStyles.caption.copyWith(
          color: StudyHubColors.primaryColor,
        ),
        unselectedLabelStyle: StudyHubTextStyles.caption.copyWith(
          color: StudyHubColors.textSecondary,
        ),
        elevation: 8,
      ),
    );
  }
}
