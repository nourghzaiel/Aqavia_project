import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';

/// عنوان قسم بأيقونة (اختر التاريخ، اختر الوقت...) + عنصر اختياري بالطرف.
class BookingSectionHeader extends StatelessWidget {
  const BookingSectionHeader({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 26),
        const SizedBox(width: 10),
        Text(title, style: AppTextStyles.title.copyWith(fontSize: 17)),
        if (trailing != null) ...[const SizedBox(width: 10), Flexible(child: Align(alignment: AlignmentDirectional.centerEnd, child: trailing!))],
      ],
    );
  }
}
