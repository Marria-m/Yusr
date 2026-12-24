import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../styles/app_theme.dart';
import 'child_setup_avatar_screen.dart';
import 'link_device_screen.dart';

/// [ChildSetupWelcomeScreen] implements the dark-navy welcome screen
/// ("تم ربط الجهاز" / "أهلاً بكم في يُسر") from Figma node 976:1799.
///
/// Includes a subtle back button (added for navigation safety) and navigates
/// to [ChildSetupAvatarScreen] when tapping "هيا نبدأ".
class ChildSetupWelcomeScreen extends StatefulWidget {
  final VoidCallback? onStartTap;
  final VoidCallback? onListenTap;

  const ChildSetupWelcomeScreen({
    super.key,
    this.onStartTap,
    this.onListenTap,
  });

  @override
  State<ChildSetupWelcomeScreen> createState() =>
      _ChildSetupWelcomeScreenState();
}

class _ChildSetupWelcomeScreenState extends State<ChildSetupWelcomeScreen> {
  static const Color _subtitleColor = Color(0xFFCBDFF5);
  static const Color _letterLightBlue = Color(0xFF9BCDFA);
  static const Color _startButtonShadow = Color(0x730A2347);

  static const String _iconBase = 'assets/icons/link_device';
  static const String _imageBase = 'assets/images/child_setup';

  // Decorative star dots matching Figma positions on the 1210x835 canvas
  static const List<_StarDot> _stars = [
    _StarDot(0.37, 0.53, 5, 0.25),
    _StarDot(0.74, 0.36, 7, 0.39),
    _StarDot(0.11, 0.19, 9, 0.76),
    _StarDot(0.48, 0.02, 3, 0.90),
    _StarDot(0.85, 0.55, 5, 0.80),
    _StarDot(0.22, 0.38, 7, 0.59),
    _StarDot(0.59, 0.21, 9, 0.41),
    _StarDot(0.96, 0.04, 3, 0.25),
    _StarDot(0.33, 0.57, 5, 0.39),
    _StarDot(0.70, 0.40, 7, 0.76),
    _StarDot(0.07, 0.23, 9, 0.95),
    _StarDot(0.44, 0.06, 3, 0.85),
    _StarDot(0.81, 0.59, 5, 0.59),
    _StarDot(0.18, 0.42, 7, 0.41),
    _StarDot(0.55, 0.25, 9, 0.25),
    _StarDot(0.92, 0.08, 3, 0.39),
    _StarDot(0.29, 0.61, 5, 0.76),
    _StarDot(0.66, 0.44, 7, 0.92),
    _StarDot(0.03, 0.27, 9, 0.85),
    _StarDot(0.40, 0.10, 3, 0.59),
    _StarDot(0.77, 0.63, 5, 0.41),
    _StarDot(0.14, 0.46, 7, 0.25),
    _StarDot(0.51, 0.29, 9, 0.39),
    _StarDot(0.88, 0.12, 3, 0.76),
    _StarDot(0.25, 0.65, 5, 0.95),
    _StarDot(0.62, 0.48, 7, 0.85),
    _StarDot(0.98, 0.31, 9, 0.59),
  ];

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

