import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';

/// العبارة بين خطين ذهبيين (تحت اسم التطبيق)
class SplashTagline extends StatelessWidget {
  const SplashTagline({super.key, required this.text, this.color = AppColors.primary});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _line(),
        const SizedBox(width: 10),
        Text(
          text,
          style: AppTextStyles.title.copyWith(color: color, fontWeight: FontWeight.w700),
        ),
        const SizedBox(width: 10),
        _line(),
      ],
    );
  }

  Widget _line() => Container(width: 34, height: 1.5, color: AppColors.gold);
}
