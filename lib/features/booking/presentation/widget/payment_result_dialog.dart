import 'package:flutter/material.dart';

import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/primary_button.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// حوار نجاح/فشل الدفع. بيُعرض بـ showDialog (غير قابل للإغلاق بالضغط خارجو).
class PaymentResultDialog extends StatelessWidget {
  const PaymentResultDialog({
    super.key,
    required this.success,
    required this.title,
    required this.message,
    required this.primaryLabel,
    required this.onPrimary,
    this.secondaryLabel,
    this.onSecondary,
  });

  final bool success;
  final String title;
  final String message;
  final String primaryLabel;
  final VoidCallback onPrimary;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    final color = success ? AppColors.success : AppColors.error;

    return Dialog(
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.lgAll),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.12),
              ),
              child: Icon(
                success ? AppIcons.check : AppIcons.close,
                color: color,
                size: 40,
              ),
            ),
            AppSpacing.gapMd,
            Text(title, style: AppTextStyles.h2, textAlign: TextAlign.center),
            AppSpacing.gapSm,
            Text(message, style: AppTextStyles.body, textAlign: TextAlign.center),
            AppSpacing.gapLg,
            PrimaryButton(label: primaryLabel, onPressed: onPrimary),
            if (secondaryLabel != null) ...[
              AppSpacing.gapSm,
              TextButton(
                onPressed: onSecondary,
                child: Text(
                  secondaryLabel!,
                  style: AppTextStyles.title.copyWith(color: AppColors.primary),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
