import 'package:shared_preferences/shared_preferences.dart';

import 'package:hawalayk/core/util/app_assets.dart';
import 'package:hawalayk/core/util/app_constants.dart';
import 'package:hawalayk/features/onboarding/data/model/onboarding_page_data.dart';

/// 👤 العضو 1 (App Core): محتوى الواجهات التعريفية + حفظ "انشاف" محلياً.
abstract class OnboardingLocalDataSource {
  List<OnboardingPageData> getPages();
  bool isSeen();
  Future<void> setSeen();
}

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  OnboardingLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  List<OnboardingPageData> getPages() => const [
    OnboardingPageData(
      title: 'اكتشف الكافيهات\nوالمطاعم القريبة منك',
      subtitle: 'على خريطة تفاعلية سهلة الاستخدام',
      art: OnboardingArt.map,
      background: AppAssets.onboarding1,
    ),
    OnboardingPageData(
      title: 'كل التفاصيل\nبين يديك قبل زيارتك',
      subtitle: 'تصفح التقييمات والمنيو والموقع،\nواحجز طاولتك بكل سهولة',
      art: OnboardingArt.placeCard,
      background: AppAssets.onboarding2,
    ),
    OnboardingPageData(
      title: 'احصل على أفضل مسار',
      subtitle: 'مع توجيه دقيق للوصول بسهولة',
      art: OnboardingArt.route,
      background: AppAssets.onboarding3,
    ),
    OnboardingPageData(
      title: 'كل ما تحتاجه\nفي تطبيق واحد',
      subtitle: 'اكتشف • احجز • استمتع',
      art: OnboardingArt.features,
      background: AppAssets.onboarding4,
    ),
    OnboardingPageData(
      title: 'كل لحظة أجمل\nمع حواليك',
      subtitle: 'اكتشف الأماكن التي تناسبك',
      art: OnboardingArt.start,
      background: AppAssets.onboarding5,
    ),
  ];

  @override
  bool isSeen() => _prefs.getBool(StorageKeys.onboardingSeen) ?? false;

  @override
  Future<void> setSeen() async {
    await _prefs.setBool(StorageKeys.onboardingSeen, true);
  }
}
