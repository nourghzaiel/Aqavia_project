import 'package:equatable/equatable.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// ⭐ Model مشترك بين كل الفريق ("العقد"): لا تغيّروا حقوله بعد الاتفاق إلا بإعلام الجميع.
/// TODO:
/// - الحقول المتفق عليها: id, name, type (مطعم/كافيه), lat, lng, rating, description, images, status (مفتوح/مغلق), خصائص (familyFriendly, noHookah, studyFriendly...)
/// - fromJson / toJson / copyWith
/// - PlaceType enum (restaurant, cafe)
class Place extends Equatable {
  const Place();

  @override
  List<Object?> get props => [];
}
