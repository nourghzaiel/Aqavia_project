import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// تاب البحث بالشريط السفلي
/// TODO:
/// - واجهة البحث + عرض النتائج
/// - التعامل مع عدم وجود نتائج
class SearchView extends StatelessWidget {
  const SearchView({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('البحث')),
      body: const Center(child: Text('TODO: البحث')),
    );
  }
}
