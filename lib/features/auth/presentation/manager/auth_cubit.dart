import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'auth_state.dart';

/// ViewModel (MVVM). 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// TODO:
/// - Validation
/// - تسجيل دخول/إنشاء حساب/خروج
/// - رسائل الخطأ والنجاح
/// - الحالة تتحمّل عند فتح التطبيق (الراوتر بيحوّل حسبها)
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState());

  // ignore: unused_field
  final AuthRepository _repository;
}
