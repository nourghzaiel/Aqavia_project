import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
///
/// TODO:
/// - عرض الحجوزات النشطة وإمكانية إدارتها (من BookingsRepository تبع العضو 1)
class ActiveBookingsView extends StatelessWidget {
  const ActiveBookingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إدارة الحجوزات النشطة')),
      body: const Center(child: Text('TODO: الحجوزات النشطة')),
    );
  }
}
