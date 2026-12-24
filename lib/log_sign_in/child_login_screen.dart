import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import '../common/icons/app_icons.dart';
import '../common/child_setup_components.dart';
import '../common/common_components.dart';
import 'parent_pin_screen.dart';
import 'qr_scan_screen.dart';

/// [ChildLoginScreen] provides child login options, allowing children to sign in
/// securely via QR code scanning or entering parent/child PIN codes.
class ChildLoginScreen extends StatelessWidget {
  const ChildLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChildFontScope(
      child: AppScreenLayout(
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
                // Top Navigation / Back button row + Header Icon
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: BackButtonSquare(
                        onTap: () => Navigator.pop(context),
                      ),
                    ),
                    Center(
                      child: Container(
                        width: 62,
                        height: 62,
                        alignment: Alignment.center,
                        decoration: ShapeDecoration(
                          gradient: AppColors.goldBadgeGradient,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(21),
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
                          size: const Size(40, 40),
                          painter: IconChildPainter(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Header Text Section
                Text('دخول الطفل', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                const SizedBox(height: 5),
                Text('أهلًا يا بطل!', textAlign: TextAlign.center, style: AppTextStyles.mainTitle.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                const SizedBox(height: 6),
                Text('اختر الطريقة التي أعدّها لك وليّ أمرك للدخول إلى مساحتك.', textAlign: TextAlign.center, style: AppTextStyles.description.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                const SizedBox(height: 27),

                // Login Options
                SizedBox(
                  width: 350.88,
                  child: Column(
                    children: [
                      // Option 1: Scan QR Code Card
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const QrScanScreen(),
                            ),
                          );
                        },
                        child: Container(
                          width: 350.88,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                          decoration: ShapeDecoration(
                            gradient: AppColors.goldCardGradient,
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(width: 0.64, color: AppColors.borderYellow),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Row(
                            children: [
                              CustomPaint(size: const Size(19, 19), painter: IconArrowNavyPainter()),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text('مسح رمز QR', textAlign: TextAlign.right, style: AppTextStyles.cardTitle.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                                    const SizedBox(height: 3),
                                    Text('افتح الرمز من تطبيق وليّ الأمر ووجّه الكاميرا إليه', textAlign: TextAlign.right, style: AppTextStyles.cardSubtitle.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                width: 50,
                                height: 50,
                                alignment: Alignment.center,
                                decoration: ShapeDecoration(
                                  color: AppColors.accentGold,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  shadows: const [
                                    BoxShadow(color: Color(0x11123665), blurRadius: 15, offset: Offset(0, 5)),
                                  ],
                                ),
                                child: CustomPaint(size: const Size(29, 29), painter: IconQrCodePainter()),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 11),

                      // Option 2: Enter Parent PIN Code Card
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ParentPinScreen(),
                            ),
                          );
                        },
                        child: Container(
                          width: 350.88,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                          decoration: ShapeDecoration(
                            color: AppColors.background,
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(width: 0.64, color: AppColors.borderBlue),
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: Row(
                            children: [
                              CustomPaint(size: const Size(19, 19), painter: IconArrowNavyPainter()),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text('إدخال رمز وليّ الأمر', textAlign: TextAlign.right, style: AppTextStyles.cardTitle.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                                    const SizedBox(height: 3),
                                    Text('اكتب الرمز المكوّن من 6 أرقام', textAlign: TextAlign.right, style: AppTextStyles.cardSubtitle.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                width: 50,
                                height: 50,
                                alignment: Alignment.center,
                                decoration: ShapeDecoration(
                                  color: AppColors.background,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                  shadows: const [
                                    BoxShadow(color: Color(0x11123665), blurRadius: 15, offset: Offset(0, 5)),
                                  ],
                                ),
                                child: CustomPaint(size: const Size(27, 27), painter: IconPinCodePainter()),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),

                // Info Banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: ShapeDecoration(
                    color: AppColors.containerLightBg,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'لا تحتاج إلى بريد إلكتروني أو كلمة مرور. دخولك مرتبط بوليّ أمرك دائمًا.',
                          textAlign: TextAlign.right,
                          style: AppTextStyles.cardSubtitle.copyWith(fontFamily: AppTextStyles.childFontFamily),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Icon(Icons.info_outline_rounded, size: 18, color: AppColors.primaryBlue),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // Terms text & Footer
          const TermsFooterText(),
          const SizedBox(height: 15),
          const SizedBox(height: 20),
        ],
      ),
    ),
    );
  }
}
