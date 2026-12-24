import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../styles/app_theme.dart';
import 'child_setup_pin_screen.dart';
import 'child_setup_welcome_screen.dart';
import 'link_device_screen.dart';

/// [ChildSetupQrScreen] implements the tablet/landscape QR scan screen
/// ("تجهيز ملفي" / "امسح رمز QR") from Figma node 976:1280.
///
/// Separate from the existing portrait [QrScanScreen] used by [ChildLoginScreen].
/// Includes the camera-unavailable card state, fallback button to
/// [ChildSetupPinScreen], back button, and collapsible `PROTOTYPE_ONLY` controls.
class ChildSetupQrScreen extends StatefulWidget {
  final VoidCallback? onUsePinTap;
  final VoidCallback? onScanSuccess;
  final bool showPrototypeControls;

  const ChildSetupQrScreen({
    super.key,
    this.onUsePinTap,
    this.onScanSuccess,
    this.showPrototypeControls = true,
  });

  @override
  State<ChildSetupQrScreen> createState() => _ChildSetupQrScreenState();
}

class _ChildSetupQrScreenState extends State<ChildSetupQrScreen> {
  static const Color _bgGradientTop = Color(0xFFF4F8FB);
  static const Color _bgGradientBottom = Color(0xFFE6F1FB);
  static const Color _primaryPillBg = Color(0xFF176DA5);
  static const Color _primaryPillText = Color(0xFFF5F9FD);
  static const Color _cameraSubtitle = Color(0xFFCBDFF5);
  static const Color _cameraShadow = Color(0x331F5785);
  static const Color _prototypeBorder = Color(0x40123665);

  static const String _assetBase = 'assets/icons/link_device';

  bool _prototypeExpanded = false;
  bool _cameraUnavailable = true; // Matches Figma screenshot state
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

  void _handleUsePinTap() {
    if (widget.onUsePinTap != null) {
      widget.onUsePinTap!();
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const ChildSetupPinScreen()),
    );
  }

  void _handleSimulateValidScan() {
    if (_noInternet) {
      _showMessage('لا يوجد اتصال بالإنترنت حاليًا. تحقق من الشبكة وحاول مرة أخرى.');
      return;
    }
    if (widget.onScanSuccess != null) {
      widget.onScanSuccess!();
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ChildSetupWelcomeScreen()),
    );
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
              final bool isCompact =
                  constraints.maxHeight < 700 || constraints.maxWidth < 900;
              final double scale = isCompact
                  ? ((constraints.maxHeight - 70) / 700).clamp(0.45, 0.85)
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
                              vertical: isCompact ? 10 : 18,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'امسح رمز QR',
                                  textDirection: TextDirection.rtl,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColors.primaryNavy,
                                    fontSize: (44 * scale).clamp(24, 44),
                                    fontWeight: FontWeight.w400,
                                    height: 1.36,
                                  ),
                                ),
                                Text(
                                  'ضع الرمز الذي يعرضه الأهل داخل الإطار',
                                  textDirection: TextDirection.rtl,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColors.textSubdued,
                                    fontSize: (20 * scale).clamp(13, 20),
                                    fontWeight: FontWeight.w400,
                                    height: 1.5,
                                  ),
                                ),
                                SizedBox(height: (20 * scale).clamp(10, 20)),
                                _buildCameraCard(scale, constraints.maxWidth),
                                SizedBox(height: (20 * scale).clamp(12, 20)),
                                _buildUsePinButton(scale),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: (40 * scale).clamp(16, 40),
                          top: (24 * scale).clamp(10, 24),
                          child: ChildSetupBackButton(scale: scale),
                        ),
                        if (widget.showPrototypeControls)
                          Positioned(
                            left: (24 * scale).clamp(12, 24),
                            bottom: (12 * scale).clamp(6, 12),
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

  Widget _buildCameraCard(double scale, double maxWidth) {
    final double cardWidth =
        (540 * scale).clamp(260.0, (maxWidth - 48).clamp(260.0, 540.0));
    final double cardHeight = (390 * scale).clamp(170, 390);
    final double circleSize = (84 * scale).clamp(50, 84);
    final double iconSize = (40 * scale).clamp(24, 40);

    return Container(
      width: cardWidth,
      height: cardHeight,
      padding: EdgeInsets.symmetric(horizontal: (40 * scale).clamp(18, 40)),
      decoration: BoxDecoration(
        color: AppColors.primaryNavy,
        borderRadius: BorderRadius.circular((32 * scale).clamp(20, 32)),
        boxShadow: const [
          BoxShadow(
            color: _cameraShadow,
            blurRadius: 28,
            offset: Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: circleSize,
            height: circleSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: _cameraUnavailable
                ? SvgPicture.asset(
                    '$_assetBase/camera_off.svg',
                    width: iconSize,
                    height: iconSize,
                  )
                : Icon(
                    Icons.qr_code_scanner_rounded,
                    color: AppColors.textWhite,
                    size: iconSize,
                  ),
          ),
          SizedBox(height: (12 * scale).clamp(8, 12)),
          Text(
            _cameraUnavailable
                ? 'لا نستطيع فتح الكاميرا الآن'
                : 'الكاميرا جاهزة لمسح رمز QR',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: (24 * scale).clamp(16, 24),
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
          SizedBox(height: (6 * scale).clamp(4, 6)),
          Text(
            _cameraUnavailable
                ? 'لا بأس! يمكن كتابة الرقم السري بدلًا من ذلك.'
                : 'وجّه الكاميرا نحو الرمز الظاهر لدى ولي الأمر.',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _cameraSubtitle,
              fontSize: (16 * scale).clamp(12, 16),
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUsePinButton(double scale) {
    final double height = (56 * scale).clamp(42, 56);
    final double iconSize = (24 * scale).clamp(18, 24);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Material(
        color: _primaryPillBg,
        borderRadius: BorderRadius.circular(32),
        child: InkWell(
          onTap: _handleUsePinTap,
          borderRadius: BorderRadius.circular(32),
          child: Container(
            constraints: BoxConstraints(
              minHeight: height,
              minWidth: (362 * scale).clamp(240, 362),
            ),
            padding: EdgeInsets.symmetric(
              horizontal: (20 * scale).clamp(16, 20),
              vertical: (8 * scale).clamp(6, 8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'اكتب الرقم السري بدلًا من ذلك',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: _primaryPillText,
                    fontSize: (20 * scale).clamp(14, 20),
                    fontWeight: FontWeight.w700,
                    height: 1.5,
                  ),
                ),
                SizedBox(width: (12 * scale).clamp(8, 12)),
                SvgPicture.asset(
                  '$_assetBase/pin_icon_white.svg',
                  width: iconSize,
                  height: iconSize,
                ),
              ],
            ),
          ),
        ),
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
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _prototypeBorder, width: 1),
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
                  _buildPrototypeLink(
                    label: 'محاكاة مسح رمز صحيح',
                    onTap: _handleSimulateValidScan,
                  ),
                  const SizedBox(height: 4),
                  _buildPrototypeLink(
                    label: 'محاكاة رمز غير صحيح',
                    onTap: () => _showMessage(
                      'رمز QR غير صالح أو منتهي الصلاحية. اطلب رمزًا جديدًا من الأهل.',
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

  Widget _buildPrototypeLink({required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        label,
        textDirection: TextDirection.rtl,
        style: const TextStyle(
          color: AppColors.textSubdued,
          fontSize: 11,
          decoration: TextDecoration.underline,
        ),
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
