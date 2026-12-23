import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import 'icons/app_icons.dart';

/// Shared Common UI Components library containing reusable layouts, buttons,
/// navigation bars, and dashboard surface cards.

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
        color: AppColors.background.withValues(alpha: 0.93),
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
                color: AppColors.textWhite,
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
          painter: IconArrowNavyPainter(),
        ),
      ),
    );
  }
}

/// Shared square notification control used by dashboard headers.
class NotificationButtonSquare extends StatelessWidget {
  final VoidCallback? onTap;
  final bool showIndicator;
  final String? badgeLabel;

  const NotificationButtonSquare({
    super.key,
    this.onTap,
    this.showIndicator = false,
    this.badgeLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.containerLightBg,
      shape: RoundedRectangleBorder(
        side: const BorderSide(
          width: 0.64,
          color: AppColors.borderBlue,
        ),
        borderRadius: BorderRadius.circular(13),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap ?? _emptyNotificationAction,
        borderRadius: BorderRadius.circular(13),
        child: SizedBox(
          width: 39,
          height: 39,
          child: Stack(
            children: [
              const Center(
                child: Icon(
                  Icons.notifications_none_rounded,
                  color: AppColors.primaryNavy,
                  size: 19,
                ),
              ),
              if (badgeLabel != null || showIndicator)
                Positioned(
                  top: 4,
                  right: 4,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 10, minHeight: 10),
                    padding: badgeLabel == null ? EdgeInsets.zero : const EdgeInsets.symmetric(horizontal: 4),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.accentGold,
                      border: Border.all(color: Colors.white, width: 1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: badgeLabel == null
                        ? null
                        : Text(badgeLabel!, style: const TextStyle(color: AppColors.primaryNavy, fontSize: 9, fontWeight: FontWeight.w800)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

void _emptyNotificationAction() {}

/// Shared dashboard background with subtle blue and gold corner glows.
class DashboardBackground extends StatelessWidget {
  final Widget child;

  const DashboardBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned(
          top: -85,
          left: -65,
          child: _BackgroundGlow(color: AppColors.glowBlue, size: 220),
        ),
        const Positioned(
          top: -120,
          right: -80,
          child: _BackgroundGlow(color: AppColors.glowGold, size: 230),
        ),
        child,
      ],
    );
  }
}

class _BackgroundGlow extends StatelessWidget {
  final Color color;
  final double size;

  const _BackgroundGlow({required this.color, required this.size});

  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      );
}

/// Shared header for parent, specialist, and admin dashboards.
class DashboardHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? initials;
  final double titleSize;
  final VoidCallback? onBack;
  final VoidCallback? onNotifications;
  final bool showNotificationIndicator;
  final String? notificationLabel;
  final bool subtitleAbove;

  const DashboardHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.initials,
    this.titleSize = 18,
    this.onBack,
    this.onNotifications,
    this.showNotificationIndicator = false,
    this.notificationLabel,
    this.subtitleAbove = false,
  });

  @override
  Widget build(BuildContext context) => Row(
        children: [
          if (initials != null) ...[
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: const BoxDecoration(color: Color(0xFFD8E9F8), shape: BoxShape.circle),
              child: Text(
                initials!,
                style: const TextStyle(
                  color: AppColors.primaryBlue,
                  fontSize: 16,
                  fontFamily: AppTextStyles.fontFamily,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 10),
          ],
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (subtitleAbove && subtitle != null) Text(subtitle!, style: const TextStyle(color: Color(0xFF63758E), fontSize: 12, fontFamily: AppTextStyles.fontFamily)),
              Text(
                title,
                style: TextStyle(
                  color: const Color(0xFF0B2F5E),
                  fontSize: titleSize,
                  fontFamily: AppTextStyles.fontFamily,
                  fontWeight: titleSize >= 24 ? FontWeight.w800 : FontWeight.w800,
                ),
              ),
              if (!subtitleAbove && subtitle != null)
                Text(subtitle!, style: TextStyle(color: AppColors.textMuted, fontSize: titleSize >= 24 ? 12 : 11, fontFamily: AppTextStyles.fontFamily)),
            ],
          ),
          const Spacer(),
          NotificationButtonSquare(
            onTap: onNotifications,
            showIndicator: showNotificationIndicator,
            badgeLabel: notificationLabel,
          ),
          if (onBack != null) ...[
            const SizedBox(width: 8),
            BackButtonSquare(onTap: onBack!),
          ],
        ],
      );
}

/// Consistent white dashboard surface used for grouped content and actions.
class DashboardSurfaceCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final double radius;
  final Color borderColor;
  final bool showShadow;
  final Clip clipBehavior;

