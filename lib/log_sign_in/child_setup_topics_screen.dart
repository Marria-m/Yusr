import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../styles/app_theme.dart';
import 'child_setup_avatar_screen.dart';
import 'child_setup_complete_screen.dart';
import 'link_device_screen.dart';

/// Represents one selectable reading topic card.
class _ReadingTopic {
  final String id;
  final String label;
  final IconData icon;
  final Color cardBg;

  const _ReadingTopic({
    required this.id,
    required this.label,
    required this.icon,
    required this.cardBg,
  });
}

/// [ChildSetupTopicsScreen] combines Figma nodes `476:2070` (no topics selected)
/// and `481:2473` (multiple topics selected) into one interactive multi-select
/// screen ("ما الأشياء التي تحبها؟").
class ChildSetupTopicsScreen extends StatefulWidget {
  final ChildAvatar selectedAvatar;
  final Set<String> initialSelectedTopics;
  final ValueChanged<List<String>>? onSave;

  const ChildSetupTopicsScreen({
    super.key,
    this.selectedAvatar = ChildAvatar.boy,
    this.initialSelectedTopics = const {},
    this.onSave,
  });

  @override
  State<ChildSetupTopicsScreen> createState() => _ChildSetupTopicsScreenState();
}

class _ChildSetupTopicsScreenState extends State<ChildSetupTopicsScreen> {
  static const Color _bgGradStart = Color(0xFFEDF5FC);
  static const Color _bgGradEnd = Color(0xFFE5F1FA);
  static const Color _titleColor = Color(0xFF17324F);
  static const Color _selectedBorder = Color(0xFF146CC5);
  static const Color _unselectedBorder = Color(0xFFB7CADD);
  static const Color _cardShadow = Color(0x1A1C5382);
  static const Color _bubbleBorder = Color(0xFFFFF0AE);
  static const Color _bubbleBg = Color(0xFFF5F9FD);
  static const Color _bubbleAudioBg = Color(0x52F5C84B);
  static const Color _bubbleAudioIcon = Color(0xFF634D0A);
  static const Color _lavenderBlob = Color(0x1FB89FEE);
  static const Color _btnGradTop = Color(0xFF239BE7);
  static const Color _btnGradBottom = Color(0xFF146CC5);
  static const Color _iconBadgeBg = Color(0xADF5F9FD);

  static const String _imageBase = 'assets/images/child_setup';

  // Exact RTL 4×2 grid order matching Figma screenshots (right to left)
  static const List<_ReadingTopic> _row1 = [
    _ReadingTopic(
      id: 'fantasy',
      label: 'الخيال',
      icon: Icons.castle_rounded,
      cardBg: Color(0xFFF8DCEC),
    ),
    _ReadingTopic(
      id: 'science',
      label: 'التجارب',
      icon: Icons.science_rounded,
      cardBg: Color(0xFFFBE9AD),
    ),
    _ReadingTopic(
      id: 'space',
      label: 'الفضاء',
      icon: Icons.rocket_launch_rounded,
      cardBg: Color(0xFFD5E9FB),
    ),
    _ReadingTopic(
      id: 'animals',
      label: 'الحيوانات',
      icon: Icons.pets_rounded,
      cardBg: Color(0xFFE7DEF9),
    ),
  ];

  static const List<_ReadingTopic> _row2 = [
    _ReadingTopic(
      id: 'art',
      label: 'الفن',
      icon: Icons.palette_rounded,
      cardBg: Color(0xFFDCCFF7),
    ),
    _ReadingTopic(
      id: 'music',
      label: 'الموسيقى',
      icon: Icons.music_note_rounded,
      cardBg: Color(0xFFFBE9B7),
    ),
    _ReadingTopic(
      id: 'nature',
      label: 'الطبيعة',
      icon: Icons.forest_rounded,
      cardBg: Color(0xFFDFF3EC),
    ),
    _ReadingTopic(
      id: 'sports',
      label: 'الرياضة',
      icon: Icons.sports_soccer_rounded,
      cardBg: Color(0xFFDCEFF9),
    ),
  ];

  late final Set<String> _selectedIds;

  bool get _isBoy => widget.selectedAvatar == ChildAvatar.boy;

