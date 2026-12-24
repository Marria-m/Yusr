import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../common/child_setup_components.dart';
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
  static const String _assetBase = 'assets/icons/link_device';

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
    return ChildFontScope(
      child: Scaffold(
      backgroundColor: AppColors.containerLightBg,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.setupBackgroundGradient,
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool isCompact =
                  constraints.maxHeight < 650 || constraints.maxWidth < 900;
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
                                _buildActionCards(
                                  scale: scale,
                                  maxWidth: constraints.maxWidth,
                                ),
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
                            child: ChildSetupPrototypePanel(
                              cameraUnavailable: _cameraUnavailable,
                              noInternet: _noInternet,
                              onCameraUnavailableChanged: (v) =>
                                  setState(() => _cameraUnavailable = v),
                              onNoInternetChanged: (v) =>
                                  setState(() => _noInternet = v),
                            ),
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
              side: BorderSide(color: AppColors.setupPurpleBorder, width: 1),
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
    final double maxCardByWidth =
        ((maxWidth - 96 - gap) / 2).clamp(120.0, 320.0);
    final double cardSize = (320 * scale).clamp(120.0, maxCardByWidth);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LinkOptionCard(
            size: cardSize,
            iconAsset: '$_assetBase/qr_icon.svg',
            title: 'امسح رمز QR',
            subtitle: 'بكاميرا الجهاز',
            onTap: _handleQrTap,
          ),
          SizedBox(width: gap),
          _LinkOptionCard(
            size: cardSize,
            iconAsset: '$_assetBase/pin_icon.svg',
            title: 'اكتب الرقم السري',
            subtitle: 'الأرقام التي يعطيها الأهل',
            onTap: _handlePinTap,
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacyNote(double scale) {
    final double iconSize = (20 * scale).clamp(16, 20);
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
}

class _LinkOptionCard extends StatelessWidget {
  final double size;
  final String iconAsset;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _LinkOptionCard({
    required this.size,
    required this.iconAsset,
    required this.title,
    required this.subtitle,
    required this.onTap,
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
        boxShadow: const [
          BoxShadow(
            color: AppColors.setupCardShadow,
            blurRadius: 17,
            offset: Offset(0, 12),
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
                  decoration: const BoxDecoration(
                    color: AppColors.setupIconCircle,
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
