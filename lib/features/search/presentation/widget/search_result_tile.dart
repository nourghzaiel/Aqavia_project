import 'package:flutter/material.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/widget/app_network_image.dart';
import 'package:hawalayk/core/widget/rating_badge.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// TODO:
/// - كرت نتيجة: صورة + اسم + تقييم + نوع
class SearchResultTile extends StatelessWidget {
  const SearchResultTile({super.key, required this.place, this.onTap});

  final Place place;

  /// ما يحدث عند الضغط تقرره الشاشة التي تضع الكرت (SearchView)
  final VoidCallback? onTap;

  bool get _isCafe => place.type == PlaceType.cafe;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // هون العضو التاني في طريقة عندو selectedplace mapCubitبستدعاها من ال
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: AppDecorations.card(),
        child: Row(
          children: [
            AppNetworkImage(
              url: place.images.isNotEmpty ? place.images.first : '',
              width: 72,
              height: 72,
              borderRadius: AppRadius.smAll,
            ),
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
                  Row(
                    children: [
                      RatingBadge(rating: place.rating),
                      AppSpacing.gapMd,
                      Icon(
                        _isCafe ? AppIcons.cafe : AppIcons.restaurant,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      AppSpacing.gapXs,
                      Text(
                        _isCafe ? 'كافيه' : 'مطعم',
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
