import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../styles/app_theme.dart';
import 'child_setup_avatar_screen.dart';
import 'child_setup_topics_screen.dart';
import 'link_device_screen.dart';

/// Modes of the reading assessment screen matching Figma frames:
/// - [checkMic] (`544:892`): initial mic check bar
/// - [micUnavailable] (`467:1311`): mic error banner + temporary beginner level
/// - [readyToRecord] (`544:779`): paused / ready to start recording
/// - [recording] (`543:777`): active recording with pause control
enum AssessmentStage { checkMic, micUnavailable, readyToRecord, recording }

/// Diacritics (التشكيل) display mode in the reading toolbar.
enum DiacriticsMode { none, partial, full }

/// [ChildSetupAssessmentScreen] combines Figma nodes `544:892`, `544:779`,
/// `543:777`, `467:1311`, and the blurred pause modal `498:1234` into one
/// interactive reading assessment experience.
class ChildSetupAssessmentScreen extends StatefulWidget {
  final ChildAvatar selectedAvatar;
  final AssessmentStage initialStage;
  final VoidCallback? onCompleteToTopics;

  const ChildSetupAssessmentScreen({
    super.key,
    this.selectedAvatar = ChildAvatar.girl,
    this.initialStage = AssessmentStage.checkMic,
    this.onCompleteToTopics,
  });

  @override
  State<ChildSetupAssessmentScreen> createState() =>
      _ChildSetupAssessmentScreenState();
}

