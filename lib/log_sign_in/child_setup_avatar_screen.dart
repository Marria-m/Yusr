import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../styles/app_theme.dart';
import 'child_setup_assessment_intro_screen.dart';
import 'link_device_screen.dart';

/// Represents the reading companion avatar chosen by the child.
enum ChildAvatar { boy, girl }

/// [ChildSetupAvatarScreen] combines Figma nodes `481:2392` (boy selected) and
/// `476:2184` (girl selected) into one interactive stateful screen.
///
/// Includes a back button (added for navigation safety) and navigates to
/// [ChildSetupAssessmentIntroScreen] when tapping "التالي".
class ChildSetupAvatarScreen extends StatefulWidget {
  final ChildAvatar initialAvatar;
  final ValueChanged<ChildAvatar>? onNext;

  const ChildSetupAvatarScreen({
    super.key,
    this.initialAvatar = ChildAvatar.boy,
    this.onNext,
  });

  @override
  State<ChildSetupAvatarScreen> createState() => _ChildSetupAvatarScreenState();
}

class _ChildSetupAvatarScreenState extends State<ChildSetupAvatarScreen> {
  static const Color _selectedCardBg = Color(0xFFE8F2FA);
  static const Color _selectedBorder = Color(0xFF146CC5);
  static const Color _selectedShadow = Color(0x38146CC5);
  static const Color _unselectedCardBg = Color(0xFFF5F9FD);
  static const Color _unselectedBorder = Color(0xFFB7CADD);
  static const Color _unselectedShadow = Color(0x291C5382);
  static const Color _titleColor = Color(0xFF17324F);
  static const Color _nextButtonBg = Color(0xFF176DA5);
  static const Color _nextButtonText = Color(0xFFEAF5FC);
  static const Color _girlCircleBg = Color(0xFFD5E9FB);
  static const Color _bgGradStart = Color(0xFFEDF5FC);
  static const Color _bgGradEnd = Color(0xFFE5F1FA);

  static const String _imageBase = 'assets/images/child_setup';

  late ChildAvatar _selectedAvatar;

