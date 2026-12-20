import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// 
/// TODO:
/// - عرض الأصناف والتصنيفات والأسعار
/// - قراءة فقط (بدون طلب/تعديل)
class MenuView extends StatelessWidget {
  const MenuView({super.key, required this.placeId});

  final String placeId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المينيو')),
      body: const Center(child: Text('TODO: المينيو')),
    );
  }
}
