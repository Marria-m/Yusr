import 'package:flutter/material.dart';

import '../common/common_components.dart';
import '../styles/app_theme.dart';
import '../log_sign_in/login_screen.dart';

/// Release and feature rollout dashboard for Admin B.
class AdminBDashboardScreen extends StatefulWidget {
  const AdminBDashboardScreen({super.key});

  @override
  State<AdminBDashboardScreen> createState() => _AdminBDashboardScreenState();
}

class _AdminBDashboardScreenState extends State<AdminBDashboardScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.adminBg,
        body: SafeArea(
          child: DashboardBackground(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
              children: [
                _header(context),
                const SizedBox(height: 24),
                Text('صباح الخير، فُلان', style: _text(28, weight: FontWeight.w800)),
                const SizedBox(height: 8),
                const _Pill(label: 'تقرير تقييم واحد قيد الإنشاء', gold: true),
                const SizedBox(height: 20),
                _releaseHero(),
                const SizedBox(height: 20),
                Row(children: const [
                  Expanded(child: DashboardMetricCard(value: '٢/٣', label: 'ميزات مفعّلة', dark: true)),
                  SizedBox(width: 10),
                  Expanded(child: DashboardMetricCard(value: '٩٢٪', label: 'أجهزة حصلت على التحديث')),
                ]),
                const SizedBox(height: 10),
                Row(children: const [
                  Expanded(child: DashboardMetricCard(value: '١', label: 'نموذج قيد الطرح')),
                  SizedBox(width: 10),
                  Expanded(child: DashboardMetricCard(value: '١', label: 'تقرير قيد الإنشاء')),
                ]),
                const SizedBox(height: 20),
                _section(
                  title: 'قيد الطرح الآن',
                  subtitle: 'كل ما يتوسّع تدريجيًا',
                  icon: Icons.rocket_launch_outlined,
                  child: Column(children: const [
                    _RolloutRow(title: 'نموذج التعرّف على القراءة v2.5', detail: 'طرح تدريجي · اجتاز التقييم', progress: .25, percent: '٢٥٪'),
                    _RolloutRow(title: 'لعبة قطار الكلمات', detail: 'المجموعة التجريبية', progress: .25, percent: '٢٥٪'),
                    _RolloutRow(title: 'حزمة الكلمات الأساسية ٢٫٠', detail: 'تنزيل على الأجهزة المتصلة', progress: .64, percent: '٦٤٪'),
                  ]),
                ),
                const SizedBox(height: 16),
                _section(
                  title: 'الإصدارات',
                  subtitle: 'إدارة الميزات والنماذج والتقييمات',
                  icon: Icons.layers_outlined,
                  child: Column(children: const [
                    _ActionTile(icon: Icons.sports_esports_outlined, title: 'ميزات الألعاب', detail: 'تفعيل كل لعبة وتتبّع الأجهزة المحدَّثة'),
                    _ActionTile(icon: Icons.auto_awesome_outlined, title: 'إصدارات نماذج الذكاء', detail: 'نسبة الطرح والاسترجاع'),
                    _ActionTile(icon: Icons.assessment_outlined, title: 'تقارير التقييم', detail: 'WER وCER وPER والزمن والتكلفة', count: '١'),
                  ]),
                ),
                const SizedBox(height: 16),
                _section(
                  title: 'آخر تقرير تقييم',
                  subtitle: 'التعرّف على القراءة v2.5',
                  icon: Icons.analytics_outlined,
                  trailing: TextButton(onPressed: () {}, child: const Text('فتح')),
                  child: Column(children: [
                    Row(children: const [
                      Expanded(child: _SmallMetric(value: '٨٫٤٪', label: 'WER')),
                      SizedBox(width: 8),
                      Expanded(child: _SmallMetric(value: '٣٫١٪', label: 'CER')),
                      SizedBox(width: 8),
                      Expanded(child: _SmallMetric(value: '٤٫٩٪', label: 'PER')),
                    ]),
                    const SizedBox(height: 10),
                    Row(children: [
                      const _Pill(label: 'اجتاز', green: true),
                      const SizedBox(width: 10),
                      Expanded(child: Text('الزمن ٧٩٠ مل ث لكل جلسة', style: _muted(11))),
                    ]),
                  ]),
                ),
                const SizedBox(height: 16),
                _section(
                  title: 'نظرة سريعة',
                  subtitle: 'تبنّي الإصدار آخر ٧ أيام',
                  icon: Icons.insights_outlined,
                  child: Column(children: [
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text('المستخدمون على ٣٫٢', style: _muted(11)),
                      Text('+١٢٫٤٪', style: _text(11, color: const Color(0xFF1E6B3A), weight: FontWeight.w800)),
                    ]),
                    const SizedBox(height: 12),
                    const _MiniChart(),
                    const SizedBox(height: 12),
                    Row(children: const [
                      Expanded(child: _SmallMetric(value: '٧٨٪', label: 'إكمال الجلسات')),
                      SizedBox(width: 8),
                      Expanded(child: _SmallMetric(value: '١٤ د', label: 'متوسط الجلسة')),
                    ]),
                    const SizedBox(height: 8),
                    Row(children: const [
                      Expanded(child: _SmallMetric(value: '١٢٬٤٣٠', label: 'نشطون أسبوعيًا')),
                      SizedBox(width: 8),
                      Expanded(child: _SmallMetric(value: '٦٤٪', label: 'الاحتفاظ')),
                    ]),
                  ]),
                ),
                const SizedBox(height: 16),
                _section(
                  title: 'آخر النشاط',
                  subtitle: 'كل إجراء إداري مسجَّل',
                  icon: Icons.history,
                  trailing: TextButton(onPressed: () {}, child: const Text('الكل')),
                  child: Column(children: const [
                    _ActivityRow(title: 'نُشرت حزمة الحروف ٣٫١ للجميع', detail: 'يوسف عدنان · قبل ٣ أيام'),
                    _ActivityRow(title: 'اجتاز تقييم التعرّف على القراءة v2.5 معايير الجودة', detail: 'النظام · أمس'),
                    _ActivityRow(title: 'رُفعت نسبة طرح نموذج التعرّف v2.5 إلى ٢٥٪', detail: 'ريم الشريف · قبل ساعة'),
                    _ActivityRow(title: 'فُعّلت لعبة «صيد الحروف» للجميع', detail: 'ريم الشريف · أمس'),
                    _ActivityRow(title: 'عُلّق حساب ولي أمر #١٩٣٠', detail: 'يوسف عدنان · أمس'),
                  ]),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _navigationBar(),
      ),
    );
  }

  Widget _header(BuildContext context) => DashboardHeader(
        title: 'مدير الإصدارات',
        subtitle: 'الثلاثاء · لوحة المدير',
        initials: 'ن ا',
        titleSize: 14,
        onBack: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (_) => false,
        ),
      );

  Widget _releaseHero() => Container(
        height: 244,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: AppColors.primaryButtonGradient,
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [BoxShadow(color: AppColors.shadowNavy, blurRadius: 36, offset: Offset(0, 18))],
        ),
        child: Stack(children: [
          Positioned(left: -40, top: -40, child: _Circle(size: 160, color: AppColors.heroGlowBlue)),
          Positioned(right: 40, bottom: -64, child: _Circle(size: 128, color: AppColors.heroGlowGold)),
          Positioned(left: 20, right: 20, top: 20, child: Text('الإصدار الفعّال', style: _text(12, color: AppColors.borderLightBlue))),
          Positioned(left: 20, right: 20, top: 36, child: Text('٣٫٢٫٠', style: _text(40, color: AppColors.textWhite, weight: FontWeight.w800))),
          Positioned(
            left: 20,
            right: 20,
            top: 96,
            child: Row(children: const [
              Expanded(child: _HeroMetric(value: '٢ من ٣', label: 'الميزات المفعّلة')),
              SizedBox(width: 8),
              Expanded(child: _HeroMetric(value: '٢٥٪', label: 'نموذج قيد الطرح')),
              SizedBox(width: 8),
              Expanded(child: _HeroMetric(value: '١', label: 'تقرير قيد الإنشاء')),
            ]),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: SizedBox(
              height: 48,
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.assessment_outlined, size: 20),
                label: Text('افتح تقارير التقييم', style: _text(14, color: AppColors.primaryNavy, weight: FontWeight.w800)),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.accentGold,
                  foregroundColor: AppColors.primaryNavy,
                  shape: const StadiumBorder(),
                ),
              ),
            ),
          ),
        ]),
      );

  Widget _section({required String title, required String subtitle, required IconData icon, required Widget child, Widget trailing = const SizedBox.shrink()}) =>
      DashboardSurfaceCard(
        child: Column(children: [
          Row(children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(gradient: AppColors.goldBadgeGradient, borderRadius: BorderRadius.circular(14)),
              child: Icon(icon, color: AppColors.primaryNavy, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: _text(17, weight: FontWeight.w800)),
              Text(subtitle, style: _muted(11)),
            ])),
            trailing,
          ]),
          const SizedBox(height: 12),
          child,
        ]),
      );

  Widget _navigationBar() => DashboardBottomNavigation(
        items: const [
          DashboardNavigationItem(label: 'الرئيسية', icon: Icons.home_outlined),
          DashboardNavigationItem(label: 'الميزات', icon: Icons.sports_esports_outlined),
          DashboardNavigationItem(label: 'النماذج', icon: Icons.auto_awesome_outlined),
          DashboardNavigationItem(label: 'التقييم', icon: Icons.assessment_outlined),
          DashboardNavigationItem(label: 'التحليلات', icon: Icons.analytics_outlined),
        ],
        selectedIndex: _selectedTab,
        onSelected: (index) => setState(() => _selectedTab = index),
      );
}

