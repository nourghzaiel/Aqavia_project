import 'package:flutter/material.dart';

import '../style/app_colors.dart';

/// الزخرفة العنابية/الذهبية بزوايا الشاشة (سبلاش، أونبوردنغ، الصفحة الرئيسية)
/// الاستخدام:  CornerWaves(child: YourScreenContent())
class CornerWaves extends StatelessWidget {
  const CornerWaves({
    super.key,
    required this.child,
    this.showTop = true,
    this.showBottom = true,
  });

  final Widget child;
  final bool showTop;
  final bool showBottom;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(
              painter: _WavesPainter(showTop: showTop, showBottom: showBottom),
            ),
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _WavesPainter extends CustomPainter {
  _WavesPainter({required this.showTop, required this.showBottom});

  final bool showTop;
  final bool showBottom;

  @override
  void paint(Canvas canvas, Size size) {
    final burgundy = Paint()..color = AppColors.primary;
    final goldLine = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final w = size.width;
    final h = size.height;

    if (showTop) {
      final fill = Path()
        ..moveTo(0, 0)
        ..lineTo(w * 0.55, 0)
        ..quadraticBezierTo(w * 0.25, h * 0.04, 0, h * 0.13)
        ..close();
      canvas.drawPath(fill, burgundy);

      final line = Path()
        ..moveTo(w * 0.62, 0)
        ..quadraticBezierTo(w * 0.28, h * 0.05, 0, h * 0.16);
      canvas.drawPath(line, goldLine);
    }

    if (showBottom) {
      final fill = Path()
        ..moveTo(w, h)
        ..lineTo(w * 0.45, h)
        ..quadraticBezierTo(w * 0.75, h * 0.96, w, h * 0.87)
        ..close();
      canvas.drawPath(fill, burgundy);

      final line = Path()
        ..moveTo(w * 0.38, h)
        ..quadraticBezierTo(w * 0.72, h * 0.95, w, h * 0.84);
      canvas.drawPath(line, goldLine);
    }
  }

  @override
  bool shouldRepaint(covariant _WavesPainter old) =>
      old.showTop != showTop || old.showBottom != showBottom;
}
