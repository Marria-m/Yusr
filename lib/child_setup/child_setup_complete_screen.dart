import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../common/child_setup_components.dart';
import '../dashboards/child_home_screen.dart';
import '../styles/app_theme.dart';
import 'child_setup_models.dart';

/// [ChildSetupCompleteScreen] implements the final celebration screen of the
/// child profile setup flow from Figma node `481:2607`
/// ("اكتمل ملفّكِ بنجاح" / "أحسنتِ يا نورة!").
///
/// Mirrors `ChildProfile.yaml` fields: [childName] (`alias`), [selectedAvatar]
/// (`companion`), [startingLevelUpdate] (`startingLevel` + `isLevelProvisional`),
/// and [selectedTopicSlugs] (`favouriteTopics`).
class ChildSetupCompleteScreen extends StatefulWidget {
  final ChildAvatar selectedAvatar;
  final String childName;
  final StartingLevelUpdate startingLevelUpdate;
  final List<String> selectedTopicSlugs;
  final List<String> selectedTopics;
  final VoidCallback? onStartFirstStory;

  const ChildSetupCompleteScreen({
    super.key,
    this.selectedAvatar = ChildAvatar.girl,
    this.childName = 'نورة',
    this.startingLevelUpdate = StartingLevelUpdate.provisionalBeginner,
    this.selectedTopicSlugs = const [],
    this.selectedTopics = const [],
    this.onStartFirstStory,
  });

  @override
  State<ChildSetupCompleteScreen> createState() =>
      _ChildSetupCompleteScreenState();
}

class _ChildSetupCompleteScreenState extends State<ChildSetupCompleteScreen> {
  static const String _assetBase = 'assets/icons/link_device';

  bool get _isBoy => widget.selectedAvatar == ChildAvatar.boy;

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

