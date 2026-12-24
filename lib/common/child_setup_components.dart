import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../styles/app_theme.dart';

/// Shared UI components for the tablet/landscape child profile setup flow
/// (`LinkDeviceScreen` -> QR / PIN -> Welcome -> Avatar -> Assessment ->
/// Topics -> Complete).

/// Applies the dyslexia-friendly [AppTextStyles.childFontFamily] (`Maqroo`)
/// exclusively to child-facing subtrees without affecting Parent, Specialist,
/// or Admin screens.
class ChildFontScope extends StatelessWidget {
  final Widget child;

  const ChildFontScope({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final baseTheme = Theme.of(context);
    return Theme(
      data: baseTheme.copyWith(
        textTheme: baseTheme.textTheme.apply(
          fontFamily: AppTextStyles.childFontFamily,
        ),
        primaryTextTheme: baseTheme.primaryTextTheme.apply(
          fontFamily: AppTextStyles.childFontFamily,
        ),
      ),
      child: DefaultTextStyle.merge(
        style: const TextStyle(fontFamily: AppTextStyles.childFontFamily),
        child: child,
      ),
    );
  }
}

/// Shared header bar ("تجهيز ملفي" + 4-step progress stepper).
class ChildSetupHeader extends StatelessWidget {
  final double scale;
  final double maxWidth;
  final String title;

  /// Step index (`0..3` from left to right) starting at which dots and the
  /// connector line turn navy (`AppColors.primaryNavy`).
  /// - `3`: Device linking screens (3 blue dots + 1 navy star dot)
  /// - `2`: Avatar & assessment screens (2 blue dots + 2 navy dots)
  /// - `1`: Topics selection screen (1 blue dot + 3 navy dots)
  final int navyFromIndex;

  /// Which dot (`0..3` from left to right) displays the gold star emblem.
  final int starIndex;

  /// Optional widget placed at the far left of the header (e.g. speaker/pause button).
  final Widget? leadingAction;

  const ChildSetupHeader({
    super.key,
    required this.scale,
    required this.maxWidth,
    this.title = 'تجهيز ملفي',
    this.navyFromIndex = 3,
    this.starIndex = 3,
    this.leadingAction,
  });

  static const String _starAsset = 'assets/icons/link_device/step_star.svg';

