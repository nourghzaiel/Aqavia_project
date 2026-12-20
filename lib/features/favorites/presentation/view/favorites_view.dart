import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// تاب المفضلة بالشريط السفلي
/// TODO:
/// - عرض قائمة الأماكن المفضلة
class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المفضلة')),
      body: const Center(child: Text('TODO: المفضلة')),
    );
  }
}