class _Circle extends StatelessWidget {
  final double size;
  final Color color;
  const _Circle({required this.size, required this.color});
  @override
  Widget build(BuildContext context) => Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}

class _HeroMetric extends StatelessWidget {
  final String value;
  final String label;
  const _HeroMetric({required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Container(
        height: 64,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(color: const Color(0x19FFFEFE), borderRadius: BorderRadius.circular(15)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(value, style: _text(17, color: Colors.white, weight: FontWeight.w800)),
          Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: _text(9, color: const Color(0xFFB8DDF5))),
        ]),
      );
}

class _RolloutRow extends StatelessWidget {
  final String title;
  final String detail;
  final double progress;
  final String percent;
  const _RolloutRow({required this.title, required this.detail, required this.progress, required this.percent});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(child: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: _text(12, color: const Color(0xFF131D36), weight: FontWeight.w700))),
            Text(percent, style: _text(11, weight: FontWeight.w800)),
          ]),
          const SizedBox(height: 4),
          Text(detail, style: _muted(10)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(value: progress, minHeight: 7, backgroundColor: AppColors.containerLightBg, valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primaryBlue)),
          ),
        ]),
      );
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;
  final String? count;
  const _ActionTile({required this.icon, required this.title, required this.detail, this.count});
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.containerLightBg, borderRadius: BorderRadius.circular(17)),
        child: Row(children: [
          Icon(icon, color: AppColors.primaryBlue, size: 22),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: _text(13, weight: FontWeight.w800)),
            Text(detail, maxLines: 2, overflow: TextOverflow.ellipsis, style: _muted(10)),
          ])),
          if (count != null) ...[
            const SizedBox(width: 8),
            CircleAvatar(radius: 13, backgroundColor: AppColors.accentGold, child: Text(count!, style: _text(11, weight: FontWeight.w800))),
          ],
        ]),
      );
}

