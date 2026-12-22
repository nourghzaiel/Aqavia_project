import 'package:equatable/equatable.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/app_constants.dart';

/// بيانات الحجز قبل الدفع: بتنتقل من BookingView لـ PaymentView (go_router extra).
/// ما بتنحفظ؛ لما ينجح الدفع بتتحول لـ Booking.
class BookingDraft extends Equatable {
  const BookingDraft({
    required this.place,
    required this.date,
    required this.time,
    required this.guests,
    required this.depositAmount,
  });

  final Place place;
  final DateTime date;

  /// "HH:mm" بصيغة 24 ساعة
  final String time;
  final int guests;
  final double depositAmount;

  /// العربون = عدد الأشخاص × مبلغ ثابت للشخص
  static double depositFor(int guests) => guests * AppConstants.depositPerGuest;

  @override
  List<Object?> get props => [place, date, time, guests, depositAmount];
}
