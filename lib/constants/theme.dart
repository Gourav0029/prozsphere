import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ── Brand Colors (ProZSphere UI Kit / Stitch) ────────────────────────────
  static const Color primaryColor     = Color(0xFF6B21E8); // primary_container #6B21E8
  static const Color primaryDeep      = Color(0xFF5100BD); // primary #5100BD
  static const Color accentColor      = Color(0xFFC4B5FD); // secondary-container (soft lavender)
  static const Color backgroundColor  = Color(0xFFF9F9F9); // surface #F9F9F9
  static const Color darkPurple       = Color(0xFF4C1D95); // dark brand purple
  static const Color textDark         = Color(0xFF1A1C1C); // on-surface
  static const Color textMuted        = Color(0xFF4A4456); // on-surface-variant
  static const Color textGrey         = Color(0xFF6B7280); // utility grey (kept for compat)
  static const Color white            = Colors.white;
  static const Color borderGrey       = Color(0xFFE5E7EB);
  static const Color outlineColor     = Color(0xFF7B7487); // outline
  static const Color outlineVariant   = Color(0xFFCCC3D8); // outline-variant
  static const Color surfaceGrey      = Color(0xFFF3F3F3); // surface-container-low
  static const Color surfaceLightGrey = Color(0xFFFFFFFF); // surface-container-lowest
  static const Color successGreen     = Colors.green;
  static const Color errorRed         = Color(0xFFBA1A1A); // Stitch error
  static const Color transparent      = Colors.transparent;

  // Purple-tinted shadow per Stitch: `0px 4px 12px rgba(107, 33, 232, 0.08)`
  static Color get shadowColor       => const Color(0xFF6B21E8).withValues(alpha: 0.08);
  static Color get shadowColorStrong => const Color(0xFF6B21E8).withValues(alpha: 0.14);

  // ── Layout ──────────────────────────────────────────────────────────────
  static const double cardRadius        = 12.0;  // cards & inputs: 0.75rem
  static const double buttonRadius      = 999.0; // full pill (StadiumBorder)
  static const double horizontalPadding = 20.0;  // Stitch container-margin = 20px
  static const double gutter            = 16.0;  // Stitch gutter = 16px

  // ── Text Styles (Inter per Stitch design system) ─────────────────────────
  static TextStyle get displayStyle => GoogleFonts.inter(
        fontSize: 32, fontWeight: FontWeight.w700, color: textDark,
        letterSpacing: -0.64,
      );

  static TextStyle get headingLarge => GoogleFonts.inter(
        fontSize: 24, fontWeight: FontWeight.w700, color: textDark,
        letterSpacing: -0.24,
      );

  static TextStyle get headingMedium => GoogleFonts.inter(
        fontSize: 20, fontWeight: FontWeight.w600, color: textDark,
      );

  static TextStyle get bodyRegular => GoogleFonts.inter(
        fontSize: 16, fontWeight: FontWeight.w400, color: textDark,
        height: 1.5,
      );

  static TextStyle get bodySmall => GoogleFonts.inter(
        fontSize: 14, fontWeight: FontWeight.w400, color: textGrey,
        height: 1.43,
      );

  static TextStyle get labelBold => GoogleFonts.inter(
        fontSize: 12, fontWeight: FontWeight.w600, color: textGrey,
        height: 1.33,
      );

  static TextStyle get labelStyle => GoogleFonts.inter(
        fontSize: 12, fontWeight: FontWeight.w500, color: textGrey,
        height: 1.33,
      );

  static TextStyle get buttonText => GoogleFonts.inter(
        fontSize: 16, fontWeight: FontWeight.w600, color: white,
      );

  // ── ThemeData ────────────────────────────────────────────────────────────
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      fontFamily: GoogleFonts.inter().fontFamily,
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: accentColor,
        surface: white,
        error: errorRed,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: white,
        elevation: 0,
        iconTheme: IconThemeData(color: textDark),
        centerTitle: false,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: white,
          minimumSize: const Size.fromHeight(52),
          shape: const StadiumBorder(),
          elevation: 0,
        ),
      ),
      cardTheme: CardThemeData(
        color: white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
      ),
      useMaterial3: true,
    );
  }
}
