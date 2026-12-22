import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/core/util/app_routes.dart';
import 'package:hawalayk/features/auth/data/Repository/auth_repository.dart';
import 'package:hawalayk/features/onboarding/data/Repository/onboarding_repository.dart';
import 'splash_state.dart';

/// ViewModel (MVVM). 👤 العضو 1 (App Core)
/// بعد السبلاش:
///  - مسجّل دخول → الخريطة
///  - أول مرة (ما شاف التعريف) → الواجهات التعريفية
///  - غير هيك → تسجيل الدخول
class SplashCubit extends Cubit<SplashState> {
  SplashCubit(this._onboarding, this._auth) : super(const SplashState());

  final OnboardingRepository _onboarding;
  final AuthRepository _auth;

  void resolveNextRoute() {
    final String route;
    if (_auth.isLoggedIn()) {
      route = AppRoutes.map;
    } else if (!_onboarding.hasSeenOnboarding()) {
      route = AppRoutes.onboarding;
    } else {
      route = AppRoutes.login;
    }
    emit(SplashState(nextRoute: route));
  }
}
