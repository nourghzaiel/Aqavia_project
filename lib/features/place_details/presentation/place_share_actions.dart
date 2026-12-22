import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:hawalayk/core/func/place_link_helper.dart';
import 'package:hawalayk/core/model/place.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// مشاركة الموقع: بنسخ اسم المكان + رابط موقعو للحافظة (بيتلصق بأي تطبيق مراسلة).
Future<void> copyPlaceLink(BuildContext context, Place place) async {
  final messenger = ScaffoldMessenger.of(context);
  String message;
  try {
    await Clipboard.setData(
      ClipboardData(text: placeShareText(place.name, place.lat, place.lng)),
    );
    message = 'تم نسخ رابط الموقع، شاركو مع أصدقائك';
  } catch (_) {
    message = 'تعذّر نسخ الرابط';
  }
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