  void _handleStart() {
    if (widget.onStartTap != null) {
      widget.onStartTap!();
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ChildSetupAvatarScreen()),
    );
  }

  void _handleListen() {
    if (widget.onListenTap != null) {
      widget.onListenTap!();
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text(
            'أهلاً بكم في يُسر! هذا ملفكم الخاص. سنبدأ معًا بتجهيزه خطوة خطوة.',
            textAlign: TextAlign.right,
          ),
          backgroundColor: AppColors.primaryButtonDark,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryNavy,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final double w = constraints.maxWidth;
          final double h = constraints.maxHeight;
          final bool isCompact = h < 680 || w < 950;
          final double scale = isCompact
              ? math.min(w / 1210, h / 835).clamp(0.48, 0.9)
              : 1.0;

          return Stack(
            children: [
              // Twinkling stars backdrop
              ..._stars.map((s) {
                final double size = (s.size * scale).clamp(2.5, 9);
                return Positioned(
                  left: s.rx * w,
                  top: s.ry * h,
                  child: Opacity(
                    opacity: s.opacity,
                    child: Container(
                      width: size,
                      height: size,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x99FFFFFF),
                            blurRadius: 12,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: (40 * scale).clamp(20, 48),
                    vertical: (16 * scale).clamp(8, 24),
                  ),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 52,
                          child: _buildTextSection(scale),
                        ),
                        Expanded(
                          flex: 48,
                          child: _buildCharacterSection(scale),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Subtle back button (added since Figma frame didn't include one)
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: (32 * scale).clamp(16, 32),
                    top: (20 * scale).clamp(10, 20),
                  ),
                  child: ChildSetupBackButton(
                    scale: scale,
                    onDark: true,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTextSection(double scale) {
    final double headingSize = (85 * scale).clamp(36, 85);
    final double underlineWidth = (157.328 * scale).clamp(72, 157.328);
    final double underlineHeight = (16 * scale).clamp(8, 16);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Glass badge "تم ربط الجهاز"
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: (36 * scale).clamp(16, 36),
            vertical: (14 * scale).clamp(6, 14),
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.25),
              width: 1.8,
            ),
          ),
          child: Text(
            'تم ربط الجهاز',
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: AppColors.accentGoldLight,
              fontSize: (24 * scale).clamp(13, 24),
              fontWeight: FontWeight.w400,
              letterSpacing: 0.6,
              height: 1.5,
            ),
          ),
        ),
        SizedBox(height: (24 * scale).clamp(10, 24)),
        // Heading "أهلاً بكم / في يُسر" + yellow underline
        Text(
          'أهلاً بكم',
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: headingSize,
            fontWeight: FontWeight.w400,
            height: 1.15,
          ),
        ),
        Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'في  ',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: headingSize,
                  fontWeight: FontWeight.w400,
                  height: 1.15,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'يُسر',
                    style: TextStyle(
                      color: AppColors.accentGold,
                      fontSize: headingSize,
                      fontWeight: FontWeight.w400,
                      height: 1.15,
                    ),
                  ),
                  SvgPicture.asset(
                    '$_iconBase/welcome_underline.svg',
                    width: underlineWidth,
                    height: underlineHeight,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: (24 * scale).clamp(10, 24)),
        Text(
          'هذا ملفكم الخاص. سنبدأ معًا بتجهيزه خطوة خطوة.',
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
          style: TextStyle(
            color: _subtitleColor,
            fontSize: (28 * scale).clamp(14, 28),
            fontWeight: FontWeight.w400,
            height: 1.65,
          ),
        ),
        SizedBox(height: (36 * scale).clamp(16, 36)),
        // Buttons row (left: هيا نبدأ, right: الاستماع)
        Directionality(
          textDirection: TextDirection.ltr,
          child: Wrap(
            spacing: (20 * scale).clamp(10, 20),
            runSpacing: (12 * scale).clamp(8, 12),
            alignment: WrapAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular((34 * scale).clamp(22, 34)),
                  boxShadow: const [
                    BoxShadow(
                      color: _startButtonShadow,
                      blurRadius: 26,
                      offset: Offset(0, 14),
                    ),
                  ],
                ),
                child: Material(
                  color: AppColors.containerLightBg,
                  borderRadius: BorderRadius.circular((34 * scale).clamp(22, 34)),
                  child: InkWell(
                    onTap: _handleStart,
                    borderRadius: BorderRadius.circular((34 * scale).clamp(22, 34)),
                    child: Container(
                      constraints: BoxConstraints(
                        minHeight: (88 * scale).clamp(48, 88),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: (48 * scale).clamp(22, 48),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '←',
                            style: TextStyle(
                              color: AppColors.primaryNavy,
                              fontSize: (44 * scale).clamp(22, 44),
                              fontWeight: FontWeight.w400,
                              height: 1.0,
                            ),
                          ),
                          SizedBox(width: (16 * scale).clamp(8, 16)),
                          Text(
                            'هيا نبدأ',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: AppColors.primaryNavy,
                              fontSize: (36 * scale).clamp(18, 36),
                              fontWeight: FontWeight.w400,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Material(
                color: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular((34 * scale).clamp(22, 34)),
                  side: BorderSide(
                    color: Colors.white.withValues(alpha: 0.30),
                    width: 1,
                  ),
                ),
                child: InkWell(
                  onTap: _handleListen,
                  borderRadius: BorderRadius.circular((34 * scale).clamp(22, 34)),
                  child: Container(
                    constraints: BoxConstraints(
                      minHeight: (88 * scale).clamp(48, 88),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: (36 * scale).clamp(18, 36),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          '$_iconBase/speaker_white.svg',
                          width: (32 * scale).clamp(20, 32),
                          height: (32 * scale).clamp(20, 32),
                        ),
                        SizedBox(width: (12 * scale).clamp(6, 12)),
                        Text(
                          'الاستماع',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: AppColors.textWhite,
                            fontSize: (32 * scale).clamp(16, 32),
                            fontWeight: FontWeight.w400,
                            height: 1.4,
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
      ],
    );
  }

  Widget _buildCharacterSection(double scale) {
    final double stageSize = (540 * scale).clamp(240, 540);
    final double ringSize = (420 * scale).clamp(190, 420);
    final double glowSize = (360 * scale).clamp(165, 360);
    final double letterSize = (64 * scale).clamp(28, 64);

    return Center(
      child: SizedBox(
        width: stageSize,
        height: stageSize * 1.15,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            // Soft golden outer ring
            Container(
              width: ringSize,
              height: ringSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.accentGold.withValues(alpha: 0.45),
                  width: 2,
                ),
              ),
            ),
            // Radial golden glow behind the character
            Container(
              width: glowSize,
              height: glowSize,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Color(0xE0FFF0AE),
                    Color(0xAAFFE689),
                    Color(0x55FFDC64),
                    Color(0x00FFDC64),
                  ],
                  stops: [0.0, 0.25, 0.55, 1.0],
                ),
              ),
            ),
            // Yusr girl character illustration
            Positioned(
              bottom: 0,
              child: Image.asset(
                '$_imageBase/yusr_welcome_girl.png',
                width: (470 * scale).clamp(210, 470),
                fit: BoxFit.contain,
              ),
            ),
            // Floating Arabic letters matching Figma screenshot
            Positioned(
              right: stageSize * 0.14,
              top: stageSize * 0.01,
              child: Transform.rotate(
                angle: -11.75 * math.pi / 180,
                child: Text(
                  'ق',
                  style: TextStyle(
                    color: AppColors.primaryBlue,
                    fontSize: letterSize,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            Positioned(
              left: stageSize * 0.12,
              top: stageSize * 0.16,
              child: Transform.rotate(
                angle: 17.99 * math.pi / 180,
                child: Text(
                  'ب',
                  style: TextStyle(
                    color: _letterLightBlue,
                    fontSize: letterSize,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            Positioned(
              left: stageSize * 0.01,
              top: stageSize * 0.42,
              child: Transform.rotate(
                angle: 6.08 * math.pi / 180,
                child: Text(
                  'ك',
                  style: TextStyle(
                    color: AppColors.purpleBg,
                    fontSize: letterSize,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            Positioned(
              right: stageSize * 0.04,
              top: stageSize * 0.56,
              child: Transform.rotate(
                angle: -0.23 * math.pi / 180,
                child: Text(
                  'م',
                  style: TextStyle(
                    color: AppColors.accentGoldLight,
                    fontSize: letterSize,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            Positioned(
              left: stageSize * 0.14,
              bottom: stageSize * 0.10,
              child: Transform.rotate(
                angle: -11.04 * math.pi / 180,
                child: Text(
                  'أ',
                  style: TextStyle(
                    color: AppColors.accentGold,
                    fontSize: letterSize,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StarDot {
  final double rx;
  final double ry;
  final double size;
  final double opacity;

  const _StarDot(this.rx, this.ry, this.size, this.opacity);
}
