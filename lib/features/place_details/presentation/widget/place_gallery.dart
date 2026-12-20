import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// TODO:
/// - معرض الصور (PageView + نقاط) + زر الرجوع
class PlaceGallery extends StatelessWidget {
  const PlaceGallery({super.key, required this.images});

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink(); // TODO: ابنوا الويدجت
  }
}
