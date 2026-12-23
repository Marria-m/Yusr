import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import '../common/icons/app_icons.dart';
import '../common/common_components.dart';
import '../dashboards/parent_dashboard_screen.dart';

/// [ParentSignupScreen] manages the 3 stages of Parent Sign Up dynamically in a single screen.
class ParentSignupScreen extends StatefulWidget {
  const ParentSignupScreen({super.key});

  @override
  State<ParentSignupScreen> createState() => _ParentSignupScreenState();
}

class _ParentSignupScreenState extends State<ParentSignupScreen> {
  int _currentStep = 1;

  // Stage 1 Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;

  // Stage 2 Controllers
  final TextEditingController _pinController = TextEditingController();

  // Stage 3 State
  bool _agreed = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _pinController.dispose();
    super.dispose();
  }

  void _handleBack() {
    if (_currentStep > 1) {
      setState(() {
        _currentStep--;
      });
    } else {
      Navigator.pop(context);
    }
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(email);
  }

  void _handleStage1Submit() {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال اسم ولي الأمر'), backgroundColor: AppColors.primaryNavy),
      );
      return;
    }
    if (phone.isEmpty || phone.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال رقم جوال صحيح'), backgroundColor: AppColors.primaryNavy),
      );
      return;
    }
    if (email.isEmpty || !_isValidEmail(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('الرجاء إدخال بريد إلكتروني صحيح (مثال: name@example.com)'), backgroundColor: AppColors.primaryNavy),
      );
      return;
    }
    if (password.isEmpty || password.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('كلمة المرور يجب أن تكون 4 خانات على الأقل'), backgroundColor: AppColors.primaryNavy),
      );
      return;
    }

    setState(() {
      _currentStep = 2;
    });
  }

  void _handleStage2Verify() {
    final pin = _pinController.text.trim();
    if (pin == '0000') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('رمز التحقق غير صحيح (حالة خطأ 0000)'),
          backgroundColor: AppColors.primaryNavy,
        ),
      );
    } else if (pin == '1111' || pin.length == 4) {
      setState(() {
        _currentStep = 3;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرجاء إدخال الرمز المكون من 4 أرقام (الرمز الصحيح: 1111)'),
          backgroundColor: AppColors.primaryNavy,
        ),
      );
    }
  }

  void _handleStage3Activate() {
    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرجاء الموافقة على الشروط للمتابعة وتفعيل الحساب'),
          backgroundColor: AppColors.primaryNavy,
        ),
      );
      return;
    }
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const ParentDashboardScreen(),
      ),
      (route) => false,
    );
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
                // Top Row: Back button & Progress Indicator
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: BackButtonSquare(
                        onTap: _handleBack,
                      ),
                    ),
                    Center(
                      child: FormStepProgressBar(
                        currentStep: _currentStep,
                        totalSteps: 3,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                // Dynamic Content based on _currentStep
                if (_currentStep == 1) _buildStage1Content(),
                if (_currentStep == 2) _buildStage2Content(),
                if (_currentStep == 3) _buildStage3Content(),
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

  /// Renders Stage 1: Personal Details & Registration
  Widget _buildStage1Content() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text('الخطوة 1 من 3', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
        const SizedBox(height: 5),
        const Text('إنشاء حساب ولي أمر', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
        const SizedBox(height: 6),
        const Text('أكمل البيانات التالية، ويمكنك تعديلها لاحقًا', textAlign: TextAlign.center, style: AppTextStyles.description),
        const SizedBox(height: 25),
        SizedBox(
          width: 350.88,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('الاسم الكامل', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
              const SizedBox(height: 8),
              Container(
                width: 350.88,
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
                        controller: _nameController,
                        textAlign: TextAlign.right,
                        decoration: const InputDecoration(
                          hintText: 'اكتب اسمك الكامل',
                          hintStyle: AppTextStyles.fieldPlaceholder,
                          border: InputBorder.none,
                          isDense: true,
                        ),
                        style: const TextStyle(fontSize: 13, fontFamily: AppTextStyles.fontFamily, color: AppColors.primaryNavy),
                      ),
                    ),
                    const SizedBox(width: 10),
                    CustomPaint(size: const Size(19, 19), painter: IconUserPainter()),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text('رقم الجوال', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
              const SizedBox(height: 8),
              Container(
                width: 350.88,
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
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        textAlign: TextAlign.right,
                        decoration: const InputDecoration(
                          hintText: '+20xxxxxxxxxx',
                          hintStyle: AppTextStyles.fieldPlaceholder,
                          border: InputBorder.none,
                          isDense: true,
                        ),
                        style: const TextStyle(fontSize: 13, fontFamily: AppTextStyles.fontFamily, color: AppColors.primaryNavy),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Icon(Icons.phone_outlined, size: 19, color: AppColors.primaryBlue),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text('البريد الإلكتروني', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
              const SizedBox(height: 8),
              Container(
                width: 350.88,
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
                        keyboardType: TextInputType.emailAddress,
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
              const Text('كلمة المرور', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
              const SizedBox(height: 8),
              Container(
                width: 350.88,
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
                          hintText: '8 أحرف على الأقل',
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
              const SizedBox(height: 24),
              PrimaryActionButton(
                text: 'إرسال رمز التحقق',
                iconPainter: IconArrowWhitePainter(),
                width: 350.88,
                onTap: _handleStage1Submit,
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'للتجربة: استخدم +201000000000 أو used@yusr.sa لمشاهدة خطأ الحساب المسجل.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0x70123665),
                    fontSize: 9,
                    fontFamily: AppTextStyles.fontFamily,
                    fontWeight: FontWeight.w400,
                    height: 1.50,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Renders Stage 2: OTP Verification
  Widget _buildStage2Content() {
    final phone = _phoneController.text.trim().isNotEmpty ? _phoneController.text.trim() : '+201097920000';
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text('الخطوة 2 من 3', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
        const SizedBox(height: 5),
        const Text('تحقق من رقم الجوال', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
        const SizedBox(height: 6),
        Text('أرسلنا رمزًا إلى $phone', textAlign: TextAlign.center, style: AppTextStyles.description),
        const SizedBox(height: 25),
        SizedBox(
          width: 350.88,
          child: Column(
            children: [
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
                  maxLength: 4,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.primaryNavy,
                    fontSize: 25,
                    fontFamily: 'Noto Sans',
                    fontWeight: FontWeight.w700,
                    letterSpacing: 16,
                  ),
                  decoration: const InputDecoration(
                    counterText: '',
                    hintText: '••••',
                    hintStyle: TextStyle(
                      color: Color(0x7F123564),
                      fontSize: 25,
                      fontFamily: 'Noto Sans',
                      fontWeight: FontWeight.w700,
                      letterSpacing: 16,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'ينتهي الرمز خلال ',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 11,
                        fontFamily: AppTextStyles.fontFamily,
                        fontWeight: FontWeight.w400,
                        height: 1.50,
                      ),
                    ),
                    TextSpan(
                      text: '01:42',
                      style: TextStyle(
                        color: AppColors.primaryNavy,
                        fontSize: 11,
                        fontFamily: 'Noto Sans',
                        fontWeight: FontWeight.w700,
                        height: 1.50,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              PrimaryActionButton(
                text: 'تحقق ومتابعة',
                iconPainter: IconArrowWhitePainter(),
                width: 350.88,
                onTap: _handleStage2Verify,
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تم إرسال رمز جديد بنجاح'),
                      backgroundColor: AppColors.primaryBlue,
                    ),
                  );
                },
                child: Container(
                  width: 350.88,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(
                        width: 1.28,
                        color: AppColors.borderBlue,
                      ),
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),
                  child: const Text(
                    'إعادة إرسال الرمز',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.primaryNavy,
                      fontSize: 14,
                      fontFamily: AppTextStyles.fontFamily,
                      fontWeight: FontWeight.w400,
                      height: 1.50,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'أدخل أي 4 أرقام للمتابعة. الرمز 0000 يعرض حالة الخطأ.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0x70123665),
                  fontSize: 9,
                  fontFamily: AppTextStyles.fontFamily,
                  fontWeight: FontWeight.w400,
                  height: 1.50,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Renders Stage 3: Terms & Account Activation
  Widget _buildStage3Content() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text('الخطوة 3 من 3', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
        const SizedBox(height: 5),
        const Text('موافقة ولي الأمر', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
        const SizedBox(height: 6),
        const Text('اقرأ المعلومات بوضوح قبل اتخاذ قرارك', textAlign: TextAlign.center, style: AppTextStyles.description),
        const SizedBox(height: 25),
        SizedBox(
          width: 350.88,
          child: Column(
            children: [
              Container(
                width: 350.88,
                padding: const EdgeInsets.all(14),
                decoration: ShapeDecoration(
                  color: AppColors.background,
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(width: 0.64, color: AppColors.borderBlue),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    _buildInfoItem(
                      icon: Icons.data_usage_rounded,
                      title: 'ما البيانات التي نجمعها؟',
                      body: 'بيانات الحساب، عمر الطفل، وأنشطة التعلّم ونتائجها.',
                    ),
                    const Divider(height: 20, color: AppColors.borderBlue),
                    _buildInfoItem(
                      icon: Icons.visibility_outlined,
                      title: 'لماذا ومن يراها؟',
                      body: 'لتخصيص تجربة التعلّم. يراها ولي الأمر وفريق يُسر، والاختصاصي المصرح له فقط.',
                    ),
                    const Divider(height: 20, color: AppColors.borderBlue),
                    _buildInfoItem(
                      icon: Icons.security_rounded,
                      title: 'الحفظ والنقل الخارجي',
                      body: 'نحتفظ بها طوال استخدام الحساب ونحميها على خوادم آمنة، وقد تُعالج لدى مزودي استضافة متعاقدين.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                width: 350.88,
                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
                decoration: ShapeDecoration(
                  color: const Color(0xFFFFE491).withValues(alpha: 0.4),
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(width: 0.64, color: AppColors.borderYellow),
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'يمكنك سحب موافقتك أو طلب حذف بيانات الطفل والحساب في أي وقت من الإعدادات أو عبر دعم يُسر.',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    color: Color(0xFF5C4300),
                    fontSize: 10,
                    fontFamily: AppTextStyles.fontFamily,
                    fontWeight: FontWeight.w400,
                    height: 1.80,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _agreed = !_agreed;
                  });
                },
                child: Container(
                  width: 350.88,
                  padding: const EdgeInsets.all(12),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(width: 1.28, color: AppColors.borderBlue),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: _agreed,
                        onChanged: (val) {
                          setState(() {
                            _agreed = val ?? false;
                          });
                        },
                        activeColor: AppColors.primaryBlue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: const [
                            Text(
                              'أوافق بصفتي ولي الأمر',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                color: AppColors.primaryNavy,
                                fontSize: 11,
                                fontFamily: AppTextStyles.fontFamily,
                                fontWeight: FontWeight.w700,
                                height: 1.5,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'أفهم كيفية جمع ومعالجة بيانات طفلي وأوافق عليها.',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 9,
                                fontFamily: AppTextStyles.fontFamily,
                                fontWeight: FontWeight.w400,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              PrimaryActionButton(
                text: 'أوافق وأفعّل الحساب',
                iconPainter: IconArrowWhitePainter(),
                width: 350.88,
                onTap: _handleStage3Activate,
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Text(
                  'لا أوافق الآن',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 11,
                    fontFamily: AppTextStyles.fontFamily,
                    fontWeight: FontWeight.w400,
                    height: 1.50,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoItem({required IconData icon, required String title, required String body}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                title,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: AppColors.primaryNavy,
                  fontSize: 11,
                  fontFamily: AppTextStyles.fontFamily,
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                body,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 10,
                  fontFamily: AppTextStyles.fontFamily,
                  fontWeight: FontWeight.w400,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: ShapeDecoration(
            color: AppColors.containerLightBg,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
          ),
          child: Icon(icon, size: 18, color: AppColors.primaryBlue),
        ),
      ],
    );
  }
}
