import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/model/place.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// TODO:
/// - تحويل الأماكن إلى MarkerLayer
class PlaceMarkersLayer extends StatelessWidget {
  const PlaceMarkersLayer({
    super.key,
    required this.places,
    required this.selectedPlaceId,
    required this.onPlaceTap,
  });

  final List<Place> places;
  final String? selectedPlaceId;
  final ValueChanged<Place> onPlaceTap;

  @override
  Widget build(BuildContext context) {
    return MarkerLayer(
      markers: places.map((place) {
        final selected = place.id == selectedPlaceId;
        return Marker(
          point: LatLng(place.lat, place.lng),
          width: selected ? 48 : 40,
          height: selected ? 48 : 40,
          child: GestureDetector(
            onTap: () => onPlaceTap(place),
            child: Icon(
              place.type == PlaceType.cafe
                  ? Icons.local_cafe
                  : Icons.restaurant,
              size: selected ? 38 : 32,
              color: selected ? Colors.red : Colors.blue,
            ),
          ),
        );
      }).toList(),
    );
  }
}
