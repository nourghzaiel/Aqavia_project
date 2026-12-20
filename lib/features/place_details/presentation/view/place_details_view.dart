import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// 
/// TODO:
/// - الاسم + الصور + الوصف
/// - التقييم والموقع والحالة (مفتوح/مغلق)
/// - معلومات المكان وخصائصه
/// - أزرار: عرض المينيو، حجز طاولة، مشاركة الموقع
class PlaceDetailsView extends StatelessWidget {
  const PlaceDetailsView({super.key, required this.placeId});

  final String placeId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل المكان')),
      body: const Center(child: Text('TODO: تفاصيل المكان')),
    );
  }
}
