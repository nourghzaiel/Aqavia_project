import 'package:equatable/equatable.dart';

import 'package:hawalayk/features/onboarding/data/model/onboarding_page_data.dart';

/// 👤 العضو 1 (App Core): حالة الواجهات التعريفية.
class OnboardingState extends Equatable {
  const OnboardingState({required this.pages, this.currentIndex = 0});

  final List<OnboardingPageData> pages;
  final int currentIndex;

  bool get isLast => currentIndex >= pages.length - 1;

  OnboardingState copyWith({int? currentIndex}) => OnboardingState(
    pages: pages,
    currentIndex: currentIndex ?? this.currentIndex,
  );

  @override
  List<Object?> get props => [pages, currentIndex];
}
