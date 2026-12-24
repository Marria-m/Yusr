import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../child_setup/child_setup_avatar_screen.dart';
import '../styles/app_theme.dart';
import '../common/child_setup_components.dart';
import '../common/common_components.dart';
import '../common/icons/app_icons.dart';
import '../log_sign_in/login_screen.dart';

/// [ChildHomeScreen] provides the interactive child dashboard in landscape orientation,
/// featuring daily goals, stories, word review games, and floating bottom navigation.
class ChildHomeScreen extends StatefulWidget {
  final ChildAvatar selectedAvatar;
  final String childName;

  const ChildHomeScreen({
    super.key,
    this.selectedAvatar = ChildAvatar.girl,
    this.childName = 'ليان',
  });

  @override
  State<ChildHomeScreen> createState() => _ChildHomeScreenState();
}

class _ChildHomeScreenState extends State<ChildHomeScreen> {
  int _selectedNavIndex = 0;

  bool get _isBoy => widget.selectedAvatar == ChildAvatar.boy;

  String get _avatarAsset => _isBoy
      ? 'assets/images/child_setup/yusr_boy.png'
      : 'assets/images/child_setup/yusr_welcome_girl.png';

  String get _childInitial =>
      widget.childName.isNotEmpty ? widget.childName.characters.first : 'ل';

  // Selected feedback ratings for words (1: Easy/سهلة, 2: Hard/صعبة)
  final Map<String, int> _wordFeedback = {
    'مُغامرة': 1, // 1 = Easy
    'سَحاب': 2,   // 2 = Hard
    'ض': 1,       // 1 = Easy
  };

