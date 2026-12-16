import 'package:flutter/material.dart';

import '../style/app_colors.dart';
import '../style/app_spacing.dart';
import '../style/app_text_styles.dart';
import 'primary_button.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppSpacing.screenPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded,
                size: 48, color: AppColors.primary),
            AppSpacing.gapMd,
            Text(message, style: AppTextStyles.body, textAlign: TextAlign.center),
            if (onRetry != null) ...[
              AppSpacing.gapMd,
              SizedBox(
                width: 180,
                child: PrimaryButton(label: 'إعادة المحاولة', onPressed: onRetry),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
