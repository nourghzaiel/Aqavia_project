import 'package:flutter/material.dart';

import '../style/app_colors.dart';
import '../style/app_icons.dart';
import '../util/app_assets.dart';

/// أيقونة اللوغو (الدبوس + الطاولة). إذا الملف مو موجود بيظهر دبوس بديل.
class LogoMark extends StatelessWidget {
  const LogoMark({super.key, this.height = 160});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      AppAssets.logoMark,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) =>
          Icon(AppIcons.pin, size: height * 0.8, color: AppColors.primary),
    );
  }
}
