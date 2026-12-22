import 'package:equatable/equatable.dart';

import 'package:hawalayk/core/model/place.dart';
import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/booking/data/model/booking_draft.dart';

/// 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// حالة شاشة الحجز (ViewModel state).
/// [status] هو حالة تحميل المكان؛ باقي الحقول هي اختيارات المستخدم.
class BookingState extends Equatable {
  const BookingState({
    required this.date,
    required this.days,
    required this.availableSlots,
    this.status = ViewStatus.initial,
    this.place,
    this.time,
    this.guests = 2,
    this.errorMessage,
  });

  final ViewStatus status;
  final Place? place;

  /// الأيام المتاحة للاختيار
  final List<DateTime> days;

  /// اليوم المختار
  final DateTime date;

  /// الأوقات المتاحة باليوم المختار (بصيغة "HH:mm")
  final List<String> availableSlots;

  /// الوقت المختار (null = ما اختار لسا)
  final String? time;
  final int guests;
  final String? errorMessage;

  double get deposit => BookingDraft.depositFor(guests);

  bool get canIncrementGuests => guests < AppConstants.maxGuests;
  bool get canDecrementGuests => guests > AppConstants.minGuests;

  /// جاهز للدفع: المكان محمّل + الوقت مختار
  bool get canContinue => place != null && time != null;

  /// بيانات الحجز لشاشة الدفع (null إذا الحجز مو جاهز)
  BookingDraft? get draft {
    final p = place;
    final t = time;
    if (p == null || t == null) return null;
    return BookingDraft(
      place: p,
      date: date,
      time: t,
      guests: guests,
      depositAmount: deposit,
    );
  }

  BookingState copyWith({
    ViewStatus? status,
    Place? place,
    DateTime? date,
    List<String>? availableSlots,
    String? time,
    bool clearTime = false,
    int? guests,
    String? errorMessage,
  }) => BookingState(
    status: status ?? this.status,
    place: place ?? this.place,
    days: days,
    date: date ?? this.date,
    availableSlots: availableSlots ?? this.availableSlots,
    time: clearTime ? null : (time ?? this.time),
    guests: guests ?? this.guests,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [
    status,
    place,
    days,
    date,
    availableSlots,
    time,
    guests,
    errorMessage,
  ];
}