  @override
  Widget build(BuildContext context) {
    final double headerHeight = (118 * scale).clamp(64, 118);
    final double stepperWidth = (420 * scale).clamp(180, 420);
    final double dotSize = (22 * scale).clamp(16, 22);
    final double titleFontSize = (37 * scale).clamp(20, 37);

    final LinearGradient lineGradient = navyFromIndex <= 1
        ? const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              AppColors.primaryBlue,
              AppColors.primaryNavy,
              AppColors.primaryNavy,
            ],
            stops: [0.0, 0.33, 1.0],
          )
        : navyFromIndex == 2
            ? const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AppColors.primaryBlue,
                  AppColors.primaryBlue,
                  AppColors.primaryNavy,
                  AppColors.primaryNavy,
                ],
                stops: [0.0, 0.40, 0.62, 1.0],
              )
            : const LinearGradient(
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
                colors: [AppColors.primaryNavy, AppColors.primaryBlue],
              );

    return Container(
      width: double.infinity,
      height: headerHeight,
      padding: EdgeInsets.symmetric(horizontal: (48 * scale).clamp(20, 48)),
      decoration: const BoxDecoration(
        color: AppColors.setupHeaderBg,
        border: Border(
          bottom: BorderSide(color: AppColors.setupHeaderBorder, width: 1),
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (leadingAction != null)
            Align(
              alignment: Alignment.centerLeft,
              child: leadingAction!,
            ),
          Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(
              width: stepperWidth,
              height: dotSize + 8,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: stepperWidth,
                    height: (6 * scale).clamp(4, 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      gradient: lineGradient,
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.setupStepLineShadow,
                          blurRadius: 2,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(
                      4,
                      (index) => _buildStepDot(
                        size: dotSize,
                        isNavy: index >= navyFromIndex,
                        hasStar: index == starIndex,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (maxWidth > 500)
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                title,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.w400,
                  height: 1.35,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStepDot({
    required double size,
    required bool isNavy,
    required bool hasStar,
  }) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isNavy ? AppColors.primaryNavy : AppColors.primaryBlue,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: AppColors.setupStepRing,
            spreadRadius: 3,
          ),
          BoxShadow(
            color: AppColors.setupStepDotShadow,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: hasStar
          ? SvgPicture.asset(
              _starAsset,
              width: (size * (12 / 22)).clamp(8, 12),
              height: (size * (12 / 22)).clamp(8, 12),
            )
          : null,
    );
  }
}

/// Shared soft-purple pill back button ("→ رجوع") used across child setup screens.
class ChildSetupBackButton extends StatelessWidget {
  final double scale;
  final VoidCallback? onTap;
  final bool onDark;

  const ChildSetupBackButton({
    super.key,
    required this.scale,
    this.onTap,
    this.onDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final double height = (52 * scale).clamp(36, 52);
    final double horizontalPadding = (24 * scale).clamp(14, 24);
    final double radius = (18 * scale).clamp(12, 18);

    return Material(
      color: onDark ? Colors.white.withValues(alpha: 0.12) : AppColors.purpleBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(
          color: onDark
              ? Colors.white.withValues(alpha: 0.28)
              : AppColors.setupPurpleBorder,
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap ?? () => Navigator.maybePop(context),
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          height: height,
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          alignment: Alignment.center,
          child: Text(
            '→ رجوع',
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: onDark ? AppColors.textWhite : AppColors.textHeading,
              fontSize: (18 * scale).clamp(13, 18),
              fontWeight: FontWeight.w700,
              height: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}

/// Shared yellow-bordered companion speech bubble with optional audio icon.
class ChildSetupCompanionBubble extends StatelessWidget {
  final double scale;
  final String text;
  final Color backgroundColor;
  final bool showAudioButton;
  final VoidCallback? onAudioTap;
  final EdgeInsetsGeometry margin;

  const ChildSetupCompanionBubble({
    super.key,
    required this.scale,
    required this.text,
    this.backgroundColor = AppColors.setupBgTop,
    this.showAudioButton = true,
    this.onAudioTap,
    this.margin = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: EdgeInsets.symmetric(
        horizontal: (14 * scale).clamp(10, 16),
        vertical: (12 * scale).clamp(8, 14),
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(22),
          bottomLeft: Radius.circular(22),
          bottomRight: Radius.circular(6),
        ),
        border: Border.all(color: AppColors.accentGoldLight, width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: AppColors.setupMutedShadow,
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          if (showAudioButton) ...[
            Material(
              color: AppColors.setupBubbleAudioBg,
              shape: const CircleBorder(),
              child: InkWell(
                onTap: onAudioTap,
                customBorder: const CircleBorder(),
                child: SizedBox(
                  width: (36 * scale).clamp(26, 36),
                  height: (36 * scale).clamp(26, 36),
                  child: Icon(
                    Icons.volume_up_rounded,
                    color: AppColors.setupBubbleAudioIcon,
                    size: (18 * scale).clamp(14, 18),
                  ),
                ),
              ),
            ),
            SizedBox(width: (10 * scale).clamp(6, 10)),
          ],
          Expanded(
            child: Text(
              text,
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: AppColors.setupTitleNavy,
                fontSize: (15.5 * scale).clamp(10, 15.5),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Shared blurred confirmation modal used for postponing (`558:3952`) or
/// pausing (`498:1234`) the reading assessment.
///
/// Returns:
/// - `true` when the secondary button ("متابعة تجهيز الملَف") is tapped
/// - `false` when the primary button is tapped
/// - `null` when dismissed via `×` or tapping outside.
Future<bool?> showChildSetupConfirmDialog(
  BuildContext context, {
  required String title,
  required String subtitle,
  required String noteTitle,
  required String noteBody,
  required String noteFooter,
  required String primaryButtonLabel,
  required String secondaryButtonLabel,
  VoidCallback? onNoteAudioTap,
}) {
  return showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'إغلاق',
    barrierColor: AppColors.setupDialogBarrier,
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (dialogContext, animation, secondaryAnimation) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
        child: ChildFontScope(
          child: Center(
            child: _ChildSetupConfirmDialogContent(
              title: title,
              subtitle: subtitle,
              noteTitle: noteTitle,
              noteBody: noteBody,
              noteFooter: noteFooter,
              primaryButtonLabel: primaryButtonLabel,
              secondaryButtonLabel: secondaryButtonLabel,
              onNoteAudioTap: onNoteAudioTap,
            ),
          ),
        ),
      );
    },
    transitionBuilder: (dialogContext, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.94, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
          ),
          child: child,
        ),
      );
    },
  );
}

class _ChildSetupConfirmDialogContent extends StatelessWidget {
  final String title;
  final String subtitle;
  final String noteTitle;
  final String noteBody;
  final String noteFooter;
  final String primaryButtonLabel;
  final String secondaryButtonLabel;
  final VoidCallback? onNoteAudioTap;

  const _ChildSetupConfirmDialogContent({
    required this.title,
    required this.subtitle,
    required this.noteTitle,
    required this.noteBody,
    required this.noteFooter,
    required this.primaryButtonLabel,
    required this.secondaryButtonLabel,
    this.onNoteAudioTap,
  });

  @override
  Widget build(BuildContext context) {
    final Size screen = MediaQuery.of(context).size;
    final bool isCompact = screen.height < 600 || screen.width < 800;
    final double scale = isCompact ? 0.72 : 1.0;

    return Material(
      color: Colors.transparent,
      child: Container(
        width: (650 * scale).clamp(320.0, screen.width - 40),
        margin: const EdgeInsets.all(20),
        padding: EdgeInsets.all((28 * scale).clamp(18, 28)),
        decoration: BoxDecoration(
          color: AppColors.containerLightBg,
          borderRadius: BorderRadius.circular((28 * scale).clamp(20, 28)),
          border: Border.all(color: AppColors.setupDialogBorder, width: 1.7),
          boxShadow: const [
            BoxShadow(
              color: AppColors.setupDialogShadow,
              blurRadius: 60,
              offset: Offset(0, 22),
            ),
          ],
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: (58 * scale).clamp(40, 58),
                    height: (58 * scale).clamp(40, 58),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.setupSoftBlueBox,
                      borderRadius:
                          BorderRadius.circular((20 * scale).clamp(14, 20)),
                    ),
                    child: Icon(
                      Icons.error_rounded,
                      color: AppColors.setupAlertIcon,
                      size: (28 * scale).clamp(20, 28),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      title,
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: (34 * scale).clamp(20, 34),
                        fontWeight: FontWeight.w400,
                        height: 1.35,
                      ),
                    ),
                  ),
                  Material(
                    color: AppColors.setupCloseBg,
                    shape: const CircleBorder(),
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      customBorder: const CircleBorder(),
                      child: SizedBox(
                        width: (44 * scale).clamp(34, 44),
                        height: (44 * scale).clamp(34, 44),
                        child: Icon(
                          Icons.close_rounded,
                          color: AppColors.setupCloseIcon,
                          size: (24 * scale).clamp(18, 24),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: (14 * scale).clamp(8, 14)),
              Text(
                subtitle,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: AppColors.primaryNavy,
                  fontSize: (21 * scale).clamp(14, 21),
                  height: 1.37,
                ),
              ),
              SizedBox(height: (18 * scale).clamp(10, 18)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: (20 * scale).clamp(14, 20),
                  vertical: (18 * scale).clamp(12, 18),
                ),
                decoration: BoxDecoration(
                  color: AppColors.setupSoftBlueBox,
                  borderRadius:
                      BorderRadius.circular((20 * scale).clamp(14, 20)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Material(
                          color: AppColors.setupSpeakerDark,
                          shape: const CircleBorder(),
                          child: InkWell(
                            onTap: onNoteAudioTap,
                            customBorder: const CircleBorder(),
                            child: SizedBox(
                              width: (34 * scale).clamp(28, 34),
                              height: (34 * scale).clamp(28, 34),
                              child: Icon(
                                Icons.volume_up_rounded,
                                color: Colors.white,
                                size: (20 * scale).clamp(16, 20),
                              ),
                            ),
                          ),
                        ),
                        Text(
                          noteTitle,
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: AppColors.primaryNavy,
                            fontSize: (17.4 * scale).clamp(12, 17.4),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: (8 * scale).clamp(4, 8)),
                    Text(
                      noteBody,
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: (26.4 * scale).clamp(15, 26.4),
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: (4 * scale).clamp(2, 4)),
                    Text(
                      noteFooter,
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: AppColors.primaryNavy,
                        fontSize: (17.4 * scale).clamp(12, 17.4),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: (22 * scale).clamp(14, 22)),
              Row(
                children: [
                  Expanded(
                    child: Material(
                      color: AppColors.setupSecondaryBtnBg,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                        side: const BorderSide(
                          color: AppColors.setupSecondaryBtnBorder,
                        ),
                      ),
                      child: InkWell(
                        onTap: () => Navigator.pop(context, true),
                        borderRadius: BorderRadius.circular(32),
                        child: Container(
                          height: (52 * scale).clamp(42, 52),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            secondaryButtonLabel,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: AppColors.textDark,
                              fontSize: (22 * scale).clamp(13, 22),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: (12 * scale).clamp(8, 12)),
                  Expanded(
                    child: Material(
                      color: AppColors.setupPrimaryAction,
                      borderRadius: BorderRadius.circular(32),
                      child: InkWell(
                        onTap: () => Navigator.pop(context, false),
                        borderRadius: BorderRadius.circular(32),
                        child: Container(
                          height: (52 * scale).clamp(42, 52),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            primaryButtonLabel,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: AppColors.containerLightBg,
                              fontSize: (22 * scale).clamp(13, 22),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shared collapsible `PROTOTYPE_ONLY` debug drawer for testing camera/offline
/// states on child device linking screens.
class ChildSetupPrototypePanel extends StatefulWidget {
  final String testPinLabel;
  final List<Widget> extraActions;
  final bool cameraUnavailable;
  final bool noInternet;
  final ValueChanged<bool> onCameraUnavailableChanged;
  final ValueChanged<bool> onNoInternetChanged;

  const ChildSetupPrototypePanel({
    super.key,
    this.testPinLabel = 'رقم تجريبي: 123456',
    this.extraActions = const [],
    required this.cameraUnavailable,
    required this.noInternet,
    required this.onCameraUnavailableChanged,
    required this.onNoInternetChanged,
  });

  @override
  State<ChildSetupPrototypePanel> createState() =>
      _ChildSetupPrototypePanelState();
}

class _ChildSetupPrototypePanelState extends State<ChildSetupPrototypePanel> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_expanded)
            Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.setupPrototypeBorder,
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.testPinLabel,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      color: AppColors.textSubdued,
                      fontSize: 11,
                    ),
                  ),
                  if (widget.extraActions.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    ...widget.extraActions,
                  ],
                  const SizedBox(height: 6),
                  _buildCheckbox(
                    label: 'الكاميرا غير متاحة',
                    value: widget.cameraUnavailable,
                    onChanged: widget.onCameraUnavailableChanged,
                  ),
                  const SizedBox(height: 4),
                  _buildCheckbox(
                    label: 'لا يوجد إنترنت',
                    value: widget.noInternet,
                    onChanged: widget.onNoInternetChanged,
                  ),
                ],
              ),
            ),
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(6),
            child: Opacity(
              opacity: 0.6,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _expanded ? '▾' : '▸',
                      style: const TextStyle(
                        color: AppColors.textSubdued,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      'PROTOTYPE_ONLY',
                      style: TextStyle(
                        color: AppColors.textSubdued,
                        fontSize: 11,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckbox({
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: Checkbox(
              value: value,
              onChanged: (v) => onChanged(v ?? false),
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              activeColor: AppColors.primaryNavy,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            textDirection: TextDirection.rtl,
            style: const TextStyle(
              color: AppColors.textSubdued,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
