import 'package:flutter/material.dart';

import 'package:hawalayk/core/func/distance_helper.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/rating_badge.dart';
import 'package:hawalayk/features/map/presentation/place_map_extension.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// الاسم، النوع، التقييم، الحالة (مفتوح/مغلق)، الوصف.
class PlaceInfoSection extends StatelessWidget {
  const PlaceInfoSection({super.key, required this.place, this.distanceKm});

  final Place place;

  /// المسافة من موقع المستخدم (null إذا الموقع مجهول)
  final double? distanceKm;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(place.name, style: AppTextStyles.h1),
        AppSpacing.gapSm,
        Wrap(
          spacing: 14,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            RatingBadge(rating: place.rating),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  place.isCafe ? AppIcons.cafe : AppIcons.restaurant,
                  size: 18,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 4),
                Text(place.typeLabel, style: AppTextStyles.body),
              ],
            ),
            if (distanceKm != null)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(AppIcons.pin, size: 18, color: AppColors.primary),
                  const SizedBox(width: 4),
                  Text(formatDistance(distanceKm!), style: AppTextStyles.body),
                ],
              ),
            _StatusPill(isOpen: place.isOpen),
          ],
        ),
        if (place.description.trim().isNotEmpty) ...[
          AppSpacing.gapMd,
          Text(place.description, style: AppTextStyles.body),
        ],
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.isOpen});

  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    final color = isOpen ? AppColors.success : AppColors.error;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: AppRadius.pillAll,
      ),
      child: Text(
        isOpen ? 'مفتوح الآن' : 'مغلق حالياً',
        style: AppTextStyles.caption.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
