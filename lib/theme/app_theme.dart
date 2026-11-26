import 'package:material_ui/material_ui.dart';

/// Shared colors taken from the EFAS Figma design.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFF0A0F14);
  static const Color card = Color(0xFF111823);
  static const Color field = Color(0xFF1A2232);
  static const Color border = Color(0xFF232C3B);
  static const Color accent = Color(0xFF2DD4A8); // mint green
  static const Color violet = Color(0xFF8B5CF6); // gradient end
  static const Color error = Color(0xFFFF6B6B); // validation errors
  static const Color textPrimary = Colors.white;
  static const Color textMuted = Color(0xFF758396);
}

/// One ThemeData shared by both screens so the styling stays consistent.
class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    final OutlineInputBorder baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.border),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        secondary: AppColors.violet,
        surface: AppColors.card,
        onSurface: AppColors.textPrimary,
        error: AppColors.error,
      ),
      textTheme: const TextTheme(
        // Screen title
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
        ),
        // Field labels and values
        titleSmall: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        // Muted helper text
        bodyMedium: TextStyle(fontSize: 14, color: AppColors.textMuted),
        // Button text
        labelLarge: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.field,
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
        errorStyle: const TextStyle(color: AppColors.error, fontSize: 13),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: baseBorder,
        enabledBorder: baseBorder,
        focusedBorder: baseBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.accent),
        ),
        errorBorder: baseBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: baseBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.error, width: 1.5),
        ),
      ),
    );
  }
}
