import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/booking/data/Repository/bookings_repository.dart';
import 'booking_confirmation_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// بتجيب الحجز المحفوظ حسب الـ id لعرض شاشة التأكيد.
class BookingConfirmationCubit extends Cubit<BookingConfirmationState> {
  BookingConfirmationCubit(this._repository)
    : super(const BookingConfirmationState());

  final BookingsRepository _repository;

  void load(String bookingId) {
    emit(state.copyWith(status: ViewStatus.loading));
    _repository
        .getBookingById(bookingId)
        .fold(
          (failure) => emit(
            state.copyWith(
              status: ViewStatus.failure,
              errorMessage: failure.message,
            ),
          ),
          (booking) =>
              emit(state.copyWith(status: ViewStatus.success, booking: booking)),
        );
  }
}