  @override
  void initState() {
    super.initState();
    _selectedAvatar = widget.initialAvatar;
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

  void _selectAvatar(ChildAvatar avatar) {
    setState(() => _selectedAvatar = avatar);
    final String name = avatar == ChildAvatar.boy ? 'يُسر الولد' : 'يُسر البنت';
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('اخترتَ $name', textAlign: TextAlign.right),
          duration: const Duration(milliseconds: 1100),
          backgroundColor: AppColors.primaryNavy,
        ),
      );
  }

  void _handleNext() {
    if (widget.onNext != null) {
      widget.onNext!(_selectedAvatar);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChildSetupAssessmentIntroScreen(
          selectedAvatar: _selectedAvatar,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgGradStart,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_bgGradStart, _bgGradEnd],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool isCompact =
                  constraints.maxHeight < 720 || constraints.maxWidth < 950;
              final double scale = isCompact
                  ? ((constraints.maxHeight - 64) / 730).clamp(0.42, 0.85)
                  : 1.0;

              return Column(
                children: [
                  ChildSetupHeader(
                    scale: scale,
                    maxWidth: constraints.maxWidth,
                    navyFromIndex: 2,
                  ),
                  Expanded(
                    child: Stack(
                      children: [
                        Center(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.symmetric(
                              horizontal: isCompact ? 20 : 56,
                              vertical: isCompact ? 8 : 16,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Badge "رفيق القراءة"
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: (14 * scale).clamp(10, 14),
                                    vertical: (6 * scale).clamp(4, 6),
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.purpleBg,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    'رفيق القراءة',
                                    textDirection: TextDirection.rtl,
                                    style: TextStyle(
                                      color: AppColors.purpleText,
                                      fontSize: (12.5 * scale).clamp(10, 12.5),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                SizedBox(height: (12 * scale).clamp(6, 12)),
                                Text(
                                  'كيف تحب أن يظهر يُسر؟',
                                  textDirection: TextDirection.rtl,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: _titleColor,
                                    fontSize: (36 * scale).clamp(20, 36),
                                    fontWeight: FontWeight.w800,
                                    height: 1.25,
                                  ),
                                ),
                                SizedBox(height: (6 * scale).clamp(3, 6)),
                                Text(
                                  'اختر الشخصية التي سترافقك في القصص. يمكنك تغييرها لاحقًا.',
                                  textDirection: TextDirection.rtl,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColors.textSubdued,
                                    fontSize: (16 * scale).clamp(12, 16),
                                    fontWeight: FontWeight.w400,
                                    height: 1.6,
                                  ),
                                ),
                                SizedBox(height: (18 * scale).clamp(10, 18)),
                                _buildCardsRow(scale, constraints.maxWidth),
                                SizedBox(height: (28 * scale).clamp(12, 28)),
                                _buildFooterBar(scale),
                              ],
                            ),
                          ),
                        ),
                        // Back button added for navigation safety
                        Positioned(
                          left: (40 * scale).clamp(16, 40),
                          top: (20 * scale).clamp(8, 20),
                          child: ChildSetupBackButton(scale: scale),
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

  Widget _buildCardsRow(double scale, double maxWidth) {
    final double gap = (37 * scale).clamp(14, 37);
    final double maxCardWidth = ((maxWidth - 112 - gap) / 2).clamp(160.0, 368.0);
    final double cardWidth = (368 * scale).clamp(160.0, maxCardWidth);
    final double cardHeight = (cardWidth * (452.6 / 368)).clamp(190.0, 452.6);

    // Exact Figma order (left: Boy, right: Girl)
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildAvatarCard(
            width: cardWidth,
            height: cardHeight,
            isSelected: _selectedAvatar == ChildAvatar.boy,
            circleColor: AppColors.purpleBg,
            imageAsset: '$_imageBase/yusr_boy.png',
            title: 'يُسر الولد',
            subtitle: 'سأكون رفيقك في كل قصة',
            onTap: () => _selectAvatar(ChildAvatar.boy),
          ),
          SizedBox(width: gap),
          _buildAvatarCard(
            width: cardWidth,
            height: cardHeight,
            isSelected: _selectedAvatar == ChildAvatar.girl,
            circleColor: _girlCircleBg,
            imageAsset: '$_imageBase/yusr_girl.png',
            title: 'يُسر البنت',
            subtitle: 'سأكون رفيقتك في كل قصة',
            onTap: () => _selectAvatar(ChildAvatar.girl),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatarCard({
    required double width,
    required double height,
    required bool isSelected,
    required Color circleColor,
    required String imageAsset,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final double ratio = width / 368.0;
    final double radius = (36.8 * ratio).clamp(20, 36.8);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: isSelected ? _selectedCardBg : _unselectedCardBg,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: isSelected ? _selectedBorder : _unselectedBorder,
          width: isSelected ? 2.7 : 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected ? _selectedShadow : _unselectedShadow,
            blurRadius: isSelected ? 35 : 32,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(radius),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Selection check indicator (top-right inside card)
              Positioned(
                top: 16 * ratio,
                right: 18 * ratio,
                child: Icon(
                  isSelected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: _selectedBorder,
                  size: (32 * ratio).clamp(20, 32),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 240 * ratio,
                    height: 304 * ratio,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                          bottom: 12 * ratio,
                          child: Container(
                            width: 240 * ratio,
                            height: 240 * ratio,
                            decoration: BoxDecoration(
                              color: circleColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Image.asset(
                          imageAsset,
                          width: 203 * ratio,
                          height: 304 * ratio,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: (16 * ratio).clamp(6, 16)),
                  Text(
                    title,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: _titleColor,
                      fontSize: (21.6 * ratio).clamp(13, 21.6),
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: (4 * ratio).clamp(2, 4)),
                  Text(
                    subtitle,
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.textSubdued,
                      fontSize: (13.6 * ratio).clamp(10, 13.6),
                      fontWeight: FontWeight.w700,
                      height: 1.4,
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

  Widget _buildFooterBar(double scale) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 832),
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Material(
              color: _nextButtonBg,
              borderRadius: BorderRadius.circular(32),
              child: InkWell(
                onTap: _handleNext,
                borderRadius: BorderRadius.circular(32),
                child: Container(
                  constraints: BoxConstraints(
                    minHeight: (48 * scale).clamp(38, 48),
                    minWidth: (128 * scale).clamp(100, 128),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: (20 * scale).clamp(14, 20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.arrow_back_rounded,
                        color: _nextButtonText,
                        size: (23 * scale).clamp(18, 23),
                      ),
                      SizedBox(width: (10 * scale).clamp(6, 10)),
                      Text(
                        'التالي',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: _nextButtonText,
                          fontSize: (16 * scale).clamp(13, 16),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'اضغط على الشخصية لسماع اسمها',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: AppColors.textSubdued,
                    fontSize: (14.4 * scale).clamp(11, 14.4),
                  ),
                ),
                SizedBox(width: (8 * scale).clamp(6, 8)),
                Icon(
                  Icons.volume_up_rounded,
                  color: AppColors.textSubdued,
                  size: (23 * scale).clamp(18, 23),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
