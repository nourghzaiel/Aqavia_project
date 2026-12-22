import 'package:hawalayk/features/onboarding/data/model/onboarding_page_data.dart';

/// 👤 العضو 1 (App Core)
abstract class OnboardingRepository {
  List<OnboardingPageData> getPages();

  /// المستخدم شاف الواجهات التعريفية قبل؟
  bool hasSeenOnboarding();

  Future<void> completeOnboarding();
}
