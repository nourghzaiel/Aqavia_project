import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:hawalayk/core/model/booking.dart';
import 'package:hawalayk/core/util/app_constants.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// حفظ/قراءة الحجوزات محلياً بمفتاح [StorageKeys.bookings] (كل المستخدمين بقائمة وحدة،
/// والفلترة حسب المستخدم بتتم بالـ Repository).
abstract class BookingsLocalDataSource {
  /// كل الحجوزات المحفوظة (فاضية إذا ما في شي أو البيانات تالفة)
  List<Booking> getBookings();

  Future<void> saveBookings(List<Booking> bookings);
}

class BookingsLocalDataSourceImpl implements BookingsLocalDataSource {
  BookingsLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  List<Booking> getBookings() {
    final raw = _prefs.getString(StorageKeys.bookings);
    if (raw == null) return [];

    final List<dynamic> list;
    try {
      list = jsonDecode(raw) as List<dynamic>;
    } catch (_) {
      return []; // بيانات تالفة: نبدأ من جديد بدل ما نعطّل الحجز
    }

    final bookings = <Booking>[];
    for (final item in list) {
      try {
        bookings.add(Booking.fromJson(item as Map<String, dynamic>));
      } catch (_) {
        // نتجاهل السجل التالف وبنكمل باقي الحجوزات
      }
    }
    return bookings;
  }

  @override
  Future<void> saveBookings(List<Booking> bookings) async {
    final encoded = jsonEncode(bookings.map((b) => b.toJson()).toList());
    final ok = await _prefs.setString(StorageKeys.bookings, encoded);
    if (!ok) throw StateError('تعذّر حفظ الحجوزات');
  }
}
