import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import '../common/icons/app_icons.dart';
import '../common/common_components.dart';
import 'qr_scan_screen.dart';
import 'blank_dashboard_screen.dart';

/// [ParentPinScreen] allows users to enter a PIN code (Child: 222222, Parent: 2222, Specialist: 1111)
/// to authenticate and navigate to the blank dashboard window.
class ParentPinScreen extends StatefulWidget {
  const ParentPinScreen({super.key});

  @override
  State<ParentPinScreen> createState() => _ParentPinScreenState();
}

class _ParentPinScreenState extends State<ParentPinScreen> {
  final TextEditingController _pinController = TextEditingController();

  void _handlePinSubmit() {
    final pin = _pinController.text.trim();
    if (pin == '222222') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const BlankDashboardScreen(userRole: 'child'),
        ),
      );
    } else if (pin == '2222') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const BlankDashboardScreen(userRole: 'parent'),
        ),
      );
    } else if (pin == '1111') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const BlankDashboardScreen(userRole: 'specialist'),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرمز غير صحيح. استخدم 222222 للطفل، 2222 لولي الأمر، أو 1111 للأخصائي'),
          backgroundColor: AppColors.primaryNavy,
        ),
      );
    }
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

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
                // Top Navigation Header (Back Button & Keyhole Badge)
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: BackButtonSquare(
                        onTap: () => Navigator.pop(context),
                      ),
                    ),
                    Container(
                      width: 62,
                      height: 62,
                      alignment: Alignment.center,
                      decoration: ShapeDecoration(
                        color: AppColors.containerLightBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(21),
                        ),
                      ),
                      child: const Icon(
                        Icons.key_rounded,
                        color: AppColors.primaryBlue,
                        size: 30,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // Header Text Section
                const Text('رمز الدخول', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
                const SizedBox(height: 5),
                const Text('أدخل رمز الدخول', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
                const SizedBox(height: 6),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'أدخل رمز الطفل (222222) أو رمز ولي الأمر (2222).',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.description,
                  ),
                ),
                const SizedBox(height: 25),

                // PIN Code Input Box
                SizedBox(
                  width: 350.88,
                  child: Column(
                    children: [
                      const Text(
                        'أدخل الرمز (طفل: 222222 | ولي أمر: 2222)',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.primaryNavy,
                          fontSize: 11,
                          fontFamily: AppTextStyles.fontFamily,
                          fontWeight: FontWeight.w400,
                          height: 1.50,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Code Input Container
                      Container(
                        width: 350.88,
                        height: 72,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        decoration: ShapeDecoration(
                          color: AppColors.background,
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(
                              width: 1.28,
                              color: Color(0xFFB8DDF5),
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: TextField(
                          controller: _pinController,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.primaryNavy,
                            fontSize: 25,
                            fontFamily: 'Noto Sans',
                            fontWeight: FontWeight.w700,
                            letterSpacing: 10,
                          ),
                          decoration: const InputDecoration(
                            hintText: '••••••',
                            hintStyle: TextStyle(
                              color: Color(0x7F123564),
                              fontSize: 25,
                              fontFamily: 'Noto Sans',
                              fontWeight: FontWeight.w700,
                              letterSpacing: 10,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Timer & Info Line
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.timer_outlined,
                            size: 15,
                            color: AppColors.primaryBlue,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'الرمز صالح لمدة 5 دقائق ويُستخدم مرة واحدة فقط.',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 9,
                              fontFamily: AppTextStyles.fontFamily,
                              fontWeight: FontWeight.w400,
                              height: 1.50,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Submit Button
                      PrimaryActionButton(
                        text: 'الدخول إلى مساحتي',
                        iconPainter: IconArrowWhitePainter(),
                        width: 350.88,
                        onTap: _handlePinSubmit,
                      ),
                      const SizedBox(height: 14),

                      // Switch to QR Option Link
                      GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const QrScanScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'المسح باستخدام رمز QR بدلًا من ذلك',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.linkText,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),

          // Terms Text & Footer
          const TermsFooterText(),
          const SizedBox(height: 15),
          const YusrLogoFooter(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
