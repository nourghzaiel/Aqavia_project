/// كل مسارات التطبيق بمكان واحد. لا تكتبوا نصوص مسارات داخل الشاشات،
/// استخدموا:  context.push(AppRoutes.placeDetails(id));
abstract class AppRoutes {
  // بداية التطبيق
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';

  // التابات الرئيسية (الشريط السفلي)
  static const String map = '/map';
  static const String search = '/search';
  static const String favorites = '/favorites';
  static const String profile = '/profile';

  // الملف الشخصي
  static const String editProfile = '/profile/edit';
  static const String paymentsHistory = '/profile/payments';
  static const String activeBookings = '/profile/bookings';

  // أنماط المسارات (للـ Router فقط). الباراميترات: :id / :bookingId
  static const String placeDetailsPattern = '/place/:id';
  static const String bookingConfirmationPattern =
      '/booking-confirmation/:bookingId';

  // تفاصيل مكان
  static String placeDetails(String placeId) => '/place/$placeId';
  static String placeMenu(String placeId) => '/place/$placeId/menu';
  static String placeBooking(String placeId) => '/place/$placeId/booking';
  static String placePayment(String placeId) => '/place/$placeId/payment';

  // تأكيد الحجز
  static String bookingConfirmation(String bookingId) =>
      '/booking-confirmation/$bookingId';
}
