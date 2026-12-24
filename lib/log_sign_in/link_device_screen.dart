import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../styles/app_theme.dart';
import 'child_setup_pin_screen.dart';
import 'child_setup_qr_screen.dart';

/// [LinkDeviceScreen] implements the tablet/landscape first-time child device
/// linking screen ("تجهيز ملفي" / "نبدأ بربط الجهاز") from Figma node 976:960.
///
/// Prototype interactions from Figma:
/// - QR card (`976:991`) -> navigates to child setup QR scan (`976:1280`, defaults to [ChildSetupQrScreen]).
/// - PIN card (`976:1004`) -> navigates to child setup PIN entry (`976:1425`, defaults to [ChildSetupPinScreen]).
class LinkDeviceScreen extends StatefulWidget {
  final VoidCallback? onQrTap;
  final VoidCallback? onPinTap;
  final VoidCallback? onSpeakInstructions;
  final bool showPrototypeControls;

  const LinkDeviceScreen({
    super.key,
    this.onQrTap,
    this.onPinTap,
    this.onSpeakInstructions,
    this.showPrototypeControls = true,
  });

  @override
  State<LinkDeviceScreen> createState() => _LinkDeviceScreenState();
}

class _LinkDeviceScreenState extends State<LinkDeviceScreen> {
  // Figma LinkDevice-specific surface tokens (shared tokens come from AppColors)
  static const Color _bgGradientTop = Color(0xFFF4F8FB);
  static const Color _bgGradientBottom = Color(0xFFE6F1FB);
  static const Color _speakerBorder = Color(0x1F7056C9);
  static const Color _iconCircleBg = Color(0xFFD5E9FB);
  static const Color _cardShadowColor = Color(0x171C5382);
  static const Color _prototypeBorder = Color(0x40123665);

  static const String _assetBase = 'assets/icons/link_device';

