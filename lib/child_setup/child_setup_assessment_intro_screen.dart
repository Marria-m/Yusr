import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../common/child_setup_components.dart';
import '../styles/app_theme.dart';
import 'child_setup_assessment_screen.dart';
import 'child_setup_models.dart';
import 'child_setup_topics_screen.dart';

/// [ChildSetupAssessmentIntroScreen] implements Figma node `557:2722`
/// ("قبل أن نبدأ مغامرة القراءة") along with the blurred modal dialog
/// [showPostponeAssessmentDialog] from Figma node `558:3952`.
///
/// Adapts Arabic phrasing naturally when [selectedAvatar] is [ChildAvatar.boy]
/// vs [ChildAvatar.girl].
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
              startingLevelUpdate: StartingLevelUpdate.provisionalBeginner,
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
    return ChildFontScope(
      child: Scaffold(
      backgroundColor: AppColors.setupBgTop,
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
    ),
    );
  }

  Widget _buildHeaderSpeakerButton(double scale) {
    final double size = (48 * scale).clamp(36, 48);
    return Material(
      color: AppColors.setupSurfaceLight,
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
              color: AppColors.setupSelectedBlue,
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
        border: Border.all(color: AppColors.setupOuterCardBorder, width: 1.27),
        boxShadow: const [
          BoxShadow(
            color: AppColors.setupOuterCardShadow,
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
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
                  colors: [AppColors.setupYellowStart, AppColors.setupYellowEnd],
                ),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.setupCardShadowStrong,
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
                        color: AppColors.setupHeartBadgeBg,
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
          colors: [
            AppColors.setupStepCardGradStart,
            AppColors.setupStepCardGradEnd,
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.setupCardShadowStrong,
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
                  color: AppColors.setupIconSoftBlue,
                  borderRadius: BorderRadius.circular((20 * scale).clamp(12, 20)),
                ),
                child: Icon(
                  icon,
                  color: AppColors.setupSelectedBlue,
                  size: (28 * scale).clamp(20, 28),
                ),
              ),
              SizedBox(height: (16 * scale).clamp(8, 16)),
              Text(
                title,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.setupTitleNavy,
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
      color: AppColors.setupPrimaryAction,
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
/// node `558:3952` using the shared [showChildSetupConfirmDialog].
Future<bool?> showPostponeAssessmentDialog(
  BuildContext context, {
  bool isBoy = false,
}) {
  return showChildSetupConfirmDialog(
    context,
    title: isBoy ? 'هل تريد تأجيل التقييم؟' : 'هل تريدين تأجيل التقييم؟',
    subtitle: isBoy
        ? 'إذا قمتَ بتأجيل الاختبار سنقوم بتذكيرك به في المرة القادمة'
        : 'إذا قمتِ بتأجيل الاختبار سنقوم بتذكيرك به في المرة القادمة',
    noteTitle: 'ملاحظة صغيرة',
    noteBody: isBoy
        ? 'إذا أكملتَ القراءةَ يُمكنكَ أن تُصبحَ في مستوى أعلى عند البداية'
        : 'إذا أكملتِ القراءَة يُمكنكِ أن تُصبحي في مسَتوى أعلى عند البداية',
    noteFooter: isBoy
        ? 'يمكنكَ إكمال الاختبار في أي وقت'
        : 'يمكنكِ إكمال الاختبار في أي وقت',
    primaryButtonLabel: isBoy ? 'ابدأ التقييم الآن' : 'ابدئي التقييم الآن',
    secondaryButtonLabel: 'متابعة تجهيز الملَف',
    onNoteAudioTap: () {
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
  );
}