  @override
  void initState() {
    super.initState();
    _selectedIds = Set<String>.from(widget.initialSelectedTopics);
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
          duration: const Duration(milliseconds: 1100),
          backgroundColor: AppColors.primaryNavy,
        ),
      );
  }

  void _toggleTopic(_ReadingTopic topic) {
    setState(() {
      if (_selectedIds.contains(topic.id)) {
        _selectedIds.remove(topic.id);
      } else {
        _selectedIds.add(topic.id);
      }
    });
    _showMessage(topic.label);
  }

  void _handleSave() {
    if (_selectedIds.isEmpty) {
      _showMessage(
        _isBoy ? 'اختر موضوعًا واحدًا على الأقل' : 'اختاري موضوعًا واحدًا على الأقل',
      );
      return;
    }

    final allTopics = [..._row1, ..._row2];
    final labels = allTopics
        .where((t) => _selectedIds.contains(t.id))
        .map((t) => t.label)
        .toList();

    if (widget.onSave != null) {
      widget.onSave!(labels);
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChildSetupCompleteScreen(
          selectedAvatar: widget.selectedAvatar,
          selectedTopics: labels,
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
                  constraints.maxHeight < 700 || constraints.maxWidth < 960;
              final double scale = isCompact
                  ? ((constraints.maxHeight - 60) / 720).clamp(0.42, 0.85)
                  : 1.0;

              return Column(
                children: [
                  ChildSetupHeader(
                    scale: scale,
                    maxWidth: constraints.maxWidth,
                    navyFromIndex: 1,
                    starIndex: 1,
                  ),
                  Expanded(
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Companion sidebar (left, matching Figma screenshots)
                          SizedBox(
                            width: (constraints.maxWidth * 0.28).clamp(170, 340),
                            child: _buildCompanionSidebar(scale),
                          ),
                          // Main topics selection grid (right)
                          Expanded(
                            child: _buildTopicsArea(scale, isCompact),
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
      ),
    );
  }

  Widget _buildCompanionSidebar(double scale) {
    final bool hasSelection = _selectedIds.isNotEmpty;
    final String bubbleText = hasSelection
        ? 'اختيارات جميلة! يمكنك اختيار أكثر من صورة.'
        : 'اضغط على أي صورة تعجبك، لأنطق اسمها لك.';
    final String characterAsset = _isBoy
        ? '$_imageBase/yusr_boy.png'
        : '$_imageBase/yusr_girl.png';

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF3F0FC),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Soft decorative lavender blobs
          Positioned(
            right: -120 * scale,
            top: -110 * scale,
            child: Container(
              width: 320 * scale,
              height: 320 * scale,
              decoration: const BoxDecoration(
                color: _lavenderBlob,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: -80 * scale,
            bottom: 80 * scale,
            child: Container(
              width: 192 * scale,
              height: 192 * scale,
              decoration: const BoxDecoration(
                color: _lavenderBlob,
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Back button added for navigation safety
          Positioned(
            left: (20 * scale).clamp(10, 24),
            top: (18 * scale).clamp(8, 20),
            child: ChildSetupBackButton(scale: scale * 0.85),
          ),
          // Companion + speech bubble aligned at bottom
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: (16 * scale).clamp(8, 18)),
                  padding: EdgeInsets.symmetric(
                    horizontal: (14 * scale).clamp(10, 16),
                    vertical: (12 * scale).clamp(8, 14),
                  ),
                  decoration: BoxDecoration(
                    color: _bubbleBg,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(8),
                    ),
                    border: Border.all(color: _bubbleBorder, width: 1.4),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x1A17324F),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      if (hasSelection) ...[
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
                        SizedBox(width: (8 * scale).clamp(5, 8)),
                      ],
                      Expanded(
                        child: Text(
                          bubbleText,
                          textDirection: TextDirection.rtl,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: _titleColor,
                            fontSize: (15 * scale).clamp(10, 15),
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: (6 * scale).clamp(4, 8)),
                Image.asset(
                  characterAsset,
                  height: (340 * scale).clamp(140, 340),
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicsArea(double scale, bool isCompact) {
    final bool hasSelection = _selectedIds.isNotEmpty;
    final double gap = (16 * scale).clamp(8, 16);

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: (36 * scale).clamp(14, 42),
        vertical: (22 * scale).clamp(10, 28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top badge + heading + subtitle (right-aligned)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: (14 * scale).clamp(10, 14),
                  vertical: (5 * scale).clamp(3, 5),
                ),
                decoration: BoxDecoration(
                  color: AppColors.purpleBg,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'قصصك المفضلة',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(
                    color: AppColors.purpleText,
                    fontSize: (12.5 * scale).clamp(10, 12.5),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: (10 * scale).clamp(4, 10)),
              Text(
                _isBoy ? 'ما الأشياء التي تحبها؟' : 'ما الأشياء التي تحبينها؟',
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: _titleColor,
                  fontSize: (38 * scale).clamp(20, 38),
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
              ),
              SizedBox(height: (4 * scale).clamp(2, 4)),
              Text(
                'اختر صورة واحدة أو أكثر. سنستخدم اختياراتك لنقترح قصصًا ممتعة.',
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: AppColors.textSubdued,
                  fontSize: (15.5 * scale).clamp(11, 15.5),
                ),
              ),
            ],
          ),
          SizedBox(height: (24 * scale).clamp(12, 24)),
          // 4×2 Topic grid
          Row(
            children: List.generate(_row1.length, (index) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index == _row1.length - 1 ? 0 : gap,
                  ),
                  child: _buildTopicCard(_row1[index], scale),
                ),
              );
            }),
          ),
          SizedBox(height: gap),
          Row(
            children: List.generate(_row2.length, (index) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index == _row2.length - 1 ? 0 : gap,
                  ),
                  child: _buildTopicCard(_row2[index], scale),
                ),
              );
            }),
          ),
          SizedBox(height: (22 * scale).clamp(10, 22)),
          Divider(color: AppColors.borderCard.withValues(alpha: 0.7)),
          SizedBox(height: (14 * scale).clamp(8, 14)),
          // Bottom status + Save button row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                hasSelection
                    ? 'اخترت ${_selectedIds.length} من المواضيع'
                    : (_isBoy
                        ? 'اختر موضوعًا واحدًا على الأقل'
                        : 'اختاري موضوعًا واحدًا على الأقل'),
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: AppColors.textSubdued,
                  fontSize: (15 * scale).clamp(11, 15),
                ),
              ),
              Opacity(
                opacity: hasSelection ? 1.0 : 0.46,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [_btnGradTop, _btnGradBottom],
                    ),
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x3D146CC5),
                        blurRadius: 16,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                    child: InkWell(
                      onTap: _handleSave,
                      borderRadius: BorderRadius.circular(999),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: (24 * scale).clamp(14, 24),
                          vertical: (12 * scale).clamp(8, 12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'احفظ اختياراتي',
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: (16 * scale).clamp(12, 16),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: (8 * scale).clamp(5, 8)),
                            Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: (20 * scale).clamp(15, 20),
                            ),
                          ],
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
    );
  }

  Widget _buildTopicCard(_ReadingTopic topic, double scale) {
    final bool isSelected = _selectedIds.contains(topic.id);
    final double cardHeight = (176 * scale).clamp(96, 176);
    final double iconBoxSize = (80 * scale).clamp(44, 80);
    final double iconSize = (38 * scale).clamp(22, 38);
    final double radius = (28 * scale).clamp(18, 28);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 170),
      height: cardHeight,
      decoration: BoxDecoration(
        color: topic.cardBg,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: isSelected ? _selectedBorder : _unselectedBorder,
          width: isSelected ? 2.6 : 1.37,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected ? const Color(0x33146CC5) : _cardShadow,
            blurRadius: isSelected ? 18 : 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          onTap: () => _toggleTopic(topic),
          borderRadius: BorderRadius.circular(radius),
          child: Stack(
            children: [
              // Top-right selection badge (+ or ✓)
              Positioned(
                top: (10 * scale).clamp(6, 10),
                right: (10 * scale).clamp(6, 10),
                child: Icon(
                  isSelected
                      ? Icons.check_circle_rounded
                      : Icons.add_circle_outline_rounded,
                  color: _selectedBorder,
                  size: (24 * scale).clamp(16, 24),
                ),
              ),
              // Bottom-right speaker hint icon
              Positioned(
                bottom: (10 * scale).clamp(6, 10),
                right: (12 * scale).clamp(6, 12),
                child: Icon(
                  Icons.volume_up_rounded,
                  color: AppColors.textSubdued,
                  size: (18 * scale).clamp(13, 18),
                ),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 170),
                      width: iconBoxSize,
                      height: iconBoxSize,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? _selectedBorder : _iconBadgeBg,
                        borderRadius: BorderRadius.circular(
                          (24 * scale).clamp(14, 24),
                        ),
                      ),
                      child: Icon(
                        topic.icon,
                        color: isSelected ? Colors.white : _selectedBorder,
                        size: iconSize,
                      ),
                    ),
                    SizedBox(height: (10 * scale).clamp(5, 10)),
                    Text(
                      topic.label,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: isSelected ? AppColors.primaryNavy : AppColors.textSubdued,
                        fontSize: (17 * scale).clamp(12, 17),
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
