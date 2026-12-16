import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// تاب الملف الشخصي بالشريط السفلي
/// TODO:
/// - معلومات المستخدم + الحجوزات السابقة + تسجيل الخروج
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الملف الشخصي')),
      body: const Center(child: Text('TODO: الملف الشخصي')),
    );
  }
}
