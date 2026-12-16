import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'package:hawalayk/features/booking/data/Repository/bookings_repository.dart';
import 'profile_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// TODO:
/// - عرض معلومات المستخدم
/// - تعديل البيانات التجريبية
/// - تسجيل الخروج
/// - عرض الحجوزات السابقة (من BookingsRepository تبع العضو 1)
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(this._auth, this._bookings) : super(const ProfileState());

  // ignore: unused_field
  final AuthRepository _auth;
  // ignore: unused_field
  final BookingsRepository _bookings;
}
