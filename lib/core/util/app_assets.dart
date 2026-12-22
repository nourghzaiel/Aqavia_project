/// مسارات الملفات (assets) بمكان واحد
abstract class AppAssets {
  // صور
  static const String logo = 'assets/images/logo.png';
  static const String appIcon = 'assets/images/app_icon.png';

  /// أيقونة اللوغو لحالها (الدبوس + الطاولة) بدون اسم التطبيق
  static const String logoMark = 'assets/images/logo_mark.png';

  /// خلفيات السبلاش والواجهات التعريفية (حطوا الصور بـ assets/images/ بنفس هالأسماء).
  /// إذا الصورة مو موجودة بيظهر تدرّج لوني بديل بدل ما يتعطل التطبيق.
  static const String shamCash = 'assets/images/sham_cash.png';
  static const String splashBackground = 'assets/images/splash_bg.jpg';
  static const String splashInterior = 'assets/images/splash_interior.jpg';
  static const String onboarding1 = 'assets/images/onboarding_1.jpg';
  static const String onboarding2 = 'assets/images/onboarding_2.jpg';
  static const String onboarding3 = 'assets/images/onboarding_3.jpg';
  static const String onboarding4 = 'assets/images/onboarding_4.jpg';
  static const String onboarding5 = 'assets/images/onboarding_5.jpg';

  // بيانات وهمية (العضو 4 بيعمل هاي الملفات)
  static const String placesJson = 'assets/mock/places.json';
  // TODO(العضو 4): أضيفوا مسارات ملفات JSON الثانية إذا فصلتوها (menu.json ...)
  static const String menuJson = 'assets/mock/menu.json';
}
