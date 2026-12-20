import 'package:flutter/material.dart';

// ============================================================================
// App Colors Palette
// ============================================================================

/// [AppColors] defines the centralized color palette and gradients used across
/// the Yusr application, ensuring consistent branding and design styling.
class AppColors {
  static const Color background = Color(0xFFFAFDFF);
  static const Color primaryNavy = Color(0xFF123665);
  static const Color primaryBlue = Color(0xFF348ED5);
  static const Color borderBlue = Color(0xA5B8DDF5);
  static const Color borderLightBlue = Color(0xE5B8DDF5);
  static const Color containerLightBg = Color(0xFFEDF5FC);

  static const Color accentGold = Color(0xFFFFDC64);
  static const Color accentGoldLight = Color(0xFFFFF0AE);
  static const Color borderYellow = Color(0xFFFFE491);
  static const Color goldArrow = Color(0xFFBD8700);

  static const Color textDarkNavy = Color(0xFF123665);
  static const Color textMuted = Color(0x9E123665);
  static const Color textLightMuted = Color(0x72123665);
  static const Color textPlaceholder = Color(0x60123665);

  static const LinearGradient primaryButtonGradient = LinearGradient(
    begin: Alignment(0.00, 0.00),
    end: Alignment(1.00, 1.00),
    colors: [Color(0xFF1D4A85), Color(0xFF123665)],
  );

  static const LinearGradient goldBadgeGradient = LinearGradient(
    begin: Alignment(0.00, 0.00),
    end: Alignment(1.00, 1.00),
    colors: [Color(0xFFFFF0AE), Color(0xFFFFDC64)],
  );

  static const LinearGradient goldCardGradient = LinearGradient(
    begin: Alignment(0.00, 0.00),
    end: Alignment(1.00, 1.00),
    colors: [Color(0xFFFFFDF4), Color(0xFFFFF9DF)],
  );

  static const LinearGradient viewfinderGradient = LinearGradient(
    begin: Alignment(0.15, 0.00),
    end: Alignment(0.85, 1.00),
    colors: [Color(0xFFFAFDFF), Color(0xFFEDF5FC)],
  );
}

// ============================================================================
// App Typography Styles
// ============================================================================

/// [AppTextStyles] defines typography rules, font weights, colors, and text scales
/// for all headings, labels, buttons, and card text in the application.
class AppTextStyles {
  static const String fontFamily = 'Arimo';

  static const TextStyle topSubtitle = TextStyle(
    color: AppColors.primaryBlue,
    fontSize: 12,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    height: 1.50,
    letterSpacing: 0.15,
  );

  static const TextStyle mainTitle = TextStyle(
    color: AppColors.primaryNavy,
    fontSize: 25,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    height: 1.45,
    letterSpacing: -0.70,
  );

  static const TextStyle description = TextStyle(
    color: AppColors.textMuted,
    fontSize: 13,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    height: 1.75,
  );

  static const TextStyle fieldLabel = TextStyle(
    color: AppColors.primaryNavy,
    fontSize: 12,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    height: 1.50,
  );

  static const TextStyle fieldPlaceholder = TextStyle(
    color: AppColors.textPlaceholder,
    fontSize: 13,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle linkText = TextStyle(
    color: AppColors.primaryBlue,
    fontSize: 12,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    height: 1.50,
  );

  static const TextStyle buttonText = TextStyle(
    color: Colors.white,
    fontSize: 14,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    height: 1.50,
  );

  static const TextStyle cardTitle = TextStyle(
    color: AppColors.primaryNavy,
    fontSize: 13,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    height: 1.50,
  );

  static const TextStyle cardSubtitle = TextStyle(
    color: AppColors.textMuted,
    fontSize: 9.50,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    height: 1.50,
  );

  static const TextStyle termsText = TextStyle(
    color: AppColors.textLightMuted,
    fontSize: 9.50,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    height: 1.50,
  );

  static const TextStyle logoTitle = TextStyle(
    color: AppColors.primaryNavy,
    fontSize: 25,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w700,
    height: 1,
    letterSpacing: -0.50,
  );

  static const TextStyle logoSubtitle = TextStyle(
    color: AppColors.primaryNavy,
    fontSize: 9,
    fontFamily: fontFamily,
    fontWeight: FontWeight.w400,
    height: 1,
  );
}
