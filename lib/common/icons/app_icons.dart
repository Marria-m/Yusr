import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../styles/app_theme.dart';

/// Custom Vector Painters library providing scalable icon graphics and logo emblems.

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
    final dx = (size.width - 24) / 2;
    final dy = (size.height - 21) / 2;
    canvas.save();
    canvas.translate(dx, dy);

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
    canvas.restore();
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

/// [IconYusrLogoPainter] paints the Yusr (يُسر) logo emblem with open book, leaves, arc, and calligraphy.
class IconYusrLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // 1. Top Golden Arc Ring
    final arcPaint = Paint()
      ..color = AppColors.goldArrow
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;

    final arcPath = Path()
      ..addArc(
        Rect.fromLTWH(w * 0.18, h * 0.08, w * 0.64, h * 0.62),
        3.14159 * 1.16,
        3.14159 * 0.68,
      );
    canvas.drawPath(arcPath, arcPaint);

    // 2. Open Book Pages (Bottom)
    final navyPaint = Paint()..color = AppColors.primaryNavy;
    final bluePaint = Paint()..color = AppColors.primaryBlue;
    final goldPaint = Paint()..color = AppColors.goldArrow;
    final lavenderPaint = Paint()..color = const Color(0xFFB68CF8);

    // Spine base
    final spinePath = Path()
      ..moveTo(w * 0.5, h * 0.72)
      ..quadraticBezierTo(w * 0.5, h * 0.95, w * 0.5, h * 0.95)
      ..close();
    canvas.drawPath(spinePath, navyPaint);

    // Left Page 1 (Navy Bottom Outer)
    final leftNavy = Path()
      ..moveTo(w * 0.5, h * 0.88)
      ..quadraticBezierTo(w * 0.30, h * 0.70, w * 0.12, h * 0.78)
      ..quadraticBezierTo(w * 0.30, h * 0.85, w * 0.5, h * 0.96)
      ..close();
    canvas.drawPath(leftNavy, navyPaint);

    // Left Page 2 (Lavender Middle)
    final leftLavender = Path()
      ..moveTo(w * 0.5, h * 0.82)
      ..quadraticBezierTo(w * 0.32, h * 0.62, w * 0.16, h * 0.72)
      ..quadraticBezierTo(w * 0.32, h * 0.78, w * 0.5, h * 0.89)
      ..close();
    canvas.drawPath(leftLavender, lavenderPaint);

    // Left Page 3 (Blue Top Inner)
    final leftBlue = Path()
      ..moveTo(w * 0.5, h * 0.76)
      ..quadraticBezierTo(w * 0.34, h * 0.56, w * 0.20, h * 0.65)
      ..quadraticBezierTo(w * 0.34, h * 0.70, w * 0.5, h * 0.82)
      ..close();
    canvas.drawPath(leftBlue, bluePaint);

    // Right Page 1 (Navy Bottom Outer)
    final rightNavy = Path()
      ..moveTo(w * 0.5, h * 0.88)
      ..quadraticBezierTo(w * 0.70, h * 0.70, w * 0.88, h * 0.78)
      ..quadraticBezierTo(w * 0.70, h * 0.85, w * 0.5, h * 0.96)
      ..close();
    canvas.drawPath(rightNavy, navyPaint);

    // Right Page 2 (Lavender Middle)
    final rightLavender = Path()
      ..moveTo(w * 0.5, h * 0.82)
      ..quadraticBezierTo(w * 0.68, h * 0.62, w * 0.84, h * 0.72)
      ..quadraticBezierTo(w * 0.68, h * 0.78, w * 0.5, h * 0.89)
      ..close();
    canvas.drawPath(rightLavender, lavenderPaint);

    // Right Page 3 (Gold Top Inner)
    final rightGold = Path()
      ..moveTo(w * 0.5, h * 0.76)
      ..quadraticBezierTo(w * 0.66, h * 0.56, w * 0.80, h * 0.65)
      ..quadraticBezierTo(w * 0.66, h * 0.70, w * 0.5, h * 0.82)
      ..close();
    canvas.drawPath(rightGold, goldPaint);

    // 4. Center Arabic Calligraphy "يُسر"
    final textPainter = TextPainter(
      text: const TextSpan(
        text: 'يُسْر',
        style: TextStyle(
          color: AppColors.primaryNavy,
          fontSize: 12,
          fontWeight: FontWeight.w900,
          fontFamily: AppTextStyles.fontFamily,
          height: 1.0,
        ),
      ),
      textDirection: TextDirection.rtl,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset((w - textPainter.width) / 2, h * 0.26),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconArrowNavyPainter] paints a navy directional arrow icon (19x19, #123665).
class IconArrowNavyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryNavy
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

/// [IconUserPainter] paints a user profile icon (19x19, blue #348ED5).
class IconUserPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.425
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawCircle(const Offset(9.5, 6.5), 3, paint);

    final path = Path()
      ..moveTo(4.5, 15.5)
      ..cubicTo(4.5, 12.5, 6.75, 11, 9.5, 11)
      ..cubicTo(12.25, 11, 14.5, 12.5, 14.5, 15.5);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconFirePainter] paints a flame icon for streak tracking (20x20, gold #BD8700).
class IconFirePainter extends CustomPainter {
  final Color color;
  IconFirePainter({this.color = const Color(0xFFBD8700)});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width * 0.5, size.height * 0.05)
      ..cubicTo(size.width * 0.65, size.height * 0.25, size.width * 0.85, size.height * 0.45, size.width * 0.85, size.height * 0.65)
      ..cubicTo(size.width * 0.85, size.height * 0.85, size.width * 0.70, size.height, size.width * 0.5, size.height)
      ..cubicTo(size.width * 0.3, size.height, size.width * 0.15, size.height * 0.85, size.width * 0.15, size.height * 0.65)
      ..cubicTo(size.width * 0.15, size.height * 0.40, size.width * 0.35, size.height * 0.20, size.width * 0.5, size.height * 0.05)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconStarPainter] paints a star emblem icon (24x24, gold/yellow).
