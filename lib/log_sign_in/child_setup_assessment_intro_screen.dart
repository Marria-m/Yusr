import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../styles/app_theme.dart';
import 'child_setup_assessment_screen.dart';
import 'child_setup_avatar_screen.dart';
import 'child_setup_topics_screen.dart';
import 'link_device_screen.dart';

/// [ChildSetupAssessmentIntroScreen] implements Figma node `557:2722`
/// ("قبل أن نبدأ مغامرة القراءة") along with the blurred modal dialog
/// [showPostponeAssessmentDialog] from Figma node `558:3952`.
///
/// Includes a back button (added for navigation safety) and adapts Arabic
/// phrasing naturally when [selectedAvatar] is [ChildAvatar.boy] vs [ChildAvatar.girl].
class ChildSetupAssessmentIntroScreen extends StatefulWidget {
  final ChildAvatar selectedAvatar;
  final VoidCallback? onStartAssessment;
  final VoidCallback? onPostponeConfirmed;

  const ChildSetupAssessmentIntroScreen({
    super.key,
    this.selectedAvatar = ChildAvatar.girl,
    this.onStartAssessment,
    this.onPostponeConfirmed,
  });

  @override
  State<ChildSetupAssessmentIntroScreen> createState() =>
      _ChildSetupAssessmentIntroScreenState();
}

