import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/booking/data/model/booking_slots.dart';
import 'package:hawalayk/features/places/data/Repository/places_repository.dart';
import 'booking_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// - تحميل المكان (من PlacesRepository تبع العضو 4)
/// - اختيار التاريخ والوقت وعدد الأشخاص
/// - تجهيز [BookingState.draft] لشاشة الدفع
class BookingCubit extends Cubit<BookingState> {
  /// [clock] للاختبارات فقط؛ افتراضياً الوقت الحقيقي.
  BookingCubit(this._places, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now,
      super(_initialState((clock ?? DateTime.now)()));

  final PlacesRepository _places;
  final DateTime Function() _clock;

  static BookingState _initialState(DateTime now) {
    final date = BookingSlots.firstBookableDate(now);
    return BookingState(
      days: BookingSlots.upcomingDays(now),
      date: date,
      availableSlots: BookingSlots.availableFor(date, now),
    );
  }

  Future<void> loadPlace(String placeId) async {
    emit(state.copyWith(status: ViewStatus.loading));
    final result = await _places.getPlaceById(placeId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (place) => emit(state.copyWith(status: ViewStatus.success, place: place)),
    );
  }

  void selectDate(DateTime date) {
    final slots = BookingSlots.availableFor(date, _clock());
    // إذا الوقت المختار قبل ما صار ما بيصلح لليوم الجديد منمسحو
    final keepTime = state.time != null && slots.contains(state.time);
    emit(
      state.copyWith(date: date, availableSlots: slots, clearTime: !keepTime),
    );
  }

  void selectTime(String time) {
    if (!state.availableSlots.contains(time)) return;
    emit(state.copyWith(time: time));
  }

  void incrementGuests() {
    if (!state.canIncrementGuests) return;
    emit(state.copyWith(guests: state.guests + 1));
  }

  void decrementGuests() {
    if (!state.canDecrementGuests) return;
    emit(state.copyWith(guests: state.guests - 1));
  }
}
