import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color instaBlue = Color(0xFF0095F6);
  static const Color instaRed = Color(0xFFED4956);

  static const Color lightBg = Color(0xFFFAFAFA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFDBDBDB);
  static const Color lightText = Color(0xFF262626);
  static const Color lightSecondaryText = Color(0xFF8E8E8E);

  static const Color darkBg = Color(0xFF000000);
  static const Color darkSurface = Color(0xFF121212);
  static const Color darkBorder = Color(0xFF262626);
  static const Color darkText = Color(0xFFFAFAFA);
  static const Color darkSecondaryText = Color(0xFFA8A8A8);
}

class AppTheme {
  static ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBg,
    primaryColor: AppColors.instaBlue,
    colorScheme: const ColorScheme.light(
      primary: AppColors.instaBlue,
      secondary: AppColors.instaRed,
      surface: AppColors.lightSurface,
    ),
    textTheme: GoogleFonts.interTextTheme().apply(
      bodyColor: AppColors.lightText,
      displayColor: AppColors.lightText,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightSurface,
      foregroundColor: AppColors.lightText,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    dividerColor: AppColors.lightBorder,
    iconTheme: const IconThemeData(color: AppColors.lightText),
  );

  static ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBg,
    primaryColor: AppColors.instaBlue,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.instaBlue,
      secondary: AppColors.instaRed,
      surface: AppColors.darkSurface,
    ),
    textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).apply(
      bodyColor: AppColors.darkText,
      displayColor: AppColors.darkText,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkBg,
      foregroundColor: AppColors.darkText,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
    ),
    dividerColor: AppColors.darkBorder,
    iconTheme: const IconThemeData(color: AppColors.darkText),
  );

  /// Logo wordmark font (Instagram uses a custom script-like font;
  /// we approximate with a tasteful display font instead of copying it).
  static TextStyle logoStyle(BuildContext context) => GoogleFonts.pacifico(
        fontSize: 28,
        color: Theme.of(context).textTheme.bodyLarge?.color,
      );
}
