import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../common/child_setup_components.dart';
import '../styles/app_theme.dart';
import 'child_setup_complete_screen.dart';
import 'child_setup_models.dart';

/// Pairs a contract [ReadingTopicItem] with local UI styling.
class _ReadingTopicCardData {
  final ReadingTopicItem item;
  final IconData icon;
  final Color cardBg;

  const _ReadingTopicCardData({
    required this.item,
    required this.icon,
    required this.cardBg,
  });
}

/// [ChildSetupTopicsScreen] combines Figma nodes `476:2070` (no topics selected)
/// and `481:2473` (multiple topics selected) into one interactive multi-select
/// screen ("ما الأشياء التي تحبها؟").
///
/// Contract alignment:
/// - Accepts optional [topics] loaded from `GET /v1/topics` ([ReadingTopicItem]).
/// - Saves selected topic **slugs** (`favouriteTopics`) matching `Topic.yaml`
///   and `PUT /v1/children/{childId}/topics`.
class ChildSetupTopicsScreen extends StatefulWidget {
  final ChildAvatar selectedAvatar;
  final String childAlias;
  final StartingLevelUpdate startingLevelUpdate;
  final List<ReadingTopicItem>? topics;
  final Set<String> initialSelectedTopicSlugs;
  final ValueChanged<List<String>>? onSave;

  const ChildSetupTopicsScreen({
    super.key,
    this.selectedAvatar = ChildAvatar.boy,
    this.childAlias = 'نورة',
    this.startingLevelUpdate = StartingLevelUpdate.provisionalBeginner,
    this.topics,
    this.initialSelectedTopicSlugs = const {},
    this.onSave,
  });

  @override
  State<ChildSetupTopicsScreen> createState() => _ChildSetupTopicsScreenState();
}

class _ChildSetupTopicsScreenState extends State<ChildSetupTopicsScreen> {
  static const String _imageBase = 'assets/images/child_setup';

  // Default catalog mirroring `GET /v1/topics` (exact RTL 4×2 Figma order)
  static const List<_ReadingTopicCardData> _defaultTopics = [
    _ReadingTopicCardData(
      item: ReadingTopicItem(id: 'topic-fantasy', name: 'الخيال', slug: 'fantasy'),
      icon: Icons.castle_rounded,
      cardBg: AppColors.setupTopicPink,
    ),
    _ReadingTopicCardData(
      item: ReadingTopicItem(id: 'topic-science', name: 'التجارب', slug: 'science'),
      icon: Icons.science_rounded,
      cardBg: AppColors.setupTopicAmber,
    ),
    _ReadingTopicCardData(
      item: ReadingTopicItem(id: 'topic-space', name: 'الفضاء', slug: 'space'),
      icon: Icons.rocket_launch_rounded,
      cardBg: AppColors.setupIconCircle,
    ),
    _ReadingTopicCardData(
      item: ReadingTopicItem(id: 'topic-animals', name: 'الحيوانات', slug: 'animals'),
      icon: Icons.pets_rounded,
      cardBg: AppColors.setupPurpleCardBg,
    ),
    _ReadingTopicCardData(
      item: ReadingTopicItem(id: 'topic-art', name: 'الفن', slug: 'art'),
      icon: Icons.palette_rounded,
      cardBg: AppColors.setupTopicArt,
    ),
    _ReadingTopicCardData(
      item: ReadingTopicItem(id: 'topic-music', name: 'الموسيقى', slug: 'music'),
      icon: Icons.music_note_rounded,
      cardBg: AppColors.setupTopicMusic,
    ),
    _ReadingTopicCardData(
      item: ReadingTopicItem(id: 'topic-nature', name: 'الطبيعة', slug: 'nature'),
      icon: Icons.forest_rounded,
      cardBg: AppColors.setupTopicNature,
    ),
    _ReadingTopicCardData(
      item: ReadingTopicItem(id: 'topic-sports', name: 'الرياضة', slug: 'sports'),
      icon: Icons.sports_soccer_rounded,
      cardBg: AppColors.setupTopicSports,
    ),
  ];

  late final List<_ReadingTopicCardData> _topicCards;
  late final Set<String> _selectedSlugs;

  bool get _isBoy => widget.selectedAvatar == ChildAvatar.boy;