  @override
  void initState() {
    super.initState();
    // Force landscape mode for Child Home Screen
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    // Restore all orientations upon leaving the screen
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  void _handleLogout() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChildFontScope(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
        backgroundColor: AppColors.backgroundLight,
        body: Container(
          decoration: const BoxDecoration(
            color: AppColors.backgroundLight,
            gradient: RadialGradient(
              center: Alignment(0.08, 0.04),
              radius: 2.32,
              colors: [Color(0xB7D9EFFF), Color(0x00D9EFFF)],
            ),
          ),
          child: SafeArea(
            child: Stack(
              children: [
                // Main Scrollable Dashboard Content
                Positioned.fill(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(28, 16, 28, 110),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. Top Header Bar
                        _buildTopHeader(),
                        const SizedBox(height: 20),

                        // 2. Main Hero Banner Card ("بطاقة الترحيب والتحدي")
                        _buildHeroBannerCard(),
                        const SizedBox(height: 36),

                        // 3. Section 1: "حكاياتك مع يُسر" (Personalized Stories)
                        _buildSectionHeader(
                          title: _isBoy ? 'حكاياتكَ مع يُسر' : 'حكاياتكِ مع يُسر',
                          subtitle: 'تُكتب من أجلك',
                          actionText: 'عرض الحكايات',
                          onAction: () {},
                        ),
                        const SizedBox(height: 16),
                        _buildPersonalizedStoriesList(),
                        const SizedBox(height: 36),

                        // 4. Section 2: "حكايات في أي وقت" / "مكتبتك المفتوحة" (Open Library)
                        _buildOpenLibrarySection(),
                        const SizedBox(height: 36),

                        // 5. Section 3: "كيف كانت هذه الكلمات؟" / "دقيقة للمراجعة" (Word Review)
                        _buildSectionHeader(
                          title: 'كيف كانت هذه الكلمات؟',
                          subtitle: 'دقيقة للمراجعة',
                        ),
                        const SizedBox(height: 16),
                        _buildWordReviewSection(),
                        const SizedBox(height: 36),

                        // 6. Section 4: "وقت الألعاب" (Game Time)
                        _buildSectionHeader(
                          title: 'وقت الألعاب',
                          subtitle: _isBoy ? 'تعلّم باللعب' : 'تعلّمي باللعب',
                          actionText: 'كل الألعاب',
                          onAction: () {},
                        ),
                        const SizedBox(height: 16),
                        _buildGamesSection(),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                // 7. Floating Bottom Navigation Bar
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 16,
                  child: Center(
                    child: _buildFloatingBottomNavBar(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }

  /// Renders top navigation bar with streak counter and avatar
  Widget _buildTopHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left Side (RTL): Avatar & Streak Badge
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Avatar Container with Layan's Initial 'ل'
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: ShapeDecoration(
                color: AppColors.purpleBg,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                  side: BorderSide(color: AppColors.purpleText.withValues(alpha: 0.3), width: 1),
                ),
              ),
              child: Text(
                _childInitial,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.purpleText,
                  fontSize: 18,
                  fontFamily: AppTextStyles.childFontFamily,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Streak Badge ("٥ أيام")
            Container(
              height: 42,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: ShapeDecoration(
                color: AppColors.warningBg,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(21),
                ),
                shadows: const [
                  BoxShadow(
                    color: Color(0x11745A0B),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomPaint(
                    size: const Size(18, 18),
                    painter: IconFirePainter(),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    '٥ أيام',
                    style: TextStyle(
                      color: AppColors.goldDark,
                      fontSize: 14,
                      fontFamily: AppTextStyles.childFontFamily,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        // Right Side (RTL): Official unified Yusr brand logo (Figma node 905:14526)
        const YusrBrandLogo(size: 74),
      ],
    );
  }

  /// Renders main greeting card, daily progress bar, and avatar illustration
  Widget _buildHeroBannerCard() {
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(
        gradient: const LinearGradient(
          begin: Alignment(0.00, 0.21),
          end: Alignment(1.00, 0.79),
          colors: [Color(0xFF123665), Color(0xFF246BA1)],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x20123665),
            blurRadius: 30,
            offset: Offset(0, 12),
          )
        ],
      ),
      child: Stack(
        children: [
          // Background Decorative Circle Graphics
          Positioned(
            left: -40,
            bottom: -40,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.textWhite.withValues(alpha: 0.08), width: 1.5),
              ),
            ),
          ),
          Positioned(
            right: -60,
            top: -60,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.textWhite.withValues(alpha: 0.04),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(28.0),
            child: Column(
              children: [
                // Upper Section: Split Text Content & Character Illustration
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Right Column (RTL): Text Info & Action Buttons
                    Expanded(
                      flex: 6,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Greeting Badge ("صباحُ الخير يا ليان")
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: ShapeDecoration(
                              color: const Color(0xFFFFF0AE),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(999),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.auto_awesome_rounded,
                                  color: Color(0xFFBD8700),
                                  size: 15,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'صباحُ الخير يا ${widget.childName}',
                                  style: const TextStyle(
                                    color: Color(0xFF131D36),
                                    fontSize: 14,
                                    fontFamily: AppTextStyles.childFontFamily,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Main Banner Headline RichText
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: _isBoy
                                      ? 'كلُّ كلمةٍ تقرؤها\n'
                                      : 'كلُّ كلمةٍ تقرئينها\n',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 34,
                                    fontFamily: AppTextStyles.childFontFamily,
                                    fontWeight: FontWeight.w700,
                                    height: 1.2,
                                  ),
                                ),
                                TextSpan(
                                  text: _isBoy
                                      ? 'تفتحُ لكَ عالمًا'
                                      : 'تفتحُ لكِ عالمًا',
                                  style: const TextStyle(
                                    color: Color(0xFFFFF0AE),
                                    fontSize: 34,
                                    fontFamily: AppTextStyles.childFontFamily,
                                    fontWeight: FontWeight.w700,
                                    height: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),

                          // Subtitle Text
                          const Text(
                            'أنا يُسر، وسنقرأ اليومَ حكايةً جديدةً معًا.',
                            style: TextStyle(
                              color: Color(0xFFCADFF4),
                              fontSize: 18,
                              fontFamily: AppTextStyles.childFontFamily,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Action Buttons Row
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              // Primary Action: "ابدئي قصة اليوم"
                              Container(
                                height: 52,
                                decoration: ShapeDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFF348ED5), Color(0xFF2873AC)],
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  shadows: const [
                                    BoxShadow(
                                      color: Color(0x33123665),
                                      blurRadius: 12,
                                      offset: Offset(0, 6),
                                    )
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(18),
                                  clipBehavior: Clip.antiAlias,
                                  child: InkWell(
                                    onTap: () {},
                                    borderRadius: BorderRadius.circular(18),
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 22),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'ابدئي قصة اليوم',
                                            style: TextStyle(
                                              color: Color(0xFFF5F9FD),
                                              fontSize: 18,
                                              fontFamily: AppTextStyles.fontFamily,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Icon(Icons.play_arrow_rounded, color: AppColors.textWhite, size: 22),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              // Secondary Action: "استمعي إلى يُسر"
                              Material(
                                color: const Color(0xFFFFF4C4),
                                borderRadius: BorderRadius.circular(18),
                                clipBehavior: Clip.antiAlias,
                                child: InkWell(
                                  onTap: () {},
                                  borderRadius: BorderRadius.circular(18),
                                  child: const SizedBox(
                                    height: 52,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 22),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'استمعي إلى يُسر',
                                            style: TextStyle(
                                              color: Color(0xFF0B4F9B),
                                              fontSize: 18,
                                              fontFamily: AppTextStyles.fontFamily,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Icon(Icons.volume_up_rounded, color: Color(0xFF0B4F9B), size: 20),
                                        ],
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

                    const SizedBox(width: 20),

                    // Left Column (RTL): Character Avatar & Speech Bubble
                    Expanded(
                      flex: 4,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Speech Bubble ("مستعدةٌ لمغامرةٍ جديدة؟")
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                            decoration: ShapeDecoration(
                              color: const Color(0xEAF5F9FD),
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(18),
                                  topRight: Radius.circular(18),
                                  bottomLeft: Radius.circular(18),
                                  bottomRight: Radius.circular(4),
                                ),
                              ),
                              shadows: const [
                                BoxShadow(
                                  color: Color(0x161F5785),
                                  blurRadius: 20,
                                  offset: Offset(0, 6),
                                )
                              ],
                            ),
                            child: Text(
                              _isBoy
                                  ? 'مستعدٌ لمغامرةٍ جديدة؟'
                                  : 'مستعدةٌ لمغامرةٍ جديدة؟',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Color(0xFF0B4F9B),
                                fontSize: 16,
                                fontFamily: AppTextStyles.childFontFamily,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Avatar Illustration with Soft Backdrop Halo (Figma node 905:14530)
                          SizedBox(
                            width: 240,
                            height: 220,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Soft Circular Gradient Halo
                                Opacity(
                                  opacity: 0.72,
                                  child: Container(
                                    width: 196,
                                    height: 196,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Color(0xFFDFF0FC),
                                          Color(0xFF123665),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                // Yusr Guide Character (boy/girl)
                                Positioned(
                                  bottom: 0,
                                  child: Image.asset(
                                    _avatarAsset,
                                    height: 210,
                                    fit: BoxFit.contain,
                                  ),
                                ),

                                // Decorative Light-Blue Dots & Sparkle Badge
                                Positioned(
                                  top: 26,
                                  right: 16,
                                  child: Container(
                                    width: 10,
                                    height: 10,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF85C7EC),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 24,
                                  left: 16,
                                  child: Container(
                                    width: 8,
                                    height: 8,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF85C7EC),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),

                                // Sparkle Badge Corner
                                const Positioned(
                                  top: 4,
                                  right: 10,
                                  child: Icon(
                                    Icons.auto_awesome_rounded,
                                    color: Color(0xFFFFF0AE),
                                    size: 26,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Lower Section: Daily Progress Goal Bar ("هدفُ اليوم")
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: ShapeDecoration(
                    color: const Color(0xB7F5F9FD),
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(width: 1.17, color: Color(0x8CB7CADD)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Row(
                    children: [
                      // Target Icon Badge
                      Container(
                        width: 40,
                        height: 40,
                        decoration: ShapeDecoration(
                          color: const Color(0xFFFFDC64),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Icon(
                          Icons.star_rounded,
                          color: Color(0xFF17324F),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 14),

                      // Text Goal Column
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'هدفُ اليوم',
                            style: TextStyle(
                              color: Color(0xFF647B93),
                              fontSize: 13,
                              fontFamily: AppTextStyles.childFontFamily,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            'قصةٌ واحدةٌ من ٢',
                            style: TextStyle(
                              color: Color(0xFF17324F),
                              fontSize: 16,
                              fontFamily: AppTextStyles.childFontFamily,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 24),

                      // Progress Bar
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: 0.5,
                            minHeight: 10,
                            backgroundColor: const Color(0xFFDCE7F0),
                            valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFFDC64)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Percentage Label ("٥٠٪")
                      const Text(
                        '٥٠٪',
                        style: TextStyle(
                          color: Color(0xFF0B4F9B),
                          fontSize: 16,
                          fontFamily: AppTextStyles.childFontFamily,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Renders section headings and action buttons
  Widget _buildSectionHeader({
    required String title,
    required String subtitle,
    String? actionText,
    VoidCallback? onAction,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subtitle,
              style: const TextStyle(
                color: Color(0xFF146CC5),
                fontSize: 14,
                fontFamily: AppTextStyles.childFontFamily,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF0B4F9B),
                fontSize: 26,
                fontFamily: AppTextStyles.childFontFamily,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        if (actionText != null)
          GestureDetector(
            onTap: onAction,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  actionText,
                  style: const TextStyle(
                    color: Color(0xFF146CC5),
                    fontSize: 16,
                    fontFamily: AppTextStyles.childFontFamily,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 14,
                  color: Color(0xFF146CC5),
                ),
              ],
            ),
          ),
      ],
    );
  }

  /// Renders horizontal list of personalized daily stories
  Widget _buildPersonalizedStoriesList() {
    final stories = [
      {
        'title': 'النحلة التي تحب الألوان',
        'tagText': 'اليوم',
        'statusText': 'جاهزة لك',
        'letter': 'ن',
        'letterColor': const Color(0xFF775813),
        'coverColor': const Color(0xFFFFF0AE),
        'bgColors': [const Color(0xFFFFFDF8), const Color(0xFFFFF7D9)],
        'isReady': true,
      },
      {
        'title': 'صديقي القمر',
        'tagText': 'غدًا',
        'statusText': 'قريبًا',
        'letter': 'ق',
        'letterColor': const Color(0xFF165C93),
        'coverColor': const Color(0xFFD5E9FB),
        'bgColors': [const Color(0xFFFBFDFF), const Color(0xFFEAF5FF)],
        'isReady': false,
      },
      {
        'title': 'بيت فوق الشجرة',
        'tagText': 'بعد غد',
        'statusText': 'قريبًا',
        'letter': 'ب',
        'letterColor': const Color(0xFF6944AD),
        'coverColor': const Color(0xFFE7E0FB),
        'bgColors': [const Color(0xFFFEFCFF), const Color(0xFFF0EAFF)],
        'isReady': false,
      },
    ];

    return SizedBox(
      height: 155,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: stories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final item = stories[index];
          final isReady = item['isReady'] as bool;
          return Container(
            width: 320,
            padding: const EdgeInsets.all(14),
            decoration: ShapeDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: item['bgColors'] as List<Color>,
              ),
              shape: RoundedRectangleBorder(
                side: const BorderSide(width: 1.37, color: Color(0xFFCADBEA)),
                borderRadius: BorderRadius.circular(24),
              ),
              shadows: const [
                BoxShadow(
                  color: Color(0x101C5382),
                  blurRadius: 20,
                  offset: Offset(0, 8),
                )
              ],
            ),
            child: Row(
              children: [
                // Book Icon Graphic Side
                Container(
                  width: 90,
                  height: double.infinity,
                  decoration: ShapeDecoration(
                    color: item['coverColor'] as Color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      item['letter'] as String,
                      style: TextStyle(
                        color: item['letterColor'] as Color,
                        fontSize: 42,
                        fontFamily: AppTextStyles.childFontFamily,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),

                // Story Content Side
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Tags Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0EFF8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              item['tagText'] as String,
                              style: const TextStyle(
                                color: Color(0xFF0B4F9B),
                                fontSize: 13,
                                fontFamily: AppTextStyles.childFontFamily,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          if (isReady)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDFF5EC),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: const [
                                  Icon(Icons.check_circle_rounded, color: Color(0xFF131D36), size: 14),
                                  SizedBox(width: 4),
                                  Text(
                                    'جاهزة لك',
                                    style: TextStyle(
                                      color: Color(0xFF131D36),
                                      fontSize: 12,
                                      fontFamily: AppTextStyles.childFontFamily,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),

                      // Title Text
                      Text(
                        item['title'] as String,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF131D36),
                          fontSize: 17,
                          fontFamily: AppTextStyles.childFontFamily,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      // Read Button
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: ShapeDecoration(
                            color: isReady ? const Color(0xFFD5E9FB) : const Color(0xFFE9E7F2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: Icon(
                            isReady ? Icons.play_arrow_rounded : Icons.lock_rounded,
                            color: isReady ? AppColors.primaryBlue : AppColors.textMuted,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Renders open library section with difficulty ratings and reading actions
  Widget _buildOpenLibrarySection() {
    final libraryItems = [
      {
        'title': 'رحلة إلى كوكب الكلمات',
        'difficulty': 'صعب',
        'duration': '٦ دقائق',
        'status': 'مفتوحة الآن',
        'bgColors': [const Color(0xFFFDFBFF), const Color(0xFFF2EDFF)],
      },
      {
        'title': 'سرّ الحديقة الصغيرة',
        'difficulty': 'متوسط',
        'duration': '٨ دقائق',
        'status': 'مفتوحة الآن',
        'bgColors': [const Color(0xFFFFFDF7), const Color(0xFFFFF8DC)],
      },
      {
        'title': 'لُجين ومدينة الغيوم',
        'difficulty': 'سهل',
        'duration': '٧ دقائق',
        'status': 'مفتوحة الآن',
        'bgColors': [const Color(0xFFF5FBFF), const Color(0xFFEDF7FF)],
      },
    ];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: ShapeDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xADE7E0FB), Color(0xD1FFFDF9)],
        ),
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: Color(0xFFE8DEEF)),
          borderRadius: BorderRadius.circular(32),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(
            title: 'حكايات في أي وقت',
            subtitle: 'مكتبتك المفتوحة',
            actionText: 'كل المكتبة',
            onAction: () {},
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 175,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: libraryItems.length,
              separatorBuilder: (context, index) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                final item = libraryItems[index];
                return Container(
                  width: 300,
                  padding: const EdgeInsets.all(18),
                  decoration: ShapeDecoration(
                    gradient: LinearGradient(
                      colors: item['bgColors'] as List<Color>,
                    ),
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(width: 1.37, color: Color(0xFFCADBEA)),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x101C5382),
                        blurRadius: 20,
                        offset: Offset(0, 8),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Header Row (Difficulty Tag & Duration)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0EFF8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              item['difficulty'] as String,
                              style: const TextStyle(
                                color: Color(0xFF146CC5),
                                fontSize: 13,
                                fontFamily: AppTextStyles.childFontFamily,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Text(
                            '${item['duration']} • ${item['status']}',
                            style: const TextStyle(
                              color: Color(0xFF647B93),
                              fontSize: 12,
                              fontFamily: AppTextStyles.childFontFamily,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),

                      // Title
                      Text(
                        item['title'] as String,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF131D36),
                          fontSize: 18,
                          fontFamily: AppTextStyles.childFontFamily,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      // Read Button ("اقرئي الآن")
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF176DA5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          minimumSize: const Size(double.infinity, 40),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.menu_book_rounded, color: Color(0xFFEAF4FC), size: 18),
                            SizedBox(width: 8),
                            Text(
                              'اقرئي الآن',
                              style: TextStyle(
                                color: Color(0xFFEAF4FC),
                                fontSize: 16,
                                fontFamily: AppTextStyles.childFontFamily,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Renders interactive word and letter review feedback cards
  Widget _buildWordReviewSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: ShapeDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF1EBFF), Color(0xFFFFFDF8)],
        ),
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1.37, color: Color(0x66BEAEE1)),
          borderRadius: BorderRadius.circular(28),
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x14463875),
            blurRadius: 30,
            offset: Offset(0, 12),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Right Side Info Panel (RTL)
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD5E9FB),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.volume_up_rounded, color: AppColors.primaryBlue, size: 24),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'اسمعي، جرّبي، ثم اختاري',
                        style: TextStyle(
                          color: Color(0xFF131D36),
                          fontSize: 18,
                          fontFamily: AppTextStyles.childFontFamily,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'لا توجد إجابة خاطئة. اختيارك يساعد يُسر في صنع حكايتك القادمة.',
                  style: TextStyle(
                    color: Color(0xFF647B93),
                    fontSize: 14,
                    fontFamily: AppTextStyles.childFontFamily,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 24),

          // Left Side Word Feedback Cards Row (RTL)
          Expanded(
            flex: 6,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  _buildWordCard('مُغامرة', 'كلمة', const Color(0xFFF7F2FF), const Color(0xFFD8C9F1)),
                  const SizedBox(width: 14),
                  _buildWordCard('سَحاب', 'كلمة', const Color(0xFFF0F8FF), const Color(0xFFC8E0F4)),
                  const SizedBox(width: 14),
                  _buildWordCard('ض', 'حرف', const Color(0xFFFFF9E1), const Color(0xFFEFDDA0)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWordCard(String word, String tag, Color bgColor, Color borderColor) {
    final currentChoice = _wordFeedback[word] ?? 1;

    return Container(
      width: 180,
      padding: const EdgeInsets.all(14),
      decoration: ShapeDecoration(
        color: bgColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.37, color: borderColor),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Tag & Speaker Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0EFF8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    color: Color(0xFF647B93),
                    fontSize: 12,
                    fontFamily: AppTextStyles.childFontFamily,
                  ),
                ),
              ),
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: const Color(0xFFD5E9FB),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.volume_up_rounded, color: AppColors.primaryBlue, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Main Word Text
          Center(
            child: Text(
              word,
              style: const TextStyle(
                color: Color(0xFF131D36),
                fontSize: 26,
                fontFamily: AppTextStyles.childFontFamily,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Rating Choice Buttons Row
          Row(
            children: [
              // Easy Button (1)
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _wordFeedback[word] = 1;
                    });
                  },
                  child: Container(
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: currentChoice == 1 ? const Color(0xFFDFF5EC) : const Color(0xFFF0EFF8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (currentChoice == 1) ...[
                          const Icon(Icons.check_rounded, size: 14, color: Color(0xFF131D36)),
                          const SizedBox(width: 2),
                        ],
                        Text(
                          'سهلة',
                          style: TextStyle(
                            color: currentChoice == 1 ? const Color(0xFF131D36) : const Color(0xFF647B93),
                            fontSize: 13,
                            fontFamily: AppTextStyles.childFontFamily,
                            fontWeight: currentChoice == 1 ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 6),

              // Hard Button (2)
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _wordFeedback[word] = 2;
                    });
                  },
                  child: Container(
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: currentChoice == 2 ? const Color(0xFFFFF0AE) : const Color(0xFFF0EFF8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'صعبة',
                      style: TextStyle(
                        color: currentChoice == 2 ? const Color(0xFF131D36) : const Color(0xFF647B93),
                        fontSize: 13,
                        fontFamily: AppTextStyles.childFontFamily,
                        fontWeight: currentChoice == 2 ? FontWeight.w700 : FontWeight.w500,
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

  /// Renders interactive game time selection cards
  Widget _buildGamesSection() {
    final games = [
      {
        'title': 'صيد الحروف',
        'subtitle': 'التقطي الحرف الصحيح قبل أن يطير.',
        'duration': '٣ دقائق',
        'badgeText': 'أ ب',
        'badgeColor': const Color(0xFF146CC5),
        'btnColor': const Color(0xFF146CC5),
        'bgColors': [const Color(0xFFD5E9FB), const Color(0xFFEDF7FF)],
        'borderColor': const Color(0xFFBCDAF2),
      },
      {
        'title': 'رتّبي الحروف',
        'subtitle': 'ضعي الحروف في ترتيبها الصحيح.',
        'duration': '٥ دقائق',
        'badgeText': '؟',
        'badgeColor': const Color(0xFF745A0B),
        'btnColor': const Color(0xFF745A0B),
        'bgColors': [const Color(0xFFFFF4C4), const Color(0x7FFFF4C4)],
        'borderColor': const Color(0xFFFFE491),
      },
    ];

    return Row(
      children: games.map((game) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(left: 12),
            padding: const EdgeInsets.all(20),
            decoration: ShapeDecoration(
              gradient: LinearGradient(
                colors: game['bgColors'] as List<Color>,
              ),
              shape: RoundedRectangleBorder(
                side: BorderSide(width: 1.37, color: game['borderColor'] as Color),
                borderRadius: BorderRadius.circular(26),
              ),
            ),
            child: Row(
              children: [
                // Play Icon Circle
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: game['btnColor'] as Color,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.play_arrow_rounded, color: AppColors.textWhite, size: 26),
                ),
                const SizedBox(width: 14),

                // Game Info Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        game['duration'] as String,
                        style: const TextStyle(
                          color: Color(0xFF647B93),
                          fontSize: 12,
                          fontFamily: AppTextStyles.childFontFamily,
                        ),
                      ),
                      Text(
                        game['title'] as String,
                        style: const TextStyle(
                          color: Color(0xFF131D36),
                          fontSize: 20,
                          fontFamily: AppTextStyles.childFontFamily,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        game['subtitle'] as String,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF647B93),
                          fontSize: 13,
                          fontFamily: AppTextStyles.childFontFamily,
                        ),
                      ),
                    ],
                  ),
                ),

                // Rotated Badge Decorative Graphic
                Transform.rotate(
                  angle: -0.07,
                  child: Container(
                    width: 60,
                    height: 70,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: AppColors.textWhite.withValues(alpha: 0.65),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Text(
                      game['badgeText'] as String,
                      style: TextStyle(
                        color: game['badgeColor'] as Color,
                        fontSize: 28,
                        fontFamily: AppTextStyles.childFontFamily,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  /// Renders landscape floating navigation bar
  Widget _buildFloatingBottomNavBar() {
    final navItems = [
      {'label': 'الرئيسية', 'icon': Icons.home_rounded},
      {'label': 'حكاياتي', 'icon': Icons.auto_stories_rounded},
      {'label': 'مكتبتي', 'icon': Icons.menu_book_rounded},
      {'label': 'ألعاب', 'icon': Icons.sports_esports_rounded},
      {'label': 'تقدمي', 'icon': Icons.stars_rounded},
    ];

    return Container(
      width: 640,
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: ShapeDecoration(
        gradient: const LinearGradient(
          begin: Alignment(0.89, -2.76),
          end: Alignment(0.91, 2.58),
          colors: [Color(0xFF146CC5), Color(0xFF09345F)],
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
        shadows: const [
          BoxShadow(
            color: Color(0x331D558A),
            blurRadius: 30,
            offset: Offset(0, 12),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Logout Button
          IconButton(
            onPressed: _handleLogout,
            tooltip: 'تسجيل الخروج',
            icon: const Icon(Icons.logout_rounded, color: AppColors.textWhite, size: 22),
          ),

          // 5 Main Navigation Items
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(navItems.length, (index) {
              final isSelected = index == _selectedNavIndex;
              final item = navItems[index];

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedNavIndex = index;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: ShapeDecoration(
                    color: isSelected ? const Color(0xFFFFF4C4) : Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item['icon'] as IconData,
                        size: 20,
                        color: isSelected ? AppColors.textDark : AppColors.textWhite,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        item['label'] as String,
                        style: TextStyle(
                          color: isSelected ? AppColors.textDark : AppColors.textWhite,
                          fontSize: 15,
                          fontFamily: AppTextStyles.childFontFamily,
                          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
