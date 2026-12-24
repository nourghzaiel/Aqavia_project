import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/model/booking.dart';
import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'package:hawalayk/features/booking/data/Repository/bookings_repository.dart';
import 'package:hawalayk/features/booking/data/model/booking_draft.dart';
import 'package:hawalayk/features/booking/data/model/payment_rules.dart';
import 'payment_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// - محاكاة دفع العربون (ما في دفع حقيقي)
/// - نجاح: بيتحفظ الحجز (مؤكد) ومربوط بالمستخدم الحالي
/// - فشل (رقم عملية مرفوض): ما بينحفظ شي والمستخدم بيقدر يعيد المحاولة
/// - قاعدة الرفض بـ [PaymentRules]. رقم العملية بيُستخدم للقرار بس وما بينحفظ
class PaymentCubit extends Cubit<PaymentState> {
  /// [processingDuration] للاختبارات فقط؛ افتراضياً مدة المحاكاة المعتادة.
  PaymentCubit(
    this._bookings,
    this._auth, {
    Duration processingDuration = AppConstants.paymentProcessingDuration,
  }) : _processingDuration = processingDuration,
       super(const PaymentState());

  final BookingsRepository _bookings;
  final AuthRepository _auth;
  final Duration _processingDuration;

  /// [transactionId]: رقم عملية الدفع بشام كاش (بيُستخدم للقرار بس وما بينحفظ)
  Future<void> pay(BookingDraft draft, {String transactionId = ''}) async {
    if (state.isProcessing) return; // منع الضغط المزدوج
    emit(state.copyWith(status: ViewStatus.loading));

    await Future<void>.delayed(_processingDuration);
    if (isClosed) return;

    if (PaymentRules.isDeclined(transactionId)) {
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage:
              'تعذّر التحقق من رقم العملية. تأكد منه وجرّب مرة ثانية.',
        ),
      );
      return;
    }

    final user = _auth.getCurrentUser();
    if (user == null) {
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: 'سجّل دخولك أولاً لتأكيد الحجز.',
        ),
      );
      return;
    }

    final now = DateTime.now();
    final booking = Booking(
      id: now.microsecondsSinceEpoch.toString(),
      userId: user.id,
      placeId: draft.place.id,
      placeName: draft.place.name,
      placeImage: draft.place.images.isNotEmpty ? draft.place.images.first : '',
      date: draft.date,
      time: draft.time,
      guests: draft.guests,
      depositAmount: draft.depositAmount,
      createdAt: now,
      transactionId: transactionId.trim(),
    );

    final result = await _bookings.addBooking(booking);
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (saved) => emit(state.copyWith(status: ViewStatus.success, booking: saved)),
    );
  }
}