  const DashboardSurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color = AppColors.background,
    this.radius = 26,
    this.borderColor = const Color(0x7FB8DCF4),
    this.showShadow = true,
    this.clipBehavior = Clip.none,
  });

  @override
  Widget build(BuildContext context) => Container(
        clipBehavior: clipBehavior,
        padding: padding,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: borderColor),
          boxShadow: showShadow
              ? const [BoxShadow(color: Color(0x10123665), blurRadius: 24, offset: Offset(0, 8))]
              : null,
        ),
        child: child,
      );
}

/// Navigation destination displayed in [DashboardBottomNavigation].
class DashboardNavigationItem {
  final String label;
  final IconData icon;

  const DashboardNavigationItem({required this.label, required this.icon});
}

/// Shared role-specific bottom navigation bar.
class DashboardBottomNavigation extends StatelessWidget {
  final List<DashboardNavigationItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final Color backgroundColor;
  final Color selectedColor;
  final Color selectedBackgroundColor;
  final Color borderColor;
  final double topRadius;
  final EdgeInsetsGeometry padding;
  final double indicatorWidth;
  final double indicatorHeight;
  final double iconSize;
  final double labelSize;

  const DashboardBottomNavigation({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    this.backgroundColor = const Color(0xF2FFFEFE),
    this.selectedColor = AppColors.primaryNavy,
    this.selectedBackgroundColor = const Color(0xFFB8DDF5),
    this.borderColor = const Color(0x99B8DCF4),
    this.topRadius = 0,
    this.padding = const EdgeInsets.fromLTRB(4, 8, 4, 5),
    this.indicatorWidth = 48,
    this.indicatorHeight = 30,
    this.iconSize = 19,
    this.labelSize = 9,
  });

