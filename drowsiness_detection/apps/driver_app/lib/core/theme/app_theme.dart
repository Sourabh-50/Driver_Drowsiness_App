import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Lookout App Theme Configuration
/// Modern driver safety app with dark navy theme, teal accents, and orange CTAs
class AppTheme {
  AppTheme._();

  // ============ BRAND COLORS ============
  
  // Primary - Teal for positive states and accents
  static const Color primaryTeal = Color(0xFF34C7BB);
  static const Color primaryTealLight = Color(0xFF5DD9CF);
  static const Color primaryTealDark = Color(0xFF1A9B90);
  
  // Accent - Orange for CTAs and important actions
  static const Color accentOrange = Color(0xFFF26430);
  static const Color accentOrangeLight = Color(0xFFFF8357);
  static const Color accentOrangeDark = Color(0xFFD44D1F);
  
  // Status Colors (Safety-critical)
  static const Color safeGreen = Color(0xFF34C7BB);  // Teal for safe
  static const Color warningAmber = Color(0xFFFFAB00);
  static const Color dangerRed = Color(0xFFFF4757);
  static const Color criticalRed = Color(0xFFD63031);
  
  // Background Colors - Dark Navy Theme
  static const Color darkBg = Color(0xFF0D1421);
  static const Color darkSurface = Color(0xFF141D2B);
  static const Color darkCard = Color(0xFF1A2332);
  static const Color darkCardAlt = Color(0xFF212D3F);
  
  // Light Theme Colors
  static const Color lightBg = Color(0xFFF5F7FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  
  // Text Colors
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFF8B95A5);
  static const Color textTertiaryDark = Color(0xFF5A6577);
  static const Color textPrimaryLight = Color(0xFF1A2332);
  static const Color textSecondaryLight = Color(0xFF5A6577);

  // ============ GRADIENTS ============
  