class _ChildSetupAssessmentIntroScreenState
    extends State<ChildSetupAssessmentIntroScreen> {
  static const Color _pageBg = Color(0xFFF4F8FB);
  static const Color _headerSpeakerBg = Color(0xFFF5F9FD);
  static const Color _headerSpeakerColor = Color(0xFF146CC5);
  static const Color _outerCardBorder = Color(0xFFDBE7F1);
  static const Color _outerCardShadow = Color(0x14123665);
  static const Color _stepCardGradStart = Color(0xFFFDFBFF);
  static const Color _stepCardGradEnd = Color(0xFFF2EDFF);
  static const Color _stepCardShadow = Color(0x1C1C5382);
  static const Color _stepIconBg = Color(0xFFD8EDFC);
  static const Color _stepTitleColor = Color(0xFF17324F);
  static const Color _yellowStart = Color(0xFFFFFDF7);
  static const Color _yellowEnd = Color(0xFFFFF8DC);
  static const Color _heartBadgeBg = Color(0x4DF5C84B);
  static const Color _primaryButtonBg = Color(0xFF176DA5);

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

  void _handleStartAssessment() {
    if (widget.onStartAssessment != null) {
      widget.onStartAssessment!();
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChildSetupAssessmentScreen(
          selectedAvatar: widget.selectedAvatar,
        ),
      ),
    );
  }

  Future<void> _handlePostponeTap() async {
    final bool? confirmedPostpone = await showPostponeAssessmentDialog(
      context,
      isBoy: _isBoy,
    );
    if (!mounted || confirmedPostpone == null) return;

    if (confirmedPostpone) {
      if (widget.onPostponeConfirmed != null) {
        widget.onPostponeConfirmed!();
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChildSetupTopicsScreen(
              selectedAvatar: widget.selectedAvatar,
            ),
          ),
        );
      }
    } else {
      _handleStartAssessment();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final bool isCompact =
                constraints.maxHeight < 720 || constraints.maxWidth < 960;
            final double scale = isCompact
                ? ((constraints.maxHeight - 60) / 720).clamp(0.42, 0.86)
                : 1.0;

            return Column(
              children: [
                ChildSetupHeader(
                  scale: scale,
                  maxWidth: constraints.maxWidth,
                  navyFromIndex: 2,
                  leadingAction: _buildHeaderSpeakerButton(scale),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      Center(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.symmetric(
                            horizontal: isCompact ? 20 : 36,
                            vertical: isCompact ? 10 : 24,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'قبل أن نبدأ مغامرة القراءة',
                                textDirection: TextDirection.rtl,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.textDark,
                                  fontSize: (51 * scale).clamp(24, 51),
                                  fontWeight: FontWeight.w400,
                                  height: 1.27,
                                ),
                              ),
                              SizedBox(height: (4 * scale).clamp(2, 4)),
                              Text(
                                _isBoy
                                    ? 'سنكتشف معًا القصص الأنسب لكَ'
                                    : 'سنكتشف معًا القصص الأنسب لكِ',
                                textDirection: TextDirection.rtl,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.textSubdued,
                                  fontSize: (32 * scale).clamp(15, 32),
                                  fontWeight: FontWeight.w400,
                                  height: 1.15,
                                ),
                              ),
                              SizedBox(height: (24 * scale).clamp(10, 24)),
                              _buildMainCard(scale, constraints.maxWidth),
                            ],
                          ),
                        ),
                      ),
                      // Back button added for navigation safety
                      Positioned(
                        left: (36 * scale).clamp(14, 36),
                        top: (18 * scale).clamp(8, 18),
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
    );
  }

  Widget _buildHeaderSpeakerButton(double scale) {
    final double size = (48 * scale).clamp(36, 48);
    return Material(
      color: _headerSpeakerBg,
      shape: const CircleBorder(
        side: BorderSide(color: AppColors.borderCard, width: 1.27),
      ),
      elevation: 1,
      child: InkWell(
        onTap: () => _showMessage(
          'تشغيل شرح التقييم: ثلاثة نصوص قصيرة سهلة، ويمكنك التوقف في أي وقت.',
        ),
        customBorder: const CircleBorder(),
        child: Tooltip(
          message: 'استمعي إلى شرح التقييم',
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(
              Icons.volume_up_rounded,
              color: _headerSpeakerColor,
              size: (28 * scale).clamp(20, 28),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainCard(double scale, double maxWidth) {
    final double outerWidth = (947 * scale).clamp(300.0, maxWidth - 40);
    final double innerMaxWidth = (722 * scale).clamp(280.0, outerWidth - 40);

    return Container(
      width: outerWidth,
      padding: EdgeInsets.all((32 * scale).clamp(14, 32)),
      decoration: BoxDecoration(
        color: AppColors.containerLightBg,
        borderRadius: BorderRadius.circular((28 * scale).clamp(18, 28)),
        border: Border.all(color: _outerCardBorder, width: 1.27),
        boxShadow: const [
          BoxShadow(
            color: _outerCardShadow,
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 3 numbered cards (RTL order matching screenshot: 3 left, 2 center, 1 right)
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: innerMaxWidth),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _buildStepCard(
                        scale: scale,
                        number: '3',
                        icon: Icons.pause_circle_outline_rounded,
                        title: _isBoy ? 'توقف وقتما تشاء' : 'توقفي وقتما تشائين',
                        body: _isBoy
                            ? 'يمكنكَ التوقف والعودة لاحقًا من المكان نفسه.'
                            : 'يمكنكِ التوقف والعودة لاحقًا من المكان نفسه.',
                      ),
                    ),
                    SizedBox(width: (16 * scale).clamp(8, 16)),
                    Expanded(
                      child: _buildStepCard(
                        scale: scale,
                        number: '2',
                        icon: Icons.mic_rounded,
                        title: _isBoy ? 'اقرأ بصوتك' : 'اقرئي بصوتك',
                        body: _isBoy
                            ? 'اقرأ بطريقتك الطبيعية، ويُسر سيستمع إليكَ.'
                            : 'اقرئي بطريقتك الطبيعية، ويُسر ستستمع إليكِ.',
                      ),
                    ),
                    SizedBox(width: (16 * scale).clamp(8, 16)),
                    Expanded(
                      child: _buildStepCard(
                        scale: scale,
                        number: '1',
                        icon: Icons.menu_book_rounded,
                        title: '٣ نصوص قصيرة',
                        body: _isBoy
                            ? 'ستقرأ ثلاثة نصوص سهلة، واحدًا بعد الآخر.'
                            : 'ستقرئين ثلاثة نصوص سهلة، واحدًا بعد الآخر.',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: (20 * scale).clamp(10, 20)),
          // Warm yellow reassurance banner
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: innerMaxWidth),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: (19 * scale).clamp(12, 19),
                vertical: (16 * scale).clamp(10, 16),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular((26 * scale).clamp(16, 26)),
                border: Border.all(color: AppColors.borderCard, width: 1.37),
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_yellowStart, _yellowEnd],
                ),
                boxShadow: const [
                  BoxShadow(
                    color: _stepCardShadow,
                    blurRadius: 17,
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        _isBoy
                            ? 'لا يوجد نجاح أو رسوب، ولن نعرض درجات. فقط اقرأ بهدوء واستمتع!'
                            : 'لا يوجد نجاح أو رسوب، ولن نعرض درجات. فقط اقرئي بهدوء واستمتعي!',
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.primaryNavy,
                          fontSize: (22 * scale).clamp(12, 22),
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                      ),
                    ),
                    SizedBox(width: (14 * scale).clamp(8, 14)),
                    Container(
                      width: (36 * scale).clamp(26, 36),
                      height: (36 * scale).clamp(26, 36),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: _heartBadgeBg,
                        borderRadius: BorderRadius.circular((11 * scale).clamp(8, 11)),
                      ),
                      child: Icon(
                        Icons.favorite_border_rounded,
                        color: AppColors.textDark,
                        size: (20 * scale).clamp(15, 20),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: (24 * scale).clamp(12, 24)),
          // Bottom action buttons row (left: duration, center: postpone, right: start)
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: innerMaxWidth),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Wrap(
                spacing: (16 * scale).clamp(10, 16),
                runSpacing: (10 * scale).clamp(6, 10),
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'يستغرق بضع دقائق فقط',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: AppColors.textSubdued,
                          fontSize: (16 * scale).clamp(11, 16),
                        ),
                      ),
                      SizedBox(width: (8 * scale).clamp(5, 8)),
                      Icon(
                        Icons.schedule_rounded,
                        color: AppColors.textSubdued,
                        size: (26 * scale).clamp(18, 26),
                      ),
                    ],
                  ),
                  _buildPillButton(
                    scale: scale,
                    label: 'تأجيل التقييم',
                    icon: Icons.close_rounded,
                    iconOnRight: true,
                    onTap: _handlePostponeTap,
                  ),
                  _buildPillButton(
                    scale: scale,
                    label: _isBoy ? 'ابدأ التقييم' : 'ابدئي التقييم',
                    icon: Icons.arrow_back_rounded,
                    iconOnRight: false,
                    onTap: _handleStartAssessment,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepCard({
    required double scale,
    required String number,
    required IconData icon,
    required String title,
    required String body,
  }) {
    final double radius = (26 * scale).clamp(16, 26);

    return Container(
      padding: EdgeInsets.all((19 * scale).clamp(10, 19)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.borderCard, width: 1.37),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_stepCardGradStart, _stepCardGradEnd],
        ),
        boxShadow: const [
          BoxShadow(
            color: _stepCardShadow,
            blurRadius: 17,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: Container(
              width: (28 * scale).clamp(20, 28),
              height: (28 * scale).clamp(20, 28),
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.purpleBg,
                shape: BoxShape.circle,
              ),
              child: Text(
                number,
                style: TextStyle(
                  color: AppColors.purpleText,
                  fontSize: (15 * scale).clamp(11, 15),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: (64 * scale).clamp(38, 64),
                height: (64 * scale).clamp(38, 64),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _stepIconBg,
                  borderRadius: BorderRadius.circular((20 * scale).clamp(12, 20)),
                ),
                child: Icon(
                  icon,
                  color: _headerSpeakerColor,
                  size: (28 * scale).clamp(20, 28),
                ),
              ),
              SizedBox(height: (16 * scale).clamp(8, 16)),
              Text(
                title,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _stepTitleColor,
                  fontSize: (26 * scale).clamp(14, 26),
                  fontWeight: FontWeight.w400,
                  height: 1.27,
                ),
              ),
              SizedBox(height: (8 * scale).clamp(4, 8)),
              Text(
                body,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.primaryNavy,
                  fontSize: (22 * scale).clamp(11, 22),
                  fontWeight: FontWeight.w400,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPillButton({
    required double scale,
    required String label,
    required IconData icon,
    required bool iconOnRight,
    required VoidCallback onTap,
  }) {
    return Material(
      color: _primaryButtonBg,
      borderRadius: BorderRadius.circular(32),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(32),
        child: Container(
          constraints: BoxConstraints(
            minHeight: (56 * scale).clamp(40, 56),
            minWidth: (204 * scale).clamp(136, 204),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: (20 * scale).clamp(14, 20),
            vertical: (8 * scale).clamp(6, 8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!iconOnRight) ...[
                Icon(icon, color: Colors.white, size: (24 * scale).clamp(18, 24)),
                SizedBox(width: (10 * scale).clamp(6, 10)),
              ],
              Text(
                label,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: (21 * scale).clamp(14, 21),
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (iconOnRight) ...[
                SizedBox(width: (10 * scale).clamp(6, 10)),
                Icon(icon, color: Colors.white, size: (24 * scale).clamp(18, 24)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Shows the blurred postpone-assessment confirmation modal dialog from Figma
/// node `558:3952`.
///
/// Returns:
/// - `true` when the child chooses "متابعة تجهيز الملَف" (postpone)
/// - `false` when the child chooses "ابدئي التقييم الآن" (start now)
/// - `null` when dismissed with `×` or tapping outside.
Future<bool?> showPostponeAssessmentDialog(
  BuildContext context, {
  bool isBoy = false,
}) {
  return showGeneralDialog<bool>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'إغلاق',
    barrierColor: const Color(0x6B131D36),
    transitionDuration: const Duration(milliseconds: 200),
    pageBuilder: (dialogContext, animation, secondaryAnimation) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
        child: Center(
          child: _PostponeAssessmentDialogContent(isBoy: isBoy),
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

class _PostponeAssessmentDialogContent extends StatelessWidget {
  final bool isBoy;

  const _PostponeAssessmentDialogContent({required this.isBoy});

  static const Color _dialogBorder = Color(0xFFD8E3EC);
  static const Color _dialogShadow = Color(0x3D123665);
  static const Color _softBlueBox = Color(0xFFD2EAFF);
  static const Color _alertIconColor = Color(0xFF322359);
  static const Color _closeBg = Color(0xFFE4F0F9);
  static const Color _closeIcon = Color(0xFF4F6580);
  static const Color _speakerBg = Color(0xFF1769A4);
  static const Color _primaryBtn = Color(0xFF176DA5);
  static const Color _secondaryBtnBg = Color(0xFFDDEBF7);
  static const Color _secondaryBtnBorder = Color(0xFFB4CDDF);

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
          border: Border.all(color: _dialogBorder, width: 1.7),
          boxShadow: const [
            BoxShadow(
              color: _dialogShadow,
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
              // Header: left `!` icon, center title, right `×` close
              Row(
                children: [
                  Container(
                    width: (58 * scale).clamp(40, 58),
                    height: (58 * scale).clamp(40, 58),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _softBlueBox,
                      borderRadius: BorderRadius.circular((20 * scale).clamp(14, 20)),
                    ),
                    child: Icon(
                      Icons.error_rounded,
                      color: _alertIconColor,
                      size: (28 * scale).clamp(20, 28),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      isBoy ? 'هل تريد تأجيل التقييم؟' : 'هل تريدين تأجيل التقييم؟',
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
                    color: _closeBg,
                    shape: const CircleBorder(),
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      customBorder: const CircleBorder(),
                      child: SizedBox(
                        width: (44 * scale).clamp(34, 44),
                        height: (44 * scale).clamp(34, 44),
                        child: Icon(
                          Icons.close_rounded,
                          color: _closeIcon,
                          size: (24 * scale).clamp(18, 24),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: (14 * scale).clamp(8, 14)),
              Text(
                isBoy
                    ? 'إذا قمتَ بتأجيل الاختبار سنقوم بتذكيرك به في المرة القادمة'
                    : 'إذا قمتِ بتأجيل الاختبار سنقوم بتذكيرك به في المرة القادمة',
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: AppColors.primaryNavy,
                  fontSize: (21 * scale).clamp(14, 21),
                  fontWeight: FontWeight.w400,
                  height: 1.37,
                ),
              ),
              SizedBox(height: (18 * scale).clamp(10, 18)),
              // Soft blue note card
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: (20 * scale).clamp(14, 20),
                  vertical: (18 * scale).clamp(12, 18),
                ),
                decoration: BoxDecoration(
                  color: _softBlueBox,
                  borderRadius: BorderRadius.circular((20 * scale).clamp(14, 20)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Material(
                          color: _speakerBg,
                          shape: const CircleBorder(),
                          child: InkWell(
                            onTap: () {
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'إذا أكملت القراءة يمكنك أن تصبح في مستوى أعلى عند البداية.',
                                      textAlign: TextAlign.right,
                                    ),
                                    backgroundColor: AppColors.primaryNavy,
                                  ),
                                );
                            },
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
                          'ملاحظة صغيرة',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(
                            color: AppColors.primaryNavy,
                            fontSize: (17.4 * scale).clamp(12, 17.4),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: (8 * scale).clamp(4, 8)),
                    Text(
                      isBoy
                          ? 'إذا أكملتَ القراءةَ يُمكنكَ أن تُصبحَ في مستوى أعلى عند البداية'
                          : 'إذا أكملتِ القراءَة يُمكنكِ أن تُصبحي في مسَتوى أعلى عند البداية',
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: (26.4 * scale).clamp(15, 26.4),
                        fontWeight: FontWeight.w400,
                        height: 1.55,
                      ),
                    ),
                    SizedBox(height: (4 * scale).clamp(2, 4)),
                    Text(
                      isBoy
                          ? 'يمكنكَ إكمال الاختبار في أي وقت'
                          : 'يمكنكِ إكمال الاختبار في أي وقت',
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: AppColors.primaryNavy,
                        fontSize: (17.4 * scale).clamp(12, 17.4),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: (22 * scale).clamp(14, 22)),
              // Action buttons row (left: continue setup / postpone, right: start assessment now)
              Row(
                children: [
                  Expanded(
                    child: Material(
                      color: _secondaryBtnBg,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                        side: const BorderSide(color: _secondaryBtnBorder, width: 1),
                      ),
                      child: InkWell(
                        onTap: () => Navigator.pop(context, true),
                        borderRadius: BorderRadius.circular(32),
                        child: Container(
                          height: (52 * scale).clamp(42, 52),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'متابعة تجهيز الملَف',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: AppColors.textDark,
                              fontSize: (22 * scale).clamp(13, 22),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: (12 * scale).clamp(8, 12)),
                  Expanded(
                    child: Material(
                      color: _primaryBtn,
                      borderRadius: BorderRadius.circular(32),
                      child: InkWell(
                        onTap: () => Navigator.pop(context, false),
                        borderRadius: BorderRadius.circular(32),
                        child: Container(
                          height: (52 * scale).clamp(42, 52),
                          alignment: Alignment.center,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            isBoy ? 'ابدأ التقييم الآن' : 'ابدئي التقييم الآن',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: AppColors.containerLightBg,
                              fontSize: (22 * scale).clamp(13, 22),
                              fontWeight: FontWeight.w400,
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
