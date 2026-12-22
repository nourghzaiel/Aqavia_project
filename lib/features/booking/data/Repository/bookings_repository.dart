import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/core/model/booking.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// الـ Repository يلي بتتعامل معو الـ Cubits (ما بتحكي مع الـ data source مباشرة).
///
/// القراءة sync (SharedPreferences بيقرأ من الذاكرة) مثل AuthRepository/FavoritesRepository،
/// والكتابة async. كل العمليات بترجّع [Result].
abstract class BookingsRepository {
  /// حجوزات مستخدم معين، الأحدث أولاً (البروفايل بيستخدمها)
  Result<List<Booking>> getBookings(String userId);

  Result<Booking> getBookingById(String id);

  /// بتحفظ حجز جديد (بيتنادى بعد نجاح دفع العربون)
  Future<Result<Booking>> addBooking(Booking booking);

  /// بتلغي حجز (بيصير status = cancelled وبيضل محفوظ بالسجل)
  Future<Result<Booking>> cancelBooking(String id);
}
