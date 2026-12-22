import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';

/// نقاط مؤشر الصفحة
class OnboardingDots extends StatelessWidget {
  const OnboardingDots({super.key, required this.count, required this.index, this.onDark = false});

  final int count;
  final int index;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final active = onDark ? AppColors.white : AppColors.primary;
    final idle = onDark
        ? AppColors.white.withValues(alpha: 0.45)
        : AppColors.primary.withValues(alpha: 0.25);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: i == index ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == index ? active : idle,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
      ],
    );
  }
}
