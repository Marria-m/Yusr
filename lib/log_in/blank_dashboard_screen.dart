import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import '../common/common_components.dart';
import 'login_screen.dart';

/// [BlankDashboardScreen] is the blank target window displayed upon successful
/// authentication (Specialist, Parent, or Child), showing role status and a logout button.
class BlankDashboardScreen extends StatelessWidget {
  final String userRole;

  const BlankDashboardScreen({super.key, required this.userRole});

  @override
  Widget build(BuildContext context) {
    return AppScreenLayout(
      width: 402,
      child: MainCardContainer(
        width: 388.16,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              alignment: Alignment.center,
              decoration: ShapeDecoration(
                gradient: AppColors.goldBadgeGradient,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Icon(
                Icons.check_circle_rounded,
                color: AppColors.primaryNavy,
                size: 36,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'مرحبًا بك في مساحتك',
              textAlign: TextAlign.center,
              style: AppTextStyles.mainTitle,
            ),
            const SizedBox(height: 8),
            Text(
              userRole == 'parent'
                  ? 'تم تسجيل الدخول بنجاح (حساب ولي أمر)'
                  : userRole == 'specialist'
                      ? 'تم تسجيل الدخول بنجاح (حساب أخصائي)'
                      : userRole == 'admin_a'
                          ? 'تم تسجيل الدخول بنجاح (حساب مسؤول أ)'
                          : userRole == 'admin_b'
                              ? 'تم تسجيل الدخول بنجاح (حساب مسؤول ب)'
                              : 'تم تسجيل الدخول بنجاح (حساب طفل)',
              textAlign: TextAlign.center,
              style: AppTextStyles.description,
            ),
            const SizedBox(height: 32),
            PrimaryActionButton(
              text: 'تسجيل الخروج',
              iconData: Icons.logout_rounded,
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
