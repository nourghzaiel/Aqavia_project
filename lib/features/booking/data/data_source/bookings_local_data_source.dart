import 'package:shared_preferences/shared_preferences.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// TODO:
/// - حفظ/قراءة الحجوزات محلياً بمفتاح StorageKeys.bookings
/// - تنسيق التخزين مع العضو 5 (نفس الـ SharedPreferences)
abstract class BookingsLocalDataSource {
  // TODO: عرّفوا العمليات المطلوبة هون
}

class BookingsLocalDataSourceImpl implements BookingsLocalDataSource {
  BookingsLocalDataSourceImpl(this._prefs);

  // ignore: unused_field
  final SharedPreferences _prefs;
}
