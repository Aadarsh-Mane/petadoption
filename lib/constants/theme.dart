import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors
  static const Color primaryColor = Color(0xFF6C63FF);
  static const Color secondaryColor = Color(0xFFFF6B6B);
  static const Color accentColor = Color(0xFF4ECDC4);

  // Semantic Colors
  static const Color successColor = Color(0xFF00D9A5);
  static const Color warningColor = Color(0xFFFFA726);
  static const Color errorColor = Color(0xFFEF5350);
  static const Color infoColor = Color(0xFF42A5F5);

  // Neutral Colors
  static const Color backgroundColor = Color(0xFFF8F9FD);
  static const Color surfaceColor = Colors.white;
  static const Color cardColor = Colors.white;
  static const Color darkGray = Color(0xFF2D3436);
  static const Color mediumGray = Color(0xFF636E72);
  static const Color lightGray = Color(0xFFB2BEC3);
  static const Color borderColor = Color(0xFFE1E8ED);
  static const Color dividerColor = Color(0xFFECF0F1);

  // Pet Category Colors
  static const Color dogColor = Color(0xFF8B6F47);
  static const Color catColor = Color(0xFF5C4033);
  static const Color birdColor = Color(0xFF4CAF50);
  static const Color fishColor = Color(0xFF2196F3);
  static const Color rabbitColor = Color(0xFF9C27B0);
  static const Color otherColor = Color(0xFF607D8B);

  // Gender Colors
  static const Color maleColor = Color(0xFF64B5F6);
  static const Color femaleColor = Color(0xFFF48FB1);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryColor, Color(0xFF8B85FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondaryColor, Color(0xFFFF8787)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accentColor, Color(0xFF68E3DD)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Shadows
  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> elevatedShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> bottomNavShadow = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 20,
      offset: const Offset(0, -5),
    ),
  ];

  // Border Radius
  static const double radiusXs = 4.0;
  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusXxl = 32.0;
  static const double radiusRound = 100.0;

  // Spacing
  static const double spacingXxs = 2.0;
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;

  // Icon Sizes
  static const double iconXs = 16.0;
  static const double iconSm = 20.0;
  static const double iconMd = 24.0;
  static const double iconLg = 32.0;
  static const double iconXl = 48.0;

  // Font Sizes
  static const double fontXs = 10.0;
  static const double fontSm = 12.0;
  static const double fontMd = 14.0;
  static const double fontLg = 16.0;
  static const double fontXl = 18.0;
  static const double fontXxl = 24.0;
  static const double fontXxxl = 32.0;
  static const double fontDisplay = 48.0;

  // Theme Data
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      tertiary: accentColor,
      surface: surfaceColor,
      background: backgroundColor,
      error: errorColor,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: darkGray,
      onBackground: darkGray,
      onError: Colors.white,
    ),

    // AppBar Theme
    appBarTheme: AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      foregroundColor: darkGray,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: fontXl,
        fontWeight: FontWeight.w600,
        color: darkGray,
      ),
      iconTheme: const IconThemeData(
        color: darkGray,
        size: iconMd,
      ),
    ),

    // Text Theme
    textTheme: TextTheme(
      displayLarge: GoogleFonts.poppins(
        fontSize: fontDisplay,
        fontWeight: FontWeight.bold,
        color: darkGray,
        height: 1.2,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: fontXxxl,
        fontWeight: FontWeight.bold,
        color: darkGray,
        height: 1.2,
      ),
      displaySmall: GoogleFonts.poppins(
        fontSize: fontXxl,
        fontWeight: FontWeight.bold,
        color: darkGray,
        height: 1.3,
      ),
      headlineLarge: GoogleFonts.poppins(
        fontSize: fontXxl,
        fontWeight: FontWeight.w600,
        color: darkGray,
        height: 1.3,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: fontXl,
        fontWeight: FontWeight.w600,
        color: darkGray,
        height: 1.3,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: fontLg,
        fontWeight: FontWeight.w600,
        color: darkGray,
        height: 1.4,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: fontLg,
        fontWeight: FontWeight.w500,
        color: darkGray,
        height: 1.4,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: fontMd,
        fontWeight: FontWeight.w500,
        color: darkGray,
        height: 1.4,
      ),
      titleSmall: GoogleFonts.poppins(
        fontSize: fontSm,
        fontWeight: FontWeight.w500,
        color: darkGray,
        height: 1.4,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: fontLg,
        fontWeight: FontWeight.w400,
        color: darkGray,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: fontMd,
        fontWeight: FontWeight.w400,
        color: darkGray,
        height: 1.5,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: fontSm,
        fontWeight: FontWeight.w400,
        color: mediumGray,
        height: 1.5,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: fontMd,
        fontWeight: FontWeight.w600,
        color: darkGray,
        letterSpacing: 0.5,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: fontSm,
        fontWeight: FontWeight.w600,
        color: darkGray,
        letterSpacing: 0.5,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: fontXs,
        fontWeight: FontWeight.w600,
        color: mediumGray,
        letterSpacing: 0.5,
      ),
    ),

    // Card Theme
    cardTheme: CardTheme(
      elevation: 0,
      color: cardColor,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusLg),
      ),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: spacingLg,
          vertical: spacingMd,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
        textStyle: GoogleFonts.poppins(
          fontSize: fontMd,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Text Button Theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryColor,
        padding: const EdgeInsets.symmetric(
          horizontal: spacingMd,
          vertical: spacingSm,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
        textStyle: GoogleFonts.poppins(
          fontSize: fontMd,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Outlined Button Theme
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryColor,
        side: const BorderSide(color: primaryColor, width: 1.5),
        padding: const EdgeInsets.symmetric(
          horizontal: spacingLg,
          vertical: spacingMd,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusMd),
        ),
        textStyle: GoogleFonts.poppins(
          fontSize: fontMd,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: spacingMd,
        vertical: spacingMd,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        borderSide: const BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        borderSide: const BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        borderSide: const BorderSide(color: errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        borderSide: const BorderSide(color: errorColor, width: 2),
      ),
      labelStyle: GoogleFonts.inter(
        fontSize: fontMd,
        color: mediumGray,
      ),
      hintStyle: GoogleFonts.inter(
        fontSize: fontMd,
        color: lightGray,
      ),
      errorStyle: GoogleFonts.inter(
        fontSize: fontSm,
        color: errorColor,
      ),
      prefixIconColor: mediumGray,
      suffixIconColor: mediumGray,
    ),

    // Chip Theme
    chipTheme: ChipThemeData(
      backgroundColor: backgroundColor,
      selectedColor: primaryColor.withOpacity(0.2),
      disabledColor: borderColor,
      labelStyle: GoogleFonts.inter(
        fontSize: fontSm,
        color: darkGray,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: spacingMd,
        vertical: spacingSm,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusRound),
      ),
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: primaryColor,
      unselectedItemColor: lightGray,
      selectedLabelStyle: GoogleFonts.inter(
        fontSize: fontSm,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: GoogleFonts.inter(
        fontSize: fontSm,
        fontWeight: FontWeight.w400,
      ),
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),

    // Divider Theme
    dividerTheme: const DividerThemeData(
      color: dividerColor,
      thickness: 1,
      space: spacingMd,
    ),
  );

  // Custom Button Styles
  static ButtonStyle primaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white,
    elevation: 0,
    padding: const EdgeInsets.symmetric(
      horizontal: spacingXl,
      vertical: spacingMd,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radiusMd),
    ),
  );

  static ButtonStyle secondaryButtonStyle = ElevatedButton.styleFrom(
    backgroundColor: secondaryColor,
    foregroundColor: Colors.white,
    elevation: 0,
    padding: const EdgeInsets.symmetric(
      horizontal: spacingXl,
      vertical: spacingMd,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radiusMd),
    ),
  );

  static ButtonStyle ghostButtonStyle = TextButton.styleFrom(
    foregroundColor: mediumGray,
    padding: const EdgeInsets.symmetric(
      horizontal: spacingMd,
      vertical: spacingSm,
    ),
  );

  // Animations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  static const Curve animationCurve = Curves.easeInOutCubic;
}
