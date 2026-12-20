import 'package:flutter/material.dart';

import 'package:hawalayk/core/func/distance_helper.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/app_network_image.dart';
import 'package:hawalayk/core/widget/info_chip.dart';
import 'package:hawalayk/core/widget/primary_button.dart';
import 'package:hawalayk/core/widget/rating_badge.dart';
import 'package:hawalayk/features/map/presentation/place_map_extension.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// كرت المكان المحدد أسفل الخريطة (صورة، اسم، تقييم، حالة، مسافة، زر التفاصيل).
class MapPlacePreviewCard extends StatelessWidget {
  const MapPlacePreviewCard({
    super.key,
    required this.place,
    required this.onClose,
    required this.onOpenDetails,
    this.distanceKm,
  });

  final Place place;

  /// المسافة من المستخدم (null إذا موقعو غير معروف)
  final double? distanceKm;
  final VoidCallback onClose;
  final VoidCallback onOpenDetails;

  static const double _imageSize = 84;

  @override
  Widget build(BuildContext context) {
    final typeColor = place.isCafe ? AppColors.cafePin : AppColors.restaurantPin;

    return GestureDetector(
      onTap: onOpenDetails,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: AppRadius.lgAll,
          boxShadow: AppShadows.soft,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _PlaceThumb(place: place, color: typeColor),
                AppSpacing.gapMd,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        place.name,
                        style: AppTextStyles.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      AppSpacing.gapXs,
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          InfoChip(
                            label: place.typeLabel,
                            icon: place.isCafe
                                ? AppIcons.cafe
                                : AppIcons.restaurant,
                          ),
                          RatingBadge(rating: place.rating),
                        ],
                      ),
                      AppSpacing.gapSm,
                      Row(
                        children: [
                          Text(
                            place.isOpen ? 'مفتوح الآن' : 'مغلق',
                            style: AppTextStyles.caption.copyWith(
                              color: place.isOpen
                                  ? AppColors.success
                                  : AppColors.error,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (distanceKm != null) ...[
                            const SizedBox(width: AppSpacing.sm),
                            const Icon(AppIcons.pin,
                                size: 14, color: AppColors.textSecondary),
                            const SizedBox(width: 2),
                            Text(
                              formatDistance(distanceKm!),
                              style: AppTextStyles.caption,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                // زر الإغلاق
                GestureDetector(
                  onTap: onClose,
                  behavior: HitTestBehavior.opaque,
                  child: const Padding(
                    padding: EdgeInsets.all(AppSpacing.xs),
                    child: Icon(AppIcons.close,
                        size: 20, color: AppColors.textSecondary),
                  ),
                ),
              ],
            ),
            AppSpacing.gapMd,
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                label: 'عرض التفاصيل',
                showArrow: true,
                onPressed: onOpenDetails,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// صورة المكان، وإذا ما في صور بنعرض أيقونة النوع على خلفية ناعمة
class _PlaceThumb extends StatelessWidget {
  const _PlaceThumb({required this.place, required this.color});

  final Place place;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (place.images.isNotEmpty) {
      return AppNetworkImage(
        url: place.images.first,
        width: MapPlacePreviewCard._imageSize,
        height: MapPlacePreviewCard._imageSize,
        borderRadius: AppRadius.mdAll,
      );
    }
    return Container(
      width: MapPlacePreviewCard._imageSize,
      height: MapPlacePreviewCard._imageSize,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.mdAll,
      ),
      child: Icon(
        place.isCafe ? AppIcons.cafe : AppIcons.restaurant,
        size: 36,
        color: color,
      ),
    );
  }
}
