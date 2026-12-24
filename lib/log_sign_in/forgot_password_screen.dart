import 'package:flutter/material.dart';
import '../styles/app_theme.dart';
import '../common/icons/app_icons.dart';
import '../common/common_components.dart';

/// [ForgotPasswordScreen] allows changing an account password by providing
/// the email, old password, new password, and confirmation, then returning to [LoginScreen].
class ForgotPasswordScreen extends StatefulWidget {
  final String initialEmail;
  final String? Function(String email) getCurrentPassword;
  final void Function(String email, String newPassword) onPasswordUpdated;

  const ForgotPasswordScreen({
    super.key,
    this.initialEmail = '',
    required this.getCurrentPassword,
    required this.onPasswordUpdated,
  });

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late final TextEditingController _emailController;
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  bool _obscureOldPassword = true;
  bool _obscureNewPassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w\-.]+@([\w\-]+\.)+[\w\-]{2,4}$').hasMatch(email);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.primaryNavy,
      ),
    );
  }

  void _handleResetPassword() {
    final email = _emailController.text.trim().toLowerCase();
    final oldPassword = _oldPasswordController.text.trim();
    final newPassword = _newPasswordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if (email.isEmpty || !_isValidEmail(email)) {
      _showError('الرجاء إدخال بريد إلكتروني صحيح (مثال: parent@example.com)');
      return;
    }

    final currentPassword = widget.getCurrentPassword(email);
    if (currentPassword == null) {
      _showError(
        'هذا البريد غير مسجّل. الحسابات المتاحة:\nparent@example.com / specialist@example.com / adminA@example.com / adminB@example.com',
      );
      return;
    }

    if (oldPassword.isEmpty) {
      _showError('الرجاء إدخال كلمة المرور القديمة');
      return;
    }

    if (oldPassword != currentPassword) {
      _showError('كلمة المرور القديمة غير صحيحة');
      return;
    }

    if (newPassword.isEmpty || newPassword.length < 4) {
      _showError('كلمة المرور الجديدة يجب أن تكون 4 خانات على الأقل');
      return;
    }

    if (newPassword == oldPassword) {
      _showError('كلمة المرور الجديدة يجب أن تختلف عن القديمة');
      return;
    }

    if (confirmPassword != newPassword) {
      _showError('تأكيد كلمة المرور لا يطابق كلمة المرور الجديدة');
      return;
    }

    widget.onPasswordUpdated(email, newPassword);
    Navigator.pop(context, _emailController.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return AppScreenLayout(
      width: 402,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          MainCardContainer(
            width: 378.56,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: BackButtonSquare(
                    onTap: () => Navigator.pop(context),
                  ),
                ),
                const SizedBox(height: 6),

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
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.lock_reset_rounded,
                    color: AppColors.primaryNavy,
                    size: 28,
                  ),
                ),
                const SizedBox(height: 16),

                const Text('استعادة كلمة المرور', textAlign: TextAlign.center, style: AppTextStyles.topSubtitle),
                const SizedBox(height: 5),
                const Text('تغيير كلمة المرور', textAlign: TextAlign.center, style: AppTextStyles.mainTitle),
                const SizedBox(height: 6),
                const Text(
                  'أدخل البريد الإلكتروني وكلمة المرور القديمة ثم اختر كلمة جديدة',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.description,
                ),
                const SizedBox(height: 24),

                SizedBox(
                  width: 341.28,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('البريد الإلكتروني', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
                      const SizedBox(height: 8),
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

                      const Text('كلمة المرور القديمة', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
                      const SizedBox(height: 8),
                      _buildPasswordField(
                        controller: _oldPasswordController,
                        hint: 'أدخل كلمة المرور القديمة',
                        obscureText: _obscureOldPassword,
                        onToggleObscure: () => setState(() => _obscureOldPassword = !_obscureOldPassword),
                      ),
                      const SizedBox(height: 16),

                      const Text('كلمة المرور الجديدة', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
                      const SizedBox(height: 8),
                      _buildPasswordField(
                        controller: _newPasswordController,
                        hint: 'أدخل كلمة المرور الجديدة',
                        obscureText: _obscureNewPassword,
                        onToggleObscure: () => setState(() => _obscureNewPassword = !_obscureNewPassword),
                      ),
                      const SizedBox(height: 16),

                      const Text('تأكيد كلمة المرور الجديدة', textAlign: TextAlign.right, style: AppTextStyles.fieldLabel),
                      const SizedBox(height: 8),
                      _buildPasswordField(
                        controller: _confirmPasswordController,
                        hint: 'أعد إدخال كلمة المرور الجديدة',
                        obscureText: _obscureConfirmPassword,
                        onToggleObscure: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                      ),
                      const SizedBox(height: 22),

                      PrimaryActionButton(
                        text: 'حفظ كلمة المرور الجديدة',
                        iconPainter: IconArrowWhitePainter(),
                        onTap: _handleResetPassword,
                      ),
                    ],
                  ),
                ),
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

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hint,
    required bool obscureText,
    required VoidCallback onToggleObscure,
  }) {
    return Container(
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
            onTap: onToggleObscure,
            child: CustomPaint(size: const Size(19, 19), painter: IconEyePainter()),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              obscureText: obscureText,
              textAlign: TextAlign.right,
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
          CustomPaint(size: const Size(19, 19), painter: IconLockInputPainter()),
        ],
      ),
    );
  }
}