  static const LinearGradient tealGradient = LinearGradient(
    colors: [Color(0xFF34C7BB), Color(0xFF1A9B90)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient orangeGradient = LinearGradient(
    colors: [Color(0xFFF26430), Color(0xFFD44D1F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient safeGradient = LinearGradient(
    colors: [Color(0xFF34C7BB), Color(0xFF27AE7A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient warningGradient = LinearGradient(
    colors: [Color(0xFFFFD93D), Color(0xFFFFAB00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient dangerGradient = LinearGradient(
    colors: [Color(0xFFFF6B6B), Color(0xFFFF4757)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF1A2332), Color(0xFF141D2B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ============ SHADOWS ============
  
  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: Colors.black.withOpacity(0.15),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
  
  static List<BoxShadow> get buttonShadow => [
    BoxShadow(
      color: accentOrange.withOpacity(0.3),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
  ];

  // ============ TEXT STYLES ============
  
  static TextStyle get displayLarge => GoogleFonts.inter(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );
  
  static TextStyle get displayMedium => GoogleFonts.inter(
    fontSize: 36,
    fontWeight: FontWeight.bold,
  );
  
  static TextStyle get headlineLarge => GoogleFonts.inter(
    fontSize: 28,
    fontWeight: FontWeight.w700,
  );
  
  static TextStyle get headlineMedium => GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );
  
  static TextStyle get headlineSmall => GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  
  static TextStyle get titleLarge => GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  
  static TextStyle get titleMedium => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
  );
  
  static TextStyle get titleSmall => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );
  
  static TextStyle get bodyLarge => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.25,
  );
  
  static TextStyle get bodyMedium => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.25,
  );
  
  static TextStyle get bodySmall => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.4,
  );
  
  static TextStyle get labelLarge => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
  );
  
  static TextStyle get labelMedium => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );
  
  static TextStyle get labelSmall => GoogleFonts.inter(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );

  // ============ BORDER RADIUS ============
  
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;
  static const double radiusRound = 100.0;

  // ============ SPACING ============
  
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacingXxl = 48.0;

  // ============ THEMES ============
  
  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: primaryTeal,
      secondary: accentOrange,
      surface: darkSurface,
      error: dangerRed,
    ),
    scaffoldBackgroundColor: darkBg,
    cardColor: darkCard,
    dividerColor: Colors.white.withOpacity(0.1),
    textTheme: TextTheme(
      displayLarge: displayLarge.copyWith(color: textPrimaryDark),
      displayMedium: displayMedium.copyWith(color: textPrimaryDark),
      headlineLarge: headlineLarge.copyWith(color: textPrimaryDark),
      headlineMedium: headlineMedium.copyWith(color: textPrimaryDark),
      headlineSmall: headlineSmall.copyWith(color: textPrimaryDark),
      titleLarge: titleLarge.copyWith(color: textPrimaryDark),
      titleMedium: titleMedium.copyWith(color: textPrimaryDark),
      titleSmall: titleSmall.copyWith(color: textSecondaryDark),
      bodyLarge: bodyLarge.copyWith(color: textPrimaryDark),
      bodyMedium: bodyMedium.copyWith(color: textSecondaryDark),
      bodySmall: bodySmall.copyWith(color: textSecondaryDark),
      labelLarge: labelLarge.copyWith(color: textPrimaryDark),
      labelMedium: labelMedium.copyWith(color: textSecondaryDark),
      labelSmall: labelSmall.copyWith(color: textSecondaryDark),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: accentOrange,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
        ),
        elevation: 0,
        textStyle: labelLarge.copyWith(color: Colors.white),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: accentOrange,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
        ),
        side: const BorderSide(color: accentOrange, width: 2),
        textStyle: labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryTeal,
        textStyle: labelLarge,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkCard,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: const BorderSide(color: primaryTeal, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: const BorderSide(color: dangerRed),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      hintStyle: bodyMedium.copyWith(color: textSecondaryDark),
      prefixIconColor: textSecondaryDark,
    ),
    cardTheme: CardThemeData(
      color: darkCard,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusLarge),
      ),
      margin: EdgeInsets.zero,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: titleLarge.copyWith(color: textPrimaryDark),
      iconTheme: const IconThemeData(color: textPrimaryDark),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: darkCard,
      selectedItemColor: accentOrange,
      unselectedItemColor: textSecondaryDark,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      selectedLabelStyle: labelSmall,
      unselectedLabelStyle: labelSmall,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: darkCardAlt,
      selectedColor: primaryTeal,
      labelStyle: labelMedium.copyWith(color: textPrimaryDark),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusRound),
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: primaryTeal,
      linearTrackColor: darkCardAlt,
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: primaryTeal,
      inactiveTrackColor: darkCardAlt,
      thumbColor: primaryTeal,
      overlayColor: primaryTeal.withOpacity(0.2),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return primaryTeal;
        return textSecondaryDark;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return primaryTeal.withOpacity(0.5);
        return darkCardAlt;
      }),
    ),
  );
  
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: primaryTeal,
      secondary: accentOrange,
      surface: lightSurface,
      error: dangerRed,
    ),
    scaffoldBackgroundColor: lightBg,
    cardColor: lightCard,
    dividerColor: Colors.black.withOpacity(0.1),
    textTheme: TextTheme(
      displayLarge: displayLarge.copyWith(color: textPrimaryLight),
      displayMedium: displayMedium.copyWith(color: textPrimaryLight),
      headlineLarge: headlineLarge.copyWith(color: textPrimaryLight),
      headlineMedium: headlineMedium.copyWith(color: textPrimaryLight),
      headlineSmall: headlineSmall.copyWith(color: textPrimaryLight),
      titleLarge: titleLarge.copyWith(color: textPrimaryLight),
      titleMedium: titleMedium.copyWith(color: textPrimaryLight),
      titleSmall: titleSmall.copyWith(color: textSecondaryLight),
      bodyLarge: bodyLarge.copyWith(color: textPrimaryLight),
      bodyMedium: bodyMedium.copyWith(color: textSecondaryLight),
      bodySmall: bodySmall.copyWith(color: textSecondaryLight),
      labelLarge: labelLarge.copyWith(color: textPrimaryLight),
      labelMedium: labelMedium.copyWith(color: textSecondaryLight),
      labelSmall: labelSmall.copyWith(color: textSecondaryLight),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: accentOrange,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
        ),
        elevation: 0,
        textStyle: labelLarge.copyWith(color: Colors.white),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: accentOrange,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusLarge),
        ),
        side: const BorderSide(color: accentOrange, width: 2),
        textStyle: labelLarge,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: lightCard,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: Colors.black.withOpacity(0.1)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: BorderSide(color: Colors.black.withOpacity(0.1)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radiusMedium),
        borderSide: const BorderSide(color: primaryTeal, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      hintStyle: bodyMedium.copyWith(color: textSecondaryLight),
    ),
    cardTheme: CardThemeData(
      color: lightCard,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusLarge),
      ),
      margin: EdgeInsets.zero,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: lightSurface,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: titleLarge.copyWith(color: textPrimaryLight),
      iconTheme: const IconThemeData(color: textPrimaryLight),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: lightCard,
      selectedItemColor: accentOrange,
      unselectedItemColor: textSecondaryLight,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      selectedLabelStyle: labelSmall,
      unselectedLabelStyle: labelSmall,
    ),
  );
  
  // ============ LEGACY COMPATIBILITY ============
  // Keeping old names for backward compatibility
  static const Color primaryGreen = primaryTeal;
  static const Color primaryBlue = accentOrange;
}
