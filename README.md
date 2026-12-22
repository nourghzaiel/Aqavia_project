
# hawalayk

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


---

## 🗺️ العضو 2 — الخريطة وموقع المستخدم (منجز)

**الشاشة:** `lib/features/map/presentation/view/map_view.dart` (تاب الخريطة)

| المطلوب | وين بالكود |
|---|---|
| OSM + flutter_map، الـ Tiles، التكبير/التحريك، ذكر المصدر | `map_view.dart`, `map_attribution.dart` |
| تحميل الخريطة + فشل الـ tiles (بانر + إعادة محاولة) | `map_cubit.dart` (`onMapReady`, `onTileError`, `reloadTiles`) |
| Geolocator + الصلاحيات + رفض/رفض نهائي/GPS مطفي/تعذّر التحديد | `location_data_source.dart`, `location_failures.dart`, `location_cubit.dart` |
| موقع المستخدم + زر العودة لموقعي | `user_location_marker.dart`, `recenter_button.dart` |
| الأماكن كـ Markers + تمييز المطعم (ذهبي) عن الكافيه (عنابي) | `place_markers_layer.dart`, `map_legend.dart` |
| الضغط على Marker → كرت → صفحة التفاصيل | `map_place_preview_card.dart` → `AppRoutes.placeDetails(id)` |
| ربط الفلاتر بالخريطة + زر الفلتر | `map_view.dart` (`filter.apply`) + `FilterButton` |
| فلتر المسافة (مطلوب من العضو 2) | `place_filter.dart` (`maxDistanceKm`) + `filters_sheet.dart` |

**ملاحظات للفريق:**
- `Place` مو معدّل: الخريطة بتستخدم extension جاهز `place_map_extension.dart` (`position`, `isCafe`, `isOpen`).
- فلتر المسافة بيتجاهل نفسه إذا موقع المستخدم غير معروف (ما بيخفي كل الأماكن).
- تعديلات خارج فيتشر الخريطة: لون `AppColors.userLocation`، وصلاحيات الموقع/الإنترنت بـ `AndroidManifest.xml` و`Info.plist` (iOS/macOS) و`entitlements`.
- ⚠️ لازم **إيقاف التطبيق بالكامل** وتشغيله من جديد (مو Hot Reload) بعد سحب هالتغييرات: الصلاحيات والـ plugins ما بتنطبق بالـ hot reload.
- العضو 3: أضف `RoutePolylineLayer` داخل `children` الخاصة بـ `FlutterMap` (مكتوب TODO بالمكان).


---

## 🧭 العضو 1 — App Core + تفاصيل المكان + المينيو + الحجز (منجز)

| المطلوب | وين بالكود |
|---|---|
| تفاصيل المكان: صور (PageView)، اسم، تقييم، مفتوح/مغلق، خصائص، موقع (خريطة صغيرة)، مشاركة الموقع | `place_details/presentation/view/place_details_view.dart` + `widget/*` + `place_share_actions.dart` |
| المينيو (عرض فقط): تصنيفات + أصناف + أسعار | `menu/presentation/view/menu_view.dart` + `menu_cubit.dart` (تجميع حسب التصنيف) |
| حجز طاولة: تاريخ، وقت، عدد أشخاص، ملخص | `booking/presentation/view/booking_view.dart` + `booking_cubit.dart` + `data/model/booking_slots.dart` (قواعد الأوقات) |
| محاكاة دفع العربون (نجاح/فشل) | `payment_view.dart` + `payment_cubit.dart` (اختيار نتيجة المحاكاة من الشاشة) |
| تأكيد الحجز بعد النجاح | `booking_confirmation_view.dart` + `booking_confirmation_cubit.dart` |
| حفظ الحجوزات محلياً ومربوطة بالمستخدم | `core/model/booking.dart` (`userId`) + `bookings_local_data_source.dart` (SharedPreferences، مفتاح `StorageKeys.bookings`) + `bookings_repository*.dart` |
| ظهورها بالبروفايل | `ProfileCubit.load()` بيحسب عدد الحجوزات النشطة والمقاعد (مؤكدة وما فات وقتها) |

**تدفق الحجز:** `PlaceDetails → Booking → Payment → BookingConfirmation`. بيانات الحجز بتنتقل من `BookingView` لـ `PaymentView` بـ `state.extra` (`BookingDraft`)؛ إذا فتحنا مسار الدفع بدونها بيرجّع الـ Router لشاشة الحجز. الحجز بينحفظ **بس بعد نجاح الدفع**؛ بحالة الفشل ما بينحفظ شي.

**واجهة `BookingsRepository` (للعضو 5):**
```dart
Result<List<Booking>> getBookings(String userId); // الأحدث أولاً
Result<Booking> getBookingById(String id);
Future<Result<Booking>> addBooking(Booking booking);
Future<Result<Booking>> cancelBooking(String id); // status = cancelled (بيضل بالسجل)
// Booking.isActive: مؤكد وما فات وقتو  |  Booking.reference: رقم مرجعي للعرض
```

**ملاحظات للفريق:**
- `Booking` كان فاضي (TODO)، عبّيناه: `id, userId, placeId, placeName, placeImage, date, time ("HH:mm"), guests, depositAmount, createdAt, status`.
- تعديلات خارج فيتشري: `ProfileCubit.load()` (عدّاد الحجوزات/المقاعد، كان TODO موجّه للعضو 1) و`AppTheme` (textTheme، snackbar، أزرار...) و`AppConstants`/`AppRoutes`/`AppRouter`/DI.
- ⚠️ العضو 5: `ActiveBookingsView` و`PaymentsHistoryView` و`FavoriteButton` لسا TODO عندك. جاهز تقرأ الحجوزات من `BookingsRepository` وتعرضها. زر القلب موجود بصفحة التفاصيل وبيظهر لما تنفّذو.
- مشاركة الموقع بتنسخ رابط الخرائط للحافظة (بدون `share_plus` لتجنّب dependency جديدة). إذا بدكم مشاركة النظام: أضيفوا `share_plus` وبدّلوا `copyPlaceLink` بـ `place_share_actions.dart`.
- العربون = 50 ل.س × عدد الأشخاص (`AppConstants.depositPerGuest`)، والأوقات 12:00–23:00 لـ 14 يوم (`AppConstants.booking*`).
- Tests: `test/booking_and_details_test.dart`.
