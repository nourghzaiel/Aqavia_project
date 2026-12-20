import 'package:flutter/material.dart';

import '../style/app_colors.dart';
import '../style/app_icons.dart';
import '../style/app_text_styles.dart';

/// الزر العنابي الأساسي (احجز طاولة، ابدأ الآن، احصل على الاتجاهات...)
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.showArrow = false,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  /// سهم "التالي" بآخر الزر (بينعكس مع RTL)
  final bool showArrow;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.white,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(label, style: AppTextStyles.button),
                  if (showArrow) ...[
                    const SizedBox(width: 8),
                    const Icon(AppIcons.next, size: 16),
                  ],
                ],
              ),
      ),
    );
  }
}
