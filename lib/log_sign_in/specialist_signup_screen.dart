import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import '../common/icons/app_icons.dart';
import '../common/common_components.dart';
import '../dashboards/specialist_dashboard_screen.dart';

/// [SpecialistSignupScreen] manages the 6 stages of Specialist Sign Up dynamically in a single screen.
class SpecialistSignupScreen extends StatefulWidget {
  const SpecialistSignupScreen({super.key});

  @override
  State<SpecialistSignupScreen> createState() => _SpecialistSignupScreenState();
}

class _SpecialistSignupScreenState extends State<SpecialistSignupScreen> {
  int _currentStep = 1;

  static const List<String> _specialties = [
    'أخصائي نطق وتخاطب',
    'أخصائي نفسي',
    'أخصائي تربية خاصة',
    'علاج وظيفي',
  ];

  // Stage 1 Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String? _selectedSpecialty;
  final TextEditingController _workplaceController = TextEditingController();
  bool _agreedTerms = false;

  // Stage 2 Controllers
  final TextEditingController _pinController = TextEditingController();

  // Stage 4 Controllers
  final TextEditingController _certNameController = TextEditingController();
  final TextEditingController _certIssuerController = TextEditingController();
  bool _hasUploadedCert = false;
  String _uploadedCertName = '';

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _workplaceController.dispose();
    _pinController.dispose();
    _certNameController.dispose();
    _certIssuerController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(email);
  }

  void _handleBack() {
    if (_currentStep > 1 && _currentStep < 6) {
      setState(() {
        _currentStep--;
      });
    } else {
      Navigator.pop(context);
    }
  }

  /// Main widget build method rendering card layout and active signup stage
  @override
  Widget build(BuildContext context) {
    return AppScreenLayout(
      width: 412,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          MainCardContainer(
            width: 388.16,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Top Row: Back button & Progress Indicator (for stages 1-3)
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: BackButtonSquare(
                        onTap: _handleBack,
                      ),
                    ),
                    if (_currentStep <= 3)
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
                if (_currentStep == 4) _buildStage4Content(),
                if (_currentStep == 5) _buildStage5Content(),
                if (_currentStep == 6) _buildStage6Content(),
              ],
            ),
          ),
          const SizedBox(height: 25),
          const TermsFooterText(),
          const SizedBox(height: 15),
          const YusrLogoFooter(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  /// Renders Stage 1: Personal Details & Specialization
  Widget _buildStage1Content() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text('الخطوة 1 من 3', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
        const SizedBox(height: 5),
        const Text('إنشاء حساب اختصاصي', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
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
              _buildTextField(_nameController, 'اكتب اسمك الكامل', CustomPaint(size: const Size(19, 19), painter: IconUserPainter())),
              const SizedBox(height: 16),

              const Text('رقم الجوال', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
              const SizedBox(height: 8),
              _buildTextField(_phoneController, '+20xxxxxxxxxx', const Icon(Icons.phone_outlined, size: 19, color: AppColors.primaryBlue), keyboardType: TextInputType.phone),
              const SizedBox(height: 16),

              const Text('البريد الإلكتروني', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
              const SizedBox(height: 8),
              _buildTextField(_emailController, 'name@example.com', CustomPaint(size: const Size(19, 19), painter: IconEmailPainter()), keyboardType: TextInputType.emailAddress, textAlignLeft: true),
              const SizedBox(height: 16),

              const Text('التخصص', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
              const SizedBox(height: 8),
              _buildSpecialtyDropdown(),
              const SizedBox(height: 16),

              const Text('جهة العمل (اختياري)', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
              const SizedBox(height: 8),
              _buildTextField(_workplaceController, 'اسم المركز أو العيادة', const Icon(Icons.business_outlined, size: 19, color: AppColors.primaryBlue)),
              const SizedBox(height: 16),

              // Terms Checkbox
              GestureDetector(
                onTap: () {
                  setState(() {
                    _agreedTerms = !_agreedTerms;
                  });
                },
                child: Container(
                  width: 350.88,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      Checkbox(
                        value: _agreedTerms,
                        onChanged: (val) {
                          setState(() {
                            _agreedTerms = val ?? false;
                          });
                        },
                        activeColor: AppColors.primaryBlue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'أوافق على الشروط والأحكام و سياسة الخصوصية',
                          textAlign: TextAlign.right,
                          style: AppTextStyles.cardSubtitle,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              PrimaryActionButton(
                text: 'إرسال رمز التحقق',
                iconPainter: IconArrowWhitePainter(),
                width: 350.88,
                onTap: () {
                  final name = _nameController.text.trim();
                  final phone = _phoneController.text.trim();
                  final email = _emailController.text.trim();

                  if (name.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('الرجاء إدخال اسم الأخصائي'), backgroundColor: AppColors.primaryNavy),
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
                  if (_selectedSpecialty == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('الرجاء اختيار التخصص'), backgroundColor: AppColors.primaryNavy),
                    );
                    return;
                  }
                  if (!_agreedTerms) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('الرجاء الموافقة على الشروط والأحكام'), backgroundColor: AppColors.primaryNavy),
                    );
                    return;
                  }
                  setState(() {
                    _currentStep = 2;
                  });
                },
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

  /// Renders Stage 2: Mobile OTP Verification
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
                    side: const BorderSide(width: 1.28, color: Color(0xFFB8DDF5)),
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
                      style: TextStyle(color: AppColors.textMuted, fontSize: 11, fontFamily: AppTextStyles.fontFamily),
                    ),
                    TextSpan(
                      text: '01:42',
                      style: TextStyle(color: AppColors.primaryNavy, fontSize: 11, fontFamily: 'Noto Sans', fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              PrimaryActionButton(
                text: 'تحقق ومتابعة',
                iconPainter: IconArrowWhitePainter(),
                width: 350.88,
                onTap: () {
                  final pin = _pinController.text.trim();
                  if (pin == '0000') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('رمز التحقق غير صحيح'), backgroundColor: AppColors.primaryNavy),
                    );
                  } else {
                    setState(() {
                      _currentStep = 3;
                    });
                  }
                },
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تم إرسال رمز جديد بنجاح'), backgroundColor: AppColors.primaryBlue),
                  );
                },
                child: Container(
                  width: 350.88,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(width: 1.28, color: AppColors.borderBlue),
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),
                  child: const Text('إعادة إرسال الرمز', textAlign: TextAlign.center, style: TextStyle(color: AppColors.primaryNavy, fontSize: 14, fontFamily: AppTextStyles.fontFamily)),
                ),
              ),
              const SizedBox(height: 14),
              const Text('أدخل أي 4 أرقام للمتابعة. الرمز 0000 يعرض حالة الخطأ.', textAlign: TextAlign.center, style: TextStyle(color: Color(0x70123665), fontSize: 9, fontFamily: AppTextStyles.fontFamily)),
            ],
          ),
        ),
      ],
    );
  }

  /// Renders Stage 3: Provisional Status Notice
  Widget _buildStage3Content() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text('الخطوة 3 من 3', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
        const SizedBox(height: 5),
        const Text('حسابك قيد التحقق', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
        const SizedBox(height: 6),
        const Text('أنشأنا حسابك بحالة «غير موثّق». سنرسل لك إشعارًا فور انتهاء مراجعة المستندات.', textAlign: TextAlign.center, style: AppTextStyles.description),
        const SizedBox(height: 25),
        SizedBox(
          width: 350.88,
          child: Column(
            children: [
              Container(
                width: 350.88,
                padding: const EdgeInsets.all(16),
                decoration: ShapeDecoration(
                  color: AppColors.containerLightBg,
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(width: 0.64, color: AppColors.borderBlue),
                    borderRadius: BorderRadius.circular(17),
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: const [
                          Text('بيانات الأطفال محمية', textAlign: TextAlign.right, style: TextStyle(color: AppColors.primaryNavy, fontSize: 11, fontFamily: AppTextStyles.fontFamily, fontWeight: FontWeight.w700)),
                          SizedBox(height: 2),
                          Text('لن تتمكن من عرض أي بيانات طفل قبل موافقة الإدارة.', textAlign: TextAlign.right, style: TextStyle(color: AppColors.textMuted, fontSize: 9.5, fontFamily: AppTextStyles.fontFamily)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.lock_outline_rounded, color: AppColors.primaryBlue, size: 20),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              PrimaryActionButton(
                text: 'رفع الشهادات',
                iconPainter: IconArrowWhitePainter(),
                width: 350.88,
                onTap: () {
                  setState(() {
                    _currentStep = 4;
                  });
                },
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Text('العودة إلى تسجيل الدخول', textAlign: TextAlign.center, style: AppTextStyles.linkText),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Renders Stage 4: Certificate Upload Form
  Widget _buildStage4Content() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text('منطقة الاختصاصي', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
        const SizedBox(height: 5),
        const Text('الشهادات والتحقق', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
        const SizedBox(height: 6),
        const Text('ارفع مؤهلاتك ليتمكن فريق الإدارة من مراجعة حسابك.', textAlign: TextAlign.center, style: AppTextStyles.description),
        const SizedBox(height: 20),
        SizedBox(
          width: 350.88,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Status Card
              Container(
                width: 350.88,
                padding: const EdgeInsets.all(14),
                decoration: ShapeDecoration(
                  gradient: AppColors.viewfinderGradient,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                      child: const Icon(Icons.verified_user_outlined, color: AppColors.primaryBlue, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text('حالة الحساب', style: TextStyle(color: AppColors.textMuted, fontSize: 9)),
                          const Text('غير موثّق', style: TextStyle(color: AppColors.primaryNavy, fontSize: 13, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(color: AppColors.accentGold, borderRadius: BorderRadius.circular(999)),
                            child: const Text('بانتظار المستندات', style: TextStyle(color: Color(0xFF5C4300), fontSize: 9)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Upload Certificate Form Card
              Container(
                width: 350.88,
                padding: const EdgeInsets.all(16),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(width: 0.64, color: AppColors.borderBlue),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  shadows: const [BoxShadow(color: Color(0x0C123665), blurRadius: 25, offset: Offset(0, 9))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: const [
                              Text('إضافة شهادة جديدة', style: TextStyle(color: AppColors.primaryNavy, fontSize: 12, fontWeight: FontWeight.w700)),
                              Text('الحقول التالية مطلوبة', style: TextStyle(color: AppColors.textMuted, fontSize: 9)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(color: AppColors.accentGold, borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.school_rounded, color: AppColors.primaryNavy, size: 18),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('اسم الشهادة', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
                    const SizedBox(height: 8),
                    _buildTextField(_certNameController, 'مثال: دبلوم التخاطب', const Icon(Icons.badge_outlined, size: 19, color: AppColors.primaryBlue)),
                    const SizedBox(height: 14),
                    const Text('الجهة المانحة', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
                    const SizedBox(height: 8),
                    _buildTextField(_certIssuerController, 'اسم الجامعة أو المؤسسة', const Icon(Icons.account_balance_outlined, size: 19, color: AppColors.primaryBlue)),
                    const SizedBox(height: 14),
                    // File picker box
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _hasUploadedCert = true;
                          _uploadedCertName = _certNameController.text.trim().isNotEmpty ? _certNameController.text.trim() : 'دبلوم التخاطب';
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('تم اختيار ملف الشهادة بنجاح'), backgroundColor: AppColors.primaryBlue),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        height: 76,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          border: Border.all(width: 1.28, color: const Color(0xFF8CC3EC)),
                          borderRadius: BorderRadius.circular(17),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(_hasUploadedCert ? 'تم اختيار: $_uploadedCertName' : 'اختر ملف الشهادة', style: const TextStyle(color: AppColors.primaryNavy, fontSize: 11, fontWeight: FontWeight.w700)),
                                  const SizedBox(height: 2),
                                  const Text('PDF أو JPG أو PNG — بحد أقصى 5 ميجابايت', style: TextStyle(color: AppColors.textMuted, fontSize: 9)),
                                ],
                              ),
                            ),
                            Container(
                              width: 47,
                              height: 47,
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: const [BoxShadow(color: Color(0x14123665), blurRadius: 15, offset: Offset(0, 5))]),
                              child: const Icon(Icons.upload_file_rounded, color: AppColors.primaryBlue, size: 24),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    PrimaryActionButton(
                      text: 'رفع الشهادة',
                      iconPainter: IconArrowWhitePainter(),
                      width: double.infinity,
                      onTap: () {
                        if (_certNameController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('الرجاء إدخال اسم الشهادة'), backgroundColor: AppColors.primaryNavy),
                          );
                          return;
                        }
                        setState(() {
                          _hasUploadedCert = true;
                          _uploadedCertName = _certNameController.text.trim();
                          _currentStep = 5;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Renders Stage 5: Certificate Under Review
  Widget _buildStage5Content() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text('منطقة الاختصاصي', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
        const SizedBox(height: 5),
        const Text('الشهادات والتحقق', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
        const SizedBox(height: 6),
        const Text('ارفع مؤهلاتك ليتمكن فريق الإدارة من مراجعة حسابك.', textAlign: TextAlign.center, style: AppTextStyles.description),
        const SizedBox(height: 20),
        SizedBox(
          width: 350.88,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Status Card
              Container(
                width: 350.88,
                padding: const EdgeInsets.all(14),
                decoration: ShapeDecoration(
                  gradient: AppColors.viewfinderGradient,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
                      child: const Icon(Icons.verified_user_rounded, color: AppColors.primaryBlue, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text('حالة الحساب', style: TextStyle(color: AppColors.textMuted, fontSize: 9)),
                          const Text('قيد المراجعة', style: TextStyle(color: AppColors.primaryNavy, fontSize: 13, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                            decoration: BoxDecoration(color: AppColors.accentGold, borderRadius: BorderRadius.circular(999)),
                            child: const Text('1 شهادة', style: TextStyle(color: Color(0xFF5C4300), fontSize: 9)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Uploaded Certificate Item
              const Text('الشهادات المرفوعة', textAlign: TextAlign.right, style: TextStyle(color: AppColors.primaryNavy, fontSize: 13, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Container(
                width: 350.88,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, border: Border.all(width: 0.64, color: AppColors.borderBlue), borderRadius: BorderRadius.circular(17)),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(color: AppColors.containerLightBg, borderRadius: BorderRadius.circular(13)),
                      child: const Icon(Icons.description_rounded, color: AppColors.primaryBlue, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(color: AppColors.accentGold, borderRadius: BorderRadius.circular(999)),
                                child: const Text('قيد المراجعة', style: TextStyle(color: Color(0xFF5C4300), fontSize: 9)),
                              ),
                              Text(_uploadedCertName.isNotEmpty ? _uploadedCertName : 'دبلوم التخاطب', style: const TextStyle(color: AppColors.primaryNavy, fontSize: 11, fontWeight: FontWeight.w700)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          const Text('آخر تحديث: ٢١/١٢/٢٠٢٦', style: TextStyle(color: AppColors.textLightMuted, fontSize: 8)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Upload another certificate button card
              GestureDetector(
                onTap: () {
                  setState(() {
                    _certNameController.clear();
                    _certIssuerController.clear();
                    _currentStep = 4;
                  });
                },
                child: Container(
                  width: 350.88,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    border: Border.all(width: 0.64, color: const Color(0xFF8CC3EC)),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.add_circle_outline_rounded, color: AppColors.primaryBlue, size: 22),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: const [
                            Text('رفع شهادة أخرى', textAlign: TextAlign.right, style: TextStyle(color: AppColors.primaryNavy, fontSize: 11, fontWeight: FontWeight.w700)),
                            Text('PDF أو JPG أو PNG', textAlign: TextAlign.right, style: TextStyle(color: AppColors.textMuted, fontSize: 9)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              PrimaryActionButton(
                text: 'إنهاء وإرسال للمراجعة',
                iconPainter: IconArrowWhitePainter(),
                width: 350.88,
                onTap: () {
                  setState(() {
                    _currentStep = 6;
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Renders Stage 6: Final Submission Confirmation
  Widget _buildStage6Content() {
    // Wait 3 seconds and navigate to blank dashboard
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => const SpecialistDashboardScreen(),
          ),
          (route) => false,
        );
      }
    });

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        Container(
          width: 82,
          height: 82,
          decoration: ShapeDecoration(
            color: const Color(0xFFB8DDF5),
            shape: RoundedRectangleBorder(
              side: const BorderSide(width: 7.68, color: Color(0xFFEDF5FC)),
              borderRadius: BorderRadius.circular(41),
            ),
            shadows: const [
              BoxShadow(
                color: Color(0x2DC58F00),
                blurRadius: 30,
                offset: Offset(0, 12),
                spreadRadius: 0,
              )
            ],
          ),
          child: const Icon(Icons.check_rounded, color: AppColors.primaryNavy, size: 40),
        ),
        const SizedBox(height: 18),
        const Text('تم إرسال الشهادات', textAlign: TextAlign.center, style: TextStyle(color: AppColors.textMuted, fontSize: 13, fontFamily: AppTextStyles.fontFamily)),
        const SizedBox(height: 6),
        const Text('سيتم التحقق من شهاداتك قريبًا', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
        const SizedBox(height: 12),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            'وصلت شهاداتك إلى فريق الإدارة وهي الآن قيد المراجعة. سنرسل لك إشعارًا فور تحديث حالة حسابك.',
            textAlign: TextAlign.center,
            style: AppTextStyles.description,
          ),
        ),
        const SizedBox(height: 25),
        Container(
          width: 350.88,
          padding: const EdgeInsets.all(14),
          decoration: ShapeDecoration(
            color: AppColors.containerLightBg,
            shape: RoundedRectangleBorder(
              side: const BorderSide(width: 0.64, color: AppColors.borderBlue),
              borderRadius: BorderRadius.circular(17),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    Text('ملفاتك محفوظة بأمان', textAlign: TextAlign.right, style: TextStyle(color: AppColors.primaryNavy, fontSize: 11, fontFamily: AppTextStyles.fontFamily, fontWeight: FontWeight.w700)),
                    SizedBox(height: 2),
                    Text('لن يتمكن من عرضها إلا أنت ومسؤولو يُسر.', textAlign: TextAlign.right, style: TextStyle(color: AppColors.textMuted, fontSize: 9.5, fontFamily: AppTextStyles.fontFamily)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.security_rounded, color: AppColors.primaryBlue, size: 20),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, Widget trailingIcon, {TextInputType? keyboardType, bool textAlignLeft = false}) {
    return Container(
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
              controller: controller,
              keyboardType: keyboardType,
              textAlign: textAlignLeft ? TextAlign.left : TextAlign.right,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: AppTextStyles.fieldPlaceholder,
                border: InputBorder.none,
                isDense: true,
              ),
              style: const TextStyle(fontSize: 13, fontFamily: AppTextStyles.fontFamily, color: AppColors.primaryNavy),
            ),
          ),
          const SizedBox(width: 10),
          trailingIcon,
        ],
      ),
    );
  }

  Widget _buildSpecialtyDropdown() {
    return Container(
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
      child: DropdownButtonHideUnderline(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: DropdownButton<String>(
            value: _selectedSpecialty,
            isExpanded: true,
            borderRadius: BorderRadius.circular(17),
            dropdownColor: AppColors.background,
            icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.primaryNavy),
            hint: const Align(
              alignment: Alignment.centerRight,
              child: Text('اختر التخصص', style: AppTextStyles.fieldPlaceholder),
            ),
            style: const TextStyle(
              fontSize: 13,
              fontFamily: AppTextStyles.fontFamily,
              color: AppColors.primaryNavy,
            ),
            items: _specialties
                .map(
                  (specialty) => DropdownMenuItem<String>(
                    value: specialty,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(specialty),
                    ),
                  ),
                )
                .toList(),
            onChanged: (value) {
              setState(() {
                _selectedSpecialty = value;
              });
            },
          ),
        ),
      ),
    );
  }
}
