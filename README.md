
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
