import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';

/// رسمة خريطة تجريبية (شوارع + حدائق) للواجهات التعريفية، بدون صور ولا إنترنت.
/// إذا [route] = true بترسم مسار عنابي من [routeStart] لـ [routeEnd] (بنسب من حجم الرسمة).
class OnboardingMapPainter extends CustomPainter {
  const OnboardingMapPainter({this.route = false, this.drawBase = true});

  final bool route;

  /// false = بدون خلفية الخريطة (لأنها جاية من صورة الخلفية)، بس المسار
  final bool drawBase;

  static const Offset routeStart = Offset(0.2, 0.8);
  static const Offset routeEnd = Offset(0.78, 0.16);

  @override
  void paint(Canvas canvas, Size size) {
    if (drawBase) _paintBase(canvas, size);
    if (route) _paintRoute(canvas, size);
  }

  void _paintBase(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFF3E8DE),
    );

    // حدائق
    final park = Paint()..color = const Color(0xFFDCE7CE);
    for (final r in [
      Rect.fromLTWH(w * 0.05, h * 0.08, w * 0.22, h * 0.16),
      Rect.fromLTWH(w * 0.62, h * 0.5, w * 0.3, h * 0.2),
      Rect.fromLTWH(w * 0.08, h * 0.55, w * 0.18, h * 0.14),
    ]) {
      canvas.drawRRect(RRect.fromRectAndRadius(r, const Radius.circular(14)), park);
    }

    // شوارع
    final road = Paint()
      ..color = AppColors.white
      ..strokeWidth = 11
      ..strokeCap = StrokeCap.round;
    final roadThin = Paint()
      ..color = AppColors.white.withValues(alpha: 0.8)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(0, h * 0.32), Offset(w, h * 0.38), road);
    canvas.drawLine(Offset(0, h * 0.68), Offset(w, h * 0.62), road);
    canvas.drawLine(Offset(w * 0.3, 0), Offset(w * 0.36, h), road);
    canvas.drawLine(Offset(w * 0.72, 0), Offset(w * 0.66, h), road);
    canvas.drawLine(Offset(0, h * 0.12), Offset(w, h * 0.18), roadThin);
    canvas.drawLine(Offset(0, h * 0.88), Offset(w, h * 0.84), roadThin);
    canvas.drawLine(Offset(w * 0.12, 0), Offset(w * 0.1, h), roadThin);
    canvas.drawLine(Offset(w * 0.9, 0), Offset(w * 0.92, h), roadThin);
    canvas.drawLine(Offset(0, h * 0.5), Offset(w, h * 0.48), roadThin);

  }

  void _paintRoute(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    {
      final start = Offset(w * routeStart.dx, h * routeStart.dy);
      final end = Offset(w * routeEnd.dx, h * routeEnd.dy);
      final path = Path()
        ..moveTo(start.dx, start.dy)
        ..cubicTo(w * 0.18, h * 0.42, w * 0.82, h * 0.62, end.dx, end.dy);
      canvas.drawPath(
        path,
        Paint()
          ..color = AppColors.primary
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant OnboardingMapPainter oldDelegate) =>
      oldDelegate.route != route || oldDelegate.drawBase != drawBase;
}
