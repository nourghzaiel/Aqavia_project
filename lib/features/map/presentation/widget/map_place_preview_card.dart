import 'package:flutter/material.dart';
import 'package:hawalayk/core/model/place.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// TODO:
/// - كرت المكان المحدد أسفل الخريطة (صورة، اسم، تقييم، زر التفاصيل)
class MapPlacePreviewCard extends StatelessWidget {
  const MapPlacePreviewCard({
    super.key,
    required this.place,
    required this.distanceKm,
    required this.onClose,
    required this.onOpenDetails,
  });

  final Place place;
  final double? distanceKm;
  final VoidCallback onClose;
  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(place.name),
        subtitle: Text(
          distanceKm == null
              ? 'عرض التفاصيل'
              : '${distanceKm!.toStringAsFixed(1)} كم',
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'إغلاق',
              onPressed: onClose,
              icon: const Icon(Icons.close),
            ),
            IconButton(
              tooltip: 'التفاصيل',
              onPressed: onOpenDetails,
              icon: const Icon(Icons.arrow_forward_ios),
            ),
          ],
        ),
      ),
    );
  }
}
