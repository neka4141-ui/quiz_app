import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color vibrantPurple = Color(0xFF6C63FF);
const Color vibrantCyan = Color(0xFF00D2FF);
const Color cardSurface = Color(0xFF1A1A2E);
const Color cardBorder = Color(0xFF2A2A4A);
const Color darkBackground = Color(0xFF0F0F1A);
const Color successColor = Color(0xFF00E676);
const Color errorColor = Color(0xFFFF5252);
const Color warningColor = Color(0xFFFFAB40);

class QuizTheme {
  static const Color primaryDark = Color(0xFF0F0F1A);
  static const Color vibrantPurple = Color(0xFF6C63FF);
  static const Color vibrantCyan = Color(0xFF00D2FF);
  static const Color cardSurface = Color(0xFF1A1A2E);
  static const Color cardBorder = Color(0x266C63FF); // rgba(108,99,255,0.15)
  static const Color success = Color(0xFF00E676);
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFAB40);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB0B0B0);

  static const Color gradientStart = Color(0xFF6C63FF);
  static const Color gradientEnd = Color(0xFF00D2FF);

  static LinearGradient get vibrantGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [gradientStart, gradientEnd],
      );

  static LinearGradient get animatedGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF6C63FF),
          Color(0xFF00D2FF),
          Color(0xFF6C63FF),
        ],
      );

  static BoxShadow get neonGlow => BoxShadow(
        color: vibrantPurple.withOpacity(0.5),
        blurRadius: 20,
        spreadRadius: 2,
        offset: Offset(0, 0),
      );

  static BoxShadow get softShadow => BoxShadow(
        color: Colors.black.withOpacity(0.3),
        blurRadius: 10,
        offset: Offset(0, 4),
      );

  static BoxShadow get innerShadow => BoxShadow(
        color: Colors.black.withOpacity(0.2),
        blurRadius: 8,
        offset: Offset(0, 2),
        spreadRadius: -2,
      );

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: vibrantPurple,
      scaffoldBackgroundColor: primaryDark,
      cardColor: cardSurface,
      colorScheme: const ColorScheme.dark(
        primary: vibrantPurple,
        secondary: vibrantCyan,
        surface: cardSurface,
        background: primaryDark,
        error: error,
      ),
      textTheme: GoogleFonts.poppinsTextTheme().copyWith(
        displayLarge: GoogleFonts.poppins(
          color: textPrimary,
          fontSize: 32,
          fontWeight: FontWeight.w700,
        ),
        displayMedium: GoogleFonts.poppins(
          color: textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: GoogleFonts.poppins(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: GoogleFonts.poppins(
          color: textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: GoogleFonts.poppins(
          color: textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: GoogleFonts.poppins(
          color: textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: GoogleFonts.poppins(
          color: textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: vibrantPurple,
          foregroundColor: textPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textPrimary,
          side: const BorderSide(color: cardBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardSurface.withOpacity(0.8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: vibrantPurple, width: 2),
        ),
        hintStyle: GoogleFonts.poppins(
          color: textSecondary,
          fontSize: 14,
        ),
        labelStyle: GoogleFonts.poppins(
          color: textSecondary,
          fontSize: 14,
        ),
      ),
    );
  }
}

class GlassmorphicDecoration extends BoxDecoration {
  GlassmorphicDecoration({
    double blur = 20,
    double opacity = 0.15,
    Color borderColor = cardBorder,
    double borderWidth = 1.5,
    BorderRadiusGeometry borderRadius = const BorderRadius.all(Radius.circular(20)),
  }) : super(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              cardSurface.withOpacity(opacity),
              cardSurface.withOpacity(opacity * 0.8),
            ],
          ),
          border: Border.all(color: borderColor, width: borderWidth),
          borderRadius: borderRadius,
          boxShadow: [
            BoxShadow(
              color: vibrantPurple.withOpacity(0.1),
              blurRadius: blur,
              spreadRadius: 1,
              offset: Offset(0, 8),
            ),
            BoxShadow(
              color: vibrantCyan.withOpacity(0.05),
              blurRadius: blur * 0.5,
              spreadRadius: 0,
              offset: Offset(0, -2),
            ),
          ],
        );
}
