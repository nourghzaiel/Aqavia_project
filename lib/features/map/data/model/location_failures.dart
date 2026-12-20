import 'package:hawalayk/core/error/failure.dart';

/// سبب تعذّر الحصول على موقع المستخدم (بيحدد الرسالة والزر يلي بنعرضهم).
enum LocationIssue {
  none,

  /// خدمة الموقع (GPS) مطفية بالجهاز
  serviceDisabled,

  /// المستخدم رفض الصلاحية (بنقدر نطلبها مرة ثانية)
  permissionDenied,

  /// المستخدم رفض الصلاحية نهائياً (لازم يفتحها من إعدادات التطبيق)
  permissionDeniedForever,

  /// الصلاحية موجودة بس تعذّر التحديد (مهلة، إشارة ضعيفة، خطأ...)
  unavailable,
}

/// Failure خاص بالموقع بيحمل السبب [issue]
/// (بيمتد من LocationFailure الموجود بـ core/error/failure.dart).
class LocationIssueFailure extends LocationFailure {
  const LocationIssueFailure(this.issue, String message) : super(message);

  final LocationIssue issue;

  @override
  List<Object?> get props => [message, issue];
}

/// الأخطاء الجاهزة بنص عربي واضح للمستخدم
abstract class LocationFailures {
  static const LocationIssueFailure serviceDisabled = LocationIssueFailure(
    LocationIssue.serviceDisabled,
    'خدمة الموقع مطفية، فعّلها لنعرض الأماكن القريبة منك',
  );

  static const LocationIssueFailure permissionDenied = LocationIssueFailure(
    LocationIssue.permissionDenied,
    'نحتاج صلاحية الموقع لنعرض لك الأماكن القريبة',
  );

  static const LocationIssueFailure permissionDeniedForever =
      LocationIssueFailure(
    LocationIssue.permissionDeniedForever,
    'صلاحية الموقع مرفوضة، فعّلها من إعدادات التطبيق',
  );

  static const LocationIssueFailure unavailable = LocationIssueFailure(
    LocationIssue.unavailable,
    'تعذّر تحديد موقعك حالياً، جرّب مرة ثانية',
  );

  /// صلاحيات الموقع ناقصة من AndroidManifest / Info.plist (خطأ إعداد مو خطأ مستخدم)
  static const LocationIssueFailure permissionsNotDeclared =
      LocationIssueFailure(
    LocationIssue.unavailable,
    'صلاحيات الموقع غير مضافة للتطبيق (AndroidManifest). أضفها ثم أعد بناء التطبيق',
  );

  /// الـ plugin ما انبنى مع التطبيق (انضاف بدون إعادة تشغيل كاملة)
  static const LocationIssueFailure pluginMissing = LocationIssueFailure(
    LocationIssue.unavailable,
    'مكتبة الموقع غير مفعّلة، أوقف التطبيق بالكامل وشغّله من جديد (مو Hot Reload)',
  );
}

/// استثناء داخلي بين الـ data source والـ repository
class LocationException implements Exception {
  const LocationException(this.failure);
  final LocationIssueFailure failure;
}
