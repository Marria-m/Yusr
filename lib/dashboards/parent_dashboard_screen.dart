import 'package:flutter/material.dart';

import '../common/common_components.dart';
import '../styles/app_theme.dart';
import '../log_sign_in/login_screen.dart';

/// Parent home with a weekly learning summary and family shortcuts.
class ParentDashboardScreen extends StatefulWidget {
  const ParentDashboardScreen({super.key});

  @override
  State<ParentDashboardScreen> createState() => _ParentDashboardScreenState();
}

class _ParentDashboardScreenState extends State<ParentDashboardScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFE7EEF3),
        body: SafeArea(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFE3EFFA), Color(0xFFFCFEFF)],
              ),
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(14, 18, 14, 24),
              children: [
                _header(),
                const SizedBox(height: 15),
                _weeklyHighlight(),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: _SectionHeading(
                        title: 'نظرة سريعة',
                        subtitle: 'كل ما يهمك في مكان واحد',
                      ),
                    ),
                    TextButton(onPressed: () {}, child: const Text('عرض الكل')),
                  ],
                ),
                const SizedBox(height: 11),
                Row(
                  children: const [
                    Expanded(child: DashboardMetricCard(value: '8', label: 'قصص مكتملة', icon: Icons.flag_outlined, dark: true)),
                    SizedBox(width: 8),
                    Expanded(child: DashboardMetricCard(value: '2س 15د', label: 'وقت التعلّم', icon: Icons.schedule_rounded)),
                    SizedBox(width: 8),
                    Expanded(child: DashboardMetricCard(value: 'طفلان', label: 'ملفات نشطة', icon: Icons.people_outline_rounded)),
                  ],
                ),
                const SizedBox(height: 22),
                _SectionHeading(title: 'إدارة العائلة', subtitle: 'إعدادات وحسابات الوالدين'),
                const SizedBox(height: 11),
                DashboardSurfaceCard(
                  padding: EdgeInsets.zero,
                  radius: 22,
                  color: AppColors.background.withValues(alpha: .92),
                  borderColor: const Color(0x99B8DDF5),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: const [
                      _FamilyAction(
                        icon: Icons.child_care_outlined,
                        title: 'ملفات أطفالي',
                        detail: 'إدارة الملفات والتفضيلات',
                        iconBackground: Color(0xFFD8EBF9),
                      ),
                      _FamilyAction(
                        icon: Icons.chat_bubble_outline_rounded,
                        title: 'الملاحظات والإبلاغ عن مشكلة',
                        detail: 'أخبرنا كيف يمكننا المساعدة',
                        iconBackground: AppColors.accentGold,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.info_outline_rounded, size: 16, color: AppColors.textMuted),
                    const SizedBox(width: 6),
                    Text('هذه الأدوات متاحة في منطقة الوالدين فقط', style: _muted(10)),
                  ],
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _bottomBar(),
      ),
    );
  }

  Widget _header() => DashboardHeader(
        title: 'مرحباً، سارة',
        titleSize: 25,
        showNotificationIndicator: true,
        onNotifications: () {},
        onBack: () => Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginScreen()),
          (_) => false,
        ),
      );

  Widget _weeklyHighlight() => Container(
        height: 168,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: AppColors.primaryButtonGradient,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: const Color(0x7FB8DDF5)),
          boxShadow: const [BoxShadow(color: Color(0x2D123665), blurRadius: 32, offset: Offset(0, 16))],
        ),
        child: Stack(
          children: [
            Positioned(
              left: -64,
              top: -104,
              child: Container(
                width: 180,
                height: 180,
                decoration: const BoxDecoration(color: Color(0x59348ED5), shape: BoxShape.circle),
              ),
            ),
            Positioned(
              right: 24,
              top: 24,
              bottom: 24,
              child: Row(
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      color: AppColors.accentGold,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: const [BoxShadow(color: Color(0x23000000), blurRadius: 24, offset: Offset(0, 12))],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('8', style: _text(29, color: AppColors.primaryNavy, weight: FontWeight.w700, height: 1)),
                        Text('قصص', style: _text(10, color: AppColors.primaryNavy)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  SizedBox(
                    width: 180,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ملخص هذا الأسبوع', style: _text(12, color: AppColors.borderLightBlue)),
                        const SizedBox(height: 7),
                        Text('لحظات جميلة من التعلّم', style: _text(21, color: AppColors.textWhite, weight: FontWeight.w700)),
                        const SizedBox(height: 3),
                        Text(
                          'أكمل طفلاك 8 قصص و3 أنشطة جديدة.',
                          style: _text(12, color: AppColors.textWhite.withValues(alpha: .76)),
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

  Widget _bottomBar() => DashboardBottomNavigation(
        items: const [
          DashboardNavigationItem(label: 'الرئيسية', icon: Icons.home_outlined),
          DashboardNavigationItem(label: 'المكتبة', icon: Icons.menu_book_outlined),
          DashboardNavigationItem(label: 'أطفالي', icon: Icons.child_care_outlined),
          DashboardNavigationItem(label: 'الدعم', icon: Icons.support_agent_outlined),
        ],
        selectedIndex: _selectedTab,
        onSelected: (index) => setState(() => _selectedTab = index),
        backgroundColor: const Color(0xEFEDF5FC),
        borderColor: const Color(0xA5B8DDF5),
        topRadius: 26,
        padding: const EdgeInsets.fromLTRB(6, 8, 6, 5),
        indicatorWidth: 60,
        indicatorHeight: 34,
        iconSize: 22,
        labelSize: 10,
      );
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;
  const _SectionHeading({required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: _text(18, weight: FontWeight.w700)),
          Text(subtitle, style: _muted(11)),
        ],
      );
}

class _FamilyAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;
  final Color iconBackground;
  const _FamilyAction({required this.icon, required this.title, required this.detail, required this.iconBackground});
  @override
  Widget build(BuildContext context) => InkWell(
        onTap: () {},
        child: Container(
          height: 74,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: title.startsWith('الملاحظات') ? const Color(0xFFF5FAFF) : Colors.transparent,
            border: const Border(bottom: BorderSide(color: Color(0x6BB8DDF5), width: .64)),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(color: iconBackground, borderRadius: BorderRadius.circular(14)),
                child: Icon(icon, color: AppColors.primaryNavy, size: 21),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: _text(13, weight: FontWeight.w700)),
                    Text(detail, style: _muted(10)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_left_rounded, color: AppColors.textMuted),
            ],
          ),
        ),
      );
}

TextStyle _text(double size, {Color color = AppColors.primaryNavy, FontWeight weight = FontWeight.w400, double? height}) => TextStyle(
      color: color,
      fontSize: size,
      fontFamily: AppTextStyles.fontFamily,
      fontWeight: weight,
      height: height ?? 1.5,
    );

TextStyle _muted(double size) => _text(size, color: const Color(0x93123665));
