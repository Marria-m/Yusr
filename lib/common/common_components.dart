import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import 'icons/app_icons.dart';

// ============================================================================
// Shared Common UI Components
// ============================================================================

/// [AppScreenLayout] is a common layout wrapper providing safe area, background
/// color, scrollable view, and centered alignment for all authentication screens.
class AppScreenLayout extends StatelessWidget {
  final Widget child;
  final double width;

  const AppScreenLayout({
    super.key,
    required this.child,
    this.width = 402,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Container(
              width: width,
              decoration: const BoxDecoration(color: AppColors.background),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// [MainCardContainer] renders the primary white card container with rounded
/// corners, subtle borders, and soft drop shadows to hold form content.
class MainCardContainer extends StatelessWidget {
  final Widget child;
  final double width;
  final EdgeInsetsGeometry padding;

  const MainCardContainer({
    super.key,
    required this.child,
    this.width = 388.16,
    this.padding = const EdgeInsets.symmetric(horizontal: 18, vertical: 25),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: padding,
      decoration: ShapeDecoration(
        color: Colors.white.withValues(alpha: 0.93),
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            width: 0.64,
            color: AppColors.borderBlue,
          ),
          borderRadius: BorderRadius.circular(28),
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x16123665),
            blurRadius: 40,
            offset: Offset(0, 16),
            spreadRadius: 0,
          )
        ],
      ),
      child: child,
    );
  }
}

/// [PrimaryActionButton] is the main navy gradient action button with optional
/// icons and tap callback support.
class PrimaryActionButton extends StatelessWidget {
  final String text;
  final CustomPainter? iconPainter;
  final IconData? iconData;
  final VoidCallback? onTap;
  final double width;

  const PrimaryActionButton({
    super.key,
    required this.text,
    this.iconPainter,
    this.iconData,
    this.onTap,
    this.width = 341.28,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 52,
        alignment: Alignment.center,
        decoration: ShapeDecoration(
          gradient: AppColors.primaryButtonGradient,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
          ),
          shadows: const [
            BoxShadow(
              color: Color(0x33123665),
              blurRadius: 26,
              offset: Offset(0, 12),
              spreadRadius: 0,
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconPainter != null) ...[
              CustomPaint(
                size: const Size(19, 19),
                painter: iconPainter!,
              ),
              const SizedBox(width: 8),
            ] else if (iconData != null) ...[
              Icon(
                iconData,
                color: Colors.white,
                size: 19,
              ),
              const SizedBox(width: 8),
            ],
            Text(
              text,
              textAlign: TextAlign.center,
              style: AppTextStyles.buttonText,
            ),
          ],
        ),
      ),
    );
  }
}

/// [BackButtonSquare] is a square 39x39 navigation back button with a gold arrow icon.
class BackButtonSquare extends StatelessWidget {
  final VoidCallback onTap;

  const BackButtonSquare({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 39,
        height: 39,
        alignment: Alignment.center,
        decoration: ShapeDecoration(
          color: AppColors.containerLightBg,
          shape: RoundedRectangleBorder(
            side: const BorderSide(
              width: 0.64,
              color: AppColors.borderBlue,
            ),
            borderRadius: BorderRadius.circular(13),
          ),
        ),
        child: CustomPaint(
          size: const Size(19, 19),
          painter: IconArrowGoldPainter(),
        ),
      ),
    );
  }
}

/// [TermsFooterText] displays the standard privacy policy and terms agreement notice footer.
class TermsFooterText extends StatelessWidget {
  const TermsFooterText({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        'باستخدام يُسر، أنت تقر بقراءة سياسة الخصوصية وشروط الاستخدام',
        textAlign: TextAlign.center,
        style: AppTextStyles.termsText,
      ),
    );
  }
}

/// [YusrLogoFooter] renders the bottom Yusr (يُسر) branding logo and tagline footer.
class YusrLogoFooter extends StatelessWidget {
  const YusrLogoFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 136,
      height: 43,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 94.75,
            top: -1.45,
            child: Container(
              transform: Matrix4.identity()..rotateZ(0.07),
              width: 43,
              height: 43,
              decoration: ShapeDecoration(
                color: AppColors.accentGold,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                shadows: const [
                  BoxShadow(
                    color: Color(0x330F2C5A),
                    blurRadius: 24,
                    offset: Offset(0, 8),
                    spreadRadius: 0,
                  )
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 21.27,
                    top: 11.59,
                    child: Container(
                      transform: Matrix4.identity()..rotateZ(-0.35),
                      width: 7.77,
                      height: 19.25,
                      decoration: const ShapeDecoration(
                        color: AppColors.primaryNavy,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10),
                            bottomLeft: Radius.circular(10),
                            bottomRight: Radius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 14.03,
                    top: 11.02,
                    child: Container(
                      transform: Matrix4.identity()..rotateZ(0.38),
                      width: 7.77,
                      height: 12.77,
                      decoration: ShapeDecoration(
                        color: AppColors.primaryBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 18.47,
                    top: 32.53,
                    child: Container(
                      transform: Matrix4.identity()..rotateZ(-0.16),
                      width: 15.88,
                      height: 4.95,
                      decoration: ShapeDecoration(
                        color: AppColors.primaryBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 1,
            child: SizedBox(
              width: 82,
              height: 41,
              child: Stack(
                children: [
                  const Positioned(
                    left: 0,
                    top: 0,
                    child: Text(
                      'يُسر',
                      style: AppTextStyles.logoTitle,
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: 32,
                    child: Opacity(
                      opacity: 0.72,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'مساحة آمنة لنمو طفلك',
                            style: AppTextStyles.logoSubtitle,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