class IconStarPainter extends CustomPainter {
  final Color color;
  IconStarPainter({this.color = const Color(0xFF745A0B)});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final double cx = size.width / 2;
    final double cy = size.height / 2;
    final double outerRadius = size.width * 0.45;
    final double innerRadius = size.width * 0.20;

    final path = Path();
    for (int i = 0; i < 5; i++) {
      double outerAngle = (i * 72 - 90) * (3.14159 / 180);
      double innerAngle = (i * 72 + 36 - 90) * (3.14159 / 180);

      double x1 = cx + outerRadius * math.cos(outerAngle);
      double y1 = cy + outerRadius * math.sin(outerAngle);
      double x2 = cx + innerRadius * math.cos(innerAngle);
      double y2 = cy + innerRadius * math.sin(innerAngle);

      if (i == 0) {
        path.moveTo(x1, y1);
      } else {
        path.lineTo(x1, y1);
      }
      path.lineTo(x2, y2);
    }
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// [IconSpeakerPainter] paints a volume speaker icon (20x20, navy/blue).
class IconSpeakerPainter extends CustomPainter {
  final Color color;
  IconSpeakerPainter({this.color = AppColors.primaryBlue});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final body = Path()
      ..moveTo(size.width * 0.2, size.height * 0.35)
      ..lineTo(size.width * 0.38, size.height * 0.35)
      ..lineTo(size.width * 0.60, size.height * 0.18)
      ..lineTo(size.width * 0.60, size.height * 0.82)
      ..lineTo(size.width * 0.38, size.height * 0.65)
      ..lineTo(size.width * 0.2, size.height * 0.65)
      ..close();

    final wave1 = Path()
      ..addArc(
        Rect.fromCircle(center: Offset(size.width * 0.55, size.height * 0.5), radius: size.width * 0.22),
        -3.14159 * 0.3,
        3.14159 * 0.6,
      );

    canvas.drawPath(body, paint);
    canvas.drawPath(wave1, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


