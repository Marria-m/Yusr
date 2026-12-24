import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import '../common/child_setup_components.dart';
import '../common/common_components.dart';
import 'parent_pin_screen.dart';
import '../dashboards/child_home_screen.dart';

/// [QrScanScreen] provides a camera viewfinder interface allowing users
/// to scan child QR codes for quick and secure login.
class QrScanScreen extends StatelessWidget {
  const QrScanScreen({super.key});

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
                // Back Button Header
                Align(
                  alignment: Alignment.centerRight,
                  child: BackButtonSquare(
                    onTap: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(height: 10),

                // Header Text Section
                Text('دخول سريع وآمن', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                const SizedBox(height: 5),
                Text('امسح رمز QR', textAlign: TextAlign.center, style: AppTextStyles.mainTitle.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                const SizedBox(height: 6),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'من تطبيق وليّ الأمر: افتح ملف طفلك، ثم اختر «رمز دخول الطفل».',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.description.copyWith(fontFamily: AppTextStyles.childFontFamily),
                  ),
                ),
                const SizedBox(height: 20),

                // Camera Viewfinder Box
                Container(
                  width: 350.88,
                  height: 224,
                  decoration: ShapeDecoration(
                    gradient: AppColors.viewfinderGradient,
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(width: 0.64, color: AppColors.borderBlue),
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Viewfinder Brackets
                      Positioned(top: 18.64, right: 18.64, child: _buildCornerBracket(top: true, right: true)),
                      Positioned(top: 18.64, left: 18.64, child: _buildCornerBracket(top: true, right: false)),
                      Positioned(bottom: 18.64, right: 18.64, child: _buildCornerBracket(top: false, right: true)),
                      Positioned(bottom: 18.64, left: 18.64, child: _buildCornerBracket(top: false, right: false)),

                      // Viewfinder Content
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 66,
                            height: 66,
                            alignment: Alignment.center,
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(21)),
                              shadows: const [
                                BoxShadow(color: Color(0x16123665), blurRadius: 25, offset: Offset(0, 10)),
                              ],
                            ),
                            child: const Icon(Icons.camera_alt_rounded, color: AppColors.primaryNavy, size: 32),
                          ),
                          const SizedBox(height: 12),
                          Text('الكاميرا جاهزة للمسح', textAlign: TextAlign.center, style: AppTextStyles.cardTitle.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                          const SizedBox(height: 2),
                          Text('لن نحفظ أي صورة على جهازك', textAlign: TextAlign.center, style: AppTextStyles.logoSubtitle.copyWith(fontFamily: AppTextStyles.childFontFamily)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Turn On Camera Button
                PrimaryActionButton(
                  text: 'تشغيل الكاميرا',
                  iconData: Icons.camera_alt_outlined,
                  width: 350.88,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChildHomeScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 14),

                // Help Link
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ParentPinScreen(),
                      ),
                    );
                  },
                  child: Text('لا تستطيع استخدام الكاميرا؟ أدخل رمز وليّ الأمر', textAlign: TextAlign.center, style: AppTextStyles.linkText.copyWith(fontFamily: AppTextStyles.childFontFamily)),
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

  Widget _buildCornerBracket({required bool top, required bool right}) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        border: Border(
          top: top ? const BorderSide(width: 2.56, color: AppColors.primaryNavy) : BorderSide.none,
          bottom: !top ? const BorderSide(width: 2.56, color: AppColors.primaryNavy) : BorderSide.none,
          right: right ? const BorderSide(width: 2.56, color: AppColors.primaryNavy) : BorderSide.none,
          left: !right ? const BorderSide(width: 2.56, color: AppColors.primaryNavy) : BorderSide.none,
        ),
        borderRadius: BorderRadius.only(
          topRight: (top && right) ? const Radius.circular(10) : Radius.zero,
          topLeft: (top && !right) ? const Radius.circular(10) : Radius.zero,
          bottomRight: (!top && right) ? const Radius.circular(10) : Radius.zero,
          bottomLeft: (!top && !right) ? const Radius.circular(10) : Radius.zero,
        ),
      ),
    );
  }
}
