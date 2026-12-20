import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// 
/// TODO:
/// - واجهة محاكاة الدفع + نتيجة نجاح/فشل
class PaymentView extends StatelessWidget {
  const PaymentView({super.key, required this.placeId});

  final String placeId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('دفع العربون')),
      body: const Center(child: Text('TODO: دفع العربون')),
    );
  }
}
