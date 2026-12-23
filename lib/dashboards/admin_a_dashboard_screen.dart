import 'package:flutter/material.dart';

import '../styles/app_theme.dart';
import '../common/common_components.dart';
import '../log_sign_in/login_screen.dart';

/// Main content and moderation dashboard shown to Admin A.
class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _selectedTab = 4;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.adminBg,
        body: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: -85,
                left: -65,
                child: _Glow(color: AppColors.glowBlue, size: 220),
              ),
              Positioned(
                top: -120,
                right: -80,
                child: _Glow(color: AppColors.glowGold, size: 230),
              ),
              CustomScrollView(
                slivers: [
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        _header(context),
                        const SizedBox(height: 24),
                        Text('صباح الخير، فُلان', style: _title(28)),
                        const SizedBox(height: 8),
                        const _NoticePill(text: '٩ عناصر بانتظار قرارك'),
                        const SizedBox(height: 20),
                        _heroCard(),
                        const SizedBox(height: 20),
                        Row(
                          children: const [
                            Expanded(child: DashboardMetricCard(value: '٢', label: 'قصص للاعتماد', height: 104)),
                            SizedBox(width: 10),
                            Expanded(child: DashboardMetricCard(value: '٥', label: 'عناصر مُبلَّغ عنها', dark: true, height: 104)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: const [
                            Expanded(child: DashboardMetricCard(value: '٢', label: 'تراخيص للتحقق', height: 104)),
                            SizedBox(width: 10),
                            Expanded(child: DashboardMetricCard(value: '١٤', label: 'قصة هذا الأسبوع', height: 104)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _sectionCard(
                          title: 'عاجل الآن',
                          subtitle: 'الأقدم أولًا',
                          icon: Icons.notifications_active_outlined,
                          child: Column(
                            children: const [
                              _QueueRow(title: 'قصة «النحلة التي تحب الألوان»', detail: 'مخرجات الذكاء · منذ ٢٠ دقيقة', tag: 'ذكاء'),
                              _QueueRow(title: 'ترخيص د. هالة نصّار', detail: 'أخصائية نطق ولغة · بانتظار التحقق', tag: 'ترخيص', gold: true),
                              _QueueRow(title: 'كلمة مصحَّحة بشكل خاطئ', detail: 'بلاغ ولي أمر · منذ ساعتين', tag: 'بلاغ', gold: true),
                              _QueueRow(title: 'نص غير مناسب للعمر', detail: 'تصعيد أخصائية · منذ ٥ ساعات', tag: 'تصعيد', dark: true),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _sectionCard(
                          title: 'المراجعة والاعتماد',
                          subtitle: 'إجراءات تحتاج انتباهك',
                          icon: Icons.fact_check_outlined,
                          child: Column(
                            children: const [
                              _ActionRow(icon: Icons.flag_outlined, title: 'الطابور المُبلَّغ عنه', detail: 'مخرجات الذكاء والبلاغات والتصعيدات', count: '٥'),
                              _ActionRow(icon: Icons.verified_user_outlined, title: 'التحقق من تراخيص الأخصائيين', detail: 'قبول الأخصائي أو حظره', count: '٢'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _sectionCard(
                          title: 'إدخال البيانات',
                          subtitle: 'أضِف محتوى جديدًا إلى المكتبة',
                          icon: Icons.library_add_outlined,
                          child: const _ActionRow(icon: Icons.menu_book_outlined, title: 'قصة جديدة', detail: 'عنوان ونص ومستوى، وتُرسل للاعتماد'),
                        ),
                        const SizedBox(height: 16),
                        _sectionCard(
                          title: 'الإدارة',
                          subtitle: 'إدارة المنصة',
                          icon: Icons.settings_outlined,
                          child: Column(
                            children: const [
                              _ActionRow(icon: Icons.people_outline, title: 'إدارة المستخدمين', detail: 'بحث وتعليق وتغيير الأدوار ودعوة أدمن'),
                              _ActionRow(icon: Icons.history, title: 'سجل الإجراءات', detail: 'من فعل ماذا ومتى'),
                              _ActionRow(icon: Icons.analytics_outlined, title: 'لوحة التحليلات', detail: 'الاستخدام والتعلّم وصحة الذكاء الاصطناعي'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _sectionCard(
                          title: 'السجل',
                          subtitle: 'كل إجراء إداري مسجَّل',
                          icon: Icons.receipt_long_outlined,
                          child: Column(
                            children: const [
                              _HistoryRow(title: 'اعتُمدت قصة «الغيمة الخجولة»', detail: 'يوسف عدنان · قبل ساعتين'),
                              _HistoryRow(title: 'تم التحقق من ترخيص د. ليلى القحطاني', detail: 'يوسف عدنان · أمس'),
                              _HistoryRow(title: 'حُذف نص غير مناسب للعمر من المكتبة', detail: 'يوسف عدنان · أمس'),
                            ],
                          ),
                        ),
                      ]),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        bottomNavigationBar: _bottomBar(),
      ),
    );
  }

  Widget _header(BuildContext context) => DashboardHeader(
        title: 'مدير المحتوى',
        subtitle: 'الثلاثاء · لوحة المدير',
        initials: 'ن ا',
        titleSize: 14,
        onBack: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (_) => false,
        ),
      );

  Widget _heroCard() => Container(
        height: 192,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: AppColors.primaryButtonGradient,
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(color: AppColors.shadowNavy, blurRadius: 36, offset: Offset(0, 18)),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              left: -40,
              top: -40,
              child: Container(
                width: 160,
                height: 160,
                decoration: const BoxDecoration(
                  color: AppColors.heroGlowBlue,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 40,
              bottom: -48,
              child: Container(
                width: 128,
                height: 128,
                decoration: const BoxDecoration(
                  color: AppColors.heroGlowGold,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              top: 20,
              child: Row(
                children: [
                  SizedBox(
                    width: 88,
                    height: 88,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 68,
                          height: 68,
                          child: CircularProgressIndicator(
                            value: 0,
                            strokeWidth: 6,
                            backgroundColor: AppColors.progressBgBlue,
                            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.accentGold),
                          ),
                        ),
                        Text('٠٪', style: _label(20, color: AppColors.textWhite, weight: FontWeight.w800)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('بانتظار قرارك', style: _label(12, color: AppColors.borderLightBlue)),
                        Text('٩', style: _label(40, color: AppColors.textWhite, weight: FontWeight.w800)),
                        Text('من ٩ عناصر اليوم', style: _label(12, color: AppColors.borderLightBlue)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Row(
                children: [
                  Expanded(
                    child: _HeroButton(
                      label: 'ابدأ الاعتماد',
                      filled: true,
                      onTap: _jumpToQueue,
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    width: 90,
                    child: _HeroButton(label: 'قصة', onTap: () {}),
                  ),
                ],
              ),
            ),
          ],
        ),
      );

  void _jumpToQueue() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('افتح عناصر المراجعة من قسم «عاجل الآن»')),
    );
  }

  Widget _sectionCard({required String title, required String subtitle, required IconData icon, required Widget child}) =>
      DashboardSurfaceCard(
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    gradient: AppColors.goldBadgeGradient,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: AppColors.primaryNavy, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: _label(18, weight: FontWeight.w800)),
                      Text(subtitle, style: _muted(11)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      );

  Widget _bottomBar() => DashboardBottomNavigation(
        items: const [
          DashboardNavigationItem(label: 'السجل', icon: Icons.receipt_long_outlined),
          DashboardNavigationItem(label: 'المستخدمون', icon: Icons.people_outline),
          DashboardNavigationItem(label: 'الأخصائيون', icon: Icons.medical_services_outlined),
          DashboardNavigationItem(label: 'البلاغات', icon: Icons.flag_outlined),
          DashboardNavigationItem(label: 'الرئيسية', icon: Icons.home_outlined),
        ],
        selectedIndex: _selectedTab,
        onSelected: (index) => setState(() => _selectedTab = index),
      );
}

class _Glow extends StatelessWidget {
  final Color color;
  final double size;
  const _Glow({required this.color, required this.size});
  @override
  Widget build(BuildContext context) => IgnorePointer(child: Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle)));
}

class _NoticePill extends StatelessWidget {
  final String text;
  const _NoticePill({required this.text});
  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerRight,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: AppColors.accentGoldLight, borderRadius: BorderRadius.circular(30)),
          child: Text(text, style: _label(12, color: AppColors.textDarkGold, weight: FontWeight.w700)),
        ),
      );
}

class _HeroButton extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;
  const _HeroButton({required this.label, required this.onTap, this.filled = false});
  @override
  Widget build(BuildContext context) => Material(
        color: filled ? AppColors.accentGold : Colors.transparent,
        borderRadius: BorderRadius.circular(30),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(30),
          child: Container(
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: filled ? null : Border.all(color: AppColors.textWhite54),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(label, style: _label(13, color: filled ? AppColors.primaryNavy : AppColors.textWhite, weight: FontWeight.w700)),
          ),
        ),
      );
}

class _QueueRow extends StatelessWidget {
  final String title;
  final String detail;
  final String tag;
  final bool gold;
  final bool dark;
  const _QueueRow({required this.title, required this.detail, required this.tag, this.gold = false, this.dark = false});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0x40B8DCF4)))),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: AppColors.containerLightBg, borderRadius: BorderRadius.circular(12)),
              child: Icon(dark ? Icons.priority_high : Icons.article_outlined, color: AppColors.primaryBlue, size: 19),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: _label(12, color: AppColors.textDark, weight: FontWeight.w700)),
                  Text(detail, maxLines: 1, overflow: TextOverflow.ellipsis, style: _muted(10)),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: dark ? AppColors.primaryNavy : (gold ? AppColors.accentGoldLight : const Color(0xFFB8DDF5)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(tag, style: _label(10, color: dark ? AppColors.textWhite : (gold ? AppColors.textDarkGold : AppColors.primaryNavy), weight: FontWeight.w700)),
            ),
          ],
        ),
      );
}

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;
  final String? count;
  const _ActionRow({required this.icon, required this.title, required this.detail, this.count});
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.containerLightBg, borderRadius: BorderRadius.circular(17)),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primaryBlue, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: _label(13, weight: FontWeight.w800)),
                  Text(detail, maxLines: 2, overflow: TextOverflow.ellipsis, style: _muted(10)),
                ],
              ),
            ),
            if (count != null) ...[
              const SizedBox(width: 8),
              CircleAvatar(radius: 13, backgroundColor: AppColors.accentGold, child: Text(count!, style: _label(11, weight: FontWeight.w800))),
            ],
          ],
        ),
      );
}

class _HistoryRow extends StatelessWidget {
  final String title;
  final String detail;
  const _HistoryRow({required this.title, required this.detail});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            const Icon(Icons.circle, size: 9, color: AppColors.primaryBlue),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: _label(12, color: AppColors.textDark, weight: FontWeight.w700)),
                  Text(detail, style: _muted(10)),
                ],
              ),
            ),
          ],
        ),
      );
}

TextStyle _label(double size, {Color color = AppColors.primaryNavy, FontWeight weight = FontWeight.w400}) => TextStyle(
      color: color,
      fontSize: size,
      fontFamily: AppTextStyles.fontFamily,
      fontWeight: weight,
      height: 1.4,
    );

TextStyle _muted(double size) => _label(size, color: AppColors.textMuted);
TextStyle _title(double size) => _label(size, weight: FontWeight.w800);
