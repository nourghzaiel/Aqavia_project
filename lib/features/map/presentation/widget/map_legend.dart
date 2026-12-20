import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// مفتاح الخريطة: بيوضّح الفرق بين الكافيه (عنابي) والمطعم (ذهبي).
class MapLegend extends StatelessWidget {
  const MapLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: AppDecorations.floating(),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _LegendItem(
            icon: AppIcons.cafe,
            color: AppColors.cafePin,
            label: 'كافيه',
          ),
          SizedBox(width: 16),
          _LegendItem(
            icon: AppIcons.restaurant,
            color: AppColors.restaurantPin,
            label: 'مطعم',
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.icon,
    required this.color,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Icon(icon, size: 13, color: AppColors.white),
        ),
        const SizedBox(width: 6),
        Text(label, style: AppTextStyles.caption.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w700,
        )),
      ],
    );
  }
}