  @override
  void initState() {
    super.initState();
    _topicCards = _resolveTopics(widget.topics);
    _selectedSlugs = Set<String>.from(widget.initialSelectedTopicSlugs);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  List<_ReadingTopicCardData> _resolveTopics(List<ReadingTopicItem>? remote) {
    if (remote == null || remote.isEmpty) return _defaultTopics;
    return remote.asMap().entries.map((entry) {
      final fallback = _defaultTopics[entry.key % _defaultTopics.length];
      final match = _defaultTopics.firstWhere(
        (d) => d.item.slug == entry.value.slug,
        orElse: () => fallback,
      );
      return _ReadingTopicCardData(
        item: entry.value,
        icon: match.icon,
        cardBg: match.cardBg,
      );
    }).toList();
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

  void _toggleTopic(_ReadingTopicCardData topic) {
    final String slug = topic.item.slug;
    setState(() {
      if (_selectedSlugs.contains(slug)) {
        _selectedSlugs.remove(slug);
      } else {
        _selectedSlugs.add(slug);
      }
    });
    _showMessage(topic.item.name);
  }

  void _handleSave() {
    if (_selectedSlugs.isEmpty) {
      _showMessage(
        _isBoy ? 'اختر موضوعًا واحدًا على الأقل' : 'اختاري موضوعًا واحدًا على الأقل',
      );
      return;
    }

    final selectedCards =
        _topicCards.where((t) => _selectedSlugs.contains(t.item.slug)).toList();
    final slugs = selectedCards.map((t) => t.item.slug).toList();
    final labels = selectedCards.map((t) => t.item.name).toList();

    if (widget.onSave != null) {
      widget.onSave!(slugs);
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChildSetupCompleteScreen(
          selectedAvatar: widget.selectedAvatar,
          childName: widget.childAlias,
          startingLevelUpdate: widget.startingLevelUpdate,
          selectedTopicSlugs: slugs,
          selectedTopics: labels,
        ),
      ),
    );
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
          gradient: AppColors.setupSoftBackgroundGradient,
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
    ),
    );
  }

  Widget _buildCompanionSidebar(double scale) {
    final bool hasSelection = _selectedSlugs.isNotEmpty;
    final String bubbleText = hasSelection
        ? 'اختيارات جميلة! يمكنك اختيار أكثر من صورة.'
        : 'اضغط على أي صورة تعجبك، لأنطق اسمها لك.';
    final String characterAsset = _isBoy
        ? '$_imageBase/yusr_boy.png'
        : '$_imageBase/yusr_girl.png';

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.setupPurpleSidebar,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -120 * scale,
            top: -110 * scale,
            child: Container(
              width: 320 * scale,
              height: 320 * scale,
              decoration: const BoxDecoration(
                color: AppColors.setupPurpleBlob,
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
                color: AppColors.setupPurpleBlob,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: (20 * scale).clamp(10, 24),
            top: (18 * scale).clamp(8, 20),
            child: ChildSetupBackButton(scale: scale * 0.85),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ChildSetupCompanionBubble(
                  scale: scale,
                  text: bubbleText,
                  backgroundColor: AppColors.setupSurfaceLight,
                  showAudioButton: hasSelection,
                  margin: EdgeInsets.symmetric(
                    horizontal: (16 * scale).clamp(8, 18),
                  ),
                  onAudioTap: () => _showMessage(bubbleText),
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
    final bool hasSelection = _selectedSlugs.isNotEmpty;
    final double gap = (16 * scale).clamp(8, 16);
    final row1 = _topicCards.take(4).toList();
    final row2 = _topicCards.skip(4).take(4).toList();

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
                  color: AppColors.setupTitleNavy,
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
            children: List.generate(row1.length, (index) {
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index == row1.length - 1 ? 0 : gap,
                  ),
                  child: _buildTopicCard(row1[index], scale),
                ),
              );
            }),
          ),
          if (row2.isNotEmpty) ...[
            SizedBox(height: gap),
            Row(
              children: List.generate(row2.length, (index) {
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: index == row2.length - 1 ? 0 : gap,
                    ),
                    child: _buildTopicCard(row2[index], scale),
                  ),
                );
              }),
            ),
          ],
          SizedBox(height: (22 * scale).clamp(10, 22)),
          Divider(color: AppColors.borderCard.withValues(alpha: 0.7)),
          SizedBox(height: (14 * scale).clamp(8, 14)),
          // Bottom status + Save button row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                hasSelection
                    ? 'اخترت ${_selectedSlugs.length} من المواضيع'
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
                    gradient: AppColors.setupActionGradient,
                    borderRadius: BorderRadius.circular(999),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.setupSelectedShadow,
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

  Widget _buildTopicCard(_ReadingTopicCardData topic, double scale) {
    final bool isSelected = _selectedSlugs.contains(topic.item.slug);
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
          color: isSelected
              ? AppColors.setupSelectedBlue
              : AppColors.setupBorderMuted,
          width: isSelected ? 2.6 : 1.37,
        ),
        boxShadow: [
          BoxShadow(
            color: isSelected
                ? AppColors.setupSelectedShadow
                : AppColors.setupCardShadowSoft,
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
                  color: AppColors.setupSelectedBlue,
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
                        color: isSelected
                            ? AppColors.setupSelectedBlue
                            : AppColors.setupTileIconBg,
                        borderRadius: BorderRadius.circular(
                          (24 * scale).clamp(14, 24),
                        ),
                      ),
                      child: Icon(
                        topic.icon,
                        color: isSelected
                            ? Colors.white
                            : AppColors.setupSelectedBlue,
                        size: iconSize,
                      ),
                    ),
                    SizedBox(height: (10 * scale).clamp(5, 10)),
                    Text(
                      topic.item.name,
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
