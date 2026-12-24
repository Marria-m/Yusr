import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../common/child_setup_components.dart';
import '../styles/app_theme.dart';
import 'child_setup_welcome_screen.dart';

/// [ChildSetupPinScreen] implements the tablet/landscape 6-digit PIN entry
/// screen ("تجهيز ملفي" / "اكتب الرقم السري") from Figma node 976:1425.
///
/// This is part of the standalone child profile setup flow launched after
/// the parent adds a child (not linked to [LoginScreen]).
class ChildSetupPinScreen extends StatefulWidget {
  /// Expected 6-digit PIN code (Western digits). Defaults to Figma's
  /// prototype test code `'123456'`.
  final String expectedPin;

  /// Maximum wrong attempts before triggering the temporary rate-limit lockout
  /// (`429 Too Many Requests` / `DeviceLink.failedAttempts` + `lockedUntil`).
  final int maxFailedAttempts;

  /// Lockout duration once [maxFailedAttempts] is reached.
  final Duration lockoutDuration;

  /// Optional callback invoked when the entered 6-digit PIN matches [expectedPin].
  final VoidCallback? onPinVerified;

  const ChildSetupPinScreen({
    super.key,
    this.expectedPin = '123456',
    this.maxFailedAttempts = 5,
    this.lockoutDuration = const Duration(seconds: 30),
    this.onPinVerified,
  });

  @override
  State<ChildSetupPinScreen> createState() => _ChildSetupPinScreenState();
}

class _ChildSetupPinScreenState extends State<ChildSetupPinScreen> {
  static const String _assetBase = 'assets/icons/link_device';
  static const int _pinLength = 6;

  static const List<String> _arabicDigits = [
    '٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩',
  ];

  final FocusNode _keyboardFocusNode = FocusNode();
  Timer? _lockoutTimer;
  String _pin = '';
  String? _statusMessage;
  bool _isError = false;
  bool _isVerified = false;
  bool _isLocked = false;
  int _failedAttempts = 0; // Mirrors DeviceLink.failedAttempts
  DateTime? _lockedUntil; // Mirrors DeviceLink.lockedUntil (HTTP 429)

  bool get _isRateLimited =>
      _lockedUntil != null && DateTime.now().isBefore(_lockedUntil!);

