import 'package:flutter/material.dart';

/// Centralized App Colors Palette and gradients used across the application.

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

  // Extended UI Theme Colors
  static const Color backgroundLight = Color(0xFFFBFAFF);
  static const Color textDark = Color(0xFF131D36);
  static const Color textSubdued = Color(0xFF647B93);
  static const Color textHeading = Color(0xFF0B4F9B);
  static const Color borderCard = Color(0xFFCADBEA);
  static const Color tagBg = Color(0xFFF0EFF8);
  static const Color successBg = Color(0xFFDFF5EC);
  static const Color warningBg = Color(0xFFFFF0AE);
  static const Color purpleBg = Color(0xFFE7E0FB);
  static const Color purpleText = Color(0xFF523CA3);
  static const Color goldDark = Color(0xFF745A0B);
  static const Color lavenderBg = Color(0xFFF1EBFF);
  static const Color containerSoftBg = Color(0xFFE3EFFA);
  static const Color adminBg = Color(0xFFF6FAFE);
  static const Color textDarkGold = Color(0xFF5C4300);
  static const Color glowBlue = Color(0x26348DD4);
  static const Color glowGold = Color(0x3FFFDB63);
  static const Color shadowNavy = Color(0x47123665);
  static const Color heroGlowBlue = Color(0x59348DD4);
  static const Color heroGlowGold = Color(0x33FFDB63);
  static const Color progressBgBlue = Color(0x40348ED5);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textWhite54 = Color(0x8AFFFFFF);
  static const Color shadowNavySoft = Color(0x16123665);
  static const Color shadowNavyMedium = Color(0x33123665);
  static const Color avatarBg = Color(0xFFD8E9F8);
  static const Color subtitleGrey = Color(0xFF63758E);
  static const Color navyHeading = Color(0xFF0B2F5E);
  static const Color borderLightShadow = Color(0x7FB8DCF4);
  static const Color shadowCardLight = Color(0x10123665);
  static const Color navBarBg = Color(0xF2FFFEFE);
  static const Color borderNav = Color(0x99B8DCF4);
  static const Color navItemInactive = Color(0xFF43474E);
  static const Color shadowLogo = Color(0x330F2C5A);
  static const Color shadowSoft = Color(0x11123665);
  static const Color radialGrad1 = Color(0xB7D9EFFF);
  static const Color radialGrad2 = Color(0x00D9EFFF);
  static const Color shadowStreak = Color(0x11745A0B);
  static const Color shadowAvatar = Color(0x23123665);
  static const Color shadowBubble = Color(0x161F5785);
  static const Color shadowAvatarGlow = Color(0x38123665);
  static const Color borderGoal = Color(0x8CB7CADD);
  static const Color shadowCardStory = Color(0x101C5382);
  static const Color borderReview = Color(0x66BEAEE1);
  static const Color shadowReviewCard = Color(0x14463875);
  static const Color shadowNavBar = Color(0x331D558A);
  static const Color gameCardYellowAlpha = Color(0x7FFFF4C4);
  static const Color parentBg = Color(0xFFE7EEF3);
  static const Color parentGrad1 = Color(0xFFE3EFFA);
  static const Color parentGrad2 = Color(0xFFFCFEFF);
  static const Color shadowWeekly = Color(0x2D123665);
  static const Color shadowCount = Color(0x23000000);
  static const Color parentNavBg = Color(0xEFEDF5FC);
  static const Color textMutedDark = Color(0x93123665);
  static const Color familyActionBg = Color(0xFFF5FAFF);
  static const Color borderFamilyAction = Color(0x6BB8DDF5);
  static const Color specialistBg = Color(0xFFE8EEF7);
  static const Color specialistCardBg = Color(0xFFFFFBE9);
  static const Color specialistBorder = Color(0x3F7DABC8);
  static const Color specialistTextMuted = Color(0xFF41546D);
  static const Color specialistSelectedBg = Color(0xFFFFF0B0);
  static const Color specialistNavBorder = Color(0x33B8DDF5);
  static const Color specialistOutline = Color(0xFFA8C9DF);
  static const Color primaryButtonDark = Color(0xFF1D4A85);
  static const Color goldCardStart = Color(0xFFFFFDF4);
  static const Color goldCardEnd = Color(0xFFFFF9DF);

  static const LinearGradient primaryButtonGradient = LinearGradient(
    begin: Alignment(0.00, 0.00),
    end: Alignment(1.00, 1.00),
    colors: [AppColors.primaryButtonDark, AppColors.primaryNavy],
  );

  static const LinearGradient goldBadgeGradient = LinearGradient(
    begin: Alignment(0.00, 0.00),
    end: Alignment(1.00, 1.00),
    colors: [AppColors.accentGoldLight, AppColors.accentGold],
  );

  static const LinearGradient goldCardGradient = LinearGradient(
    begin: Alignment(0.00, 0.00),
    end: Alignment(1.00, 1.00),
    colors: [AppColors.goldCardStart, AppColors.goldCardEnd],
  );

  static const LinearGradient viewfinderGradient = LinearGradient(
    begin: Alignment(0.15, 0.00),
    end: Alignment(0.85, 1.00),
    colors: [AppColors.background, AppColors.containerLightBg],
  );
}

/// Centralized App Typography Styles and text scales used across the application.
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
    color: AppColors.textWhite,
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
