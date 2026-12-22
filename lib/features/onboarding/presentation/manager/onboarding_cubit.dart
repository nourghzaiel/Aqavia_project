import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hawalayk/features/onboarding/data/Repository/onboarding_repository.dart';
import 'onboarding_state.dart';

/// ViewModel (MVVM). 👤 العضو 1 (App Core)
/// - بيحتفظ برقم الصفحة الحالية
/// - [complete]: بيسجّل إنو المستخدم خلّص التعريف (ما بيظهر مرة تانية)
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._repository)
    : super(OnboardingState(pages: _repository.getPages()));

  final OnboardingRepository _repository;

  void onPageChanged(int index) {
    if (index < 0 || index >= state.pages.length) return;
    emit(state.copyWith(currentIndex: index));
  }

  Future<void> complete() async {
    try {
      await _repository.completeOnboarding();
    } catch (_) {
      // فشل الحفظ مو مشكلة: بس رح تظهر الواجهات مرة تانية
    }
  }
}