class _SmallMetric extends StatelessWidget {
  final String value;
  final String label;
  const _SmallMetric({required this.value, required this.label});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(color: AppColors.containerLightBg, borderRadius: BorderRadius.circular(15)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: _text(17, weight: FontWeight.w800)),
          Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: _muted(9)),
        ]),
      );
}

class _Pill extends StatelessWidget {
  final String label;
  final bool gold;
  final bool green;
  const _Pill({required this.label, this.gold = false, this.green = false});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: green ? const Color(0xFFCDEBD0) : (gold ? AppColors.accentGoldLight : AppColors.containerLightBg),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(label, style: _text(11, color: green ? const Color(0xFF1E6B3A) : (gold ? const Color(0xFF5C4300) : AppColors.primaryNavy), weight: FontWeight.w700)),
      );
}

class _MiniChart extends StatelessWidget {
  const _MiniChart();
  @override
  Widget build(BuildContext context) => SizedBox(
        height: 88,
        child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: const [
          _ChartBar(height: 88, gold: true),
          _ChartBar(height: 79),
          _ChartBar(height: 69),
          _ChartBar(height: 62),
          _ChartBar(height: 48),
          _ChartBar(height: 50),
        ]),
      );
}

class _ChartBar extends StatelessWidget {
  final double height;
  final bool gold;
  const _ChartBar({required this.height, this.gold = false});
  @override
  Widget build(BuildContext context) => Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Container(
            height: height,
            decoration: BoxDecoration(
              gradient: gold ? null : const LinearGradient(colors: [Color(0xFF348ED5), Color(0xFF8CC3EC)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
              color: gold ? AppColors.accentGold : null,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
            ),
          ),
        ),
      );
}

class _ActivityRow extends StatelessWidget {
  final String title;
  final String detail;
  const _ActivityRow({required this.title, required this.detail});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 9),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Padding(padding: EdgeInsets.only(top: 4), child: Icon(Icons.circle, size: 9, color: AppColors.primaryNavy)),
          const SizedBox(width: 10),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: _text(12, color: const Color(0xFF131D36), weight: FontWeight.w700)),
            Text(detail, style: _muted(10)),
          ])),
        ]),
      );
}

TextStyle _text(double size, {Color color = AppColors.primaryNavy, FontWeight weight = FontWeight.w400}) => TextStyle(
      color: color,
      fontSize: size,
      fontFamily: AppTextStyles.fontFamily,
      fontWeight: weight,
      height: 1.4,
    );

TextStyle _muted(double size) => _text(size, color: AppColors.textMuted);