  @override
  void initState() {
    super.initState();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    _lockoutTimer?.cancel();
    _keyboardFocusNode.dispose();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  void _onDigitPressed(String digit) {
    if (_isLocked || _isRateLimited || _pin.length >= _pinLength) return;

    setState(() {
      _pin += digit;
      _statusMessage = null;
      _isError = false;
      _isVerified = false;
    });

    if (_pin.length == _pinLength) {
      _verifyPin();
    }
  }

  void _onBackspacePressed() {
    if (_isLocked || _isRateLimited || _pin.isEmpty) return;

    setState(() {
      _pin = _pin.substring(0, _pin.length - 1);
      _statusMessage = null;
      _isError = false;
      _isVerified = false;
    });
  }

  void _startRateLimitLockout() {
    _lockoutTimer?.cancel();
    _lockedUntil = DateTime.now().add(widget.lockoutDuration);
    _updateLockoutMessage();
    _lockoutTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (!_isRateLimited) {
        timer.cancel();
        setState(() {
          _lockedUntil = null;
          _failedAttempts = 0;
          _pin = '';
          _isError = false;
          _isLocked = false;
          _statusMessage = null;
        });
      } else {
        _updateLockoutMessage();
      }
    });
  }

  void _updateLockoutMessage() {
    final int remaining = _lockedUntil!
        .difference(DateTime.now())
        .inSeconds
        .clamp(1, widget.lockoutDuration.inSeconds);
    setState(() {
      _isError = true;
      _isVerified = false;
      _isLocked = true;
      _pin = '';
      _statusMessage =
          'محاولات خاطئة كثيرة. تم قفل الإدخال مؤقتًا، انتظر $remaining ثانية.';
    });
  }

  void _verifyPin() {
    final bool matched = _pin == widget.expectedPin;
    if (matched) {
      _lockoutTimer?.cancel();
      setState(() {
        _failedAttempts = 0;
        _lockedUntil = null;
        _isVerified = true;
        _isError = false;
        _isLocked = true;
        _statusMessage = 'تم التحقق من الرقم السري بنجاح!';
      });

      Future.delayed(const Duration(milliseconds: 450), () {
        if (!mounted) return;
        if (widget.onPinVerified != null) {
          widget.onPinVerified!();
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ChildSetupWelcomeScreen(),
            ),
          );
        }
        if (mounted) {
          setState(() {
            _isLocked = false;
            _pin = '';
            _isVerified = false;
            _statusMessage = null;
          });
        }
      });
      return;
    }

    _failedAttempts++;
    if (_failedAttempts >= widget.maxFailedAttempts) {
      _startRateLimitLockout();
      return;
    }

    final int remainingAttempts = widget.maxFailedAttempts - _failedAttempts;
    setState(() {
      _isError = true;
      _isVerified = false;
      _isLocked = true;
      _statusMessage =
          'الرقم السري غير صحيح. متبقي $remainingAttempts محاولات (التجريبي: ${widget.expectedPin}).';
    });

    Future.delayed(const Duration(milliseconds: 950), () {
      if (!mounted || _isRateLimited) return;
      setState(() {
        _pin = '';
        _isError = false;
        _isLocked = false;
      });
    });
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;

    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.backspace || key == LogicalKeyboardKey.delete) {
      _onBackspacePressed();
      return KeyEventResult.handled;
    }

    final String? char = event.character;
    if (char != null && char.length == 1) {
      final int code = char.codeUnitAt(0);
      if (code >= 48 && code <= 57) {
        _onDigitPressed(char);
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return ChildFontScope(
      child: Focus(
      focusNode: _keyboardFocusNode,
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: Scaffold(
        backgroundColor: AppColors.containerLightBg,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: AppColors.setupBackgroundGradient,
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final bool isCompact =
                    constraints.maxHeight < 700 || constraints.maxWidth < 900;
                // Keep exact Figma proportions on tablets (1210x835) and fit cleanly on landscape phones
                final double scale = isCompact
                    ? ((constraints.maxHeight - 70) / 700).clamp(0.45, 0.85)
                    : 1.0;

                return Column(
                  children: [
                    ChildSetupHeader(scale: scale, maxWidth: constraints.maxWidth),
                    Expanded(
                      child: Stack(
                        children: [
                          Center(
                            child: SingleChildScrollView(
                              padding: EdgeInsets.symmetric(
                                horizontal: isCompact ? 24 : 48,
                                vertical: isCompact ? 8 : 16,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _buildIconBadge(scale),
                                  SizedBox(height: (8 * scale).clamp(4, 8)),
                                  Text(
                                    'اكتب الرقم السري',
                                    textDirection: TextDirection.rtl,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.primaryNavy,
                                      fontSize: (42 * scale).clamp(22, 42),
                                      fontWeight: FontWeight.w400,
                                      height: 1.38,
                                    ),
                                  ),
                                  Text(
                                    'الأرقام الستة التي أعطاها الأهل',
                                    textDirection: TextDirection.rtl,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: AppColors.textSubdued,
                                      fontSize: (19 * scale).clamp(12, 19),
                                      fontWeight: FontWeight.w400,
                                      height: 1.5,
                                    ),
                                  ),
                                  SizedBox(height: (16 * scale).clamp(8, 16)),
                                  _buildPinDots(scale),
                                  SizedBox(height: (8 * scale).clamp(4, 8)),
                                  _buildAlertSlot(scale),
                                  _buildKeypad(scale),
                                ],
                              ),
                            ),
                          ),
                          // Back button anchored top-left matching Figma node 976:1442
                          Positioned(
                            left: (40 * scale).clamp(16, 40),
                            top: (24 * scale).clamp(10, 24),
                            child: ChildSetupBackButton(scale: scale),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    ),
    );
  }

  Widget _buildIconBadge(double scale) {
    final double size = (76 * scale).clamp(44, 76);
    final double iconSize = (40 * scale).clamp(22, 40);
    final double radius = (26 * scale).clamp(15, 26);

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.setupIconCircle,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: SvgPicture.asset(
        '$_assetBase/pin_icon_small.svg',
        width: iconSize,
        height: iconSize,
      ),
    );
  }

  Widget _buildPinDots(double scale) {
    final double dotSize = (22 * scale).clamp(14, 22);
    final double gap = (12 * scale).clamp(8, 12);

    return Semantics(
      label: '${_arabicDigits[_pin.length.clamp(0, 9)]} من ٦ أرقام',
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(_pinLength, (index) {
            final bool filled = index < _pin.length;
            final Color fillColor = _isError
                ? AppColors.setupErrorText
                : (_isVerified ? AppColors.primaryBlue : AppColors.primaryNavy);

            return Padding(
              padding: EdgeInsets.only(right: index == _pinLength - 1 ? 0 : gap),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 140),
                width: dotSize,
                height: dotSize,
                decoration: BoxDecoration(
                  color: filled ? fillColor : AppColors.textWhite,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _isError
                        ? AppColors.setupErrorText
                        : (filled ? fillColor : AppColors.setupBorderMuted),
                    width: 2,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  /// Reserved alert height (56px at 1.0x) matching Figma node 976:1470 so the
  /// keypad never shifts vertically when showing error or success messages.
  Widget _buildAlertSlot(double scale) {
    final double slotHeight = (56 * scale).clamp(30, 56);

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: slotHeight,
        maxWidth: 560,
      ),
      child: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: _statusMessage == null
              ? const SizedBox.shrink()
              : Container(
                  key: ValueKey(_statusMessage),
                  padding: EdgeInsets.symmetric(
                    horizontal: (16 * scale).clamp(10, 16),
                    vertical: (6 * scale).clamp(4, 6),
                  ),
                  decoration: BoxDecoration(
                    color: _isVerified
                        ? AppColors.successBg
                        : AppColors.setupErrorBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _statusMessage!,
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _isVerified
                          ? AppColors.setupSuccessDark
                          : AppColors.setupErrorText,
                      fontSize: (14 * scale).clamp(11, 14),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildKeypad(double scale) {
    final double keySize = (76 * scale).clamp(46, 76);
    final double gap = (12 * scale).clamp(7, 12);

    // Exact Figma RTL keypad order (left to right in each row):
    // Row 1: ٣ ٢ ١
    // Row 2: ٦ ٥ ٤
    // Row 3: ٩ ٨ ٧
    // Row 4: [backspace] ٠ [empty]
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildKeypadRow(['3', '2', '1'], keySize, gap),
          SizedBox(height: gap),
          _buildKeypadRow(['6', '5', '4'], keySize, gap),
          SizedBox(height: gap),
          _buildKeypadRow(['9', '8', '7'], keySize, gap),
          SizedBox(height: gap),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildBackspaceKey(keySize, scale),
              SizedBox(width: gap),
              _buildDigitKey('0', keySize, scale),
              SizedBox(width: gap),
              SizedBox(width: keySize, height: keySize),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKeypadRow(List<String> digits, double keySize, double gap) {
    final double scale = keySize / 76.0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildDigitKey(digits[0], keySize, scale),
        SizedBox(width: gap),
        _buildDigitKey(digits[1], keySize, scale),
        SizedBox(width: gap),
        _buildDigitKey(digits[2], keySize, scale),
      ],
    );
  }

  Widget _buildDigitKey(String digit, double keySize, double scale) {
    final String label = _arabicDigits[int.parse(digit)];
    final double radius = (24 * scale).clamp(14, 24);

    return Container(
      width: keySize,
      height: keySize,
      decoration: BoxDecoration(
        color: AppColors.textWhite,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColors.borderCard, width: 1),
        boxShadow: const [
          BoxShadow(
            color: AppColors.setupKeyShadow,
            blurRadius: 22,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          onTap: () => _onDigitPressed(digit),
          borderRadius: BorderRadius.circular(radius),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: AppColors.setupTitleNavy,
                fontSize: (34 * scale).clamp(20, 34),
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackspaceKey(double keySize, double scale) {
    final double radius = (24 * scale).clamp(14, 24);
    final double iconSize = (32 * scale).clamp(20, 32);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(radius),
      child: InkWell(
        onTap: _onBackspacePressed,
        borderRadius: BorderRadius.circular(radius),
        child: Tooltip(
          message: 'مسح رقم',
          child: SizedBox(
            width: keySize,
            height: keySize,
            child: Center(
              child: SvgPicture.asset(
                '$_assetBase/backspace_icon.svg',
                width: iconSize,
                height: iconSize,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
