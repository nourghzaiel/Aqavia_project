import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/booking/data/Repository/bookings_repository.dart';
import 'payment_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز
/// TODO:
/// - محاكاة دفع العربون
/// - حالات نجاح وفشل الدفع التجريبي
/// - حفظ الحجز بعد النجاح
class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit(this._repository) : super(const PaymentState());

  // ignore: unused_field
  final BookingsRepository _repository;
}
