import 'package:equatable/equatable.dart';
import 'package:hawalayk/core/func/distance_helper.dart';
import 'package:hawalayk/core/model/place.dart';
import 'package:latlong2/latlong.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// حالة الفلاتر الحالية.
/// TODO:
/// - مطاعم فقط / كافيهات فقط
/// - حسب التقييم
/// - حسب المسافة
/// - مناسب للعائلات
/// - خالٍ من الأراكيل
/// - مناسب للدراسة
/// - copyWith + دالة apply(List من Place) ترجّع النتائج المفلترة
class PlaceFilter extends Equatable {
  const PlaceFilter({
    this.type,
    this.minRating = 0,
    this.familyFriendly = false,
    this.noHookah = false,
    this.studyFriendly = false,
    this.maxDistanceKm,
  });

  final PlaceType? type;

  final double minRating;

  final bool familyFriendly;

  final bool noHookah;

  final bool studyFriendly;

  /// أقصى مسافة (كم) من موقع المستخدم. null = بدون فلتر مسافة.
  /// إذا موقع المستخدم غير معروف بنتجاهل هالفلتر (ما بنخفي كل الأماكن).
  final double? maxDistanceKm;

  // ملاحظة: matches/apply فيهما باراميتر اختياري userLocation
  // في حال الحاجةاليه. وإذا غيّرت توقيع
  // matches/apply فأعلم الفريق، لأن غيرك قد يستدعيهما.
  // ---------------------------------------------------------------
  /// عدد الفلاتر المفعّلة، ويظهر كرقم على زر الفلتر (FilterButton).
  /// نضع كل فلتر كقيمة صح/خطأ ثم نعدّ القيم الصحيحة فقط.
  int get activeCount => [
    type != null,
    minRating > 0,
    familyFriendly,
    noHookah,
    studyFriendly,
    maxDistanceKm != null,
  ].where((active) => active).length;

  bool get isActive => activeCount > 0;

  PlaceFilter copyWith({
    PlaceType? type,
    bool clearType = false,
    double? minRating,
    bool? familyFriendly,
    bool? noHookah,
    bool? studyFriendly,
    double? maxDistanceKm,
    bool clearMaxDistance = false,
  }) => PlaceFilter(
    type: clearType ? null : (type ?? this.type),
    minRating: minRating ?? this.minRating,
    familyFriendly: familyFriendly ?? this.familyFriendly,
    noHookah: noHookah ?? this.noHookah,
    studyFriendly: studyFriendly ?? this.studyFriendly,
    maxDistanceKm: clearMaxDistance
        ? null
        : (maxDistanceKm ?? this.maxDistanceKm),
  );

  /// هل يطابق هذا المكان كل الفلاتر المفعّلة؟
  /// [userLocation] اختياري: موقع المستخدم .
  bool matches(Place place, {LatLng? userLocation}) =>
      (type == null || place.type == type) &&
      place.rating >= minRating &&
      (!familyFriendly || place.familyFriendly) &&
      (!noHookah || place.noHookah) &&
      (!studyFriendly || place.studyFriendly) &&
      _withinDistance(place, userLocation);

  bool _withinDistance(Place place, LatLng? userLocation) {
    final max = maxDistanceKm;
    if (max == null || userLocation == null) return true;
    return distanceInKm(userLocation, LatLng(place.lat, place.lng)) <= max;
  }

  /// يرجّع الأماكن المطابقة للفلاتر فقط )ة).
  List<Place> apply(List<Place> places, {LatLng? userLocation}) => places
      .where((place) => matches(place, userLocation: userLocation))
      .toList();

  @override
  List<Object?> get props => [
    type,
    minRating,
    familyFriendly,
    noHookah,
    studyFriendly,
    maxDistanceKm,
  ];
}