  @override
  Widget build(BuildContext context) => SafeArea(
        top: false,
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border(top: BorderSide(color: borderColor)),
            borderRadius: BorderRadius.vertical(top: Radius.circular(topRadius)),
          ),
          child: Row(
            children: [
              for (var index = 0; index < items.length; index++)
                Expanded(
                  child: InkWell(
                    onTap: () => onSelected(index),
                    borderRadius: BorderRadius.circular(22),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: indicatorWidth,
                            height: indicatorHeight,
                            decoration: BoxDecoration(
                              color: index == selectedIndex ? selectedBackgroundColor : Colors.transparent,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Icon(
                              items[index].icon,
                              size: iconSize,
                              color: index == selectedIndex ? selectedColor : const Color(0xFF43474E),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            items[index].label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: index == selectedIndex ? selectedColor : const Color(0xFF43474E),
                              fontSize: labelSize,
                              fontFamily: AppTextStyles.fontFamily,
                              fontWeight: index == selectedIndex ? FontWeight.w800 : FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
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
      height: 43,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 2),
              Opacity(
                opacity: 0.72,
                child: const Text(
                  'مساحة آمنة لنمو طفلك',
                  style: TextStyle(
                    color: AppColors.primaryNavy,
                    fontSize: 9,
                    fontFamily: AppTextStyles.fontFamily,
                    fontWeight: FontWeight.w400,
                    height: 1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Container(
            width: 43,
            height: 43,
            decoration: ShapeDecoration(
              color: const Color(0xFFFFDC64),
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
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Center(
                child: SizedBox(
                  width: 36,
                  height: 36,
                  child: CustomPaint(
                    painter: IconYusrLogoPainter(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// [AppFormInputField] is a standardized form text field box used across login, signup, and PIN screens.
class AppFormInputField extends StatelessWidget {
  final String label;
  final String hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final CustomPainter? suffixIconPainter;
  final IconData? suffixIconData;
  final Widget? prefixWidget;
  final VoidCallback? onSuffixTap;
  final TextAlign textAlign;
  final double width;

  const AppFormInputField({
    super.key,
    required this.label,
    required this.hintText,
    this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.suffixIconPainter,
    this.suffixIconData,
    this.prefixWidget,
    this.onSuffixTap,
    this.textAlign = TextAlign.right,
    this.width = 341.28,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.fieldLabel),
          const SizedBox(height: 8),
          Container(
            width: width,
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: ShapeDecoration(
              color: AppColors.background,
              shape: RoundedRectangleBorder(
                side: const BorderSide(width: 1.28, color: AppColors.borderLightBlue),
                borderRadius: BorderRadius.circular(17),
              ),
            ),
            child: Row(
              children: [
                if (prefixWidget case final widget?) widget,
                Expanded(
                  child: TextField(
                    controller: controller,
                    obscureText: obscureText,
                    keyboardType: keyboardType,
                    textAlign: textAlign,
                    decoration: InputDecoration(
                      hintText: hintText,
                      hintStyle: AppTextStyles.fieldPlaceholder,
                      border: InputBorder.none,
                      isDense: true,
                    ),
                    style: const TextStyle(
                      fontSize: 13,
                      fontFamily: AppTextStyles.fontFamily,
                      color: AppColors.primaryNavy,
                    ),
                  ),
                ),
                if (suffixIconPainter != null || suffixIconData != null) ...[
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: onSuffixTap,
                    child: suffixIconPainter != null
                        ? CustomPaint(size: const Size(19, 19), painter: suffixIconPainter!)
                        : Icon(suffixIconData, color: AppColors.primaryBlue, size: 19),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// [FormStepProgressBar] renders a segmented step progress bar for multi-stage registration workflows.
class FormStepProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final double width;
  final double height;

  const FormStepProgressBar({
    super.key,
    required this.currentStep,
    this.totalSteps = 3,
    this.width = 110,
    this.height = 5,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Row(
        children: [
          for (var index = 0; index < totalSteps; index++) ...[
            if (index > 0) const SizedBox(width: 7),
            Expanded(
              child: Container(
                decoration: ShapeDecoration(
                  color: (index + 1) <= currentStep ? AppColors.primaryBlue : const Color(0xFFD8E9F8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// [DashboardMetricCard] renders a quick metric overview box for parent and admin dashboards.
class DashboardMetricCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData? icon;
  final bool dark;
  final double height;

  const DashboardMetricCard({
    super.key,
    required this.value,
    required this.label,
    this.icon,
    this.dark = false,
    this.height = 116,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: dark ? AppColors.primaryButtonGradient : const LinearGradient(colors: [Colors.white, Color(0xFFE3EFFA)]),
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: dark ? const Color(0x7FB8DDF5) : const Color(0xA5B8DDF5), width: .64),
        boxShadow: const [BoxShadow(color: Color(0x11123665), blurRadius: 24, offset: Offset(0, 10))],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -49,
            left: -37,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(color: const Color(0x72B8DDF5), borderRadius: BorderRadius.circular(40)),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (icon != null)
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: dark ? Colors.white.withValues(alpha: .16) : AppColors.accentGold,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 18, color: dark ? Colors.white : AppColors.primaryNavy),
                ),
              const Spacer(),
              Text(
                value,
                style: TextStyle(
                  color: dark ? const Color(0xFFB8DDF5) : AppColors.primaryNavy,
                  fontSize: 17,
                  fontFamily: AppTextStyles.fontFamily,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: dark ? const Color(0xFFB8DDF5) : AppColors.textMuted,
                  fontSize: 9,
                  fontFamily: AppTextStyles.fontFamily,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// [SectionHeaderTitle] renders section headings and action links across dashboards.
class SectionHeaderTitle extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? actionText;
  final VoidCallback? onAction;

  const SectionHeaderTitle({
    super.key,
    required this.title,
    required this.subtitle,
    this.actionText,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF146CC5),
                fontSize: 14,
                fontFamily: AppTextStyles.fontFamily,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF0B4F9B),
                fontSize: 24,
                fontFamily: AppTextStyles.fontFamily,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        if (actionText != null)
          GestureDetector(
            onTap: onAction,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  actionText!,
                  style: const TextStyle(
                    color: Color(0xFF146CC5),
                    fontSize: 16,
                    fontFamily: AppTextStyles.fontFamily,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 14,
                  color: Color(0xFF146CC5),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

