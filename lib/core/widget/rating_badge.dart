import 'package:flutter/material.dart';

import '../style/app_colors.dart';
import '../style/app_icons.dart';
import '../style/app_text_styles.dart';

/// ⭐ 4.8 (2.4k تقييم)
class RatingBadge extends StatelessWidget {
  const RatingBadge({super.key, required this.rating, this.reviewsCount});

  final double rating;
  final int? reviewsCount;

  String _formatCount(int n) => n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(AppIcons.star, color: AppColors.star, size: 18),
        const SizedBox(width: 4),
        Text(rating.toStringAsFixed(1), style: AppTextStyles.title),
        if (reviewsCount != null) ...[
          const SizedBox(width: 4),
          Text('(${_formatCount(reviewsCount!)})', style: AppTextStyles.caption),
        ],
      ],
    );
  }
}