class _ChildSetupAssessmentScreenState
    extends State<ChildSetupAssessmentScreen> {
  static const Color _pageBg = Color(0xFFF4F8FB);
  static const Color _sidebarBg = Color(0xFFEDF5FC);
  static const Color _sidebarBorder = Color(0xFFB8DDF5);
  static const Color _headerButtonBg = Color(0xFFF5F9FD);
  static const Color _headerIconColor = Color(0xFF146CC5);
  static const Color _bottomBarBg = Color(0xFFE2EEF8);
  static const Color _primaryBtnBg = Color(0xFF176DA5);
  static const Color _secondaryBtnBg = Color(0xFFE2EEF8);
  static const Color _titleColor = Color(0xFF17324F);
  static const Color _dotBlue = Color(0xFF239BE7);
  static const Color _highlightWordBg = Color(0xFFFFF0AE);
  static const Color _inactiveWordColor = Color(0xFF9FB0C2);
  static const Color _bubbleBorder = Color(0xFFFFF0AE);
  static const Color _bubbleAudioBg = Color(0x52F5C84B);
  static const Color _bubbleAudioIcon = Color(0xFF634D0A);
  static const Color _mutedCardShadow = Color(0x1A123665);

  static const String _imageBase = 'assets/images/child_setup';

  static const List<String> _wordsFull = [
    'نُورَةُ',
    'فَتَاةُ',
    'تُحِبُّ',
    'السَّمَاءَ.',
    'كُلَّ',
    'صَبَاحٍ',
    'تَنْظُرُ',
    'إِلَى',
    'الْغُيُومِ.',
  ];
  static const List<String> _wordsPartial = [
    'نُورَة',
    'فَتاة',
    'تُحِب',
    'السماء.',
    'كُل',
    'صباح',
    'تنظُر',
    'إلى',
    'الغُيوم.',
  ];
  static const List<String> _wordsNone = [
    'نورة',
    'فتاة',
    'تحب',
    'السماء.',
    'كل',
    'صباح',
    'تنظر',
    'إلى',
    'الغيوم.',
  ];

  late AssessmentStage _stage;
  DiacriticsMode _diacritics = DiacriticsMode.full;
  bool _syllableColors = true;
  bool _focusMode = false;
  double _textScale = 1.0;
  int _activeWordIndex = 4; // Highlights "كُلَّ" like Figma
  Timer? _readingTimer;

  bool get _isBoy => widget.selectedAvatar == ChildAvatar.boy;

  List<String> get _currentWords => switch (_diacritics) {
        DiacriticsMode.full => _wordsFull,
        DiacriticsMode.partial => _wordsPartial,
        DiacriticsMode.none => _wordsNone,
      };

  @override
  void initState() {
    super.initState();
    _stage = widget.initialStage;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    _readingTimer?.cancel();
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
          duration: const Duration(milliseconds: 1600),
        ),
      );
  }

  void _goToTopics() {
    _readingTimer?.cancel();
    if (widget.onCompleteToTopics != null) {
      widget.onCompleteToTopics!();
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChildSetupTopicsScreen(
          selectedAvatar: widget.selectedAvatar,
        ),
      ),
    );
  }

  void _startRecording() {
    _readingTimer?.cancel();
    setState(() => _stage = AssessmentStage.recording);
    _readingTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (!mounted || _stage != AssessmentStage.recording) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_activeWordIndex < _wordsFull.length - 1) {
          _activeWordIndex++;
        } else {
          timer.cancel();
        }
      });
    });
  }

  void _pauseRecording() {
    _readingTimer?.cancel();
    setState(() => _stage = AssessmentStage.readyToRecord);
  }

  void _resetPage() {
    _readingTimer?.cancel();
    setState(() {
      _activeWordIndex = 0;
      if (_stage == AssessmentStage.recording) {
        _stage = AssessmentStage.readyToRecord;
      }
    });
  }

  Future<void> _openPauseDialog() async {
    final bool wasRecording = _stage == AssessmentStage.recording;
    if (wasRecording) _pauseRecording();

    final bool? continueToProfile = await showPauseAssessmentDialog(
      context,
      isBoy: _isBoy,
    );
    if (!mounted || continueToProfile == null) return;

    if (continueToProfile) {
      _goToTopics();
    } else if (wasRecording) {
      _startRecording();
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
                ? ((constraints.maxHeight - 60) / 740).clamp(0.42, 0.85)
                : 1.0;

            return Column(
              children: [
                ChildSetupHeader(
                  scale: scale,
                  maxWidth: constraints.maxWidth,
                  navyFromIndex: 2,
                  starIndex: 2,
                  leadingAction: _buildHeaderPauseButton(scale),
                ),
                Expanded(
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Main reading area (left, flex ~72%)
                        Expanded(
                          flex: 72,
                          child: _buildReadingArea(scale, isCompact),
                        ),
                        // Companion sidebar (right, flex ~28%)
                        AnimatedOpacity(
                          duration: const Duration(milliseconds: 220),
                          opacity: _focusMode ? 0.35 : 1.0,
                          child: SizedBox(
                            width: (constraints.maxWidth * 0.28).clamp(180, 340),
                            child: _buildCompanionSidebar(scale),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeaderPauseButton(double scale) {
    final double size = (52 * scale).clamp(36, 52);
    final bool isPausedState = _stage == AssessmentStage.readyToRecord;

    return Material(
      color: _headerButtonBg,
      shape: const CircleBorder(
        side: BorderSide(color: AppColors.borderCard, width: 1.37),
      ),
      child: InkWell(
        onTap: _openPauseDialog,
        customBorder: const CircleBorder(),
        child: Tooltip(
          message: 'إيقاف التقييم مؤقتًا',
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(
              isPausedState ? Icons.play_arrow_rounded : Icons.pause_rounded,
              color: _headerIconColor,
              size: (24 * scale).clamp(18, 24),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReadingArea(double scale, bool isCompact) {
    return Stack(
      children: [
        SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: (24 * scale).clamp(12, 28),
            vertical: (14 * scale).clamp(8, 20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top badge + instruction row (with back button on far left)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ChildSetupBackButton(scale: scale * 0.86),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: (14 * scale).clamp(10, 14),
                            vertical: (4 * scale).clamp(2, 4),
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.purpleBg,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'النص الأول من ٣',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: AppColors.purpleText,
                              fontSize: (13 * scale).clamp(10, 13),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(height: (6 * scale).clamp(3, 6)),
                        Text(
                          _isBoy
                              ? 'اقرأ النص بصوتك الطبيعي ويمكنك التوقف في أي وقت.'
                              : 'اقرأي النص بصوتك الطبيعي ويمكنك التوقف في أي وقت.',
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: AppColors.textSubdued,
                            fontSize: (17 * scale).clamp(12, 17),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: (14 * scale).clamp(8, 14)),
              _buildToolbar(scale),
              SizedBox(height: (16 * scale).clamp(8, 16)),
              _buildStoryCard(scale),
              SizedBox(height: (18 * scale).clamp(10, 18)),
              _buildBottomControls(scale),
              if (_stage == AssessmentStage.micUnavailable) ...[
                SizedBox(height: (12 * scale).clamp(8, 12)),
                _buildMicUnavailableBanner(scale),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildToolbar(double scale) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: (16 * scale).clamp(10, 16),
        vertical: (10 * scale).clamp(6, 10),
      ),
      decoration: BoxDecoration(
        color: _headerButtonBg,
        borderRadius: BorderRadius.circular((24 * scale).clamp(16, 24)),
        border: Border.all(color: AppColors.borderCard, width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: _mutedCardShadow,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: (10 * scale).clamp(6, 10),
        runSpacing: (8 * scale).clamp(4, 8),
        children: [
          // Focus mode button
          OutlinedButton(
            onPressed: () => setState(() => _focusMode = !_focusMode),
            style: OutlinedButton.styleFrom(
              backgroundColor: _focusMode ? _bottomBarBg : Colors.white,
              side: BorderSide(
                color: _focusMode ? _headerIconColor : AppColors.borderCard,
              ),
              shape: const StadiumBorder(),
              padding: EdgeInsets.symmetric(
                horizontal: (16 * scale).clamp(10, 16),
                vertical: (8 * scale).clamp(4, 8),
              ),
            ),
            child: Text(
              'وضع التركيز',
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: AppColors.primaryNavy,
                fontSize: (14 * scale).clamp(11, 14),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          // Font size + / -
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildCircleControl(
                scale: scale,
                label: 'أ+',
                onTap: () => setState(
                  () => _textScale = (_textScale + 0.1).clamp(0.8, 1.3),
                ),
              ),
              SizedBox(width: (8 * scale).clamp(4, 8)),
              _buildCircleControl(
                scale: scale,
                label: 'أ−',
                onTap: () => setState(
                  () => _textScale = (_textScale - 0.1).clamp(0.8, 1.3),
                ),
              ),
            ],
          ),
          // Syllable colors toggle
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Switch(
                value: _syllableColors,
                onChanged: (v) => setState(() => _syllableColors = v),
                activeThumbColor: Colors.white,
                activeTrackColor: _primaryBtnBg,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              Text(
                'ألوان المقاطع',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: AppColors.textSubdued,
                  fontSize: (13 * scale).clamp(10, 13),
                ),
              ),
            ],
          ),
          // Diacritics segmented pill
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.borderCard),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildDiacriticsChip(scale, 'بدون', DiacriticsMode.none),
                    _buildDiacriticsChip(scale, 'جزئي', DiacriticsMode.partial),
                    _buildDiacriticsChip(scale, 'كامل ✓', DiacriticsMode.full),
                  ],
                ),
              ),
              SizedBox(width: (6 * scale).clamp(4, 6)),
              Text(
                'التشكيل',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: AppColors.textSubdued,
                  fontSize: (13 * scale).clamp(10, 13),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircleControl({
    required double scale,
    required String label,
    required VoidCallback onTap,
  }) {
    final double size = (42 * scale).clamp(32, 42);
    return Material(
      color: Colors.white,
      shape: const CircleBorder(
        side: BorderSide(color: AppColors.borderCard),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: size,
          height: size,
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: AppColors.primaryNavy,
                fontSize: (14 * scale).clamp(11, 14),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDiacriticsChip(
    double scale,
    String label,
    DiacriticsMode mode,
  ) {
    final bool selected = _diacritics == mode;
    return GestureDetector(
      onTap: () => setState(() => _diacritics = mode),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: (10 * scale).clamp(7, 10),
          vertical: (6 * scale).clamp(4, 6),
        ),
        decoration: BoxDecoration(
          color: selected ? _bottomBarBg : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          textDirection: TextDirection.rtl,
          style: TextStyle(
            color: selected ? AppColors.primaryNavy : AppColors.textSubdued,
            fontSize: (12 * scale).clamp(10, 12),
            fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildStoryCard(double scale) {
    final words = _currentWords;
    final double wordFontSize = (36 * scale * _textScale).clamp(20, 48);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: (24 * scale).clamp(14, 24),
        vertical: (20 * scale).clamp(12, 22),
      ),
      decoration: BoxDecoration(
        color: _sidebarBg,
        borderRadius: BorderRadius.circular((26 * scale).clamp(18, 26)),
        border: Border.all(color: AppColors.borderCard, width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: _mutedCardShadow,
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header inside story card: speaker button left, title right
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Material(
                color: Colors.white,
                shape: const CircleBorder(
                  side: BorderSide(color: AppColors.borderCard),
                ),
                child: InkWell(
                  onTap: () => _showMessage('قراءة القصة بصوت يُسر: صباحٌ في الحديقة'),
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: (38 * scale).clamp(30, 38),
                    height: (38 * scale).clamp(30, 38),
                    child: Icon(
                      Icons.volume_up_rounded,
                      color: _headerIconColor,
                      size: (20 * scale).clamp(16, 20),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'صباحٌ في الحديقة',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: _headerIconColor,
                      fontSize: (16 * scale).clamp(12, 16),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: (6 * scale).clamp(4, 6)),
                  Icon(
                    Icons.menu_book_rounded,
                    color: _headerIconColor,
                    size: (18 * scale).clamp(14, 18),
                  ),
                ],
              ),
            ],
          ),
          Divider(
            height: (24 * scale).clamp(14, 24),
            color: AppColors.borderCard.withValues(alpha: 0.6),
          ),
          // Tappable Arabic words (RTL wrap)
          Directionality(
            textDirection: TextDirection.rtl,
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: (18 * scale).clamp(10, 18),
              runSpacing: (16 * scale).clamp(8, 16),
              children: List.generate(words.length, (index) {
                final bool isRead = index < _activeWordIndex;
                final bool isCurrent = index == _activeWordIndex;

                return GestureDetector(
                  onTap: () => setState(() => _activeWordIndex = index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    padding: EdgeInsets.symmetric(
                      horizontal: isCurrent ? 10 * scale : 2,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: isCurrent
                          ? _highlightWordBg
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: isRead && _syllableColors
                          ? const Border(
                              bottom: BorderSide(
                                color: AppColors.textDark,
                                width: 2,
                              ),
                            )
                          : null,
                    ),
                    child: Text(
                      words[index],
                      style: TextStyle(
                        color: isRead || isCurrent
                            ? AppColors.textDark
                            : _inactiveWordColor,
                        fontSize: wordFontSize,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControls(double scale) {
    if (_stage == AssessmentStage.checkMic ||
        _stage == AssessmentStage.micUnavailable) {
      return Container(
        padding: EdgeInsets.symmetric(
          horizontal: (24 * scale).clamp(14, 24),
          vertical: (14 * scale).clamp(10, 14),
        ),
        decoration: BoxDecoration(
          color: _bottomBarBg,
          borderRadius: BorderRadius.circular((28 * scale).clamp(18, 28)),
          border: Border.all(color: AppColors.borderCard, width: 1.37),
        ),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 8,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Material(
                  color: _primaryBtnBg,
                  borderRadius: BorderRadius.circular(32),
                  child: InkWell(
                    onTap: () {
                      setState(() => _stage = AssessmentStage.readyToRecord);
                      _showMessage('الميكروفون جاهز! يمكنك الآن بدء التسجيل.');
                    },
                    borderRadius: BorderRadius.circular(32),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: (20 * scale).clamp(14, 20),
                        vertical: (10 * scale).clamp(8, 10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.mic_rounded,
                            color: Colors.white,
                            size: (20 * scale).clamp(16, 20),
                          ),
                          SizedBox(width: (8 * scale).clamp(6, 8)),
                          Text(
                            'فحص الميكروفون',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: (16 * scale).clamp(13, 16),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (_stage == AssessmentStage.checkMic) ...[
                  const SizedBox(width: 10),
                  TextButton(
                    onPressed: () =>
                        setState(() => _stage = AssessmentStage.micUnavailable),
                    child: Text(
                      'تجربة تعذّر الميكروفون',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: AppColors.textSubdued,
                        fontSize: (12 * scale).clamp(10, 12),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _isBoy
                          ? 'افحص الميكروفون أولًا'
                          : 'افحصي الميكروفون أولًا',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: _titleColor,
                        fontSize: (16 * scale).clamp(13, 16),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'لن نعرض درجة أو نتيجة نجاح ورسوب',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: AppColors.textSubdued,
                        fontSize: (12.8 * scale).clamp(10, 12.8),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: (12 * scale).clamp(8, 12)),
                Container(
                  width: (13.5 * scale).clamp(10, 13.5),
                  height: (13.5 * scale).clamp(10, 13.5),
                  decoration: const BoxDecoration(
                    color: _dotBlue,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x24239BE7),
                        spreadRadius: 6,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }

    final bool isRecording = _stage == AssessmentStage.recording;
    return Column(
      children: [
        Text(
          isRecording
              ? 'يتم تسجيل صوتك الآن، يمكنك إيقاف التسجيل مؤقتًا'
              : 'تم إيقاف التسجيل، قومي ببدء التسجيل مجددًا في أي وقت',
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.textSubdued,
            fontSize: (15 * scale).clamp(11, 15),
          ),
        ),
        SizedBox(height: (12 * scale).clamp(6, 12)),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: (20 * scale).clamp(10, 20),
          runSpacing: (10 * scale).clamp(6, 10),
          children: [
            // Reset page
            Material(
              color: _secondaryBtnBg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
                side: const BorderSide(color: AppColors.borderCard),
              ),
              child: InkWell(
                onTap: _resetPage,
                borderRadius: BorderRadius.circular(32),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: (22 * scale).clamp(14, 22),
                    vertical: (11 * scale).clamp(8, 11),
                  ),
                  child: Text(
                    _isBoy ? 'أعد الصفحة' : 'أعيدي الصفحة',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: AppColors.textSubdued,
                      fontSize: (16 * scale).clamp(12, 16),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
            // Start / Pause recording button
            Material(
              color: _primaryBtnBg,
              borderRadius: BorderRadius.circular(32),
              child: InkWell(
                onTap: isRecording ? _pauseRecording : _startRecording,
                borderRadius: BorderRadius.circular(32),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: (24 * scale).clamp(16, 24),
                    vertical: (11 * scale).clamp(8, 11),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isRecording ? Icons.mic_rounded : Icons.mic_off_rounded,
                        color: AppColors.accentGold,
                        size: (20 * scale).clamp(16, 20),
                      ),
                      SizedBox(width: (8 * scale).clamp(6, 8)),
                      Text(
                        isRecording ? 'إيقاف مؤقت' : 'بدء التسجيل',
                        textDirection: TextDirection.rtl,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: (16 * scale).clamp(12, 16),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Finish page -> Topics screen
            Material(
              color: _primaryBtnBg,
              borderRadius: BorderRadius.circular(32),
              child: InkWell(
                onTap: _goToTopics,
                borderRadius: BorderRadius.circular(32),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: (24 * scale).clamp(16, 24),
                    vertical: (11 * scale).clamp(8, 11),
                  ),
                  child: Text(
                    'أنهِ الصفحة',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: (16 * scale).clamp(12, 16),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// Purple fallback banner from Figma node `467:1311` when microphone is unavailable.
  Widget _buildMicUnavailableBanner(double scale) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: (20 * scale).clamp(14, 20),
        vertical: (12 * scale).clamp(8, 12),
      ),
      decoration: BoxDecoration(
        color: AppColors.purpleBg,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            child: InkWell(
              onTap: _goToTopics,
              borderRadius: BorderRadius.circular(24),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: (20 * scale).clamp(14, 20),
                  vertical: (8 * scale).clamp(6, 8),
                ),
                child: Text(
                  'أكمل الإعداد',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: AppColors.primaryNavy,
                    fontSize: (15 * scale).clamp(12, 15),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(
                    'سنضع مستوى مبتدئًا مؤقتًا حتى تستطيع إجراء التقييم.',
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: AppColors.primaryNavy,
                      fontSize: (16 * scale).clamp(11, 16),
                    ),
                  ),
                ),
                SizedBox(width: (8 * scale).clamp(6, 8)),
                Icon(
                  Icons.info_outline_rounded,
                  color: AppColors.primaryNavy,
                  size: (20 * scale).clamp(16, 20),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompanionSidebar(double scale) {
    final bool isMicError = _stage == AssessmentStage.micUnavailable;
    final String bubbleText = isMicError
        ? 'لا بأس، يمكنك المتابعة وإكمال ملفك'
        : 'اقرأ بصوت واضح. لا توجد إجابة خاطئة هنا!';
    final String characterAsset = isMicError
        ? '$_imageBase/yusr_waving_girl.png'
        : (_isBoy
            ? '$_imageBase/yusr_boy.png'
            : '$_imageBase/yusr_assess_girl.png');

    return Container(
      decoration: const BoxDecoration(
        color: _sidebarBg,
        border: Border(
          left: BorderSide(color: _sidebarBorder, width: 1.7),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all((18 * scale).clamp(10, 18)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular((42 * scale).clamp(24, 42)),
              child: Image.asset(
                '$_imageBase/story_clouds.png',
                width: (220 * scale).clamp(120, 220),
                height: (220 * scale).clamp(120, 220),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Speech bubble
          Container(
            margin: EdgeInsets.symmetric(horizontal: (14 * scale).clamp(8, 14)),
            padding: EdgeInsets.symmetric(
              horizontal: (14 * scale).clamp(10, 14),
              vertical: (12 * scale).clamp(8, 12),
            ),
            decoration: BoxDecoration(
              color: _pageBg,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(4),
              ),
              border: Border.all(color: _bubbleBorder, width: 1.7),
              boxShadow: const [
                BoxShadow(
                  color: _mutedCardShadow,
                  blurRadius: 12,
                  offset: Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Material(
                  color: _bubbleAudioBg,
                  shape: const CircleBorder(),
                  child: InkWell(
                    onTap: () => _showMessage(bubbleText),
                    customBorder: const CircleBorder(),
                    child: SizedBox(
                      width: (36 * scale).clamp(26, 36),
                      height: (36 * scale).clamp(26, 36),
                      child: Icon(
                        Icons.volume_up_rounded,
                        color: _bubbleAudioIcon,
                        size: (18 * scale).clamp(14, 18),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: (10 * scale).clamp(6, 10)),
                Expanded(
                  child: Text(
                    bubbleText,
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: _titleColor,
                      fontSize: (16 * scale).clamp(11, 16),
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Align(
            alignment: Alignment.bottomCenter,
            child: Image.asset(
              characterAsset,
              height: (210 * scale).clamp(90, 210),
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}

/// Shows the blurred pause-assessment confirmation dialog from Figma node `498:1234`.
///
/// Returns:
/// - `true` when the child chooses "متابعة تجهيز الملَف" (continue setup)
/// - `false` when the child chooses "أكملي القراءة" (resume reading)
/// - `null` when dismissed with `×` or tapping outside.
Future<bool?> showPauseAssessmentDialog(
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
          child: _PauseAssessmentDialogContent(isBoy: isBoy),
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

class _PauseAssessmentDialogContent extends StatelessWidget {
  final bool isBoy;

  const _PauseAssessmentDialogContent({required this.isBoy});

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
              Row(
                children: [
                  Container(
                    width: (58 * scale).clamp(40, 58),
                    height: (58 * scale).clamp(40, 58),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _softBlueBox,
                      borderRadius:
                          BorderRadius.circular((20 * scale).clamp(14, 20)),
                    ),
                    child: Icon(
                      Icons.error_rounded,
                      color: _alertIconColor,
                      size: (28 * scale).clamp(20, 28),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      isBoy ? 'لقد أوقفتَ التقييم' : 'لقد أوقفتِ التقييم',
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontSize: (34 * scale).clamp(20, 34),
                        fontWeight: FontWeight.w400,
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
                    ? 'هل تريد إكمال القراءة أم المتابعة لاحقًا؟'
                    : 'هل تريدين إكمال القراءة أم المتابعة لاحقًا؟',
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: AppColors.primaryNavy,
                  fontSize: (21 * scale).clamp(14, 21),
                ),
              ),
              SizedBox(height: (18 * scale).clamp(10, 18)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: (20 * scale).clamp(14, 20),
                  vertical: (18 * scale).clamp(12, 18),
                ),
                decoration: BoxDecoration(
                  color: _softBlueBox,
                  borderRadius:
                      BorderRadius.circular((20 * scale).clamp(14, 20)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: (34 * scale).clamp(28, 34),
                          height: (34 * scale).clamp(28, 34),
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: _speakerBg,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.volume_up_rounded,
                            color: Colors.white,
                            size: (20 * scale).clamp(16, 20),
                          ),
                        ),
                        Text(
                          'ملاحظة صغيرة',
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
                      isBoy
                          ? 'إذا أكملتَ القراءةَ يُمكنكَ أن تُصبحَ في مستوى أعلى عند البداية'
                          : 'إذا أكملتِ القراءَة يُمكنكِ أن تُصبحي في مسَتوى أعلى عند البداية',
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
                      isBoy
                          ? 'يمكنكَ إكمال الاختبار في أي وقت'
                          : 'يمكنكِ إكمال الاختبار في أي وقت',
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
                      color: _secondaryBtnBg,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32),
                        side: const BorderSide(color: _secondaryBtnBorder),
                      ),
                      child: InkWell(
                        onTap: () => Navigator.pop(context, true),
                        borderRadius: BorderRadius.circular(32),
                        child: Container(
                          height: (52 * scale).clamp(42, 52),
                          alignment: Alignment.center,
                          child: Text(
                            'متابعة تجهيز الملَف',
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
                      color: _primaryBtn,
                      borderRadius: BorderRadius.circular(32),
                      child: InkWell(
                        onTap: () => Navigator.pop(context, false),
                        borderRadius: BorderRadius.circular(32),
                        child: Container(
                          height: (52 * scale).clamp(42, 52),
                          alignment: Alignment.center,
                          child: Text(
                            isBoy ? 'أكمل القراءة' : 'أكملي القراءَة',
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
