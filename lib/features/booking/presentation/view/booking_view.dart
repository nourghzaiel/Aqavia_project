import 'package:flutter/material.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// 
/// TODO:
/// - التاريخ، الوقت، عدد الأشخاص، ملخص الحجز
class BookingView extends StatelessWidget {
  const BookingView({super.key, required this.placeId});

  final String placeId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('احجز طاولتك')),
      body: const Center(child: Text('TODO: احجز طاولتك')),
    );
  }
}