  bool _prototypeExpanded = false;
  bool _cameraUnavailable = false;
  bool _noInternet = false;

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message, textAlign: TextAlign.right),
          backgroundColor: AppColors.primaryNavy,
        ),
      );
  }

  void _handleQrTap() {
    if (_noInternet) {
      _showMessage('لا يوجد اتصال بالإنترنت حاليًا. تحقق من الشبكة وحاول مرة أخرى.');
      return;
    }
    if (_cameraUnavailable) {
      _showMessage('الكاميرا غير متاحة حاليًا. يمكنك استخدام الرقم السري بدلًا من ذلك.');
      return;
    }
    if (widget.onQrTap != null) {
      widget.onQrTap!();
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ChildSetupQrScreen()),
    );
  }

  void _handlePinTap() {
    if (_noInternet) {
      _showMessage('لا يوجد اتصال بالإنترنت حاليًا. تحقق من الشبكة وحاول مرة أخرى.');
      return;
    }
    if (widget.onPinTap != null) {
      widget.onPinTap!();
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ChildSetupPinScreen()),
    );
  }

  void _handleSpeakTap() {
    if (widget.onSpeakInstructions != null) {
      widget.onSpeakInstructions!();
      return;
    }
    _showMessage('تشغيل التعليمات الصوتية: اطلب من أحد الأهل رمز QR أو الرقم السري.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.containerLightBg,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_bgGradientTop, _bgGradientBottom],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              // Scale smoothly for landscape phones while preserving exact Figma sizing on tablets (1210x835)
              final bool isCompact = constraints.maxHeight < 650 || constraints.maxWidth < 900;
              final double scale = isCompact
                  ? (constraints.maxHeight / 720).clamp(0.55, 0.9)
                  : 1.0;

              return Column(
                children: [
                  ChildSetupHeader(scale: scale, maxWidth: constraints.maxWidth),
                  Expanded(
                    child: Stack(
                      children: [
                        Center(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.symmetric(
                              horizontal: isCompact ? 24 : 48,
                              vertical: isCompact ? 12 : 24,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildFirstTimeBadge(scale),
                                SizedBox(height: 12 * scale),
                                _buildHeadingRow(scale),
                                SizedBox(height: 4 * scale),
                                Text(
                                  'اطلب من أحد الأهل رمز QR أو الرقم السري',
                                  textAlign: TextAlign.center,
                                  textDirection: TextDirection.rtl,
                                  style: TextStyle(
                                    color: AppColors.textSubdued,
                                    fontSize: (22 * scale).clamp(14, 22),
                                    fontWeight: FontWeight.w400,
                                    height: 1.5,
                                  ),
                                ),
                                SizedBox(height: 32 * scale),
                                _buildActionCards(scale: scale, maxWidth: constraints.maxWidth),
                                SizedBox(height: 24 * scale),
                                _buildPrivacyNote(scale),
                              ],
                            ),
                          ),
                        ),
                        if (widget.showPrototypeControls)
                          Positioned(
                            left: 24 * scale,
                            bottom: 12 * scale,
                            child: _buildPrototypeDetails(),
                          ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFirstTimeBadge(double scale) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: (16 * scale).clamp(12, 16),
        vertical: (4 * scale).clamp(3, 4),
      ),
      decoration: BoxDecoration(
        color: AppColors.purpleBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        'أول مرة مع يُسر',
        textDirection: TextDirection.rtl,
        style: TextStyle(
          color: AppColors.primaryNavy,
          fontSize: (13 * scale).clamp(11, 13),
          fontWeight: FontWeight.w700,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildHeadingRow(double scale) {
    final double speakerSize = (56 * scale).clamp(38, 56);
    final double speakerIconSize = (24 * scale).clamp(18, 24);

    // Matches Figma screenshot order: heading on left, speaker button on right
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            child: Text(
              'نبدأ بربط الجهاز',
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.primaryNavy,
                fontSize: (50 * scale).clamp(26, 50),
                fontWeight: FontWeight.w400,
                height: 1.36,
              ),
            ),
          ),
          SizedBox(width: (16 * scale).clamp(10, 16)),
          Material(
            color: AppColors.purpleBg,
            shape: const CircleBorder(
              side: BorderSide(color: _speakerBorder, width: 1),
            ),
            child: InkWell(
              onTap: _handleSpeakTap,
              customBorder: const CircleBorder(),
              child: Tooltip(
                message: 'الاستماع إلى التعليمات',
                child: SizedBox(
                  width: speakerSize,
                  height: speakerSize,
                  child: Center(
                    child: SvgPicture.asset(
                      '$_assetBase/speaker.svg',
                      width: speakerIconSize,
                      height: speakerIconSize,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCards({required double scale, required double maxWidth}) {
    final double gap = (32 * scale).clamp(16, 32);
    final double maxCardByWidth = ((maxWidth - 96 - gap) / 2).clamp(120.0, 320.0);
    final double cardSize = (320 * scale).clamp(120.0, maxCardByWidth);

    // Matches Figma screenshot order: QR card on left, PIN card on right
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LinkOptionCard(
            size: cardSize,
            scale: scale,
            iconAsset: '$_assetBase/qr_icon.svg',
            title: 'امسح رمز QR',
            subtitle: 'بكاميرا الجهاز',
            onTap: _handleQrTap,
            iconCircleColor: _iconCircleBg,
            shadowColor: _cardShadowColor,
          ),
          SizedBox(width: gap),
          _LinkOptionCard(
            size: cardSize,
            scale: scale,
            iconAsset: '$_assetBase/pin_icon.svg',
            title: 'اكتب الرقم السري',
            subtitle: 'الأرقام التي يعطيها الأهل',
            onTap: _handlePinTap,
            iconCircleColor: _iconCircleBg,
            shadowColor: _cardShadowColor,
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacyNote(double scale) {
    final double iconSize = (20 * scale).clamp(16, 20);
    // Matches Figma screenshot order: text on left, shield icon on right
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              'لن نسأل عن اسم أو رقم هاتف أو بريد أو كلمة سر.',
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSubdued,
                fontSize: (15 * scale).clamp(11, 15),
                fontWeight: FontWeight.w400,
                height: 1.5,
              ),
            ),
          ),
          SizedBox(width: (8 * scale).clamp(6, 8)),
          SvgPicture.asset(
            '$_assetBase/shield.svg',
            width: iconSize,
            height: iconSize,
          ),
        ],
      ),
    );
  }

  Widget _buildPrototypeDetails() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_prototypeExpanded)
            Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: _prototypeBorder,
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'رقم تجريبي: 123456',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: AppColors.textSubdued,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 6),
                  _buildPrototypeCheckbox(
                    label: 'الكاميرا غير متاحة',
                    value: _cameraUnavailable,
                    onChanged: (v) => setState(() => _cameraUnavailable = v),
                  ),
                  const SizedBox(height: 4),
                  _buildPrototypeCheckbox(
                    label: 'لا يوجد إنترنت',
                    value: _noInternet,
                    onChanged: (v) => setState(() => _noInternet = v),
                  ),
                ],
              ),
            ),
          InkWell(
            onTap: () => setState(() => _prototypeExpanded = !_prototypeExpanded),
            borderRadius: BorderRadius.circular(6),
            child: Opacity(
              opacity: 0.6,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _prototypeExpanded ? '▾' : '▸',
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

  Widget _buildPrototypeCheckbox({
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

/// Shared header bar ("تجهيز ملفي" + 4-step progress stepper) used across the
/// child profile setup screens from Figma.
class ChildSetupHeader extends StatelessWidget {
  final double scale;
  final double maxWidth;
  final String title;
  /// Step index (0..3 from left to right) starting at which dots and the
  /// connector line turn navy (`#123665`).
  /// - `3`: Device linking screens (3 blue dots + 1 navy star dot)
  /// - `2`: Avatar & assessment screens (2 blue dots + 2 navy dots)
  /// - `1`: Topics selection screen (1 blue dot + 3 navy dots)
  final int navyFromIndex;
  /// Which dot (0..3 from left to right) displays the gold star emblem.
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

  static const Color _headerBg = Color(0xFFB8DDF5);
  static const Color _headerBorder = Color(0x4D73777F);
  static const Color _stepRingColor = Color(0xFFFAF7FC);
  static const Color _stepLineShadow = Color(0x1F62377E);
  static const Color _stepDotShadow = Color(0x33123665);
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
        color: _headerBg,
        border: Border(
          bottom: BorderSide(color: _headerBorder, width: 1),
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
          // Progress Stepper (centered; exact LTR order: blue dots left, navy star dot right)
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
                          color: _stepLineShadow,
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
          // Screen title anchored right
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
            color: _stepRingColor,
            spreadRadius: 3,
          ),
          BoxShadow(
            color: _stepDotShadow,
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

  static const Color _borderColor = Color(0x1F7056C9);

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
          color: onDark ? Colors.white.withValues(alpha: 0.28) : _borderColor,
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

class _LinkOptionCard extends StatelessWidget {
  final double size;
  final double scale;
  final String iconAsset;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color iconCircleColor;
  final Color shadowColor;

  const _LinkOptionCard({
    required this.size,
    required this.scale,
    required this.iconAsset,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.iconCircleColor,
    required this.shadowColor,
  });

  @override
  Widget build(BuildContext context) {
    final double ratio = size / 320.0;
    final double circleSize = 130 * ratio;
    final double iconSize = 64 * ratio;
    final double radius = (32 * ratio).clamp(20, 32);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: AppColors.borderCard,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 17,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(radius),
          child: Padding(
            padding: EdgeInsets.all(16 * ratio),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: circleSize,
                  height: circleSize,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: iconCircleColor,
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset(
                    iconAsset,
                    width: iconSize,
                    height: iconSize,
                  ),
                ),
                SizedBox(height: 12 * ratio),
                Text(
                  title,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.primaryNavy,
                    fontSize: (30 * ratio).clamp(16, 30),
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: (12 * ratio).clamp(4, 12)),
                Text(
                  subtitle,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textSubdued,
                    fontSize: (16 * ratio).clamp(11, 16),
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
