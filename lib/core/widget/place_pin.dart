import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../style/app_colors.dart';
import '../style/app_shapes.dart';

/// دبوس الخريطة (قطرة) — عنابي للكافيه وذهبي للمطعم
/// استخدموه داخل Marker بـ alignment: Alignment.topCenter
class PlacePin extends StatelessWidget {
  const PlacePin({
    super.key,
    required this.icon,
    this.color = AppColors.primary,
    this.size = 40,
    this.selected = false,
  });

  final IconData icon;
  final Color color;
  final double size;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final s = selected ? size * 1.2 : size;
    final r = s / 2;
    return SizedBox(
      width: s * 1.45,
      height: s * 1.45,
      child: Center(
        child: Transform.rotate(
          angle: math.pi / 4,
          child: Container(
            width: s,
            height: s,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(r),
                topRight: Radius.circular(r),
                bottomLeft: Radius.circular(r),
              ),
              border: Border.all(color: AppColors.white, width: 2),
              boxShadow: AppShadows.small,
            ),
            child: Transform.rotate(
              angle: -math.pi / 4,
              child: Icon(icon, color: AppColors.white, size: s * 0.5),
            ),
          ),
        ),
      ),
    );
  }
}
