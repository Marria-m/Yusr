import 'package:flutter/material.dart';

import '../common/common_components.dart';
import '../styles/app_theme.dart';
import '../log_sign_in/login_screen.dart';

/// Specialist home for reading plans and parent requests.
class SpecialistDashboardScreen extends StatefulWidget {
  const SpecialistDashboardScreen({super.key});

  @override
  State<SpecialistDashboardScreen> createState() => _SpecialistDashboardScreenState();
}

class _SpecialistDashboardScreenState extends State<SpecialistDashboardScreen> {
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
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 104),
              children: [
                DashboardHeader(
                  title: 'الرئيسية',
                  subtitle: 'منطقة الأخصائي',
                  titleSize: 30,
                  subtitleAbove: true,
                  notificationLabel: '١',
                  onBack: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                    (_) => false,
                  ),
                ),
                const SizedBox(height: 20),
                DashboardSurfaceCard(
                  padding: const EdgeInsets.all(20),
                  radius: 28,
                  color: const Color(0xFFFFFBE9),
                  borderColor: const Color(0x3F7DABC8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('متابعة القراءة', style: _text(20, color: const Color(0xFF0B2F5E), weight: FontWeight.w800)),
                      const SizedBox(height: 8),
                      Text(
                        'اختاري طفلًا من ملفاته لفتح خطة القراءة أو مراجعة الملاحظات الخاصة.',
                        style: _text(14, color: const Color(0xFF41546D), height: 2),
                      ),
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: FilledButton(
                          onPressed: () => setState(() => _selectedTab = 1),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.accentGold,
                            foregroundColor: const Color(0xFF0B2F5E),
                            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: Text('ملفات الأطفال', style: _text(14, weight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                DashboardSurfaceCard(
                  padding: const EdgeInsets.all(20),
                  radius: 28,
                  borderColor: const Color(0x3F7DABC8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('طلبات أولياء الأمور', style: _text(18, weight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text('بانتظار الرد: ٢', style: _text(14, color: const Color(0xFF41546D))),
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: OutlinedButton(
                          onPressed: () => setState(() => _selectedTab = 2),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primaryNavy,
                            side: const BorderSide(color: Color(0xFFA8C9DF)),
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: Text('عرض الطلبات', style: _text(14, weight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: DashboardBottomNavigation(
          items: const [
            DashboardNavigationItem(label: 'الرئيسية', icon: Icons.home_outlined),
            DashboardNavigationItem(label: 'الأطفال', icon: Icons.child_care_outlined),
            DashboardNavigationItem(label: 'الطلبات', icon: Icons.inbox_outlined),
            DashboardNavigationItem(label: 'حسابي', icon: Icons.person_outline_rounded),
          ],
          selectedIndex: _selectedTab,
          onSelected: (index) => setState(() => _selectedTab = index),
          backgroundColor: AppColors.parentNavBg,
          borderColor: AppColors.borderBlue,
          topRadius: 26,
          padding: const EdgeInsets.fromLTRB(6, 8, 6, 5),
          indicatorWidth: 60,
          indicatorHeight: 34,
          iconSize: 22,
          labelSize: 10,
        ),
      ),
    );
  }
}

TextStyle _text(double size, {Color color = AppColors.primaryNavy, FontWeight weight = FontWeight.w400, double height = 1.5}) => TextStyle(
      color: color,
      fontSize: size,
      fontFamily: AppTextStyles.fontFamily,
      fontWeight: weight,
      height: height,
    );
