import 'package:flutter/material.dart';

import '../style/app_colors.dart';
import '../style/app_icons.dart';
import '../style/app_text_styles.dart';

/// عنوان قسم + رابط "عرض الكل >" اختياري
class SectionTitle extends StatelessWidget {
  const SectionTitle({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.h2),
        if (actionLabel != null)
          GestureDetector(
            onTap: onAction,
            child: Row(
              children: [
                Text(
                  actionLabel!,
                  style: AppTextStyles.body.copyWith(color: AppColors.primary),
                ),
                const SizedBox(width: 4),
                const Icon(AppIcons.next, size: 14, color: AppColors.primary),
              ],
            ),
          ),
      ],
    );
  }
}
