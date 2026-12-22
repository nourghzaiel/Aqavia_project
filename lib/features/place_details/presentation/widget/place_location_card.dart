import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/style/app_shapes.dart';
import 'package:hawalayk/core/style/app_spacing.dart';
import 'package:hawalayk/core/style/app_text_styles.dart';
import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/core/widget/place_pin.dart';
import 'package:hawalayk/core/widget/secondary_button.dart';
import 'package:hawalayk/features/map/presentation/place_map_extension.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// موقع المكان: خريطة صغيرة جوا التطبيق + زر "عرض على الخريطة" (بيفتح خريطة التطبيق).
class PlaceLocationCard extends StatelessWidget {
  const PlaceLocationCard({
    super.key,
    required this.place,
    required this.onShowOnMap,
  });

  final Place place;
  /// بيفتح خريطة التطبيق ويحدد المكان عليها
  final VoidCallback onShowOnMap;

  static const double _mapHeight = 200;
  static const double _pinSize = 32;
  static const double _pinBox = _pinSize * 1.45;

  @override
  Widget build(BuildContext context) {
    final color = place.isCafe ? AppColors.cafePin : AppColors.restaurantPin;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: AppRadius.mdAll,
          child: SizedBox(
            height: _mapHeight,
            child: FlutterMap(
              options: MapOptions(
                initialCenter: place.position,
                initialZoom: 16,
                backgroundColor: AppColors.surface,
                // خريطة للعرض فقط: بدون تحريك أو تكبير حتى ما تتعارض مع تمرير الصفحة
                interactionOptions: InteractionOptions(
                  flags: InteractiveFlag.none,
                ),
                onTap: (_, __) => onShowOnMap(),
              ),
              children: [
                TileLayer(
                  urlTemplate: AppConstants.osmTileUrl,
                  userAgentPackageName: AppConstants.userAgentPackageName,
                  maxNativeZoom: 19,
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: place.position,
                      width: _pinBox,
                      height: _pinBox,
                      alignment: Alignment.topCenter,
                      child: PlacePin(
                        icon: place.isCafe
                            ? AppIcons.cafe
                            : AppIcons.restaurant,
                        color: color,
                        size: _pinSize,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        AppSpacing.gapSm,
        Text(
          AppConstants.osmAttribution,
          style: AppTextStyles.caption.copyWith(fontSize: 10),
        ),
        AppSpacing.gapSm,
        SecondaryButton(
          label: 'عرض على الخريطة',
          icon: AppIcons.map,
          onPressed: onShowOnMap,
        ),
      ],
    );
  }
}
