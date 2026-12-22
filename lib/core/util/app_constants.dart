import 'package:latlong2/latlong.dart';

abstract class AppConstants {
  static const String appName = 'hawalayk';

  // ---- OpenStreetMap ----
  /// سيرفر الـ tiles المجاني: للتطوير فقط وإلو سياسة استخدام (لا تعملوا طلبات كتير).
  static const String osmTileUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  /// لازم يكون مميز لتطبيقكم (سياسة OSM بتطلب User-Agent واضح)
  static const String userAgentPackageName = 'com.hawalayk.app';

  /// ذكر المصدر إلزامي على الخريطة
  static const String osmAttribution = '© مساهمو OpenStreetMap';

  // ---- OSRM (مسارات) ----
  /// الاستخدام: $osrmBaseUrl/lng1,lat1;lng2,lat2?overview=full&geometries=geojson
  /// ⚠️ OSRM بياخد (lng,lat) مو (lat,lng)
  static const String osrmBaseUrl = 'https://router.project-osrm.org/route/v1/driving';

  // ---- الخريطة ----
  // المركز الافتراضي (دمشق) = وسط بيانات الأماكن. الخريطة بتروح لموقع المستخدم أول ما يتحدد.
  static const LatLng defaultCenter = LatLng(33.5138, 36.2765);
  static const double defaultZoom = 14.5;
  static const double minZoom = 3;
  static const double maxZoom = 19;

  // ---- شبكة ----
  static const Duration networkTimeout = Duration(seconds: 15);

  // ---- مدد عامة ----
  static const Duration splashDuration = Duration(seconds: 2);

  // ---- العملة والحجز ----
  /// العملة المعروضة بجانب كل سعر (المنيو + العربون)
  static const String currency = 'ل.س';

  /// العربون = مبلغ ثابت لكل شخص (محاكاة، ما في دفع حقيقي)
  static const double depositPerGuest = 50;

  static const int minGuests = 1;
  static const int maxGuests = 12;

  /// عدد الأيام الجاية يلي بيقدر المستخدم يحجز فيها (بدءاً من اليوم)
  static const int bookingDaysAhead = 14;

  /// ساعات الحجز المتاحة (كل ساعة): من 12:00 لـ 23:00
  static const int bookingFirstHour = 12;
  static const int bookingLastHour = 23;

  /// أقل مدة بين "هلأ" ووقت الحجز (حتى ما يحجز على وقت قرّب)
  static const Duration bookingLeadTime = Duration(minutes: 30);

  /// مدة محاكاة معالجة الدفع
  static const Duration paymentProcessingDuration = Duration(seconds: 2);
}

/// مفاتيح التخزين المحلي (SharedPreferences). كل مفتاح بمكان واحد
/// لتجنب التضارب بين الأعضاء 1 و 5 (الحجوزات + المفضلة + تسجيل الدخول).
abstract class StorageKeys {
  static const String isLoggedIn = 'is_logged_in';
  static const String currentUser = 'current_user';
  static const String favoriteIds = 'favorite_place_ids';
  static const String bookings = 'bookings';
  static const String onboardingSeen = 'onboarding_seen';
}
