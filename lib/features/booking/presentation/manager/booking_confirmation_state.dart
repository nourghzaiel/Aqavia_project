import 'package:equatable/equatable.dart';

import 'package:hawalayk/core/model/booking.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// حالة شاشة تأكيد الحجز (ViewModel state).
class BookingConfirmationState extends Equatable {
  const BookingConfirmationState({
    this.status = ViewStatus.initial,
    this.booking,
    this.errorMessage,
  });

  final ViewStatus status;
  final Booking? booking;
  final String? errorMessage;

  BookingConfirmationState copyWith({
    ViewStatus? status,
    Booking? booking,
    String? errorMessage,
  }) => BookingConfirmationState(
    status: status ?? this.status,
    booking: booking ?? this.booking,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [status, booking, errorMessage];
}
