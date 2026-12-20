import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// تاب الخريطة بالشريط السفلي
/// TODO:
/// - دمج OSM بـ flutter_map (TileLayer + ذكر المصدر AppConstants.osmAttribution)
/// - تحميل الخريطة، التكبير والتحريك
/// - عرض Markers للأماكن (من PlacesCubit + FiltersCubit)
/// - تمييز المطاعم عن الكافيهات (PlacePin من core/widget)
/// - موقع المستخدم + زر العودة له
/// - طبقة المسار من العضو 3 (RoutePolylineLayer)
class MapView extends StatelessWidget {
  const MapView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الخريطة')),
      body: const Center(child: Text('TODO: الخريطة')),
    );
  }
}
