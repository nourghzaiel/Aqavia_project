import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/style/app_colors.dart';
import 'package:hawalayk/core/style/app_icons.dart';
import 'package:hawalayk/core/widget/place_pin.dart';
import 'package:hawalayk/features/map/presentation/place_map_extension.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// تحويل الأماكن إلى MarkerLayer.
/// التمييز بصرياً: الكافيه = دبوس عنابي + أيقونة فنجان، المطعم = دبوس ذهبي + أيقونة أدوات أكل.
/// يُستخدم كـ child داخل FlutterMap.
class PlaceMarkersLayer extends StatelessWidget {
  const PlaceMarkersLayer({
    super.key,
    required this.places,
    required this.onPlaceTap,
    this.selectedPlaceId,
  });

  final List<Place> places;
  final String? selectedPlaceId;
  final ValueChanged<Place> onPlaceTap;

  /// حجم الدبوس الأساسي (PlacePin بيكبر 1.2x لما يكون محدد)
  static const double _pinSize = 40;
  static const double _selectedScale = 1.2;

  /// صندوق الـ Marker بيتسع الدبوس وهو محدد (الأكبر)
  static const double _boxSize = _pinSize * 1.45 * _selectedScale;

  @override
  Widget build(BuildContext context) {
    // المحدد بيترسم آخر شي ليكون فوق باقي الدبابيس
    final ordered = [
      ...places.where((p) => p.id != selectedPlaceId),
      ...places.where((p) => p.id == selectedPlaceId),
    ];

    return MarkerLayer(
      markers: [
        for (final place in ordered)
          Marker(
            key: ValueKey('place-${place.id}'),
            point: place.position,
            width: _boxSize,
            height: _boxSize,
            // الدبوس كلو فوق النقطة (رأس القطرة على الإحداثية بالضبط)
            alignment: Alignment.topCenter,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onPlaceTap(place),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: PlacePin(
                  icon: place.isCafe ? AppIcons.cafe : AppIcons.restaurant,
                  color: place.isCafe
                      ? AppColors.cafePin
                      : AppColors.restaurantPin,
                  size: _pinSize,
                  selected: place.id == selectedPlaceId,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
