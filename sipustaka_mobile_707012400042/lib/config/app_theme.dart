import 'package:flutter/material.dart';

// ============================================================
// WARNA & TEMA APLIKASI SIPUSTAKA
// ============================================================

class AppColors {
  static const Color primary = Color(0xFF287C70); // hijau teal
  static const Color accent = Color(0xFFE89B4C); // amber hangat
  static const Color background = Color(0xFFF7F5EF);
  static const Color textDark = Color(0xFF27332F);
  static const Color textGrey = Color(0xFF77827D);
  static const Color success = Color(0xFF4A9A75);
  static const Color warning = Color(0xFFE6A23C);
  static const Color danger = Color(0xFFD95D59);

  static const LinearGradient mainGradient = LinearGradient(
    colors: [primary, accent],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const List<Color> cardColors = [
    Color(0xFF287C70),
    Color(0xFFDF8B45),
    Color(0xFF729B68),
    Color(0xFFB96856),
    Color(0xFF6D88A8),
    Color(0xFF8A78A6),
  ];
}

class AppTheme {
  static ThemeData get light {
    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    );

    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      scaffoldBackgroundColor: AppColors.background,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.background,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: inputBorder,
        enabledBorder: inputBorder,
        focusedBorder: inputBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: inputBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.danger),
        ),
        focusedErrorBorder: inputBorder.copyWith(
          borderSide: const BorderSide(color: AppColors.danger, width: 2),
        ),
      ),
    );
  }
}
