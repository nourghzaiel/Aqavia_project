import 'package:hawalayk/core/error/failure.dart';
import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/core/model/booking.dart';
import 'package:hawalayk/features/booking/data/Repository/bookings_repository.dart';
import 'package:hawalayk/features/booking/data/data_source/bookings_local_data_source.dart';

class BookingsRepositoryImpl implements BookingsRepository {
  BookingsRepositoryImpl(this._dataSource);

  final BookingsLocalDataSource _dataSource;

  @override
  Result<List<Booking>> getBookings(String userId) {
    try {
      final mine = _dataSource.getBookings().where((b) => b.userId == userId);
      final sorted = mine.toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return Success(sorted);
    } catch (_) {
      return const Failed(CacheFailure());
    }
  }

  @override
  Result<Booking> getBookingById(String id) {
    try {
      final booking = _dataSource.getBookings().firstWhere((b) => b.id == id);
      return Success(booking);
    } catch (_) {
      return const Failed(CacheFailure('تعذّر العثور على الحجز'));
    }
  }

  @override
  Future<Result<Booking>> addBooking(Booking booking) async {
    try {
      final all = _dataSource.getBookings();
      await _dataSource.saveBookings([...all, booking]);
      return Success(booking);
    } catch (_) {
      return const Failed(CacheFailure('تعذّر حفظ الحجز'));
    }
  }

  @override
  Future<Result<Booking>> cancelBooking(String id) async {
    try {
      final all = _dataSource.getBookings();
      final index = all.indexWhere((b) => b.id == id);
      if (index == -1) {
        return const Failed(CacheFailure('تعذّر العثور على الحجز'));
      }
      final cancelled = all[index].copyWith(status: BookingStatus.cancelled);
      final updated = [...all]..[index] = cancelled;
      await _dataSource.saveBookings(updated);
      return Success(cancelled);
    } catch (_) {
      return const Failed(CacheFailure('تعذّر إلغاء الحجز'));
    }
  }
}
