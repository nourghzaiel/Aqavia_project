import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hawalayk/core/util/view_status.dart';
import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository) : super(const AuthState());

  final AuthRepository _repository;

  bool get isLoggedIn => _repository.isLoggedIn();

  /// دخول تجريبي: أي إيميل وكلمة سر صحيحين بالشكل
  Future<void> login(String email) => _run(() => _repository.login(email.trim()));

  /// إنشاء حساب تجريبي
  Future<void> register(String name, String email, String phone) => _run(
      () => _repository.register(name.trim(), email.trim(), phone.trim()));

  Future<void> _run(Future<void> Function() action) async {
    emit(const AuthState(status: ViewStatus.loading));
    try {
      await action();
      emit(const AuthState(status: ViewStatus.success));
    } catch (_) {
      emit(const AuthState(status: ViewStatus.failure));
    }
  }
}
