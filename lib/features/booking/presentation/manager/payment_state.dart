import 'package:equatable/equatable.dart';

import 'package:hawalayk/core/model/booking.dart';
import 'package:hawalayk/core/util/view_status.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// حالة شاشة الدفع (ViewModel state).
class PaymentState extends Equatable {
  const PaymentState({
    this.status = ViewStatus.initial,
    this.booking,
    this.errorMessage,
  });

  final ViewStatus status;

  /// الحجز المحفوظ بعد نجاح الدفع
  final Booking? booking;
  final String? errorMessage;

  bool get isProcessing => status == ViewStatus.loading;

  PaymentState copyWith({
    ViewStatus? status,
    Booking? booking,
    String? errorMessage,
  }) => PaymentState(
    status: status ?? this.status,
    booking: booking ?? this.booking,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [status, booking, errorMessage];
}
