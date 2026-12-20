import 'package:flutter/material.dart';
import '../../styles/app_theme.dart';

// ============================================================================
// Custom Vector Painters for SVG Icons & Logos (Reusable Common Icons)
// ============================================================================

/// [IconTopLockPainter] paints the top lock icon (28x28, navy #123665).
class IconTopLockPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryNavy
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.1
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path1 = Path()
      ..moveTo(8.16602, 11.6667)
      ..lineTo(19.8327, 11.6667)
      ..cubicTo(21.7657, 11.6667, 23.3327, 13.2337, 23.3327, 15.1667)
      ..lineTo(23.3327, 21.0)
      ..cubicTo(23.3327, 22.933, 21.7657, 24.5, 19.8327, 24.5)
      ..lineTo(8.16602, 24.5)
      ..cubicTo(6.23302, 24.5, 4.66602, 22.933, 4.66602, 21.0)
      ..lineTo(4.66602, 15.1667)
      ..cubicTo(4.66602, 13.2337, 6.23302, 11.6667, 8.16602, 11.6667)
      ..close();

    final path2 = Path()
      ..moveTo(9.33398, 11.6667)
      ..lineTo(9.33398, 8.16667)
      ..cubicTo(9.33398, 6.92899, 9.82565, 5.742, 10.7008, 4.86683)
      ..cubicTo(11.576, 3.99167, 12.763, 3.5, 14.0007, 3.5)
      ..cubicTo(15.2383, 3.5, 16.4253, 3.99167, 17.3005, 4.86683)
      ..cubicTo(18.1757, 5.742, 18.6673, 6.92899, 18.6673, 8.16667)
      ..lineTo(18.6673, 11.6667);

    canvas.drawPath(path1, paint);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconChildPainter] paints the child profile icon (24x24, navy #123665).
class IconChildPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryNavy
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final headPath = Path()
      ..addOval(Rect.fromCircle(center: const Offset(12, 8), radius: 3));

    final bodyPath = Path()
      ..moveTo(7.5, 21)
      ..lineTo(7.5, 16.5)
      ..cubicTo(7.5, 15.3065, 7.97411, 14.1619, 8.81802, 13.318)
      ..cubicTo(9.66193, 12.4741, 10.8065, 12, 12, 12)
      ..cubicTo(13.1935, 12, 14.3381, 12.4741, 15.182, 13.318)
      ..cubicTo(16.0259, 14.1619, 16.5, 15.3065, 16.5, 16.5)
      ..lineTo(16.5, 21)
      ..moveTo(5, 13)
      ..lineTo(8, 15)
      ..moveTo(19, 13)
      ..lineTo(16, 15);

    canvas.drawPath(headPath, paint);
    canvas.drawPath(bodyPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconEmailPainter] paints the email input icon (19x19, blue #348ED5).
class IconEmailPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.425
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path1 = Path()
      ..moveTo(4.75, 3.95834)
      ..lineTo(14.25, 3.95834)
      ..cubicTo(15.5617, 3.95834, 16.625, 5.02166, 16.625, 6.33334)
      ..lineTo(16.625, 12.6667)
      ..cubicTo(16.625, 13.9783, 15.5617, 15.0417, 14.25, 15.0417)
      ..lineTo(4.75, 15.0417)
      ..cubicTo(3.43832, 15.0417, 2.375, 13.9783, 2.375, 12.6667)
      ..lineTo(2.375, 6.33334)
      ..cubicTo(2.375, 5.02166, 3.43832, 3.95834, 4.75, 3.95834)
      ..close();

    final path2 = Path()
      ..moveTo(3.16602, 5.54166)
      ..lineTo(9.49935, 10.2917)
      ..lineTo(15.8327, 5.54166);

    canvas.drawPath(path1, paint);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconLockInputPainter] paints the lock input icon (19x19, blue #348ED5).
class IconLockInputPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.425
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path1 = Path()
      ..moveTo(5.54102, 7.91667)
      ..lineTo(13.4577, 7.91667)
      ..cubicTo(14.7694, 7.91667, 15.8327, 8.98, 15.8327, 10.2917)
      ..lineTo(15.8327, 14.25)
      ..cubicTo(15.8327, 15.5617, 14.7694, 16.625, 13.4577, 16.625)
      ..lineTo(5.54102, 16.625)
      ..cubicTo(4.22934, 16.625, 3.16602, 15.5617, 3.16602, 14.25)
      ..lineTo(3.16602, 10.2917)
      ..cubicTo(3.16602, 8.98, 4.22934, 7.91667, 5.54102, 7.91667)
      ..close();

    final path2 = Path()
      ..moveTo(6.33398, 7.91667)
      ..lineTo(6.33398, 5.54167)
      ..cubicTo(6.33398, 4.70181, 6.66761, 3.89636, 7.26148, 3.3025)
      ..cubicTo(7.85534, 2.70863, 8.6608, 2.375, 9.50065, 2.375)
      ..cubicTo(10.3405, 2.375, 11.146, 2.70863, 11.7398, 3.3025)
      ..cubicTo(12.3337, 3.89636, 12.6673, 4.70181, 12.6673, 5.54167)
      ..lineTo(12.6673, 7.91667);

    canvas.drawPath(path1, paint);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconEyePainter] paints the eye visibility toggle icon (19x19, muted navy).
class IconEyePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.textMuted
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.425
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final eyePath = Path()
      ..moveTo(1.97852, 9.5)
      ..cubicTo(1.97852, 9.5, 4.74935, 4.75, 9.49935, 4.75)
      ..cubicTo(14.2493, 4.75, 17.0202, 9.5, 17.0202, 9.5)
      ..cubicTo(17.0202, 9.5, 14.2493, 14.25, 9.49935, 14.25)
      ..cubicTo(4.74935, 14.25, 1.97852, 9.5, 1.97852, 9.5)
      ..close();

    final pupilPath = Path()
      ..addOval(Rect.fromCircle(center: const Offset(9.5, 9.5), radius: 1.97917));

    canvas.drawPath(eyePath, paint);
    canvas.drawPath(pupilPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconArrowWhitePainter] paints a white directional arrow icon (19x19).
class IconArrowWhitePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.425
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(11.875, 4.75)
      ..lineTo(7.125, 9.5)
      ..lineTo(11.875, 14.25);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconArrowGoldPainter] paints a gold directional arrow icon (19x19, #BD8700).
class IconArrowGoldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.goldArrow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.425
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(11.875, 4.75)
      ..lineTo(7.125, 9.5)
      ..lineTo(11.875, 14.25);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconQrCodePainter] paints the QR code icon for camera scanning options.
class IconQrCodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryNavy
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(4, 9)..lineTo(4, 5)..cubicTo(4, 4.4, 4.4, 4, 5, 4)..lineTo(9, 4)
      ..moveTo(20, 9)..lineTo(20, 5)..cubicTo(20, 4.4, 19.6, 4, 19, 4)..lineTo(15, 4)
      ..moveTo(4, 20)..lineTo(4, 24)..cubicTo(4, 24.6, 4.4, 25, 5, 25)..lineTo(9, 25)
      ..moveTo(20, 20)..lineTo(20, 24)..cubicTo(20, 24.6, 19.6, 25, 19, 25)..lineTo(15, 25);

    final linePaint = Paint()
      ..color = AppColors.primaryBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final centerLine = Path()..moveTo(6, 14.5)..lineTo(23, 14.5);

    canvas.drawPath(path, paint);
    canvas.drawPath(centerLine, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconPinCodePainter] paints the PIN code dot indicators icon.
class IconPinCodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryBlue
      ..style = PaintingStyle.fill;

    const double radius = 2.5;
    canvas.drawCircle(const Offset(6, 13.5), radius, paint);
    canvas.drawCircle(const Offset(13.5, 13.5), radius, paint);
    canvas.drawCircle(const Offset(21, 13.5), radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