  void _handleStartFirstStory() {
    if (widget.onStartFirstStory != null) {
      widget.onStartFirstStory!();
      return;
    }
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => ChildHomeScreen(
          selectedAvatar: widget.selectedAvatar,
          childName: widget.childName,
        ),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChildFontScope(
      child: Scaffold(
      backgroundColor: AppColors.setupPageOffWhite,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isCompact =
                constraints.maxHeight < 700 || constraints.maxWidth < 960;
            final double scale = isCompact
                ? ((constraints.maxHeight - 40) / 720).clamp(0.45, 0.88)
                : 1.0;

            final String topicsSubtitle = widget.selectedTopics.isNotEmpty
                ? widget.selectedTopics.take(2).join(' • ')
                : (_isBoy ? 'استمتع بقصصك الخاصة' : 'استمتعي بقصصك الخاصة');
            final String levelSubtitle = widget.startingLevelUpdate.isLevelProvisional
                ? 'المستوى ${widget.startingLevelUpdate.startingLevel} (مؤقت)'
                : 'المستوى ${widget.startingLevelUpdate.startingLevel}';

            return Center(
              child: Padding(
                padding: EdgeInsets.all((28 * scale).clamp(12, 36)),
                child: Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(
                    maxWidth: 1120,
                    maxHeight: 720,
                  ),
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular((28 * scale).clamp(20, 28)),
                    border: Border.all(color: AppColors.borderReview, width: 1.37),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.lavenderBg,
                        AppColors.setupCompleteCardEnd,
                      ],
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.shadowReviewCard,
                        blurRadius: 38,
                        offset: Offset(0, 15),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular((28 * scale).clamp(20, 28)),
                    child: Stack(
                      children: [
                        // Top decorative soft blue circle
                        Positioned(
                          right: (220 * scale).clamp(60, 280),
                          top: -120 * scale,
                          child: Container(
                            width: 220 * scale,
                            height: 220 * scale,
                            decoration: const BoxDecoration(
                              color: AppColors.setupBlobBlue,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        // Bottom-left decorative soft yellow circle
                        Positioned(
                          left: -40 * scale,
                          bottom: -20 * scale,
                          child: Container(
                            width: 150 * scale,
                            height: 150 * scale,
                            decoration: const BoxDecoration(
                              color: AppColors.setupBlobYellow,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        // Back button added for navigation safety
                        Positioned(
                          left: (28 * scale).clamp(14, 28),
                          top: (22 * scale).clamp(12, 22),
                          child: ChildSetupBackButton(scale: scale * 0.9),
                        ),
                        // Main centered content
                        Center(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.symmetric(
                              horizontal: (32 * scale).clamp(16, 48),
                              vertical: (24 * scale).clamp(14, 32),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Green success badge
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: (20 * scale).clamp(14, 22),
                                    vertical: (8 * scale).clamp(5, 8),
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.setupSuccessPillBg,
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                  child: Directionality(
                                    textDirection: TextDirection.ltr,
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        SvgPicture.asset(
                                          '$_assetBase/check_green.svg',
                                          width: (22 * scale).clamp(16, 22),
                                          height: (22 * scale).clamp(16, 22),
                                        ),
                                        SizedBox(width: (8 * scale).clamp(5, 8)),
                                        Text(
                                          _isBoy
                                              ? 'اكتمل ملفّكَ بنجاح'
                                              : 'اكتمل ملفّكِ بنجاح',
                                          textDirection: TextDirection.rtl,
                                          style: TextStyle(
                                            color: AppColors.setupSuccessText,
                                            fontSize:
                                                (18 * scale).clamp(13, 18),
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: (22 * scale).clamp(10, 22)),
                                Text(
                                  _isBoy
                                      ? 'أحسنتَ يا ${widget.childName}!\nكل شيء جاهز لنبدأ القراءة'
                                      : 'أحسنتِ يا ${widget.childName}!\nكل شيء جاهز لنبدأ القراءة',
                                  textDirection: TextDirection.rtl,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: AppColors.textDark,
                                    fontSize: (52 * scale).clamp(24, 55),
                                    fontWeight: FontWeight.w400,
                                    height: 1.32,
                                    letterSpacing: -0.6,
                                  ),
                                ),
                                SizedBox(height: (36 * scale).clamp(16, 36)),
                                // Two summary cards (left: topics yellow, right: level purple)
                                Directionality(
                                  textDirection: TextDirection.ltr,
                                  child: Wrap(
                                    spacing: (40 * scale).clamp(16, 72),
                                    runSpacing: (14 * scale).clamp(10, 14),
                                    alignment: WrapAlignment.center,
                                    children: [
                                      _buildSummaryCard(
                                        scale: scale,
                                        backgroundColor:
                                            AppColors.setupYellowCardBg,
                                        icon: Icons.person_outline_rounded,
                                        title: 'المواضيع المفضلة',
                                        subtitle: topicsSubtitle,
                                      ),
                                      _buildSummaryCard(
                                        scale: scale,
                                        backgroundColor:
                                            AppColors.setupPurpleCardBg,
                                        icon: Icons.star_outline_rounded,
                                        title: 'مستوى البداية',
                                        subtitle: levelSubtitle,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: (40 * scale).clamp(18, 44)),
                                // Primary CTA button
                                Material(
                                  color: AppColors.setupPrimaryAction,
                                  borderRadius: BorderRadius.circular(32),
                                  child: InkWell(
                                    onTap: _handleStartFirstStory,
                                    borderRadius: BorderRadius.circular(32),
                                    child: Container(
                                      constraints: BoxConstraints(
                                        minHeight: (54 * scale).clamp(42, 54),
                                        minWidth: (210 * scale).clamp(160, 220),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                        horizontal: (28 * scale).clamp(18, 28),
                                        vertical: (10 * scale).clamp(8, 12),
                                      ),
                                      child: Text(
                                        _isBoy
                                            ? 'ابدأ أول قِصة لكَ'
                                            : 'ابدأي أول قِصة لكِ',
                                        textDirection: TextDirection.rtl,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: (20 * scale).clamp(14, 21),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ),
    );
  }

  Widget _buildSummaryCard({
    required double scale,
    required Color backgroundColor,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final double cardWidth = (321 * scale).clamp(220, 321);
    final double iconSize = (62 * scale).clamp(42, 62);

    return Container(
      width: cardWidth,
      padding: EdgeInsets.symmetric(
        horizontal: (16 * scale).clamp(10, 16),
        vertical: (18 * scale).clamp(12, 18),
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular((28 * scale).clamp(18, 28)),
        border: Border.all(color: AppColors.borderCard, width: 1.37),
        boxShadow: const [
          BoxShadow(
            color: AppColors.setupCardShadowSoft,
            blurRadius: 19,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  title,
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: AppColors.setupTitleNavy,
                    fontSize: (19 * scale).clamp(13, 19),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: (4 * scale).clamp(2, 4)),
                Text(
                  subtitle,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.primaryNavy,
                    fontSize: (22 * scale).clamp(14, 24),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: (12 * scale).clamp(8, 12)),
          Container(
            width: iconSize,
            height: iconSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.setupTileIconBg,
              borderRadius: BorderRadius.circular((20 * scale).clamp(14, 20)),
            ),
            child: Icon(
              icon,
              color: AppColors.textDark,
              size: (28 * scale).clamp(20, 28),
            ),
          ),
        ],
      ),
    );
  }
}
