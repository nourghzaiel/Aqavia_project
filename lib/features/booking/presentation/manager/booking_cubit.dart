import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/booking/data/Repository/bookings_repository.dart';
import 'booking_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// TODO:
/// - اختيار التاريخ والوقت وعدد الأشخاص
/// - عرض تفاصيل الحجز قبل التأكيد
class BookingCubit extends Cubit<BookingState> {
  BookingCubit(this._repository) : super(const BookingState());

  // ignore: unused_field
  final BookingsRepository _repository;
}
