import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import '../common/icons/app_icons.dart';
import '../common/common_components.dart';
import 'child_login_screen.dart';
import 'signup_role_screen.dart';
import '../dashboards/parent_dashboard_screen.dart';
import '../dashboards/specialist_dashboard_screen.dart';
import '../dashboards/admin_a_dashboard_screen.dart';
import '../dashboards/admin_b_dashboard_screen.dart';

/// [LoginScreen] accepts role-specific login codes: Parent (1111), Specialist (2222),
/// Admin A (3333), and Admin B (4444), or can navigate to child login.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(email);
  }

  void _handleLogin() {
    final email = _emailController.text.trim().toLowerCase();
    final password = _passwordController.text.trim();

    if (email.isEmpty || !_isValidEmail(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرجاء إدخال بريد إلكتروني صحيح (مثال: adminA@example.com)'),
          backgroundColor: AppColors.primaryNavy,
        ),
      );
      return;
    }

    if (password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرجاء إدخال كلمة المرور'),
          backgroundColor: AppColors.primaryNavy,
        ),
      );
      return;
    }

    // Role mapping by dummy email & password code
    final credentials = <String, Map<String, String>>{
      'parent@example.com': {'code': '1111', 'role': 'parent'},
      'specialist@example.com': {'code': '2222', 'role': 'specialist'},
      'admina@example.com': {'code': '3333', 'role': 'admin_a'},
      'adminb@example.com': {'code': '4444', 'role': 'admin_b'},
    };

    final rolesByCode = <String, String>{
      '1111': 'parent',
      '2222': 'specialist',
      '3333': 'admin_a',
      '4444': 'admin_b',
    };

    String? userRole;
    if (credentials.containsKey(email) && credentials[email]!['code'] == password) {
      userRole = credentials[email]!['role'];
    } else if (rolesByCode.containsKey(password)) {
      userRole = rolesByCode[password];
    }

    if (userRole != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => switch (userRole) {
            'parent' => const ParentDashboardScreen(),
            'specialist' => const SpecialistDashboardScreen(),
            'admin_a' => const AdminDashboardScreen(),
            'admin_b' => const AdminBDashboardScreen(),
            _ => const ParentDashboardScreen(),
          },
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'بيانات الدخول غير صحيحة. استخدم:\n- ولي الأمر: parent@example.com (1111)\n- الأخصائي: specialist@example.com (2222)\n- المسؤول أ: adminA@example.com (3333)\n- المسؤول ب: adminB@example.com (4444)\n\n(ملاحظة: الأطفال يدخلون عبر زر "هل أنت طفل؟" باستخدام رمز PIN 111111)',
          ),
          backgroundColor: AppColors.primaryNavy,
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenLayout(
      width: 402,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Main Card Container
          MainCardContainer(
            width: 378.56,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Top Icon Container (Icon-6.svg)
                Container(
                  width: 54,
                  height: 54,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    gradient: AppColors.goldBadgeGradient,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x23C58F00),
                        blurRadius: 24,
                        offset: Offset(0, 10),
                        spreadRadius: 0,
                      )
                    ],
                  ),
                  child: CustomPaint(
                    size: const Size(28, 28),
                    painter: IconTopLockPainter(),
                  ),
                ),
                const SizedBox(height: 14),

                // Header Text Section
                const Text('أهلًا بعودتك', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
                const SizedBox(height: 5),
                const Text('تسجيل الدخول', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
                const SizedBox(height: 6),
                const Text('أدخل بياناتك للوصول إلى حسابك بأمان', textAlign: TextAlign.center, style: AppTextStyles.description),
                const SizedBox(height: 27),

                // Email & Password Fields Form
                SizedBox(
                  width: 341.28,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Email Label
                      const Text('البريد الإلكتروني', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
                      const SizedBox(height: 8),

                      // Email Input Box
                      Container(
                        width: 341.28,
                        height: 54,
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: ShapeDecoration(
                          color: AppColors.background,
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(width: 1.28, color: AppColors.borderLightBlue),
                            borderRadius: BorderRadius.circular(17),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _emailController,
                                textAlign: TextAlign.left,
                                decoration: const InputDecoration(
                                  hintText: 'name@example.com',
                                  hintStyle: AppTextStyles.fieldPlaceholder,
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                                style: const TextStyle(fontSize: 13, fontFamily: AppTextStyles.fontFamily, color: AppColors.primaryNavy),
                              ),
                            ),
                            const SizedBox(width: 10),
                            CustomPaint(size: const Size(19, 19), painter: IconEmailPainter()),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Password Label
                      const Text('كلمة المرور', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
                      const SizedBox(height: 8),

                      // Password Input Box
                      Container(
                        width: 341.28,
                        height: 54,
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: ShapeDecoration(
                          color: AppColors.background,
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(width: 1.28, color: AppColors.borderLightBlue),
                            borderRadius: BorderRadius.circular(17),
                          ),
                        ),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                              child: CustomPaint(size: const Size(19, 19), painter: IconEyePainter()),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                controller: _passwordController,
                                obscureText: _obscurePassword,
                                textAlign: TextAlign.right,
                                decoration: const InputDecoration(
                                  hintText: 'أدخل كلمة المرور ',
                                  hintStyle: AppTextStyles.fieldPlaceholder,
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                                style: const TextStyle(fontSize: 13, fontFamily: AppTextStyles.fontFamily, color: AppColors.primaryNavy),
                              ),
                            ),
                            const SizedBox(width: 10),
                            CustomPaint(size: const Size(19, 19), painter: IconLockInputPainter()),
                          ],
                        ),
                      ),
                      const SizedBox(height: 9),

                      // Forgot password link
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text('نسيت كلمة المرور؟', style: AppTextStyles.linkText),
                      ),
                      const SizedBox(height: 16),

                      // Login Button
                      PrimaryActionButton(
                        text: 'تسجيل الدخول',
                        iconPainter: IconArrowWhitePainter(),
                        onTap: _handleLogin,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Divider "أو"
                SizedBox(
                  width: 341.28,
                  child: Row(
                    children: const [
                      Expanded(child: Divider(color: AppColors.borderBlue, thickness: 1)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text('أو', style: TextStyle(color: AppColors.textPlaceholder, fontSize: 10, fontFamily: 'Arimo')),
                      ),
                      Expanded(child: Divider(color: AppColors.borderBlue, thickness: 1)),
                    ],
                  ),
                ),
                const SizedBox(height: 14),

                // "هل أنت طفل؟" Card
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChildLoginScreen(),
                      ),
                    );
                  },
                  child: Container(
                    width: 341.28,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: ShapeDecoration(
                      gradient: AppColors.goldCardGradient,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(width: 1.28, color: AppColors.borderYellow),
                        borderRadius: BorderRadius.circular(17),
                      ),
                    ),
                    child: Row(
                      children: [
                        CustomPaint(size: const Size(19, 19), painter: IconArrowNavyPainter()),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: const [
                              Text('هل أنت طفل؟', textAlign: TextAlign.right, style: AppTextStyles.cardTitle),
                              SizedBox(height: 2),
                              Text('ادخل بأمان من خلال حساب وليّ أمرك', textAlign: TextAlign.right, style: AppTextStyles.cardSubtitle),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          decoration: ShapeDecoration(
                            color: AppColors.accentGold,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          child: CustomPaint(size: const Size(24, 24), painter: IconChildPainter()),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 23),

                // Register Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SignupRoleScreen()),
                        );
                      },
                      child: const Text('أنشئ حسابًا جديدًا', style: AppTextStyles.linkText),
                    ),
                    const Text('ليس لديك حساب؟ ', style: AppTextStyles.description),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // Terms text & Footer
          const TermsFooterText(),
          const SizedBox(height: 15),
          const YusrLogoFooter(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
