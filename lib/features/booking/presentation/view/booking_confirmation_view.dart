import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// 
/// TODO:
/// - رسالة تأكيد الحجز + تفاصيله
class BookingConfirmationView extends StatelessWidget {
  const BookingConfirmationView({super.key, required this.bookingId});

  final String bookingId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تأكيد الحجز')),
      body: const Center(child: Text('TODO: تأكيد الحجز')),
    );
  }
}
