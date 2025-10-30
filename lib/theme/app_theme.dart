import 'package:flutter/material.dart';
import 'theme_extension.dart';
import 'theme.dart';

class AppTheme {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    fontFamily: AppFonts.mainFont,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryLight,
      secondary: AppColors.accent,
    ),
    scaffoldBackgroundColor: AppColors.backgroundLight,
    extensions: const [
      CustomThemeExtension(
        customCardColor: Colors.white,
        successColor: Colors.green,
      ),
    ],
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    fontFamily: AppFonts.mainFont,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryDark,
      secondary: AppColors.accent,
    ),
    scaffoldBackgroundColor: AppColors.backgroundDark,
    extensions: const [
      CustomThemeExtension(
        customCardColor: Color(0xFF1E1E1E),
        successColor: Colors.tealAccent,
      ),
    ],
  );
}
