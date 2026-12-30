import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/func/distance_helper.dart';
import 'package:hawalayk/core/model/place.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// حالة الفلاتر الحالية.
/// TODO:
/// - مطاعم فقط / كافيهات فقط
/// - حسب التقييم
/// - حسب المسافة
/// - مناسب للعائلات
/// - خالٍ من الأراكيل
/// - مناسب للدراسة
/// - copyWith ودالة apply لترجيع الأماكن المفلترة
class PlaceFilter extends Equatable {
  const PlaceFilter({
    this.restaurantOnly = false,
    this.cafeOnly = false,
    this.minRating = 0,
    this.maxDistanceKm,
    this.familyFriendly = false,
    this.noHookah = false,
    this.studyFriendly = false,
  });

  final bool restaurantOnly;
  final bool cafeOnly;
  final double minRating;
  final double? maxDistanceKm;
  final bool familyFriendly;
  final bool noHookah;
  final bool studyFriendly;

  int get activeCount => [
    restaurantOnly,
    cafeOnly,
    minRating > 0,
    maxDistanceKm != null,
    familyFriendly,
    noHookah,
    studyFriendly,
  ].where((v) => v).length;

  List<Place> apply(List<Place> places, {LatLng? userLocation}) {
    return places.where((place) {
      if (restaurantOnly && place.type != PlaceType.restaurant) return false;
      if (cafeOnly && place.type != PlaceType.cafe) return false;
      if (place.rating < minRating) return false;
      if (familyFriendly && !place.familyFriendly) return false;
      if (noHookah && !place.noHookah) return false;
      if (studyFriendly && !place.studyFriendly) return false;
      if (maxDistanceKm != null && userLocation != null) {
        if (distanceInKm(userLocation, place.position) > maxDistanceKm!) {
          return false;
        }
      }
      return true;
    }).toList();
  }

  bool matches(Place place, {LatLng? userLocation}) =>
      apply([place], userLocation: userLocation).isNotEmpty;

  PlaceFilter copyWith({
    bool? restaurantOnly,
    bool? cafeOnly,
    double? minRating,
    double? maxDistanceKm,
    bool? familyFriendly,
    bool? noHookah,
    bool? studyFriendly,
  }) => PlaceFilter(
    restaurantOnly: restaurantOnly ?? this.restaurantOnly,
    cafeOnly: cafeOnly ?? this.cafeOnly,
    minRating: minRating ?? this.minRating,
    maxDistanceKm: maxDistanceKm,
    familyFriendly: familyFriendly ?? this.familyFriendly,
    noHookah: noHookah ?? this.noHookah,
    studyFriendly: studyFriendly ?? this.studyFriendly,
  );

  @override
  List<Object?> get props => [
    restaurantOnly,
    cafeOnly,
    minRating,
    maxDistanceKm,
    familyFriendly,
    noHookah,
    studyFriendly,
  ];
}
