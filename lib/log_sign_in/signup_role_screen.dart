import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import '../common/icons/app_icons.dart';
import '../common/common_components.dart';
import 'login_screen.dart';
import 'parent_signup_screen.dart';
import 'specialist_signup_screen.dart';

/// [SignupRoleScreen] allows users to choose their account type (Parent or Specialist)
/// when creating a new account.
class SignupRoleScreen extends StatelessWidget {
  const SignupRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScreenLayout(
      width: 412,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Main Card Container
          MainCardContainer(
            width: 388.16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Top Navigation Back Button row
                Align(
                  alignment: Alignment.centerRight,
                  child: BackButtonSquare(
                    onTap: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(height: 10),

                // Header Text Section
                const Text('إنشاء حساب جديد', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
                const SizedBox(height: 5),
                const Text('كيف تريد استخدام يُسر؟', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
                const SizedBox(height: 6),
                const Text('اختر نوع الحساب أولًا لنجهز لك التجربة المناسبة', textAlign: TextAlign.center, style: AppTextStyles.description),
                const SizedBox(height: 27),

                // Role Selection Cards
                SizedBox(
                  width: 350.88,
                  child: Column(
                    children: [
                      // Option 1: Parent (ولي أمر)
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const ParentSignupScreen()),
                          );
                        },
                        child: Container(
                          width: 350.88,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                          decoration: ShapeDecoration(
                            color: AppColors.background,
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(width: 0.64, color: AppColors.borderBlue),
                              borderRadius: BorderRadius.circular(22),
                            ),
                            shadows: const [
                              BoxShadow(
                                color: Color(0x0C123665),
                                blurRadius: 22,
                                offset: Offset(0, 8),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              CustomPaint(size: const Size(19, 19), painter: IconArrowNavyPainter()),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: const [
                                    Text('ولي أمر', textAlign: TextAlign.right, style: AppTextStyles.cardTitle),
                                    SizedBox(height: 4),
                                    Text('تابع رحلة طفلك التعليمية بأمان', textAlign: TextAlign.right, style: AppTextStyles.cardSubtitle),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                width: 50,
                                height: 50,
                                alignment: Alignment.center,
                                decoration: ShapeDecoration(
                                  color: AppColors.containerSoftBg,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
                                ),
                                child: const Icon(Icons.family_restroom_rounded, color: AppColors.primaryBlue, size: 26),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Option 2: Specialist (اختصاصي)
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const SpecialistSignupScreen()),
                          );
                        },
                        child: Container(
                          width: 350.88,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                          decoration: ShapeDecoration(
                            color: AppColors.background,
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(width: 0.64, color: AppColors.borderBlue),
                              borderRadius: BorderRadius.circular(22),
                            ),
                            shadows: const [
                              BoxShadow(
                                color: Color(0x0C123665),
                                blurRadius: 22,
                                offset: Offset(0, 8),
                                spreadRadius: 0,
                              )
                            ],
                          ),
                          child: Row(
                            children: [
                              CustomPaint(size: const Size(19, 19), painter: IconArrowNavyPainter()),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: const [
                                    Text('اختصاصي', textAlign: TextAlign.right, style: AppTextStyles.cardTitle),
                                    SizedBox(height: 4),
                                    Text('قدّم دعمًا مهنيًا بعد التحقق', textAlign: TextAlign.right, style: AppTextStyles.cardSubtitle),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                width: 50,
                                height: 50,
                                alignment: Alignment.center,
                                decoration: ShapeDecoration(
                                  color: AppColors.containerSoftBg,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
                                ),
                                child: const Icon(Icons.medical_services_rounded, color: AppColors.primaryBlue, size: 26),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),

                // Already have an account link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                        );
                      },
                      child: const Text('سجّل الدخول', style: AppTextStyles.linkText),
                    ),
                    const Text('لديك حساب بالفعل؟ ', style: AppTextStyles.description),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // Terms text & Unified Footer
          const TermsFooterText(),
          const SizedBox(height: 15),
          const YusrLogoFooter(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
