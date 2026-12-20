import 'package:flutter/material.dart';

import '../style/app_colors.dart';
import '../style/app_shapes.dart';

/// زر دائري عائم (فلتر، موقعي، قلب، مشاركة، رجوع...)
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 48,
    this.iconColor = AppColors.primary,
    this.backgroundColor = AppColors.background,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Color iconColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          boxShadow: AppShadows.soft,
        ),
        child: Icon(icon, color: iconColor, size: size * 0.46),
      ),
    );
  }
}
