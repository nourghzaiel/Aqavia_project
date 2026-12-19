import 'package:equatable/equatable.dart';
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
  });

  final PlaceType? type;

  final double minRating;

  final bool familyFriendly;

  final bool noHookah;

  final bool studyFriendly;

  // TODO(العضو 2): اضف فلتر المسافة

  //   أضف الحقل الخاص بالمسافة في الاماكن الصحيحة .
  // أضفه إلى:  constructor، copyWith، props، activeCount
  //
  //   طبّق شرطه داخل matches().

  //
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
  ].where((active) => active).length;

  bool get isActive => activeCount > 0;

  PlaceFilter copyWith({
    PlaceType? type,
    bool clearType = false,
    double? minRating,
    bool? familyFriendly,
    bool? noHookah,
    bool? studyFriendly,
  }) => PlaceFilter(
    type: clearType ? null : (type ?? this.type),
    minRating: minRating ?? this.minRating,
    familyFriendly: familyFriendly ?? this.familyFriendly,
    noHookah: noHookah ?? this.noHookah,
    studyFriendly: studyFriendly ?? this.studyFriendly,
  );

  /// هل يطابق هذا المكان كل الفلاتر المفعّلة؟
  /// [userLocation] اختياري: موقع المستخدم .
  bool matches(Place place, {LatLng? userLocation}) =>
      (type == null || place.type == type) &&
      place.rating >= minRating &&
      (!familyFriendly || place.familyFriendly) &&
      (!noHookah || place.noHookah) &&
      (!studyFriendly || place.studyFriendly);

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
  ];
}
