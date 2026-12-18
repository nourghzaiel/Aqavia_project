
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
| موقع المستخدم على الخريطة + زر العودة لموقعي | `user_location_marker.dart`, `recenter_button.dart` |
| الأماكن كـ Markers + تمييز المطعم (ذهبي) عن الكافيه (عنابي) | `place_markers_layer.dart`, `map_legend.dart` |
| الضغط على Marker → كرت → صفحة التفاصيل | `map_place_preview_card.dart` → `AppRoutes.placeDetails(id)` |

**تعديلات خارج فيتشر الخريطة (صغيرة):**
- `core/style/app_colors.dart`: لون `userLocation` لنقطة المستخدم.
- صلاحيات المنصات: `AndroidManifest.xml`، `ios/Runner/Info.plist`، `macos/Runner/*` (الموقع + الإنترنت).
- **نسخة مبدئية من شغل العضو 4** (حتى تشتغل الخريطة): `core/model/place.dart`، قراءة `assets/mock/places.json`
  (بيانات تجريبية)، `PlacesRepository/PlacesCubit.loadPlaces()`. العضو 4 بيستبدلها/بيكمّلها بدون تغيير حقول `Place`.

**نقاط الربط:** العضو 4 ← `FiltersCubit` (تمرير القائمة المفلترة لـ `PlaceMarkersLayer`)،
العضو 3 ← `RoutePolylineLayer` داخل `children` الخاصة بـ `FlutterMap` (مكتوب TODO بالمكان).

**تشغيل:** `flutter pub get && flutter run` — الاختبارات: `flutter test`.
